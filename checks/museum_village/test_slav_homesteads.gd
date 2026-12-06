extends SceneTree
## SB-145: the four SLAV homesteads on their own. Three lived sunken houses and one house under construction,
## whose builder now lives and works on it (SB-359). Every lived homestead has a bed on the built bench, a person
## who walks from the bed up the ramp to the door, animals whose cycles divide the day, and a hearth anchor; the
## builder has a bed on the pit floor and works at the frame's own spoil_drop anchor.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const PERIOD := "res://museum/data/periods/early_slavic.json"
const DIR := "res://museum/data/homesteads/early_slavic/"
const CRAFTS := ["grinding", "pottery", "pig_herding", "building"]
const FULL_HOUSES := {1: "SLAV-HOUSE-001/house_297x288", 2: "SLAV-HOUSE-001/house_312x298", 3: "SLAV-HOUSE-001/house_394x366"}
const CONSTRUCTION := "SLAV-HOUSE-002/house_state_frame"
const PIT_HALF := {1: Vector2(1.485, 1.44), 2: Vector2(1.56, 1.49), 3: Vector2(1.97, 1.83), 4: Vector2(1.56, 1.49)}

## Bed footprint in the house frame: the SLEEP-001 bed's export bounds turned by the bed yaw.
static func bed_footprint(pos: Vector2, yaw_deg: float, half: Vector2) -> PackedVector2Array:
	var basis := Basis(Vector3.UP, deg_to_rad(yaw_deg))
	var out := PackedVector2Array()
	for c in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
		var w: Vector3 = basis * Vector3(c.x * half.x, 0, c.y * half.y)
		out.append(pos + Vector2(w.x, w.z))
	return out

## The sleeper's standing point: bed pos * bed yaw * sleeper_origin.
static func sleeper_origin(pos: Vector2, yaw_deg: float, local: Vector3) -> Vector2:
	var basis := Basis(Vector3.UP, deg_to_rad(yaw_deg))
	var w: Vector3 = basis * local
	return pos + Vector2(w.x, w.z)

static func inside_half(p: Vector2, half: Vector2) -> bool:
	return absf(p.x) <= half.x + 1e-6 and absf(p.y) <= half.y + 1e-6

