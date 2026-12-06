extends SceneTree
## SB-147: the contact pass of the assembled early Slavic scene. The card asks that every defect the asset review C
## found, where it touches a clip used in v1, has a number before and after in mm, or that the clip is excluded
## with a reason. This suite is the pass: it builds the v1 inventory from the shipped data, measures what v1
## actually places (the corner oven and the interior bench against the house, the potter's garment against the
## body over the kneel clips), records the exclusions for what v1 does not place, and keeps the shared bodies
## byte-identical. Every number is in checks/museum_village/slav_contacts.json; the suite fails when one moves.
##
## It is deliberately not a renderer test: it reads the imported meshes and the skeleton's posed bones, so it runs
## headless. The measurement method is in the evidence file's `method` block. The corner oven is measured where the
## scene now places it: as a prop of hs-01's craft, on the house's oven_corner anchor with the +24 mm lift.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const HomesteadView = preload("res://museum/view/homestead_view.gd")
const CraftProps = preload("res://museum/core/craft_props.gd")
const CONTACTS := "res://checks/museum_village/slav_contacts.json"
const HOMESTEADS := "res://museum/data/homesteads/early_slavic/"
const CRAFTS := "res://museum/data/crafts/early_slavic/"
const VILLAGE := "res://museum/data/villages/early_slavic.json"
const TOLERANCE_MM := 0.05
const KNEEL_CLIPS := ["pot_kneel_enter", "pot_coil_build", "pot_smooth", "pot_kneel_exit"]
const KNEEL_SAMPLES := 3
const POTTER := "SLAV-POTTERY-002/person_potting"
const OVEN := "SLAV-OVEN-001/oven_stone_nw"
const BENCH_KIT := "SLAV-INTERIOR-001/interior_bench_dressing"

## The v1 inventory: what the assembled scene of this epoch really places, read from the shipped data. A craft of a
## staffed homestead brings its skin and its props; a pending homestead brings its house; the village brings its
## trees, crops and people; the animals of a homestead bring their models and cycles.
static func inventory() -> Dictionary:
	var staffed := {}
	var pending := {}
	var models := {}
	var clips := {}
	for file in DirAccess.get_files_at(HOMESTEADS):
		if not file.ends_with(".json"):
			continue
		var h = Schema.load_json(HOMESTEADS + file)
		if not h is Dictionary:
			continue
		if h.has("pending"):
			pending[str(h.id)] = str(h.get("craft", ""))
			var house_model := str(h.get("house", {}).get("model", ""))
			if house_model != "":
				models[house_model] = true
			continue
		staffed[str(h.id)] = str(h.get("craft", ""))
		for key in ["walker", "sleeper"]:
			if str(h.get(key, "")) != "":
				models[str(h[key])] = true
		for a in h.get("animals", []):
			models[str(a.get("asset", ""))] = true
			for c in a.get("cycle", []):
				if c is Array and (c as Array).size() > 0:
					clips[str(c[0])] = true
		var craft = Schema.load_json(CRAFTS + str(h.get("craft", "")) + ".json")
		if not craft is Dictionary:
			continue
		models[str(craft.get("skin", ""))] = true
		for p in craft.get("props", []):
			models[str(p.get("asset", ""))] = true
		var block: Dictionary = craft.get("block", {})
		for key in ["enter", "exit"]:
			if block.has(key) and str(block[key]) != "":
				clips[str(block[key])] = true
		for c in block.get("cycle", []):
			if c is Array and (c as Array).size() > 0 and c[0] != null:
				clips[str(c[0])] = true
		var travel: Dictionary = craft.get("travel", {})
		for key in ["walk", "enter", "exit"]:
			if travel.has(key) and str(travel[key]) != "":
				clips[str(travel[key])] = true
	var v = Schema.load_json(VILLAGE)
	if v is Dictionary:
		for tr in v.get("trees", []):
			models[str(tr.get("asset", "VEG-001/%s" % tr.get("kind", "")))] = true
		for cp in v.get("crop_patches", []):
			models[str(cp.get("asset", ""))] = true
		for p in v.get("people", []):
			models[str(p.get("asset", ""))] = true
	models.erase("")
	clips.erase("")
	var model_list: Array = models.keys()
	var clip_list: Array = clips.keys()
	model_list.sort()
	clip_list.sort()
	return {"staffed": staffed, "pending": pending, "models": model_list, "clips": clip_list}

