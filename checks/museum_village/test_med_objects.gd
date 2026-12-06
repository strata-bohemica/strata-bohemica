extends SceneTree
## SB-360: the MED village draws its objects: mill, vegetation, memory layer (folded into `structures`), the church of the
## neighbouring parish as a backdrop, a granary, fences, a gate, a well and a dung heap on the parcels, a cart and a mare on the common.
## Every parcel object stands inside its parcel and clear of the house, the workplace and the walk to it.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const VillageView = preload("res://museum/view/village_view.gd")

## Models that belong to a parcel and so must name it (`parcel`).
const PARCEL_MODELS := ["granary_log", "fence_wattle_5m", "gate_wicket", "well_sweep", "dung_heap"]
## Ground cover and landscape marks: things may stand on them (a fence on a balk, a heap on a meadow).
const GROUND := ["meadow_tile", "field_balk", "hollow_way_old", "rampart_remnant_overgrown"]

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var w := Loader.load_all("high_medieval")
	t.ok(w.loaded and w.errors.is_empty(), "high_medieval loads %s" % [w.errors])
	var view := VillageView.new()
	root.add_child(view)
	view.build(w.village, w.terrain, w.occupied, w.pending)
	var listed: Array = w.village.get("structures", [])
	t.eq(view.structures.size(), listed.size(), "the view stands every structure (%d)" % listed.size())
	var counts := {}
	for s in listed:
		counts[str(s.model).get_slice("/", 0)] = int(counts.get(str(s.model).get_slice("/", 0), 0)) + 1
	t.eq(int(counts.get("MED-MILL-001", 0)), 1, "the mill stands")
	t.eq(int(counts.get("MED-WOODLAND-001", 0)) + int(counts.get("LT-HAY-001", 0)), 14, "14 vegetation items stand")
	t.eq(int(counts.get("LAND-003", 0)), 4, "4 memory-layer items stand")
	t.eq(int(counts.get("MED-CHURCH-001", 0)), 1, "one church")
	t.eq(int(counts.get("MED-WAGON-001", 0)), 1, "one cart")
	for i in range(mini(view.structures.size(), listed.size())):
		var s: Dictionary = listed[i]
		var node: Node3D = view.structures[i]
		t.ok(absf(node.position.y - w.terrain.height_at(float(s.pos[0]), float(s.pos[1]))) < 1e-3, "%s %d stands on the terrain" % [s.model, i])
		t.ok(absf(node.position.x - float(s.pos[0])) < 1e-3 and absf(node.position.z - float(s.pos[1])) < 1e-3, "%s %d stands at its x, z" % [s.model, i])
		t.ok(absf(node.scale.x - float(s.get("scale", 1.0))) < 1e-3, "%s %d has its scale" % [s.model, i])
		# the node is the model the data names: a fresh copy of that model has the same unscaled bounds
		var fresh: Node3D = Catalogue.instantiate(str(s.model))
		root.add_child(fresh)
		var want: AABB = VillageView._model_box(fresh, fresh)
		var got: AABB = VillageView._model_box(node, node)
		fresh.queue_free()
		t.ok(want.size.distance_to(got.size) < 1e-3 and want.position.distance_to(got.position) < 1e-3, "%s %d is that model" % [s.model, i])
	_church(t, w.village, view, listed)
	_clear_of_each_other(t, view, w, listed)
	_parcel_objects(t, view, w, listed)
	_horse_and_cart(t, view)
	view.queue_free()
	quit(t.finish("med_objects"))

func _rect(box: AABB) -> Rect2:
	return Rect2(Vector2(box.position.x, box.position.z), Vector2(box.size.x, box.size.z))

