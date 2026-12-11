extends SceneTree
## (SB-098) One data and triangle budget for every epoch, registered or planned. The test reads each period manifest,
## resolves every asset reference in its village, homesteads, crafts and exhibits, sums the unique GLB files and
## their triangles, and checks both the global budget and the epoch's own row. A new period manifest without a row
## fails: every epoch gets the same measurement. Frame time is not measured here (a headless run has no GPU); the
## README records how it is measured on the reference laptop and in the web build.

const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const DATA := "res://museum/data/"
const REF := "^[A-Z][A-Z0-9_-]*/[A-Za-z0-9_]+$"

var _ref_re := RegEx.new()

func _init() -> void:
	_ref_re.compile(REF)
	var t := T.new()
	var budget = Schema.load_json(DATA + "budget.json")
	t.ok(budget is Dictionary and budget.has("thresholds") and budget.has("epochs"), "the budget file loads")
	if not (budget is Dictionary):
		quit(t.finish("budget"))
		return
	var global_mb := float(budget.thresholds.max_data_mb)
	var global_tris := int(budget.thresholds.max_triangles)
	var assemblies = Schema.load_json(DATA + "landscape/assemblies.json")
	var collection = Schema.load_json(DATA + "exhibits/collection.json")
	var seen := {}
	var rows := []
	var detail_costs := {}
	var worlds := []
	var mini_only := "--test-mini" in OS.get_cmdline_user_args()
	for file in DirAccess.get_files_at(DATA + "periods"):
		if not file.ends_with(".json") or file == "index.json":
			continue
		if mini_only and file != "bronze_late.json":
			continue
		var period = Schema.load_json(DATA + "periods/" + file)
		t.ok(period is Dictionary and period.has("id"), "%s: period manifest loads" % file)
		if not (period is Dictionary) or not period.has("id"):
			continue
		if not mini_only:
			worlds.append(period)
		if period.has("mini_village"):
			var mini = period.duplicate()
			mini.village = period.mini_village
			worlds.append(mini)
	for period in worlds:
		var landscape := "mini" if period.village == period.get("mini_village") else "twin_crowns"
		var epoch := str(period.id)
		seen[epoch] = true
		t.ok(budget.epochs.has(epoch), "%s: the budget has a row for every epoch" % epoch)
		var refs := {}
		var active_period: Dictionary = period.duplicate()
		active_period.erase("mini_village")
		_collect(active_period, refs)
		if epoch == "bronze_late":
			for ridge in ["ridge_04", "ridge_09"]:
				t.eq(refs.has("HOUSE-REPAIR-001/" + ridge), landscape == "mini", "ridge budget belongs to Mini")
		var preview_refs := {}
		_collect(collection, preview_refs)
		for kit in assemblies.values():
			if kit.get("landscape", "twin_crowns") != landscape:
				continue
			if kit.epochs.is_empty() or epoch in kit.epochs:
				_collect(kit, preview_refs)
		for key in ["layout", "furrows", "terrain"]:
			var path := DATA + str(period.village[key])
			t.ok(FileAccess.file_exists(path), "%s: %s exists" % [epoch, path])
			if FileAccess.file_exists(path):
				_collect(Schema.load_json(path), refs)
		for hid in period.homesteads:
			var hp := DATA + "homesteads/%s/%s.json" % [epoch, str(hid)]
			if not FileAccess.file_exists(hp):
				continue          # a planned epoch may not have its homesteads yet; the data test covers completeness
			var homestead = Schema.load_json(hp)
			_collect(homestead, refs)
			var cp := DATA + "crafts/%s/%s.json" % [epoch, str(homestead.get("craft", ""))]
			if FileAccess.file_exists(cp):
				_collect(Schema.load_json(cp), refs)
		for exhibit in period.get("exhibits", []):
			var ep := DATA + "exhibits/%s.json" % str(exhibit)
			if FileAccess.file_exists(ep):
				_collect(Schema.load_json(ep), refs)
		t.ok(preview_refs.has(collection[0].model), "%s includes the inspection collection" % epoch)
		t.eq(preview_refs.has("TC-BACKWATER-001/oxbow_neck"), landscape == "twin_crowns", "%s counts the Twin Crowns brook in its own landscape" % epoch)
		if landscape == "mini":
			t.ok(not preview_refs.has("TC-WINDTHROW-001/hinged_trunk"), "Mini excludes the misplaced windthrow")
		t.eq(preview_refs.has("TC-SLAVOVEN-001/repair_clay_stack"), epoch == "early_slavic",
			"%s counts the Slav workshop only in its own epoch" % epoch)
		var started := Time.get_ticks_usec()
		var files := {}
		var missing := []
		for ref in refs:
			if Catalogue.has_model(str(ref)):
				files[Catalogue.path(str(ref))] = true
			else:
				missing.append(str(ref))
		var bytes := 0
		var triangles := 0
		for ref in preview_refs:
			var preview_path := preload("res://museum/view/collection_model.gd").preview_path(ref)
			var size := _file_size(preview_path)
			t.ok(size > 0 and Catalogue.has_model(ref), "%s: preview and detail exist for %s" % [epoch, ref])
			bytes += size
			var geometry := preview_path.get_basename() + ".glb"
			if FileAccess.file_exists(geometry):
				files[geometry] = true
			else:
				triangles += preload("res://museum/view/collection_model.gd").TRIANGLES
		if landscape == "mini":
			files["res://assets/BREZ-HUNT-001/deer_load.glb"] = true
		for path in files:
			var size := _file_size(str(path))
			t.ok(size > 0, "%s: %s exists and is not empty" % [epoch, path])
			bytes += size
			triangles += _glb_triangles(str(path))
		var elapsed := float(Time.get_ticks_usec() - started) / 1000.0
		var mb := float(bytes) / 1000000.0
		var row: Dictionary = budget.epochs.get(epoch, {})
		var max_mb := float(row.get("max_data_mb", global_mb))
		var max_tris := int(row.get("max_triangles", global_tris))
		# Opening an exhibit releases the detail of the nearest kit.
		var kit_bytes := 0
		var kit_tris := 0
		for kit in assemblies.values():
			if kit.get("landscape", "twin_crowns") != landscape:
				continue
			if not kit.epochs.is_empty() and epoch not in kit.epochs:
				continue
			var kit_refs := {}
			_collect(kit.near, kit_refs)
			var cost := _detail_cost(kit_refs, detail_costs)
			kit_bytes = maxi(kit_bytes, cost.x)
			kit_tris = maxi(kit_tris, cost.y)
		var object_bytes := 0
		var object_tris := 0
		for exhibit in collection:
			var cost := _detail_cost({exhibit.model: true}, detail_costs)
			object_bytes = maxi(object_bytes, cost.x)
			object_tris = maxi(object_tris, cost.y)
		var detail_mb := float(maxi(kit_bytes, object_bytes)) / 1000000.0
		t.ok(detail_mb <= max_mb and maxi(kit_tris, object_tris) <= max_tris,
			"%s: optional close kit or exhibit %.2f MB / %d triangles" % [epoch, detail_mb, maxi(kit_tris, object_tris)])
		t.ok(mb + detail_mb <= global_mb and triangles + maxi(kit_tris, object_tris) <= global_tris,
			"%s: global limits include the active kit and exhibit" % epoch)
		t.eq(missing.size(), 0, "%s: every asset reference resolves (%s)" % [epoch, ", ".join(PackedStringArray(missing))])
		t.ok(mb <= max_mb, "%s: data %.2f MB within %.1f MB" % [epoch, mb, max_mb])
		t.ok(triangles <= max_tris, "%s: %d triangles within %d" % [epoch, triangles, max_tris])
		t.ok(mb <= global_mb and triangles <= global_tris, "%s: within the global budget too" % epoch)
		if epoch == "eneolithic":    # SB-380: a village's `structures` count in the budget like every other model it names
			t.ok(files.has(Catalogue.path("ENE-PALISADE-001/palisade_10m")), "eneolithic: the palisade segment of `structures` is in the budget")
		rows.append("%-14s %7.2f MB %8d tris %7.1f ms %3d models + %d previews" % [epoch, mb, triangles, elapsed, files.size(), preview_refs.size()])
	for row in rows:
		print("budget ", row)
	for epoch in (["bronze_late"] if mini_only else budget.epochs.keys()):
		t.ok(seen.has(str(epoch)), "%s: the budget row names a real period manifest" % epoch)
	quit(t.finish("budget"))