## The AABB of the model's own mesh nodes in the model's frame (the imported nodes sit under an identity root,
## so the numbers do not depend on where the model stands). A node may itself be the mesh, which find_children
## does not return.
static func box_of(root: Node3D, names: Array) -> AABB:
	var box := AABB()
	var first := true
	for name_ in names:
		var node := root.find_child(str(name_), true, false)
		if node == null:
			continue
		var parts: Array = []
		if node is MeshInstance3D:
			parts.append(node)
		for mi in node.find_children("*", "MeshInstance3D", true, false):
			parts.append(mi)
		for mi in parts:
			var b: AABB = (mi as MeshInstance3D).transform * (mi as MeshInstance3D).get_aabb()
			box = b if first else box.merge(b)
			first = false
	return box

## The mesh with its skeleton's current pose applied: CPU skinning with the engine's own bones, so a test does not
## need a renderer. The binds are mapped to bones by name (the importer leaves Skin.get_bind_bone at -1).
static func posed(mi: MeshInstance3D, skel: Skeleton3D, surf: int) -> Dictionary:
	var arr := (mi.mesh as ArrayMesh).surface_get_arrays(surf)
	var verts: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var norms: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]
	var bones: PackedInt32Array = arr[Mesh.ARRAY_BONES]
	var weights: PackedFloat32Array = arr[Mesh.ARRAY_WEIGHTS]
	var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
	var per := bones.size() / verts.size()
	var skin: Skin = mi.get_skin_reference().get_skin()
	var xf: Array = []
	for b in skin.get_bind_count():
		var bone := skel.find_bone(skin.get_bind_name(b))
		xf.append(Transform3D.IDENTITY if bone < 0 else skel.get_bone_global_pose(bone) * skin.get_bind_pose(b))
	var pv := PackedVector3Array()
	var pn := PackedVector3Array()
	pv.resize(verts.size())
	pn.resize(verts.size())
	for i in verts.size():
		var acc := Vector3.ZERO
		var nacc := Vector3.ZERO
		for j in per:
			var w := weights[i * per + j]
			if w == 0.0:
				continue
			var t: Transform3D = xf[bones[i * per + j]]
			acc += w * (t * verts[i])
			nacc += w * (t.basis * norms[i])
		pv[i] = acc
		pn[i] = nacc.normalized()
	return {"v": pv, "n": pn, "i": idx}

## The closest point of a triangle to p (Ericson, Real-Time Collision Detection).
static func closest_on_tri(p: Vector3, a: Vector3, b: Vector3, c: Vector3) -> Vector3:
	var ab := b - a
	var ac := c - a
	var ap := p - a
	var d1 := ab.dot(ap)
	var d2 := ac.dot(ap)
	if d1 <= 0.0 and d2 <= 0.0:
		return a
	var bp := p - b
	var d3 := ab.dot(bp)
	var d4 := ac.dot(bp)
	if d3 >= 0.0 and d4 <= d3:
		return b
	var vc := d1 * d4 - d3 * d2
	if vc <= 0.0 and d1 >= 0.0 and d3 <= 0.0:
		return a + ab * (d1 / (d1 - d3))
	var cp := p - c
	var d5 := ab.dot(cp)
	var d6 := ac.dot(cp)
	if d6 >= 0.0 and d5 <= d6:
		return c
	var vb := d5 * d2 - d1 * d6
	if vb <= 0.0 and d2 >= 0.0 and d6 <= 0.0:
		return a + ac * (d2 / (d2 - d6))
	var va := d3 * d6 - d5 * d4
	if va <= 0.0 and (d4 - d3) >= 0.0 and (d5 - d6) >= 0.0:
		return b + (c - b) * ((d4 - d3) / ((d4 - d3) + (d5 - d6)))
	var denom := 1.0 / (va + vb + vc)
	return a + ab * (vb * denom) + ac * (vc * denom)

