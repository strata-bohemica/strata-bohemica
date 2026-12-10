extends SceneTree
## SB-380: village objects that are not houses (palisade, gate, ditch, rondel, fence...) are a `structures` list in the village
## file: {model, pos, yaw_deg, name cs/en, class}. The schema checks its shape and the disc, the loader the model, the view
## stands each one on the terrain. A village without the list behaves as before. Example in the data: the ENE palisade and gate.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const VillageView = preload("res://museum/view/village_view.gd")

const GOOD := {"model": "ENE-PALISADE-001/palisade_10m", "pos": [3.0, 4.0], "yaw_deg": 90.0, "name": {"cs": "Palisáda", "en": "Palisade"}, "class": "F"}

func _initialize() -> void:
	await process_frame
	var t := T.new()
	_schema(t)
	_loader(t)
	await _view(t)
	_ene_example(t)
	quit(t.finish("structures"))

func _with(key: String, value: Variant) -> Dictionary:
	var s: Dictionary = GOOD.duplicate(true)
	if value == null:
		s.erase(key)
	else:
		s[key] = value
	return s

func _schema(t) -> void:
	t.eq(Schema.validate_structures([GOOD], 70.0).size(), 0, "a complete structure validates %s" % [Schema.validate_structures([GOOD], 70.0)])
	t.eq(Schema.validate_structures([], 70.0).size(), 0, "no structures is fine")
	for key in ["model", "pos", "yaw_deg", "name", "class"]:
		t.ok(Schema.validate_structures([_with(key, null)], 70.0).size() > 0, "a structure without '%s' is refused" % key)
	t.ok(Schema.validate_structures([_with("name", {"cs": "Palisáda"})], 70.0).size() > 0, "a name without English is refused")
	t.ok(Schema.validate_structures([_with("name", {"en": "Palisade"})], 70.0).size() > 0, "a name without Czech is refused")
	t.ok(Schema.validate_structures([_with("pos", [69.0, 20.0])], 70.0).size() > 0, "a position outside the disc is refused")
	t.eq(Schema.validate_structures([_with("pos", [30.0, 40.0])], 70.0).size(), 0, "a position inside the disc is fine")
	t.ok(Schema.validate_structures([_with("class", "X")], 70.0).size() > 0, "a class other than E, R, F is refused")
	t.ok(Schema.validate_structures([_with("pos", [1.0])], 70.0).size() > 0, "a position needs two numbers")
	t.ok(Schema.validate_structures([_with("yaw_deg", "abc")], 70.0).size() > 0, "a yaw that is not a number is refused")
	t.ok(Schema.validate_structures([_with("scale", 0.0)], 70.0).size() > 0, "a scale of 0 is refused")
	t.ok(Schema.validate_structures([_with("scale", "big")], 70.0).size() > 0, "a scale that is not a number is refused")
	t.eq(Schema.validate_structures([_with("scale", 1.5)], 70.0).size(), 0, "a positive scale is fine")
	t.ok(Schema.validate_structures(null, 70.0).size() > 0, "structures that are not a list are refused")
	t.eq(Schema.validate_structures([_with("parcel", 3)], 70.0).size(), 0, "a parcel id is fine")
	t.ok(Schema.validate_structures([_with("parcel", 1.5)], 70.0).size() > 0, "a parcel id that is not whole is refused")
	t.ok(Schema.validate_structures([_with("parcel", 0)], 70.0).size() > 0, "a parcel id below 1 is refused")
	var village := {"id": "x", "schema": 1, "disc_radius_m": 70.0, "houses": [], "paths": [], "fields": [], "stream": {}, "trees": [], "structures": [_with("class", "X")]}
	t.ok(Schema.validate_village(village).size() > 0, "validate_village checks the structures too")

func _loader(t) -> void:
	t.eq(Loader.structure_errors([GOOD]).size(), 0, "a structure of a catalogue model passes the loader check")
	t.ok(Loader.structure_errors([_with("model", "NOPE-001/nothing")]).size() > 0, "an unknown model is refused by the loader check")
	# the whole village check (what load_all runs) refuses an unknown model, so the view never meets a bad reference
	var v: Dictionary = Schema.load_json("res://museum/data/villages/eneolithic.json")
	var td: Dictionary = Schema.load_json("res://museum/data/villages/eneolithic-terrain.json")
	t.eq(Loader.village_errors(v, td, 360.0).size(), 0, "the ENE village passes the whole village check %s" % [Loader.village_errors(v, td, 360.0)])
	var bad: Dictionary = v.duplicate(true)
	bad.structures[0].model = "NOPE-001/nothing"
	t.ok(Loader.village_errors(bad, td, 360.0).size() > 0, "the whole village check refuses a structure with an unknown model")
	bad = v.duplicate(true)
	bad.structures[0].open_gate = 1
	t.ok(Loader.village_errors(bad, td, 360.0).size() > 0, "the corridor gate requires a boolean open state")