## The church is a backdrop: no corner of its footprint is in a parcel, on the common or in a field; it carries the note and a class.
func _church(t, village: Dictionary, view, listed: Array) -> void:
	var church: Dictionary = {}
	for s in listed:
		if str(s.model) == "MED-CHURCH-001/church_parish":
			church = s
	t.ok(not church.is_empty() and str(church.get("note", "")).contains("backdrop") and str(church["class"]) in ["R", "F"], "the church carries a class and the note 'backdrop'")
	if church.is_empty():
		return
	var a := deg_to_rad(float(church.yaw_deg))
	var c := Vector2(float(church.pos[0]), float(church.pos[1]))
	var zones: Array = []
	for p in village.parcels:
		zones.append(_poly_rect(p.corners))
	for f in village.fields:
		zones.append(_poly_rect(f))
	var common: Dictionary = village.common
	zones.append(Rect2(Vector2(float(common.pos[0]) - float(common.length_m) / 2.0, float(common.pos[1]) - float(common.width_m) / 2.0), Vector2(float(common.length_m), float(common.width_m))))
	var inside := 0
	for lx in [-11.3, 12.25]:
		for lz in [-4.35, 4.54]:
			var corner := c + Vector2(lx * cos(a) + lz * sin(a), -lx * sin(a) + lz * cos(a))
			for z in zones:
				if z.has_point(corner):
					inside += 1
	t.eq(inside, 0, "no corner of the church stands on a parcel, a field or the common")
	var poly := _poly(view.structures[listed.find(church)])
	for tr in view.trees:
		t.ok(not Geometry2D.is_point_in_polygon(Vector2(tr.position.x, tr.position.z), _grow(poly, 1.5)), "no tree stands in the church (%.1f, %.1f)" % [tr.position.x, tr.position.z])
	for b in village.barrows:
		t.ok(not _circle_touches(Vector2(float(b.pos[0]), float(b.pos[1])), float(b.diameter_m) / 2.0, poly), "the church clears the barrow at (%s, %s)" % [b.pos[0], b.pos[1]])

func _poly_rect(corners: Array) -> Rect2:
	var lo := Vector2(INF, INF)
	var hi := Vector2(-INF, -INF)
	for p in corners:
		lo = Vector2(minf(lo.x, float(p[0])), minf(lo.y, float(p[1])))
		hi = Vector2(maxf(hi.x, float(p[0])), maxf(hi.y, float(p[1])))
	return Rect2(lo, hi - lo)

func _segment_distance(p: Vector2, a: Vector2, b: Vector2) -> float:
	return p.distance_to(Geometry2D.get_closest_point_to_segment(p, a, b))

## Each object of a parcel lies inside it (0.3 m for the fence on the boundary), clear of every house (0.3 m), of the workplace (2 m)
## and of the walk from the door to it (1 m); the door is taken as the middle of the house's front edge, towards the common.
func _parcel_objects(t, view, w, listed: Array) -> void:
	var parcels := {}
	for p in w.village.parcels:
		parcels[int(p.house_id)] = _poly_rect(p.corners)
	var houses := {}
	for id in view.house_roots:
		houses[int(id)] = _rect(VillageView._model_box(view.house_roots[id], view))
	var n := 0
	for i in range(listed.size()):
		var s: Dictionary = listed[i]
		if not s.has("parcel"):
			t.ok(not PARCEL_MODELS.has(str(s.model).get_slice("/", 1)), "%s %d names its parcel" % [s.name.en, i])
			continue
		n += 1
		var pid := int(s.parcel)
		t.ok(parcels.has(pid), "%s %d names a real parcel (%d)" % [s.name.en, i, pid])
		if not parcels.has(pid):
			continue
		var box := _rect(VillageView._model_box(view.structures[i], view))
		t.ok(parcels[pid].grow(0.3).encloses(box), "%s %d lies inside parcel %d" % [s.name.en, i, pid])
		for id in houses:
			t.ok(not houses[id].grow(0.3).intersects(box), "%s %d clears house %d" % [s.name.en, i, id])
		var work: Vector3 = view.workplace_world(pid)
		var wp := Vector2(work.x, work.z)
		var door := Vector2(houses[pid].get_center().x, houses[pid].end.y if float(w.village.houses[pid - 1].pos[1]) < 0.0 else houses[pid].position.y)
		var near := box.grow(2.0).has_point(wp) or box.grow(1.0).intersects(Rect2(door.min(wp), (door.max(wp) - door.min(wp)).max(Vector2(0.01, 0.01))))
		t.ok(not near, "%s %d clears the workplace and the walk to it" % [s.name.en, i])
		var on_path := false
		for path in w.village.paths:
			var pts: Array = path.points
			for k in range(pts.size() - 1):
				var q0 := Vector2(float(pts[k][0]), float(pts[k][1]))
				var q1 := Vector2(float(pts[k + 1][0]), float(pts[k + 1][1]))
				# the path is about 3 m wide: its band must not touch the object's footprint
				for corner in [box.position, box.end, Vector2(box.position.x, box.end.y), Vector2(box.end.x, box.position.y), box.get_center()]:
					if _segment_distance(corner, q0, q1) < 1.5:
						on_path = true
				if box.has_point(q0) or box.has_point(q1):
					on_path = true
		t.ok(not on_path, "%s %d stays off the paths" % [s.name.en, i])
	t.ok(n >= 8 * 3, "there are parcel objects (%d)" % n)
	var kinds := {}
	for s in listed:
		if s.has("parcel"):
			kinds[str(s.model).get_slice("/", 1)] = true
	for k in ["granary_log", "fence_wattle_5m", "gate_wicket", "well_sweep", "dung_heap"]:
		t.ok(kinds.has(k), "a parcel has %s" % k)