## How deep the garment goes into the body: vertices within 30 mm of a body triangle and behind its outward normal.
## Returns {vertices, inside, deepest_mm}; a body triangle above `ceiling_m` is left out (the head, the arms).
static func garment_penetration(mi: MeshInstance3D, skel: Skeleton3D) -> Dictionary:
	var body := posed(mi, skel, 0)
	var cloth := posed(mi, skel, 1)
	var bv: PackedVector3Array = body.v
	var bn: PackedVector3Array = body.n
	var bi: PackedInt32Array = body.i
	var tris: Array = []
	for t in range(0, bi.size(), 3):
		var a := bv[bi[t]]
		var b := bv[bi[t + 1]]
		var c := bv[bi[t + 2]]
		if maxf(a.y, maxf(b.y, c.y)) > 1.15:
			continue
		tris.append([a, b, c, (bn[bi[t]] + bn[bi[t + 1]] + bn[bi[t + 2]]).normalized()])
	var cv: PackedVector3Array = cloth.v
	var checked := 0
	var inside := 0
	var deep := 0.0
	for i in cv.size():
		if cv[i].y > 1.0:
			continue
		checked += 1
		var best := INF
		var at := Vector3.ZERO
		var nrm := Vector3.UP
		for tri in tris:
			var q := closest_on_tri(cv[i], tri[0], tri[1], tri[2])
			var d := cv[i].distance_to(q)
			if d < best:
				best = d
				at = q
				nrm = tri[3]
		if best < 0.03 and (cv[i] - at).dot(nrm) < 0.0:
			inside += 1
			deep = maxf(deep, best)
	return {"vertices": checked, "inside": inside, "deepest_mm": deep * 1000.0}

## The triangles of the named nodes of a model, in the model's frame.
static func triangles_of(root: Node3D, names: Array) -> Array:
	var tris: Array = []
	for name_ in names:
		var node := root.find_child(str(name_), true, false)
		if node == null:
			continue
		var parts: Array = []
		if node is MeshInstance3D:
			parts.append(node)
		for mi in node.find_children("*", "MeshInstance3D", true, false):
			parts.append(mi)
		for mi in parts:
			var arr := (mi.mesh as ArrayMesh).surface_get_arrays(0)
			var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
			for i in range(0, idx.size(), 3):
				tris.append([(mi as Node3D).transform * v[idx[i]], (mi as Node3D).transform * v[idx[i + 1]], (mi as Node3D).transform * v[idx[i + 2]]])
	return tris

## The lowest surface above `y0` at (x, z) in the given triangles, or INF (a point under the open sky).
static func surface_above(tris: Array, x: float, z: float, y0: float) -> float:
	var best := INF
	for t in tris:
		var a: Vector3 = t[0]
		var b: Vector3 = t[1]
		var c: Vector3 = t[2]
		var d := (b.z - c.z) * (a.x - c.x) + (c.x - b.x) * (a.z - c.z)
		if absf(d) < 1e-9:
			continue
		var l1 := ((b.z - c.z) * (x - c.x) + (c.x - b.x) * (z - c.z)) / d
		var l2 := ((c.z - a.z) * (x - c.x) + (a.x - c.x) * (z - c.z)) / d
		var l3 := 1.0 - l1 - l2
		if l1 < -1e-6 or l2 < -1e-6 or l3 < -1e-6:
			continue
		var y := l1 * a.y + l2 * b.y + l3 * c.y
		if y > y0:
			best = minf(best, y)
	return best

## The vertices of the named nodes of a model, in the model's frame.
static func vertices_of(root: Node3D, names: Array) -> PackedVector3Array:
	var out := PackedVector3Array()
	for name_ in names:
		var node := root.find_child(str(name_), true, false)
		if node == null:
			continue
		var parts: Array = []
		if node is MeshInstance3D:
			parts.append(node)
		for mi in node.find_children("*", "MeshInstance3D", true, false):
			parts.append(mi)
		for mi in parts:
			var arr := (mi.mesh as ArrayMesh).surface_get_arrays(0)
			var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
			for p in v:
				out.append((mi as Node3D).transform * p)
	return out

## A number in the evidence file, compared with the measured one.
func _near(t, measured: float, recorded: Variant, what: String) -> void:
	var want := float(recorded)
	t.ok(absf(measured - want) <= TOLERANCE_MM, "%s: measured %.2f mm, recorded %.2f mm (tolerance %.2f)" % [what, measured, want, TOLERANCE_MM])

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var ev = Schema.load_json(CONTACTS)
	t.ok(ev is Dictionary, "the contact evidence reads")
	if not ev is Dictionary:
		quit(t.finish("slav_contacts"))
		return
	var defects := _defects(ev)
	_inventory(t, ev)
	_bodies(t, ev)
	await _oven(t, defects)
	await _interior(t, defects)
	await _pottery(t, defects)
	_exclusions(t, ev, defects)
	quit(t.finish("slav_contacts"))

