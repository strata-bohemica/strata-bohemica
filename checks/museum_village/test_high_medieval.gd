extends SceneTree
## SB-167: the MED village layout on its own (registered; the craft cards are in data/crafts/high_medieval, SB-169). Eight parcels in two rows
## around a common, a pond and three field strips, all of it inside the shared 70 m disc.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const VILLAGE := "res://museum/data/villages/high_medieval.json"
const TERRAIN := "res://museum/data/landscape/twin_crowns.json"

## The farthest parcel corner from the village centre (the disc origin). Pure, so a broken parcel can be
## proved to fail the check in the control below.
static func max_corner_radius(parcels: Array) -> float:
	var far := 0.0
	for p in parcels:
		var corners: Array = p.get("corners", [])
		for c in corners:
			far = maxf(far, Vector2(float(c[0]), float(c[1])).length())
	return far

func _init() -> void:
	var t := T.new()
	var v = Schema.load_json(VILLAGE)
	var td: Dictionary = Schema.load_json(TERRAIN)
	t.ok(v is Dictionary and not (v as Dictionary).is_empty(), "MED village data loads")
	if not (v is Dictionary) or (v as Dictionary).is_empty():
		quit(t.finish("high_medieval"))
		return
	v = v as Dictionary
	t.eq(Schema.validate_village(v).size(), 0, "the MED village validates %s" % [Schema.validate_village(v)])
	t.eq(Schema.validate_terrain(td).size(), 0, "the shared terrain validates")

	var radius := float(v.disc_radius_m)
	t.ok(absf(radius - 500.0) < 1e-9, "the shared terrace extends 500 metres from the origin")

	# Eight usedlosti, one parcel each, two rows of four.
	var houses: Array = v.houses
	var parcels: Array = v.get("parcels", [])
	t.eq(houses.size(), 8, "eight usedlosti")
	t.eq(parcels.size(), 8, "eight parcels")
	t.eq(v.fields.size(), 3, "three field strips (the shared furrow records)")
	var parcel_of := {}
	for p in parcels:
		parcel_of[int(p.id)] = p
	for h in houses:
		var hid := int(h.id)
		t.ok(parcel_of.has(hid), "house %d has a parcel" % hid)
		if not parcel_of.has(hid):
			continue
		var p: Dictionary = parcel_of[hid]
		var corners: Array = p.get("corners", [])
		t.eq(corners.size(), 4, "parcel %d has four corners" % hid)
		var inside := true
		for c in corners:
			inside = inside and Vector2(float(c[0]), float(c[1])).length() <= radius + 1e-6
		t.ok(inside, "every corner of parcel %d lies inside the %0.0f m disc" % [hid, radius])
		var pos := Vector2(float(h.pos[0]), float(h.pos[1]))
		var x0 := INF
		var x1 := -INF
		var z0 := INF
		var z1 := -INF
		for c in corners:
			x0 = minf(x0, float(c[0]))
			x1 = maxf(x1, float(c[0]))
			z0 = minf(z0, float(c[1]))
			z1 = maxf(z1, float(c[1]))
		t.ok(pos.x >= x0 and pos.x <= x1 and pos.y >= z0 and pos.y <= z1, "house %d stands on its parcel" % hid)

	# The farthest corner is inside the disc, and the recorded number is the same calculation.
	var far := max_corner_radius(parcels)
	t.ok(far <= radius + 1e-6, "the farthest parcel corner is %0.2f m from the centre (<= %0.0f m)" % [far, radius])
	var layout: Dictionary = v.get("layout", {})
	t.ok(layout.has("max_corner_radius_m") and absf(float(layout.max_corner_radius_m) - far) < 0.02, "the recorded corner radius matches the data (%s vs %0.2f)" % [layout.get("max_corner_radius_m"), far])
	t.ok(layout.has("extent_m") and layout.extent_m.size() == 2, "the village extent is recorded")
	t.ok(layout.has("parcel_m") and layout.parcel_m.size() == 2, "the parcel size is recorded")

	# The common, the pond, the field strips and the paths fit as well.
	var common: Dictionary = v.get("common", {})
	var centre := Vector2(float(common.pos[0]), float(common.pos[1]))
	var half := Vector2(float(common.length_m), float(common.width_m)) * 0.5
	var common_far := 0.0
	for dx in [-half.x, half.x]:
		for dz in [-half.y, half.y]:
			common_far = maxf(common_far, (centre + Vector2(dx, dz)).length())
	t.ok(common_far <= radius + 1e-6, "every corner of the common lies inside the disc (%.2f m)" % common_far)
	var pond: Dictionary = v.get("pond", {})
	t.ok(Vector2(float(pond.pos[0]), float(pond.pos[1])).length() + float(pond.radius_m) <= radius + 1e-6, "the pond lies inside the disc")
	for f in v.fields:
		var inside_field := true
		for c in f:
			inside_field = inside_field and Vector2(float(c[0]), float(c[1])).length() <= radius + 1e-6
		t.ok(inside_field, "every field corner lies inside the disc")
	for path in v.paths:
		var far_path := 0.0
		for c in path.points:
			far_path = maxf(far_path, Vector2(float(c[0]), float(c[1])).length())
		t.ok(far_path <= radius + 1e-6, "path %s stays inside the disc (%.2f m)" % [path.kind, far_path])
		t.ok(str(path.get("class", "")) in ["E", "R", "F"], "path %s carries a class" % path.kind)
	var furrows: Dictionary = Schema.load_json("res://museum/data/villages/breznice-furrows.json")
	var furrow_errors := Schema.validate_furrows(furrows, v.fields.size())
	t.eq(furrow_errors.size(), 0, "the three shared furrow records fit the three fields %s" % [furrow_errors])

	# Every note carries the evidence class it rests on.
	t.ok(str(v.note).contains("(F)"), "the village note carries class (F)")
	for p in parcels:
		t.ok(str(p.get("note", "")).contains("(R)") or str(p.get("note", "")).contains("(E)"), "parcel %s: the note carries a class" % p.get("id", "?"))
	for key in ["layout", "common", "pond"]:
		t.ok(str(v.get(key, {}).get("note", "")).contains("(R)") or str(v.get(key, {}).get("note", "")).contains("(E)"), "the %s note carries a class" % key)

	# The shared surface supports local earthworks. Test the actual loaded heights.
	var period = Schema.load_json("res://museum/data/periods/high_medieval.json")
	t.eq(str(period.village.terrain), "landscape/twin_crowns.json", "MED uses the shared terrain")
	var world := preload("res://museum/app/village_loader.gd").load_all("high_medieval")
	var base = preload("res://museum/core/terrain.gd").from_dict(td)
	t.ok(v.cuts.size() >= 4, "pond and hollow way have local cuts")
	for cut in v.cuts:
		t.ok(world.terrain.height_at(cut.x,cut.z) < base.height_at(cut.x,cut.z), "earthwork lowers the surface at its centre")
	var race: Array = v.millrace.points
	for i in range(1,race.size()):
		t.ok(race[i][1] < race[i-1][1], "the race drains downstream")
		t.ok(world.terrain.height_at(race[i][0],race[i][2]) < race[i][1], "the water runs above its excavated bed")
	var mill: Dictionary
	for structure in v.structures:
		if structure.model == "MED-MILL-001/mill_house":
			mill = structure
	var basis := Basis(Vector3.UP,deg_to_rad(float(mill.yaw_deg)))
	var origin := Vector3(mill.pos[0],world.terrain.height_at(mill.pos[0],mill.pos[1]),mill.pos[1])
	var mill_model := Catalogue.instantiate(mill.model)
	for join in [["leat_join",5],["tailrace_join",6]]:
		var end: Array = race[join[1]]
		var anchor: Vector3 = (mill_model.find_child(join[0],true,false) as Node3D).position
		t.ok((origin+basis*anchor).distance_to(Vector3(end[0],end[1],end[2])) < 0.06, "%s touches the designed water surface (%s vs %s)" % [join[0],origin+basis*anchor,end])
	mill_model.free()

	# Vegetation and memory objects are recorded and stay inside the disc; their refs are known.
	# SB-360: the mill, the vegetation and the memory objects are entries of `structures` (the view draws them; test_med_objects)
	t.ok(not v.has("mill") and not v.has("vegetation") and not v.has("memory_objects"), "the old mill, vegetation and memory_objects keys are folded into structures")
	var veg := 0
	var memory := 0
	for item in v.get("structures", []):
		var model := str(item.model)
		if model.begins_with("MED-WOODLAND-001/") or model.begins_with("LT-HAY-001/"):
			veg += 1
		elif model.begins_with("LAND-003/"):
			memory += 1
		else:
			continue
		var vp := Vector2(float(item.pos[0]), float(item.pos[1]))
		t.ok(vp.length() <= radius + 1e-6, "%s stays inside the disc" % model)
		t.ok(Catalogue.has_model(model), "%s is known" % model)
		t.ok(str(item.get("class", "")) in ["E", "R", "F"], "%s carries a class" % model)
	t.eq(veg, 14, "14 vegetation items")
	t.eq(memory, 4, "4 memory-layer items")
	for b in v.get("barrows", []):
		t.ok(str(b.note).contains("(R)") and str(b.note).contains("(F)"), "barrow note carries R and F classes")

	# Triangle budget for the new vegetation models (read from the shipped asset.json).
	var wood_asset = Schema.load_json("res://assets/MED-WOODLAND-001/r001/asset.json")
	t.ok(wood_asset is Dictionary, "MED-WOODLAND asset.json loads for tri budget")
	if wood_asset is Dictionary:
		var wood_limits = {"coppice_stool": 2600, "hornbeam_pollard": 2000, "oak_pollard": 5000, "stumps_set": 1200}
		var wood_total = 0
		for m in wood_asset.get("models", []):
			var stem = str(m.get("file", "")).get_file().get_basename()
			if not wood_limits.has(stem):
				continue
			var tri = int(m.get("triangles", 0))
			t.ok(tri > 0 and tri <= wood_limits[stem], "%s is within %d tri (%d)" % [stem, wood_limits[stem], tri])
			wood_total += tri
		t.ok(wood_total > 0 and wood_total <= 11500, "selected MED-WOODLAND models are within 11.5k tri (%d)" % wood_total)
	var hay_asset = Schema.load_json("res://assets/LT-HAY-001/r001/asset.json")
	t.ok(hay_asset is Dictionary, "LT-HAY asset.json loads for tri budget")
	if hay_asset is Dictionary:
		var hay_total = 0
		for m in hay_asset.get("models", []):
			var stem = str(m.get("file", "")).get_file().get_basename()
			if stem not in ["meadow_tile", "haycock"]:
				continue
			hay_total += int(m.get("triangles", 0))
		t.ok(hay_total > 0 and hay_total <= 13000, "selected LT-HAY models are within 13k tri (%d)" % hay_total)

	# Control: a parcel corner beyond the radius is caught by the same calculation.
	var broken := [{"corners": [[0.0, 0.0], [0.0, 0.0], [0.0, 0.0], [radius + 1.0, 0.0]]}]
	t.ok(max_corner_radius(broken) > radius, "control: a parcel corner beyond the radius is rejected")
	quit(t.finish("high_medieval"))