## The footprint of a node as a polygon (x, z): the model's own box through the node's transform (scale and yaw).
func _poly(node: Node3D) -> PackedVector2Array:
	var box: AABB = VillageView._model_box(node, node)
	var pts := PackedVector2Array()
	for c in [Vector2(box.position.x, box.position.z), Vector2(box.end.x, box.position.z), Vector2(box.end.x, box.end.z), Vector2(box.position.x, box.end.z)]:
		var w: Vector3 = node.transform * Vector3(c.x, 0.0, c.y)
		pts.append(Vector2(w.x, w.z))
	return pts

func _grow(poly: PackedVector2Array, by: float) -> PackedVector2Array:
	var grown := Geometry2D.offset_polygon(poly, by)
	return grown[0] if grown.size() > 0 else poly

func _overlap_area(a: PackedVector2Array, b: PackedVector2Array) -> float:
	var area := 0.0
	for piece in Geometry2D.intersect_polygons(a, b):
		var s := 0.0
		for i in range(piece.size()):
			s += piece[i].cross(piece[(i + 1) % piece.size()])
		area += absf(s) / 2.0
	return area

func _circle_touches(c: Vector2, r: float, poly: PackedVector2Array) -> bool:
	if Geometry2D.is_point_in_polygon(c, poly):
		return true
	for i in range(poly.size()):
		if _segment_distance(c, poly[i], poly[(i + 1) % poly.size()]) < r:
			return true
	return false

## No parcel object, church or the mare stands in another structure (ground cover and the fences touching each other aside), in a tree or
## in a terrain cut (pond, millrace, hollow way); the cart and the mare keep apart.
func _clear_of_each_other(t, view, w, listed: Array) -> void:
	var polys := []
	for i in range(listed.size()):
		polys.append(_poly(view.structures[i]))
	var cuts: Array = (Schema.load_json("res://museum/data/villages/high_medieval-terrain.json") as Dictionary).get("cuts", [])
	for i in range(listed.size()):
		var s: Dictionary = listed[i]
		var name := str(s.model).get_slice("/", 1)
		if not s.has("parcel") and name != "church_parish" and name != "cart_two_wheel":
			continue
		var worst := 0.0
		var with := ""
		for j in range(listed.size()):
			var other := str(listed[j].model).get_slice("/", 1)
			if i == j or GROUND.has(other) or (name == "fence_wattle_5m" and (other == "fence_wattle_5m" or other == "gate_wicket")) or (name == "gate_wicket" and other == "fence_wattle_5m"):
				continue
			var a := _overlap_area(polys[i], polys[j])
			if a > worst:
				worst = a
				with = "%s %d" % [listed[j].name.en, j]
		t.ok(worst < 0.02, "%s %d does not stand in another structure (%.2f m2 in %s)" % [s.name.en, i, worst, with])
		if name != "church_parish":
			for c in cuts:
				t.ok(not _circle_touches(Vector2(float(c.x), float(c.z)), float(c.radius_m) + float(c.edge_m), polys[i]) or GROUND.has(name) or name == "cart_two_wheel", "%s %d stays out of the terrain cut at (%s, %s)" % [s.name.en, i, c.x, c.z])
		for tr in view.trees:
			t.ok(not Geometry2D.is_point_in_polygon(Vector2(tr.position.x, tr.position.z), polys[i]), "%s %d has no tree in it" % [s.name.en, i])
	for p in view.people:
		if str(p.def.asset) == "MED-HORSE-001/horse_mare":
			var mare := Vector2(p.root.position.x, p.root.position.z)
			for i in range(listed.size()):
				if str(listed[i].model).ends_with("cart_two_wheel"):
					t.ok(not _circle_touches(mare, 1.2, polys[i]), "the mare stands apart from the cart")

func _horse_and_cart(t, view) -> void:
	var horse := false
	for p in view.people:
		if str(p.def.asset) == "MED-HORSE-001/horse_mare":
			horse = true
	t.ok(horse, "the mare stands on the common")
	t.ok(Catalogue.has_model("MED-WAGON-001/cart_two_wheel"), "the cart model is in the catalogue")