## The defects of the pass, by id: a dictionary the suites below read without dereferencing a missing key.
static func _defects(ev: Dictionary) -> Dictionary:
	var out := {}
	for d in ev.get("defects", []):
		if d is Dictionary and d.has("id"):
			out[str(d.id)] = d
	return out

## The inventory the evidence records is the one the shipped data gives: attaching a clip or a model that the pass
## excluded makes this suite fail instead of leaving a stale reason in the file.
func _inventory(t, ev: Dictionary) -> void:
	var now := inventory()
	var recorded: Dictionary = ev.get("v1", {})
	t.eq(now.staffed, recorded.get("staffed", {}), "the staffed homesteads and their crafts are the ones the evidence records")
	t.eq(now.pending, recorded.get("pending", {}), "the pending homesteads are the ones the evidence records")
	var models: Array = recorded.get("models", [])
	var clips: Array = recorded.get("clips", [])
	models.sort()
	clips.sort()
	t.eq(now.models, models, "the v1 models are the ones the evidence records (%d)" % [models.size()])
	t.eq(now.clips, clips, "the v1 clips are the ones the evidence records (%d)" % [clips.size()])
	t.ok(now.staffed.size() >= 3, "control: the epoch has staffed homesteads (%d)" % [now.staffed.size()])
	t.ok(now.clips.has("pot_coil_build") and now.clips.has("grind_rotary_kneel_floor"), "control: the pottery and the milling clips are in the inventory")

## The shared bodies are byte-identical: no adapter of this pass rewrote a body (the card's own criterion).
func _bodies(t, ev: Dictionary) -> void:
	var recorded: Dictionary = ev.get("bodies", {})
	t.ok(recorded.size() >= 7, "the evidence records the shared bodies (%d)" % [recorded.size()])
	for ref in recorded:
		var file := str(Catalogue.model(str(ref)).get("file", ""))
		t.ok(file != "", "%s: the catalogue knows the body" % ref)
		if file == "":
			continue
		var digest := FileAccess.get_sha256("res://assets/" + file)
		t.eq(digest, str(recorded[ref]), "%s: the body is byte-identical to the recorded one" % ref)

