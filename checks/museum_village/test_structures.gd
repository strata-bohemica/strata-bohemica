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
	var village := {"id": "x", "schema": 1, "disc_radius_m": 70.0, "houses": [], "paths": [], "fields": [], "stream": {}, "trees": [], "structures": [_with("class", "X")]}
	t.ok(Schema.validate_village(village).size() > 0, "validate_village checks the structures too")

func _loader(t) -> void:
	t.eq(Loader.structure_errors([GOOD]).size(), 0, "a structure of a catalogue model passes the loader check")
	t.ok(Loader.structure_errors([_with("model", "NOPE-001/nothing")]).size() > 0, "an unknown model is refused by the loader check")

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
	view.queue_free()
	var plain := Loader.load_all("hallstatt_c")
	t.ok(plain.loaded and not plain.village.has("structures"), "a village without structures loads as before")
	var plain_view := VillageView.new()
	root.add_child(plain_view)
	plain_view.build(plain.village, plain.terrain, plain.occupied, plain.pending)
	t.eq(plain_view.structures.size(), 0, "a village without structures stands none")
	plain_view.queue_free()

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