func _view(t) -> void:
	var w := Loader.load_all("eneolithic")
	t.ok(w.loaded and w.errors.is_empty(), "eneolithic loads with its structures %s" % [w.errors])
	var view := VillageView.new()
	root.add_child(view)
	view.build(w.village, w.terrain, w.occupied, w.pending)
	var listed: Array = w.village.get("structures", [])
	t.ok(listed.size() > 0, "the ENE village lists structures")
	t.eq(view.structures.size(), listed.size(), "the view stands every structure")
	for i in range(mini(view.structures.size(), listed.size())):
		var node: Node3D = view.structures[i]
		var s: Dictionary = listed[i]
		t.ok(node.is_inside_tree() and node.visible, "structure %d is in the scene" % i)
		t.ok(absf(node.position.x - float(s.pos[0])) < 1e-3 and absf(node.position.z - float(s.pos[1])) < 1e-3, "structure %d stands at its position" % i)
		t.ok(absf(node.position.y - w.terrain.height_at(float(s.pos[0]), float(s.pos[1]))) < 1e-3, "structure %d stands on the terrain" % i)
	# the epoch transition hides the incoming epoch's landscape, structures included (no frame draws two palisades)
	view.set_landscape_visible(false)
	t.ok(view.structures.all(func(n): return not n.visible), "set_landscape_visible(false) hides the structures")
	view.set_landscape_visible(true)
	t.ok(view.structures.all(func(n): return n.visible), "set_landscape_visible(true) shows them again")
	_openings_are_clear(t, view, listed)
	var gate: Node3D = view.structures[0]
	var leaf := gate.find_child("GateLeaf", true, false) as MeshInstance3D
	t.ok(leaf != null, "the ENE corridor has a gate leaf")
	if leaf != null:
		var bounds: AABB = leaf.transform * leaf.get_aabb()
		t.ok(bounds.end.x < -1.0, "the open leaf clears the central 2 m of the passage")
	view.queue_free()
	var plain := Loader.load_all("hallstatt_c")
	t.ok(plain.loaded and not plain.village.has("structures"), "a village without structures loads as before")
	var plain_view := VillageView.new()
	root.add_child(plain_view)
	plain_view.build(plain.village, plain.terrain, plain.occupied, plain.pending)
	t.eq(plain_view.structures.size(), 0, "a village without structures stands none")
	plain_view.queue_free()

## The gate corridor and the postern stand clear of every house and every villager (their boxes, seen from above).
func _openings_are_clear(t, view, listed: Array) -> void:
	for i in range(listed.size()):
		var model := str(listed[i].model)
		if model.ends_with("palisade_10m"):
			continue
		var box: AABB = VillageView._model_box(view.structures[i], view)
		var flat := Rect2(Vector2(box.position.x, box.position.z), Vector2(box.size.x, box.size.z))
		for id in view.house_roots:
			var hb: AABB = VillageView._model_box(view.house_roots[id], view)
			t.ok(not flat.intersects(Rect2(Vector2(hb.position.x, hb.position.z), Vector2(hb.size.x, hb.size.z))), "%s clears house %d" % [listed[i].name.en, int(id)])
		for p in view.people:
			var at: Vector3 = p.root.position
			t.ok(not flat.grow(1.0).has_point(Vector2(at.x, at.z)), "%s clears the villager at (%.0f, %.0f)" % [listed[i].name.en, at.x, at.z])

## The ring is closed: each piece ends where the next begins (up to the corner overlap), so no gap stands beside the gate or the postern.
func _ring_is_closed(t, structures: Array) -> void:
	var n := structures.size()
	var worst := 0.0
	for i in range(n):
		var a: Dictionary = structures[i]
		var b: Dictionary = structures[(i + 1) % n]
		worst = maxf(worst, _end(a, 1.0).distance_to(_end(b, -1.0)))
	t.ok(worst <= 0.8, "the ring is closed: the widest joint between neighbours is %.2f m (<= 0.8)" % worst)

## The end of a piece along its local x (+1 or -1 times its half length; the gate and the postern are 6 m, a segment 10 m).
func _end(s: Dictionary, side: float) -> Vector2:
	var half := 5.0 if str(s.model).ends_with("palisade_10m") else 3.0
	var a := deg_to_rad(float(s.yaw_deg))
	return Vector2(float(s.pos[0]), float(s.pos[1])) + Vector2(cos(a), -sin(a)) * half * side

## The example: the 12 ring segments of the ENE palisade, one gate corridor, one postern, the old `palisade` key gone.
func _ene_example(t) -> void:
	var v: Dictionary = Schema.load_json("res://museum/data/villages/eneolithic.json")
	t.ok(not v.has("palisade"), "the old palisade list is replaced by structures")
	var counts := {}
	for s in v.get("structures", []):
		counts[s.model] = int(counts.get(s.model, 0)) + 1
	t.eq(counts.get("ENE-PALISADE-001/palisade_10m", 0), 10, "ten palisade segments")
	t.eq(counts.get("ENE-PALISADE-001/gate_corridor_12m", 0), 1, "one gate corridor")
	t.eq(counts.get("ENE-PALISADE-001/postern", 0), 1, "one postern")
	t.eq(Schema.validate_structures(v.get("structures", []), float(v.disc_radius_m)).size(), 0, "the ENE structures validate")
	t.eq(Loader.structure_errors(v.get("structures", [])).size(), 0, "the ENE structure models are in the catalogue")
	_ring_is_closed(t, v.structures)