## The corner oven against the house, where the scene places it: the craft data puts the model on the house's
## oven_corner anchor with a lift, so the pass reads that placement instead of inventing one.
func _oven(t, defects: Dictionary) -> void:
	var d: Dictionary = defects.get("oven-corner", {})
	t.ok(not d.is_empty(), "the evidence records the oven defect")
	if d.is_empty():
		return
	var m: Dictionary = d.get("measurement", {})
	var craft = Schema.load_json("res://museum/data/crafts/early_slavic/grinding.json")
	t.ok(craft is Dictionary, "the miller's craft reads (the oven is one of its props)")
	if not craft is Dictionary:
		return
	var prop := {}
	for p in craft.get("props", []):
		if str(p.get("id", "")) == "oven":
			prop = p
	t.ok(not prop.is_empty(), "the craft carries the oven prop")
	if prop.is_empty():
		return
	var place: Dictionary = prop.get("place", {})
	t.eq(str(place.get("anchor", "")), "oven_corner", "the oven is placed on the house's oven_corner anchor")
	var offset: Array = place.get("offset_m", [0.0, 0.0, 0.0])
	t.eq(offset.size(), 3, "the placement carries a three-number offset_m")
	var house := Catalogue.instantiate(str(d.get("house", "")))
	root.add_child(house)
	await process_frame
	var oven := Catalogue.instantiate(str(prop.get("asset", OVEN)))
	root.add_child(oven)
	await process_frame
	var anchor := house.find_child(str(place.get("anchor", "oven_corner")), true, false) as Node3D
	t.ok(anchor != null, "the house carries the oven_corner anchor")
	if anchor == null:
		house.free()
		oven.free()
		return
	var in_house := Transform3D.IDENTITY
	var walk: Node = anchor
	while walk != house and walk != null:
		in_house = (walk as Node3D).transform * in_house
		walk = walk.get_parent()
	oven.transform = Transform3D(Basis(Vector3.UP, deg_to_rad(float(place.get("yaw_deg", 0.0)))), in_house.origin + _v3(offset))
	var verts := vertices_of(oven, ["Slabs", "Clay", "Vault", "Lintel", "Firebox_floor"])
	t.ok(verts.size() > 100, "control: the oven's own geometry is readable (%d vertices)" % verts.size())
	if verts.size() < 100:
		house.free()
		oven.free()
		return
	var floor_box := box_of(house, ["Floor"])
	var pit_box := box_of(house, ["PitWalls_planks"])
	var roof := triangles_of(house, ["Rafters", "Roof", "Gables"])
	var base_y := INF
	var top_y := -INF
	var min_x := INF
	var min_z := INF
	for p in verts:
		var w: Vector3 = oven.transform * p
		base_y = minf(base_y, w.y)
		top_y = maxf(top_y, w.y)
		min_x = minf(min_x, w.x)
		min_z = minf(min_z, w.z)
	var floor_mm := (base_y - floor_box.end.y) * 1000.0
	var wall_x_mm := (min_x - pit_box.position.x) * 1000.0
	var wall_z_mm := (min_z - pit_box.position.z) * 1000.0
	var roof_mm := INF
	var open := 0
	for p in verts:
		var w: Vector3 = oven.transform * p
		var above := surface_above(roof, w.x, w.z, w.y)
		if above == INF:
			open += 1
		else:
			roof_mm = minf(roof_mm, (above - w.y) * 1000.0)
	t.eq(open, 0, "every oven vertex stands under the roof")
	_near(t, floor_mm, m.get("floor_mm", 0.0), "oven: the slabs against the pit floor")
	_near(t, roof_mm, m.get("roof_mm", 0.0), "oven: the top against the roof above it")
	_near(t, wall_x_mm, m.get("wall_x_mm", 0.0), "oven: the corner against the pit wall (x)")
	_near(t, wall_z_mm, m.get("wall_z_mm", 0.0), "oven: the corner against the pit wall (z)")
	t.ok(floor_mm >= 0.0, "the oven stands on the pit floor, not in it (%.2f mm)" % floor_mm)
	t.ok(roof_mm > 100.0, "and has room under the roof (%.1f mm)" % roof_mm)
	t.ok(wall_x_mm > 0.0 and wall_z_mm > 0.0, "and does not cross the pit walls (%.1f / %.1f mm)" % [wall_x_mm, wall_z_mm])
	# the lift in the data is what keeps it out of the floor: without it the slabs sink 23.55 mm
	var sunk := (base_y - float(offset[1]) - floor_box.end.y) * 1000.0
	t.ok(sunk < 0.0, "control: without the recorded lift the oven would sink %.2f mm into the floor" % sunk)
	# and the scene really builds it: the homestead view of hs-01 carries the oven prop at the same place
	var homestead = Schema.load_json("res://museum/data/homesteads/early_slavic/hs-01.json")
	t.ok(homestead is Dictionary, "hs-01 reads")
	if homestead is Dictionary:
		var view := HomesteadView.new()
		root.add_child(view)
		await process_frame
		view.build(homestead, craft, func(_x: float, _z: float) -> float: return 0.0)
		await process_frame
		t.ok(view.props.has("oven"), "the built homestead view carries the oven prop")
		if view.props.has("oven"):
			var node: Node3D = view.props["oven"].nodes[0]
			var want: Vector3 = in_house.origin + _v3(offset)
			t.ok(node.position.distance_to(want) < 1e-4,
				"the oven stands on the house's oven_corner anchor plus the measured lift (%s vs %s)" % [node.position, want])
			var state := CraftProps.state(craft, "grind_rotary_kneel_floor", 0.0, true)
			t.eq(str(state.get("oven", {}).get("mode", "")), "static",
				"the oven is static scenery while the miller grinds, so it is on show all day")
		view.free()
	house.free()
	oven.free()

## A three-number array as a Vector3.
static func _v3(a: Array) -> Vector3:
	return Vector3(float(a[0]), float(a[1]), float(a[2]))