func _init() -> void:
	var t := T.new()
	var period = Schema.load_json(PERIOD)
	t.ok(period is Dictionary and float(period.day_length_s) > 0.0, "the SLAV period manifest reads with a day")
	var day := float(period.get("day_length_s", 360.0))
	var bed_meta: Dictionary = Fixture.model_meta("SLEEP-001/bed_straw")
	var bed_half := Vector2(float(bed_meta.get("export_bounds_m", {}).get("width", 0.0)) * 0.5, float(bed_meta.get("export_bounds_m", {}).get("depth", 0.0)) * 0.5)
	t.ok(bed_half.x > 0.9 and bed_half.y > 0.3, "the bed has an envelope (%.2f x %.2f m)" % [bed_half.x * 2.0, bed_half.y * 2.0])
	var sleeper_local := Vector3.ZERO
	var raw: Dictionary = (bed_meta.get("anchors", {}) as Dictionary).get("sleeper_origin", {})
	var raw_t: Array = raw.get("local_translation", raw.get("translation", []))
	if raw_t.size() == 3:
		sleeper_local = Vector3(float(raw_t[0]), float(raw_t[1]), float(raw_t[2]))
	t.ok(sleeper_local != Vector3.ZERO, "the bed model carries sleeper_origin")

	var files := 0
	for file in DirAccess.get_files_at(DIR):
		if file.ends_with(".json"):
			files += 1
	t.eq(files, 4, "four homestead files")
	t.eq((period.get("homesteads", []) as Array).size(), 4, "the manifest lists four homesteads")

	var seen_crafts := {}
	var seen_offsets := {}
	for i in range(1, 5):
		var tag := "hs-%02d" % i
		var hs = Schema.load_json(DIR + tag + ".json")
		t.ok(hs is Dictionary and not (hs as Dictionary).is_empty(), "%s: the homestead reads" % tag)
		if not (hs is Dictionary) or (hs as Dictionary).is_empty():
			continue
		hs = hs as Dictionary
		t.eq(Schema.validate_homestead(hs).size(), 0, "%s: the homestead validates %s" % [tag, Schema.validate_homestead(hs)])
		t.eq(str(hs.get("id", "")), tag, "%s: the id matches the file" % tag)
		t.ok(str(hs.get("craft", "")) in CRAFTS, "%s: its craft is one of the four SLAV crafts (%s)" % [tag, hs.get("craft")])
		t.ok(not seen_crafts.has(str(hs.get("craft", ""))), "%s: its craft is used once" % tag)
		seen_crafts[str(hs.get("craft", ""))] = true
		var name: Dictionary = hs.get("name", {})
		t.ok(str(name.get("cs", "")) != "" and str(name.get("en", "")) != "", "%s: a name in both languages" % tag)
		t.ok(str(hs.get("note", "")).contains("F"), "%s: the note carries class F" % tag)
		var offset := float(hs.get("day_offset", 0.0))
		t.ok(offset >= 0.0 and offset < 1.0, "%s: day_offset is a day fraction (%.3f)" % [tag, offset])
		t.ok(not seen_offsets.has(offset), "%s: its day_offset is its own (F)" % tag)
		seen_offsets[offset] = true

		var model := str(hs.house.model)
		t.eq(model, str(FULL_HOUSES.get(i, CONSTRUCTION)), "%s: the house model is the planned one" % tag)
		t.ok(Catalogue.has_model(model) and ResourceLoader.exists(Catalogue.path(model)), "%s: %s imports" % [tag, model])

		if i == 4:
			# SB-359: the builder is staffed. The frame house has no bench, no smoke vent and no ramp facts, so the
			# general block below would assert things this house does not have; it gets its own checks instead.
			t.ok(not hs.has("pending"), "%s: the builder's homestead is staffed, not pending" % tag)
			for key in ["workplace", "bed", "walker", "sleeper"]:
				t.ok(hs.has(key), "%s: it has a %s" % [tag, key])
			var half := PIT_HALF[4]
			var place: Vector3 = Catalogue.anchor(model, "spoil_drop").pos
			t.ok(Vector2(float(hs.workplace.pos[0]), float(hs.workplace.pos[2])).distance_to(Vector2(place.x, place.z)) < 0.02,
				"%s: the builder works at the frame's spoil_drop anchor" % tag)
			t.ok(absf(float(hs.workplace.pos[1]) - place.y) < 0.02, "%s: and stands on the yard level" % tag)
			t.ok(absf(float(hs.bed.pos[1]) + 0.6) < 1e-6, "%s: the bed lies on the pit floor (-0.60 m)" % tag)
			t.ok(absf(float(hs.bed.pos[0])) < half.x and absf(float(hs.bed.pos[2])) < half.y,
				"%s: the bed stands inside the pit" % tag)
			t.eq(str(hs.bed.model), "SLEEP-001/bed_straw", "%s: the straw bed is used" % tag)
			var foot := bed_footprint(Vector2(float(hs.bed.pos[0]), float(hs.bed.pos[2])), float(hs.bed.yaw_deg), bed_half)
			var foot_inside := true
			for c in foot:
				foot_inside = foot_inside and inside_half(c, half)
			t.ok(foot_inside, "%s: the whole bed lies inside the pit" % tag)
			var stand := sleeper_origin(Vector2(float(hs.bed.pos[0]), float(hs.bed.pos[2])), float(hs.bed.yaw_deg), sleeper_local)
			t.ok(inside_half(stand, half), "%s: the sleeper stands inside the pit" % tag)
			t.ok(Fixture.poly_dist(foot, stand) > 0.02, "%s: the sleeper stands beside the bed, not in it" % tag)
			var door: Vector3 = Catalogue.anchor(model, str(hs.house.entry_anchor)).pos
			t.ok(Fixture.seg_poly_dist(stand, Vector2(door.x, door.z), foot) > 0.02, "%s: the walk to the door does not cross the bed" % tag)
			t.ok(not hs.has("animals") or (hs.animals as Array).is_empty(), "%s: the builder keeps no animals" % tag)
			t.eq(str(hs.walker), "SLAV-PERSON-001/person_slav_d", "%s: the fourth body walks for the builder" % tag)
			continue

		t.ok(not hs.has("pending"), "%s: a lived house is not pending" % tag)
		for key in ["door_inside_anchor", "entry_anchor", "hearth_anchor"]:
			t.ok(str(hs.house.get(key, "")) != "", "%s: the house names its %s" % [tag, key])
		for key in ["door_inside_anchor", "entry_anchor", "hearth_anchor"]:
			t.ok(not Catalogue.anchor(model, str(hs.house.get(key, ""))).is_empty(), "%s: anchor %s exists" % [tag, hs.house.get(key, "")])
		for key in ["bench_1", "smoke_vent"]:
			t.ok(not Catalogue.anchor(model, key).is_empty(), "%s: the house has %s" % [tag, key])

		var half: Vector2 = Fixture.house_half(model)
		t.ok(half.x > 2.0 and half.y > 3.0, "%s: the house has an envelope (%.1f x %.1f m)" % [tag, half.x * 2.0, half.y * 2.0])
		var bed_anchor: Vector3 = Catalogue.anchor(model, "bench_1").pos
		var bed_pos := Vector2(float(hs.bed.pos[0]), float(hs.bed.pos[2]))
		t.ok(Vector2(bed_anchor.x, bed_anchor.z).distance_to(bed_pos) < 0.02, "%s: the bed stands at bench_1" % tag)
		t.ok(absf(float(hs.bed.pos[1]) - bed_anchor.y) < 0.02, "%s: the bed lies on the bench top (y %.2f)" % [tag, bed_anchor.y])
		t.ok(absf(float(hs.bed.yaw_deg) - 90.0) < 1e-6, "%s: the bed lies along the bench (yaw 90)" % tag)
		t.eq(str(hs.bed.model), "SLEEP-001/bed_straw", "%s: the straw bed is used" % tag)
		var foot := bed_footprint(bed_pos, float(hs.bed.yaw_deg), bed_half)
		var foot_inside := true
		for c in foot:
			foot_inside = foot_inside and inside_half(c, half)
		t.ok(foot_inside, "%s: the whole bed lies inside the house envelope" % tag)
		# control: the same bed one metre south falls outside the back of the house
		var moved := bed_footprint(bed_pos + Vector2(0.0, 10.0), float(hs.bed.yaw_deg), bed_half)
		var moved_inside := true
		for c in moved:
			moved_inside = moved_inside and inside_half(c, half)
		t.ok(not moved_inside, "%s: control: a moved bed is caught by the envelope check" % tag)

		var stand := sleeper_origin(bed_pos, float(hs.bed.yaw_deg), sleeper_local)
		t.ok(inside_half(stand, half), "%s: the sleeper stands inside the house" % tag)
		var d_bed := Fixture.poly_dist(foot, stand)
		t.ok(d_bed > 0.02, "%s: the sleeper stands beside the bed, not in it (%.2f m)" % [tag, d_bed])
		var door: Vector3 = Catalogue.anchor(model, str(hs.house.door_inside_anchor)).pos
		t.ok(Fixture.seg_poly_dist(stand, Vector2(door.x, door.z), foot) > 0.02, "%s: the walk to the door does not cross the bed" % tag)
		var walk_inside := true
		for k in range(11):
			walk_inside = walk_inside and inside_half(stand.lerp(Vector2(door.x, door.z), float(k) / 10.0), half)
		t.ok(walk_inside, "%s: the walk to the door stays inside the house" % tag)

		# The sunken house's ramp: three 0.20 m treads from the yard (0) to the pit floor (-0.60).
		var facts: Dictionary = Fixture.model_meta(model).get("geometry_facts_R", {})
		var treads: Array = facts.get("ramp_treads_y", [])
		var floor_y := float(facts.get("pit_floor_y", 0.0))
		t.eq(treads.size(), 3, "%s: the model has three ramp treads" % tag)
		if treads.size() == 3:
			var steps := [absf(float(treads[1]) - float(treads[0])), absf(float(treads[2]) - float(treads[1])), absf(floor_y - float(treads[2]))]
			for step in steps:
				t.ok(float(step) >= 0.15 and float(step) <= 0.23, "%s: ramp step %.2f m is in 0.15-0.23 m" % [tag, step])
		t.ok(absf(floor_y + 0.6) < 1e-6, "%s: the pit floor is 0.60 m below the yard" % tag)
		var entry: Vector3 = Catalogue.anchor(model, str(hs.house.entry_anchor)).pos
		t.ok(entry.y > -0.02 and door.y < -0.55, "%s: the yard entry and the pit door sit at their own levels" % tag)

		var refs: Array[String] = [str(hs.bed.model), str(hs.walker), str(hs.sleeper)]
		for a in hs.get("animals", []):
			refs.append(str(a.asset))
		for ref in refs:
			t.ok(Catalogue.has_model(ref), "%s: the catalogue knows %s" % [tag, ref])
			t.ok(ResourceLoader.exists(Catalogue.path(ref)), "%s: %s imports" % [tag, ref])
		for clip in ["idle", "walk", "rest"]:
			t.ok(Catalogue.clip_lengths(str(hs.walker)).has(clip), "%s: walker has clip %s" % [tag, clip])
		for clip in ["lie_down", "sleep_lie", "get_up"]:
			t.ok(Catalogue.clip_lengths(str(hs.sleeper)).has(clip), "%s: sleeper has clip %s" % [tag, clip])
		t.ok((hs.get("animals", []) as Array).size() >= 1, "%s: the homestead keeps animals" % tag)

		for animal in hs.get("animals", []):
			var total := 0.0
			for e in animal.cycle:
				total += float(e[1])
				t.ok(Catalogue.clip_lengths(str(animal.asset)).has(str(e[0])), "%s: %s has clip %s" % [tag, animal.asset, e[0]])
			t.ok(total > 0.0 and absf(day / total - roundf(day / total)) < 1e-6, "%s: the %s cycle (%.1f s) divides the %.0f s day" % [tag, animal.asset, total, day])
			var p := Vector2(float(animal.pos[0]), float(animal.pos[2]))
			t.ok(not inside_half(p, PIT_HALF[i] as Vector2), "%s: %s stands outside the sunken pit" % [tag, animal.asset])
			t.ok(not inside_half(p, half), "%s: %s stands in the yard, not in the house" % [tag, animal.asset])
			t.ok(p.y > 0.0, "%s: %s stands beyond the door side" % [tag, animal.asset])

	t.eq(seen_crafts.size(), 4, "the four homesteads use four different crafts")
	t.eq(seen_crafts.get("building", false), true, "the unfinished house carries the building craft")
	quit(t.finish("slav_homesteads"))
