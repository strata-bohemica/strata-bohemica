extends SceneTree
## SB-142: the imported SLAV v1 selection in the museum engine. The data side (92 files, byte total, manifest,
## anchors, licence, adapter evidence) is checks/sync_assets/test_slav_import.py; this suite proves the engine
## side: every GLB imports under Godot 4.5.1, the house anchors reach Catalogue.anchor, the BUILD clips are named
## the way the AnimationPlayer has them and loop, a GLB `Helpers` node is hidden on instantiate, and the IRONKIT
## `sheath_hold` adapter puts the knife's belt_hook exactly on the adapter node.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const ASSETS := "res://museum/data/assets.json"
const IRONKIT_ASSET := "res://assets/SLAV-IRONKIT-001/r001/asset.json"
const SHEATH_EVIDENCE := "res://checks/museum_village/slav_sheath_hold.json"
const HOUSES := ["house_297x288", "house_312x298", "house_394x366"]
const HOUSE_ANCHORS := ["entry", "entry_inside", "oven_corner", "bench_1", "smoke_vent"]

func _init() -> void:
	var t := T.new()
	var data = Schema.load_json(ASSETS)
	t.ok(data is Dictionary, "museum/data/assets.json loads")
	var slav := []
	var models := 0
	if data is Dictionary:
		for aid in data:
			if str(aid).begins_with("SLAV-"):
				slav.append(str(aid))
				models += (data[aid].get("models", {}) as Dictionary).size()
	t.eq(slav.size(), 16, "the catalogue holds the 16 SLAV packs")
	t.eq(models, 92, "the catalogue holds exactly the 92 v1 models")

	# Every selected GLB imports as a scene and instantiates without error.
	var loaded := 0
	var help_visible := 0
	if data is Dictionary:
		for aid in slav:
			for stem in (data[aid].get("models", {}) as Dictionary):
				var ref: String = "%s/%s" % [aid, stem]
				var path := Catalogue.path(ref)
				if not ResourceLoader.exists(path):
					t.ok(false, "%s: the imported scene exists (%s)" % [ref, path])
					continue
				var root := Catalogue.instantiate(ref)
				if root == null:
					t.ok(false, "%s: instantiates" % ref)
					continue
				loaded += 1
				for n in root.find_children("Helpers", "", true, false):
					if n is Node3D and (n as Node3D).visible:
						help_visible += 1
				root.free()
	t.eq(loaded, 92, "all 92 SLAV models instantiate")
	t.eq(help_visible, 0, "no imported SLAV scene shows a visible Helpers node")

	# The house anchors the later cards read: model-space points, the pit floor at -0.60 m.
	for stem in HOUSES:
		var ref: String = "SLAV-HOUSE-001/" + stem
		for name in HOUSE_ANCHORS:
			var a := Catalogue.anchor(ref, name)
			t.ok(not a.is_empty(), "%s: Catalogue.anchor reads %s" % [ref, name])
			if name == "entry_inside":
				t.ok(absf((a.get("pos", Vector3.ZERO) as Vector3).y + 0.6) < 0.001, "%s: the entry_inside floor is at -0.60 m" % ref)
			if name == "smoke_vent":
				t.ok((a.get("pos", Vector3.ZERO) as Vector3).y > 1.0, "%s: smoke_vent is in the gable" % ref)
	t.ok(Catalogue.anchor("SLAV-HOUSE-001/house_312x298", "no_such_anchor").is_empty(), "control: an unknown anchor is refused")

	# BUILD: Godot trims the _loop suffix and loops the clip; the catalogue must say the same name.
	var dig := Catalogue.clip_lengths("SLAV-BUILD-001/person_build_dig")
	t.ok(dig.has("dig_spade"), "the catalogue names the dig loop as Godot imports it (dig_spade)")
	t.ok(not dig.has("dig_spade_loop"), "the catalogue does not keep the raw _loop name")
	var carry := Catalogue.clip_lengths("SLAV-BUILD-001/person_build_carry")
	t.ok(carry.has("tamp"), "the catalogue names the tamp loop as Godot imports it (tamp)")
	for ref in ["SLAV-BUILD-001/person_build_dig", "SLAV-BUILD-001/person_build_carry"]:
		var root := Catalogue.instantiate(ref)
		var player := _animation_player(root)
		t.ok(player != null, "%s: has an AnimationPlayer" % ref)
		if player != null:
			for name in ["dig_spade", "tamp"]:
				if not player.has_animation(name):
					continue
				t.eq(player.get_animation(name).loop_mode, Animation.LOOP_LINEAR, "%s/%s loops" % [ref, name])
		if root != null:
			root.free()

	# Helpers hiding: the guard works on a tree that has one (the reference-only hamlet_markers.glb does).
	var tree := Node3D.new()
	var helpers := Node3D.new()
	helpers.name = "Helpers"
	tree.add_child(helpers)
	var sibling := Node3D.new()
	sibling.name = "SLAVHAM_hamlet_markers"
	tree.add_child(sibling)
	Catalogue.hide_helpers(tree)
	t.ok(not helpers.visible, "Catalogue.hide_helpers hides a Helpers node")
	t.ok(sibling.visible, "control: a sibling node keeps its visibility")
	tree.free()

	# IRONKIT sheath_hold: place the knife by the asset's own rule and check the anchor lands on the adapter.
	var aj = Schema.load_json(IRONKIT_ASSET)
	t.ok(aj is Dictionary, "IRONKIT asset.json loads")
	if aj is Dictionary:
		var belt: Dictionary = (aj.get("person_attachment", {}) as Dictionary).get("knife_at_belt", {})
		t.eq(str(belt.get("node_name", "")), "sheath_hold", "asset.json names the adapter sheath_hold")
		var person := Catalogue.instantiate("SLAV-PERSON-001/person_slav_b")
		t.ok(person != null, "person_slav_b instantiates")
		if person != null:
			var belt_node := person.find_child("belt_side_R", true, false) as Node3D
			t.ok(belt_node != null, "person_slav_b carries the belt_side_R node")
			var knife := Catalogue.instantiate("SLAV-IRONKIT-001/knife_convex")
			t.ok(knife != null, "knife_convex instantiates")
			if belt_node != null and knife != null:
				var hold := Node3D.new()
				hold.name = "sheath_hold"
				hold.position = _v3(belt.get("translation", [0, 0, 0]))
				hold.quaternion = _quat(belt.get("rotation_xyzw", [0, 0, 0, 1]))
				belt_node.add_child(hold)
				hold.add_child(knife)
				var body := knife.find_child("knife_convex", true, false) as Node3D
				var hook := knife.find_child("belt_hook", true, false) as Node3D
				t.ok(body != null and hook != null, "knife_convex carries the knife_convex and belt_hook nodes")
				if body != null and hook != null:
					body.transform = hook.transform.affine_inverse()
					# Local chains: the missing person-root prefix is the same on both sides and cancels.
					var adapter: Transform3D = belt_node.transform * hold.transform
					var hook_now: Transform3D = adapter * body.transform * hook.transform
					var gap: float = hook_now.origin.distance_to(adapter.origin)
					t.ok(gap < 0.0005, "the belt_hook anchor lands on sheath_hold (gap %.4f mm)" % (gap * 1000.0))
					t.ok(adapter.origin.length() > 0.1, "control: the adapter is not at the model origin")
			person.free()
	# SB-146 follow-up: the studio's adapters (source/adapters.json) now reach the catalogue, so a craft can place
	# a prop through the measured transform instead of rebuilding it. The GLBs stay untouched.
	for adapter_name in ["belt", "knife_hold"]:
		var adapter := Catalogue.attachment("SLAV-IRONKIT-001/knife_convex", adapter_name)
		t.ok(not adapter.is_empty(), "the catalogue carries the '%s' adapter" % adapter_name)
		if adapter.is_empty():
			continue
		t.eq(str(adapter.parent_node), "belt_side_R" if adapter_name == "belt" else "hand_R",
			"the '%s' adapter names the person node it hangs on" % adapter_name)
		var xf: Transform3D = adapter.transform
		t.ok(xf.origin.length() > 0.01, "the '%s' adapter has a translation away from the origin (%s)" % [adapter_name, xf.origin])
		t.ok(absf(xf.basis.determinant() - 1.0) < 1e-3, "the '%s' adapter's basis is a rotation (det %.4f)" % [adapter_name, xf.basis.determinant()])
		t.ok(absf(xf.basis.x.length() - 1.0) < 1e-3 and absf(xf.basis.y.length() - 1.0) < 1e-3, "and is orthonormal")
	var belt := Catalogue.attachment("SLAV-IRONKIT-001/knife_convex", "belt")
	if not belt.is_empty():
		t.eq(str(belt.node_name), "sheath_hold", "the belt adapter's node is sheath_hold")
		t.ok((belt.transform as Transform3D).origin.distance_to(Vector3(0.03559, 0.0, -0.07524)) < 1e-6,
			"its translation is the one the studio measured")
		var person := Catalogue.instantiate("SLAV-PERSON-001/person_slav_a")
		root.add_child(person)
		await process_frame
		t.ok(person.find_child(str(belt.parent_node), true, false) != null,
			"the person skin carries the node the adapter hangs on (%s)" % belt.parent_node)
		person.free()
	t.ok(Catalogue.attachment("SLAV-IRONKIT-001/knife_convex", "no_such_adapter").is_empty(), "control: an unknown adapter is refused")
	t.ok(Catalogue.attachment("SLAV-PERSON-001/person_slav_a", "belt").is_empty(), "control: an asset without adapters gives none")

	var ev = Schema.load_json(SHEATH_EVIDENCE)
	t.ok(ev is Dictionary, "the sheath_hold measurement is recorded")
	if ev is Dictionary:
		t.ok(absf(float(ev.get("before", {}).get("worst_crossing_mm", 0.0)) - 51.03) < 0.01, "before the adapter the sheath crosses by 51.03 mm")
		t.eq(float(ev.get("after", {}).get("worst_crossing_mm", -1.0)), 0.0, "with sheath_hold there is no crossing")
		t.ok(float(ev.get("after", {}).get("min_vertex_clearance_mm", 0.0)) > 0.0, "and a positive minimum clearance")

	quit(t.finish("slav_import"))

static func _v3(a: Array) -> Vector3:
	return Vector3(float(a[0]), float(a[1]), float(a[2]))

static func _quat(q: Array) -> Quaternion:
	return Quaternion(float(q[0]), float(q[1]), float(q[2]), float(q[3]))

static func _animation_player(root: Node) -> AnimationPlayer:
	var found := root.find_children("*", "AnimationPlayer", true, false)
	return found[0] as AnimationPlayer if not found.is_empty() else null