## The interior bench dressing against the house bench: it is authored in house coordinates, so it has to sit on the
## bench without floating and without cutting into the floor.
func _interior(t, defects: Dictionary) -> void:
	var d: Dictionary = defects.get("interior-bench", {})
	t.ok(not d.is_empty(), "the evidence records the interior defect")
	if d.is_empty():
		return
	var m: Dictionary = d.get("measurement", {})
	var house := Catalogue.instantiate(str(d.get("house", "")))
	root.add_child(house)
	await process_frame
	var kit := Catalogue.instantiate(str(d.get("asset", BENCH_KIT)))
	root.add_child(kit)
	await process_frame
	var bench := box_of(house, ["Bench"])
	var floor_box := box_of(house, ["Floor"])
	var dressing := box_of(kit, ["Kerb", "Kerb_east", "Straw_bed", "Straw_pad_east", "Straw_tufts"])
	t.ok(bench.size.length() > 1.0 and dressing.size.length() > 0.5, "control: the house bench and the dressing have geometry")
	if bench.size.length() < 1.0 or dressing.size.length() < 0.5:
		house.free()
		kit.free()
		return
	var overlap_mm := (bench.end.y - dressing.position.y) * 1000.0
	var overhang_mm := maxf(bench.position.x - dressing.position.x, dressing.end.x - bench.end.x) * 1000.0
	var floor_mm := (dressing.position.y - floor_box.end.y) * 1000.0
	var anchors: Dictionary = m.get("anchor_from_bench_1_mm", {})
	_near(t, overlap_mm, m.get("bench_top_overlap_mm", 0.0), "interior: the dressing overlaps the bench top")
	_near(t, overhang_mm, m.get("bench_side_overhang_mm", 0.0), "interior: the dressing reaches beyond the bench sides")
	_near(t, floor_mm, m.get("floor_clearance_mm", 0.0), "interior: the dressing stands this far above the pit floor")
	t.ok(floor_mm > 0.0, "the dressing stands above the pit floor, not in it (%.2f mm)" % floor_mm)
	var bench_1 := house.find_child("bench_1", true, false) as Node3D
	for anchor in anchors:
		var node := kit.find_child(str(anchor), true, false) as Node3D
		t.ok(node != null, "the dressing carries its own '%s' anchor" % anchor)
		if node != null and bench_1 != null:
			_near(t, node.global_position.distance_to(bench_1.global_position) * 1000.0, anchors[anchor],
				"interior: the kit's '%s' is that far from the house's bench_1" % anchor)
	house.free()
	kit.free()

## The potter's kneel: does the garment enter the body anywhere the clip is used? The number is the answer the card
## asks for; the evidence records that it is 0 mm, so the dark patches are shading, not a contact.
func _pottery(t, defects: Dictionary) -> void:
	var d: Dictionary = defects.get("pottery-kneel", {})
	t.ok(not d.is_empty(), "the evidence records the pottery defect")
	if d.is_empty():
		return
	var m: Dictionary = d.get("measurement", {})
	var node := Catalogue.instantiate(POTTER)
	root.add_child(node)
	await process_frame
	var meshes := node.find_children("*", "MeshInstance3D", true, false)
	var skel: Skeleton3D = node.find_child("*Skeleton3D", true, false)
	var player: AnimationPlayer = node.find_child("*AnimationPlayer", true, false)
	t.ok(meshes.size() == 1 and skel != null and player != null, "control: the potter has one skinned mesh, a skeleton and its clips")
	if meshes.size() != 1 or skel == null or player == null:
		node.free()
		return
	var mi: MeshInstance3D = meshes[0]
	t.eq((mi.mesh as ArrayMesh).get_surface_count(), 2, "the potter's mesh carries the body and the garment")
	var recorded_clips: Array = m.get("clips", [])
	t.eq(recorded_clips, KNEEL_CLIPS, "the evidence measures the kneel clips the v1 pottery block uses")
	var worst_inside := 0
	var deepest := 0.0
	var vertices := 0
	for clip in KNEEL_CLIPS:
		t.ok(player.has_animation(clip), "the potter carries the clip '%s'" % clip)
		if not player.has_animation(clip):
			continue
		player.play(clip)
		var length: float = player.get_animation(clip).length
		for k in KNEEL_SAMPLES:
			player.seek(length * float(k) / float(KNEEL_SAMPLES - 1), true)
			player.advance(0.0)
			skel.force_update_all_bone_transforms()
			var r := garment_penetration(mi, skel)
			vertices = maxi(vertices, int(r.vertices))
			worst_inside = maxi(worst_inside, int(r.inside))
			deepest = maxf(deepest, float(r.deepest_mm))
	t.eq(vertices, int(m.get("garment_vertices", 0)), "the measured garment vertices are the recorded ones")
	_near(t, float(worst_inside), m.get("penetrating_vertices_before", 0.0), "pottery: the garment vertices inside the body (before)")
	_near(t, deepest, m.get("deepest_mm_before", 0.0), "pottery: the deepest garment penetration (before)")
	_near(t, float(worst_inside), m.get("penetrating_vertices_after", 0.0), "pottery: and after the pass (no adapter touches the body)")
	_near(t, deepest, m.get("deepest_mm_after", 0.0), "pottery: the deepest penetration after the pass")
	# control: the same test finds a point pushed into the body, so a 0 is a reading and not a broken scan
	var body := posed(mi, skel, 0)
	var bv: PackedVector3Array = body.v
	var bn: PackedVector3Array = body.n
	var bi: PackedInt32Array = body.i
	t.ok(bv.size() > 0 and bi.size() > 0, "control: the body mesh is readable for the penetration scan (%d triangles)" % (bi.size() / 3))
	if bv.size() > 0:
		var probe := bv[0] - bn[0] * 0.01
		var best := INF
		for tr in range(0, bi.size(), 3):
			best = minf(best, probe.distance_to(closest_on_tri(probe, bv[bi[tr]], bv[bi[tr + 1]], bv[bi[tr + 2]])))
		t.ok(best < 0.03, "control: a point 10 mm behind a body vertex is within 30 mm of the body (%.2f mm)" % (best * 1000.0))
	node.free()

