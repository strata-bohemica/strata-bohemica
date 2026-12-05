extends SceneTree
## SB-278: the MED homestead's fire in the built view. The house adapter carries the model-space anchor
## hearth_spot; view/homestead_view.gd puts the hearth light HEARTH_HEIGHT above it. SB-168 made the MED
## homesteads exist, so this builds a HomesteadView from the cook's homestead (hs-07) and asserts the light
## stands at the oven mouth, not at the model origin. The craft cards are SB-169, so the craft here is the
## minimal dictionary build() reads (a skin; no props, lights or travel).
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const HomesteadView = preload("res://museum/view/homestead_view.gd")
const HOMESTEAD := "res://museum/data/homesteads/high_medieval/hs-07.json"
const FULL := "MED-FARMHOUSE-001/farmhouse_three_part"
const ROOFOFF := "MED-FARMHOUSE-001/farmhouse_three_part_roofoff"
const SKIN := "MED-PERSON-001/person_med_a"
const EPS := 1e-5

## The same fallback build() uses: an anchor the model does not carry would put the fire at the model origin.
static func fire_from_anchor(anchor: Dictionary) -> Vector3:
	return anchor.get("pos", Vector3.ZERO) + Vector3(0.0, HomesteadView.HEARTH_HEIGHT, 0.0)

## Where the fire must stand: the raw oven_mouth translation plus the view's own light height.
static func fire_at_oven(mouth: Vector3) -> Vector3:
	return fire_from_anchor({"pos": mouth})

## The minimal craft HomesteadView.build() needs (skin; the SB-169 cards add props, lights and the block).
static func craft() -> Dictionary:
	return {"id": "cooking", "schema": 2, "skin": SKIN, "props": [], "lights": []}

## Build the view from the homestead as filed; only a non-empty model overrides the house (the roof-off slice).
func _view(model: String = "") -> HomesteadView:
	var homestead: Dictionary = Schema.load_json(HOMESTEAD)
	if model != "":
		homestead["house"] = {"model": model}
	var view := HomesteadView.new()
	view.build(homestead, craft(), func(_x: float, _z: float) -> float: return 0.0)
	return view

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var homestead: Dictionary = Schema.load_json(HOMESTEAD)
	t.ok(not homestead.is_empty(), "the MED cook's homestead (hs-07) reads")
	if homestead.is_empty():
		quit(t.finish("high_medieval_hearth"))
		return

	# The house data and the anchor the view reads: oven_mouth hangs on the house node, hearth_spot is its
	# model-space alias, so Catalogue.anchor can read it (SB-278).
	for ref in [FULL, ROOFOFF]:
		var m: Dictionary = Catalogue.model(ref)
		t.ok(not m.is_empty(), "%s: the catalogue knows the house" % ref)
		var anchors: Dictionary = m.get("anchors", {})
		t.ok(anchors.has("oven_mouth"), "%s: the model data carries oven_mouth" % ref)
		var spot: Dictionary = Catalogue.anchor(ref, "hearth_spot")
		t.ok(not spot.is_empty(), "%s: Catalogue.anchor reads hearth_spot as a model-space point" % ref)

	# The built view: the fire stands at the oven, not at the model origin. The full-house case uses the
	# homestead's own house as filed, so a reassigned cook would fail here; only the roof-off case overrides it.
	var configured := str(homestead.get("house", {}).get("model", ""))
	t.ok(configured != "", "the cook's homestead names its house model")
	for c in [["", configured], [ROOFOFF, ROOFOFF]]:
		var build_model: String = c[0]
		var ref: String = c[1]
		var raw: Dictionary = Catalogue.model(ref).get("anchors", {}).get("oven_mouth", {})
		var tr: Array = raw.get("translation", [])
		t.ok(tr.size() == 3, "%s: oven_mouth has a translation" % ref)
		if tr.size() != 3:
			continue
		var mouth := Vector3(float(tr[0]), float(tr[1]), float(tr[2]))
		var want := fire_at_oven(mouth)
		var view := _view(build_model)
		root.add_child(view)
		t.ok(view.hearth != null, "%s: the built view has a hearth light" % ref)
		if view.hearth == null:
			view.free()
			continue
		t.ok(view.hearth.position.distance_to(want) < EPS,
			"%s: the hearth light stands at oven_mouth + HEARTH_HEIGHT (%s vs %s)" % [ref, view.hearth.position, want])
		t.ok(view.hearth.global_position.distance_to(want) < EPS,
			"%s: in the running scene the hearth light is still at the oven (%s)" % [ref, view.hearth.global_position])
		t.ok(Vector2(view.hearth.position.x, view.hearth.position.z).length() > 1.0,
			"%s: the fire is not at the model origin (%.2f m from it)" % [ref, Vector2(view.hearth.position.x, view.hearth.position.z).length()])
		# The doorway glow is the other half of the view's fire: it sits inside the door, not at the origin.
		var door: Vector3 = Catalogue.anchor(ref, "door_inside").get("pos", Vector3.ZERO)
		t.ok(view.glow.position.distance_to(door + Vector3(0.0, 1.4, 0.0)) < EPS,
			"%s: the doorway glow stands at door_inside + 1.4 m" % ref)
		t.ok(Vector2(view.doorway.position.x, view.doorway.position.z).length() > 1.0,
			"%s: the glowing doorway is not at the model origin" % ref)
		view.free()

	# Control: the same calculation, given no anchor, falls back to the origin and fails the oven test.
	var empty := fire_from_anchor({})
	t.ok(empty.distance_to(Vector3(0.0, HomesteadView.HEARTH_HEIGHT, 0.0)) < EPS,
		"control: a missing hearth_spot would put the fire at the model origin")
	var mouth3 := Vector3(-2.33, 0.0, 4.57)   # the shipped oven_mouth of MED-FARMHOUSE-001
	t.ok(empty.distance_to(fire_at_oven(mouth3)) > 1.0,
		"control: a fire at the origin is caught by the oven check")

	quit(t.finish("high_medieval_hearth"))
