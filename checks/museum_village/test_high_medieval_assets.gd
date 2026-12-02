extends SceneTree
## SB-170: the MED-FARMHOUSE-001 adapter the museum consumes. The house exposes the model-space
## anchors the village loader and the schedule read (door_inside, entry, bed), the roof-off slice is
## imported, and the COOK-002 oven-pose measurement ships as evidence (Blender BVH, 0 overlaps at the
## documented placement offset).
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const ASSET_JSON := "res://assets/MED-FARMHOUSE-001/r001/asset.json"
const OVEN_EVIDENCE := "res://checks/museum_village/cook002_oven_pose.json"
const FULL := "MED-FARMHOUSE-001/farmhouse_three_part"
const ROOFOFF := "MED-FARMHOUSE-001/farmhouse_three_part_roofoff"
const HOUSE_ANCHORS := ["door_inside", "entry", "bed"]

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
		var seen := 0
		for f in (ev.get("models", {}) as Dictionary):
			var placements: Dictionary = (ev.get("models", {}) as Dictionary)[f].get("placements", {})
			for clip in placements:
				seen += 1
				var p: Dictionary = placements[clip]
				t.ok(int(p.get("overlap_total", -1)) > 0, "%s/%s: the raw overlap is measured" % [f, clip])
				var off = p.get("first_clear_offset")
				t.ok(off is Dictionary, "%s/%s: a clearing offset is recorded" % [f, clip])
				if off is Dictionary:
					t.ok(float(off.get("dz_m", -1.0)) >= 0.1 - 1e-9, "%s/%s: at least 0.10 m back from oven_mouth" % [f, clip])
					t.ok(absf(float(off.get("lift_m", -1.0)) - 0.006) < 1e-9, "%s/%s: 6 mm lift" % [f, clip])
		t.ok(seen >= 4, "the evidence covers the four full/roof-off houses and both cooking clips (%d placements)" % seen)

	quit(t.finish("high_medieval_assets"))