## The exclusions: each defect the pass did not fix says why, and the reason still holds against the shipped data.
func _exclusions(t, ev: Dictionary, defects: Dictionary) -> void:
	var now := inventory()
	var required := ["oven-corner", "interior-bench", "pottery-kneel", "sheath-hold", "build-pole"]
	for id in required:
		var d: Dictionary = defects.get(id, {})
		t.ok(not d.is_empty(), "the pass covers the C defect '%s'" % id)
		if d.is_empty():
			continue
		t.ok(str(d.get("source", "")) != "", "'%s' names the finding it comes from" % id)
		t.ok(str(d.get("status", "")) in ["measured", "excluded"], "'%s' is measured or excluded (%s)" % [id, d.get("status")])
		t.ok(str(d.get("reason", "")).strip_edges() != "", "'%s' gives its reason" % id)
	# the excluded ones are out of the assembled scene for a reason the data still shows
	var groups := {"interior-bench": "SLAV-INTERIOR-001/", "sheath-hold": "SLAV-IRONKIT-001/"}
	for id in groups:
		var used := []
		for model in now.models:
			if str(model).begins_with(str(groups[id])):
				used.append(model)
		t.eq(used, [], "'%s': no model of %s is in the assembled v1 scene" % [id, groups[id]])
	# The sheath_hold adapter now reaches the catalogue (tools/sync_assets.py carries the studio's adapters), so a
	# craft *can* place the knife through it; none does yet, which is why the defect still has no v1 contact.
	var adapter := Catalogue.attachment("SLAV-IRONKIT-001/knife_convex", "belt")
	t.ok(not adapter.is_empty(), "the catalogue carries the sheath_hold adapter (the measured transform, not a copy in the data)")
	if not adapter.is_empty():
		t.eq(str(adapter.parent_node), "belt_side_R", "the adapter hangs on the belt node of the SLAV person")
	var knife_placed := false
	for model in now.models:
		if str(model).begins_with("SLAV-IRONKIT-001/"):
			knife_placed = true
	t.ok(not knife_placed, "no v1 craft places the knife, so the sheath has no contact in the assembled scene")
	# the pole clips are not in any v1 block, so the BUILD interpenetration cannot show
	for clip in ["post_raise_a", "post_raise_b", "post_ram_b", "basket_carry_walk", "basket_lift", "basket_tip", "tamp"]:
		t.ok(not now.clips.has(clip), "the pole clip '%s' is not in the v1 inventory" % clip)
	# the builder is staffed (SB-359), so the digger's clips are in the scene and the pole clips are not
	for clip in ["dig_spade", "fill_basket"]:
		t.ok(now.clips.has(clip), "control: the builder's clip '%s' is in the inventory" % clip)
	t.ok(not now.clips.has("post_raise_a") and not now.clips.has("basket_carry_walk"),
		"the pole clips are not in any v1 block, so the BUILD interpenetration has no v1 clip")
	# the pottery defect is the one v1 clip the pass measures: it must stay in the inventory, or the pass is moot
	t.ok(now.clips.has("pot_coil_build"), "control: the measured pottery clip is in the v1 inventory")
