extends SceneTree
## SB-170: the MED-FARMHOUSE-001 adapter the museum consumes. The house exposes the model-space
## anchors the village loader and the schedule read (door_inside, entry, bed), the roof-off slice is
## imported, and the COOK-002 oven-pose measurement ships as evidence (Blender BVH, 0 overlaps at the
## documented placement offset).
## SB-278: the same adapter carries the fire (hearth_spot, read by view/homestead_view.gd) and the cook's
## stance (cook_stand, the measured COOK-002 offset), so neither falls back to the model origin.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const HomesteadView = preload("res://museum/view/homestead_view.gd")
const ASSET_JSON := "res://assets/MED-FARMHOUSE-001/r001/asset.json"
const OVEN_EVIDENCE := "res://checks/museum_village/cook002_oven_pose.json"
const FULL := "MED-FARMHOUSE-001/farmhouse_three_part"
const ROOFOFF := "MED-FARMHOUSE-001/farmhouse_three_part_roofoff"
const HOUSE_ANCHORS := ["door_inside", "entry", "bed", "hearth_spot", "cook_stand"]
const COOK_HOUSES := ["farmhouse_small.glb", "farmhouse_small_roofoff.glb", "farmhouse_three_part.glb", "farmhouse_three_part_roofoff.glb"]
const COOK_CLIPS := ["stir_crouch", "tend_fire"]
const COOK_DZ := 0.10     # m back from the oven mouth (+Z, away from the oven): the SB-170 D9 measurement
const COOK_LIFT := 0.006  # m up: the soles clear the living-room floor at this lift