## Every string that names an asset model ("ASSET-001/model"), anywhere in the data.
func _collect(o: Variant, out: Dictionary) -> void:
	if o is Dictionary:
		for v in o.values():
			_collect(v, out)
	elif o is Array:
		for v in o:
			_collect(v, out)
	elif o is String:
		if _ref_re.search(o) != null:
			out[o] = true

func _file_size(path: String) -> int:
	var f := FileAccess.open(path, FileAccess.READ)
	return 0 if f == null else f.get_length()

## Triangles in a GLB: indices/3 per primitive, or positions/3 when a primitive has no indices.
func _glb_triangles(path: String) -> int:
	var bytes := FileAccess.get_file_as_bytes(path)
	if bytes.size() < 20 or bytes.decode_u32(0) != 0x46546C67:
		return 0
	var json_len := int(bytes.decode_u32(12))
	var doc = JSON.parse_string(bytes.slice(20, 20 + json_len).get_string_from_utf8())
	if not (doc is Dictionary):
		return 0
	var total := 0
	for mesh in doc.get("meshes", []):
		for prim in mesh.get("primitives", []):
			if prim.has("indices"):
				total += int(doc.accessors[int(prim.indices)].count) / 3
			elif prim.get("attributes", {}).has("POSITION"):
				total += int(doc.accessors[int(prim.attributes.POSITION)].count) / 3
	return total


func _detail_cost(refs: Dictionary, costs: Dictionary) -> Vector2i:
	var total := Vector2i.ZERO
	for ref in refs:
		if not costs.has(ref):
			var path := Catalogue.path(ref)
			costs[ref] = Vector2i(_file_size(path), _glb_triangles(path))
		total += Vector2i(costs[ref])
	return total