func _init() -> void:
	var t := T.new()

	# Source asset.json (the adapter): models, triangle budgets and the alias anchors.
	var aj = Schema.load_json(ASSET_JSON)
	t.ok(aj is Dictionary and not (aj as Dictionary).is_empty(), "MED-FARMHOUSE asset.json loads")
	var by_stem := {}
	if aj is Dictionary:
		for m in (aj as Dictionary).get("models", []):
			var stem := str(m.get("file", "")).split("/")[-1].replace(".glb", "")
			by_stem[stem] = m
	for stem in ["farmhouse_three_part", "farmhouse_three_part_roofoff"]:
		t.ok(by_stem.has(stem), "asset.json still lists %s" % stem)
		if not by_stem.has(stem):
			continue
		var m: Dictionary = by_stem[stem]
		var tris := int(m.get("triangles", -1))
		var budget := int(m.get("triangle_budget", -1))
		t.ok(budget > 0 and tris > 0 and tris <= budget, "%s stays within its triangle budget (%d <= %d)" % [stem, tris, budget])
		for a in HOUSE_ANCHORS:
			t.ok((m.get("anchors", {}) as Dictionary).has(a), "%s asset.json carries the anchor %s" % [stem, a])
			# model-space alias: no parent, so Catalogue.anchor accepts it as a point in the model
			var spec: Dictionary = (m.get("anchors", {}) as Dictionary).get(a, {})
			t.ok(not spec.has("parent"), "%s/%s is a model-space alias (no parent)" % [stem, a])

	# The catalogue the loader reads: both models imported, anchors accepted as points.
	t.ok(Catalogue.has_model(FULL) and ResourceLoader.exists(Catalogue.path(FULL)), "catalogue knows and imports the full house")
	t.ok(Catalogue.has_model(ROOFOFF) and ResourceLoader.exists(Catalogue.path(ROOFOFF)), "catalogue knows and imports the roof-off slice")
	for ref in [FULL, ROOFOFF]:
		for a in HOUSE_ANCHORS:
			t.ok(not Catalogue.anchor(ref, a).is_empty(), "%s: Catalogue.anchor reads %s" % [ref, a])
		t.ok((Catalogue.model(ref).get("anchors", {}) as Dictionary).has("oven_mouth"), "%s: oven_mouth is present in the model data" % ref)
	# Positive control: an unknown anchor is refused, so the reads above are not vacuous.
	t.ok(Catalogue.anchor(FULL, "door_outside_nowhere").is_empty(), "control: an unknown anchor is empty")

	# The roof-off slice really drops the roof-only anchors and keeps the ones the interior needs.
	var roofoff: Dictionary = Catalogue.model(ROOFOFF).get("anchors", {})
	t.ok(roofoff.has("oven_mouth") and roofoff.has("living_center"), "the roof-off slice keeps the interior anchors")
	for gone in ["roof_ladder_top", "roof_repair_point", "smoke_gap"]:
		t.ok(not roofoff.has(gone), "the roof-off slice drops the roof-only anchor %s" % gone)

	# COOK-002 oven pose evidence (Blender BVH). The raw placement at oven_mouth overlaps; the documented
	# 0.10 m back-offset + 6 mm lift clears every house. Assert both facts so the evidence cannot be stale.
	var ev = Schema.load_json(OVEN_EVIDENCE)
	t.ok(ev is Dictionary and not (ev as Dictionary).is_empty(), "the COOK-002 oven-pose evidence loads")
	if ev is Dictionary:
		ev = ev as Dictionary
		t.eq(ev.get("pass", null), false, "the raw oven_mouth placement is recorded as overlapping (it needs the offset)")
		t.eq(ev.get("clear_at_offset_pass", null), true, "the documented offset clears the cooking pose")
		t.eq(ev.get("complete", null), true, "the evidence covers every house and clip it was asked to measure")
		t.eq((ev.get("missing", ["?"]) as Array).size(), 0, "nothing is missing from the evidence")
		var pre: Dictionary = ev.get("prescribed_offset", {})
		t.ok(is_equal_approx(float(pre.get("dz_m", -1.0)), COOK_DZ) and is_equal_approx(float(pre.get("lift_m", -1.0)), COOK_LIFT),
			"the evidence measures the prescribed +0.10 m / +0.006 m placement, not whichever offset happened to clear")
		var seen := 0
		# The summary flags cannot stand in for the records: a house or a clip dropped from the report while
		# `complete` and `missing` stayed as they were must still fail here.
		for expected in COOK_HOUSES:
			t.ok((ev.get("models", {}) as Dictionary).has(expected), "the evidence measures %s" % expected)
		t.eq((ev.get("models", {}) as Dictionary).size(), COOK_HOUSES.size(), "the evidence covers exactly the four full/roof-off houses")
		for f in (ev.get("models", {}) as Dictionary):
			# SB-278: the cook_stand anchor must be exactly the placement the measurement cleared. Only the two
			# models the manifest exports to the museum can be read through the catalogue (see the block below).
			var stem := str(f).replace(".glb", "")
			var ref := "MED-FARMHOUSE-001/" + stem
			var entry: Dictionary = (ev.get("models", {}) as Dictionary)[f]
			var measured: Array = entry.get("oven_mouth", [])
			var mouth: Array = (by_stem.get(stem, {}).get("anchors", {}) as Dictionary).get("oven_mouth", {}).get("translation", [])
			var spec: Dictionary = (by_stem.get(stem, {}).get("anchors", {}) as Dictionary).get("cook_stand", {})
			t.ok(measured.size() == 3 and mouth.size() == 3 and not spec.is_empty() and not spec.has("parent"),
				"%s: the measured oven mouth and the cook_stand alias are both there" % ref)
			if measured.size() == 3 and mouth.size() == 3 and not spec.is_empty():
				# The expectation comes from the oven mouth Blender measured, not from asset.json: if the two drift
				# apart the clearance evidence is stale, and the aliases must not be allowed to move with it.
				var mpos := Vector3(float(measured[0]), float(measured[1]), float(measured[2]))
				t.ok(Vector3(float(mouth[0]), float(mouth[1]), float(mouth[2])).is_equal_approx(mpos),
					"%s: asset.json oven_mouth is the oven mouth the pose was measured at (%s)" % [ref, mpos])
				var want := mpos + Vector3(0.0, COOK_LIFT, COOK_DZ)
				var src: Array = spec.get("translation", [])
				t.ok(src.size() == 3 and Vector3(float(src[0]), float(src[1]), float(src[2])).is_equal_approx(want),
					"%s: asset.json cook_stand is that oven mouth + 0.10 m back + 6 mm up" % ref)
				if Catalogue.has_model(ref):
					var cook: Dictionary = Catalogue.anchor(ref, "cook_stand")
					t.ok(not cook.is_empty() and (cook.pos as Vector3).is_equal_approx(want),
						"%s: the exported cook_stand is that oven mouth + 0.10 m back + 6 mm up (%s)" % [ref, cook.pos])
			var placements: Dictionary = (ev.get("models", {}) as Dictionary)[f].get("placements", {})
			for clip in COOK_CLIPS:
				t.ok(placements.has(clip), "%s/%s: the clip is measured" % [f, clip])
			for clip in placements:
				seen += 1
				var p: Dictionary = placements[clip]
				t.ok(int(p.get("overlap_total", -1)) > 0, "%s/%s: the raw overlap is measured" % [f, clip])
				var off = p.get("first_clear_offset")
				t.ok(off is Dictionary, "%s/%s: a clearing offset is recorded" % [f, clip])
				# SB-170 review: the prescribed placement is measured on its own, not inferred from the scan.
				# The prescribed placement is measured directly, so it is the clearance gate; the scan is diagnostic.
				var pre_off: Dictionary = p.get("prescribed_offset", {})
				t.eq(pre_off.get("clear", null), true, "%s/%s: the prescribed placement clears the house" % [f, clip])
				# no coercion: 0.5 or false must not read as zero
				var ov = pre_off.get("overlap_total", null)
				t.ok((ov is int or ov is float) and float(ov) == 0.0,
					"%s/%s: the prescribed placement measures 0 overlapping triangle pairs (got %s)" % [f, clip, ov])
				t.ok(absf(float(pre_off.get("dz_m", -1.0)) - COOK_DZ) < 1e-9 and absf(float(pre_off.get("lift_m", -1.0)) - COOK_LIFT) < 1e-9,
					"%s/%s: the prescribed placement is the offset the anchor uses" % [f, clip])
		t.ok(seen >= 4, "the evidence covers the four full/roof-off houses and both cooking clips (%d placements)" % seen)

	# SB-278: the fire and the cook's stance are model-space aliases of oven_mouth, so the museum places both
	# by anchor. hearth_spot is oven_mouth itself (the view adds its own light height above it); cook_stand is
	# the measured offset, so no hand-tuned numbers live in the view or the schedule. oven_mouth itself hangs on
	# the house node (frame local), which is why Catalogue.anchor refuses it: the aliases are the readable form.
	for ref in [FULL, ROOFOFF]:
		var stem := str(ref).get_file()
		var mouth: Dictionary = (by_stem.get(stem, {}).get("anchors", {}) as Dictionary).get("oven_mouth", {})
		var m: Array = mouth.get("translation", [])
		var fire: Dictionary = Catalogue.anchor(ref, "hearth_spot")
		var cook: Dictionary = Catalogue.anchor(ref, "cook_stand")
		t.ok(m.size() == 3 and not fire.is_empty() and not cook.is_empty(),
			"%s: asset.json carries oven_mouth and Catalogue.anchor reads hearth_spot and cook_stand" % ref)
		if m.size() != 3 or fire.is_empty() or cook.is_empty():
			continue
		var mouth_pos := Vector3(float(m[0]), float(m[1]), float(m[2]))
		var mouth_yaw := deg_to_rad(float(mouth.get("yaw_deg_about_plusY", 0.0)))
		t.ok((fire.pos as Vector3).is_equal_approx(mouth_pos), "%s: hearth_spot is the oven mouth %s" % [ref, fire.pos])
		t.ok((cook.pos as Vector3).is_equal_approx(mouth_pos + Vector3(0.0, COOK_LIFT, COOK_DZ)),
			"%s: cook_stand is the oven mouth + 0.10 m back + 6 mm up (%s)" % [ref, cook.pos])
		t.ok(is_equal_approx(float(cook.yaw), mouth_yaw),
			"%s: the cook keeps the oven mouth's heading (%.0f deg)" % [ref, rad_to_deg(float(cook.yaw))])
		# The fire light the view adds (HEARTH_HEIGHT above the spot) stands at the oven, not at the origin.
		var light_pos: Vector3 = fire.pos + Vector3(0.0, HomesteadView.HEARTH_HEIGHT, 0.0)
		t.ok(Vector2(light_pos.x, light_pos.z).length() > 1.0,
			"%s: the fire light is not at the model origin (%s)" % [ref, light_pos])
	# Negative control: the stand-alone oven prop carries neither anchor (a prop has no cook stance).
	var oven: Dictionary = by_stem.get("oven_clay", {}).get("anchors", {})
	for prop in ["hearth_spot", "cook_stand"]:
		t.ok(not oven.has(prop), "control: oven_clay.glb carries no %s" % prop)

	quit(t.finish("high_medieval_assets"))
