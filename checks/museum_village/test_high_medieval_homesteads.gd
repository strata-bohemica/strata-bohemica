extends SceneTree
## SB-168: the eight MED homesteads on their own (the epoch is not registered yet; the craft cards come in
## SB-169). Every homestead is checked structurally against the house adapter: the models exist, the bed stands
## inside the living room and the sleeper walks to the door without crossing it, and every animal cycle divides
## the day. The full VillageLoader path is deliberately not used here, because it would need the SB-169 crafts.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const PERIOD := "res://museum/data/periods/high_medieval.json"
const VILLAGE := "res://museum/data/villages/high_medieval.json"
const DIR := "res://museum/data/homesteads/high_medieval/"
const HOUSE := "MED-FARMHOUSE-001/farmhouse_three_part"
const BED := "SLEEP-001/bed_straw"
## The eight crafts SB-164 keeps for MED and SB-169 will write as cards (one per homestead).
const CRAFTS := ["ploughing", "threshing", "milking", "spinning", "weaving", "woodworking", "cooking", "hide"]
## Inner half-extents of the house envelope, a little inside the export bounds (x 4.16, z 8.05), so a prop or a
## walk that touches the wall fails. R: the export bounds include the roof overhang.
const INNER_X := 3.81
const INNER_Z := 7.70

## Bed footprint in the house frame: the SLEEP-001 bed model's bounds turned by the bed yaw.
static func bed_footprint(pos: Vector2, yaw_deg: float, half: Vector2) -> PackedVector2Array:
	var basis := Basis(Vector3.UP, deg_to_rad(yaw_deg))
	var out := PackedVector2Array()
	for c in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
		var w: Vector3 = basis * Vector3(c.x * half.x, 0, c.y * half.y)
		out.append(pos + Vector2(w.x, w.z))
	return out

## The sleeper's standing point: bed * sleeper_origin (the bed model's own anchor).
static func sleeper_origin(pos: Vector2, yaw_deg: float, local: Vector3) -> Vector2:
	var basis := Basis(Vector3.UP, deg_to_rad(yaw_deg))
	var w: Vector3 = basis * local
	return pos + Vector2(w.x, w.z)

static func inside(p: Vector2) -> bool:
	return absf(p.x) <= INNER_X + 1e-6 and absf(p.y) <= INNER_Z + 1e-6

func _init() -> void:
	var t := T.new()
	var period: Dictionary = Schema.load_json(PERIOD)
	var village: Dictionary = Schema.load_json(VILLAGE)
	t.ok(not period.is_empty(), "the MED period manifest reads")
	t.ok(not village.is_empty(), "the MED village reads")
	var day := float(period.get("day_length_s", 0.0))
	t.ok(day > 0.0, "the MED day has a length")

	var house_half: Vector2 = Fixture.house_half(HOUSE)
	t.ok(house_half.x > 3.0 and house_half.y > 7.0, "the MED house has an envelope (%.1f x %.1f m)" % [house_half.x * 2.0, house_half.y * 2.0])
	var bed_meta: Dictionary = Fixture.model_meta(BED)
	var bed_half := Vector2(float(bed_meta.get("export_bounds_m", {}).get("width", 0.0)) * 0.5, float(bed_meta.get("export_bounds_m", {}).get("depth", 0.0)) * 0.5)
	t.ok(bed_half.x > 0.9 and bed_half.y > 0.3, "the bed has an envelope (%.2f x %.2f m)" % [bed_half.x * 2.0, bed_half.y * 2.0])
	var sleeper_local := Vector3.ZERO
	var raw: Dictionary = (bed_meta.get("anchors", {}) as Dictionary).get("sleeper_origin", {})
	var raw_t: Array = raw.get("local_translation", raw.get("translation", []))
	if raw_t.size() == 3:
		sleeper_local = Vector3(float(raw_t[0]), float(raw_t[1]), float(raw_t[2]))
	t.ok(sleeper_local != Vector3.ZERO, "the bed model carries sleeper_origin")

	var door: Vector3 = Catalogue.anchor(HOUSE, "door_inside").get("pos", Vector3.ZERO)
	t.ok(door != Vector3.ZERO, "the house adapter exposes door_inside")
	for a in ["entry", "bed", "hearth_spot", "cook_stand"]:
		t.ok(not Catalogue.anchor(HOUSE, a).is_empty(), "the house adapter exposes %s" % a)
	var bed_anchor: Vector3 = Catalogue.anchor(HOUSE, "bed").get("pos", Vector3.ZERO)

	var files := 0
	for file in DirAccess.get_files_at(DIR):
		if file.ends_with(".json"):
			files += 1
	t.eq(files, 8, "eight homestead files")
	t.eq((period.get("homesteads", []) as Array).size(), 8, "the manifest lists eight homesteads")

	var village_ids := {}
	for h in village.houses:
		village_ids[int(h.id)] = true
	var seen := {}
	for i in range(1, 9):
		var tag := "hs-%02d" % i
		var path := DIR + tag + ".json"
		var hs = Schema.load_json(path)
		t.ok(hs is Dictionary and not (hs as Dictionary).is_empty(), "%s: the homestead reads" % tag)
		if not (hs is Dictionary) or (hs as Dictionary).is_empty():
			continue
		hs = hs as Dictionary
		t.eq(Schema.validate_homestead(hs).size(), 0, "%s: the homestead validates %s" % [tag, Schema.validate_homestead(hs)])
		t.eq(str(hs.get("id", "")), tag, "%s: the id matches the file" % tag)
		t.ok(village_ids.has(i), "%s: the village has a house %d" % [tag, i])
		t.ok(str(hs.get("craft", "")) in CRAFTS, "%s: its craft is one of the MED eight (%s)" % [tag, hs.get("craft")])
		t.ok(not seen.has(str(hs.get("craft", ""))), "%s: its craft is used once" % tag)
		seen[str(hs.get("craft", ""))] = true
		var name: Dictionary = hs.get("name", {})
		t.ok(str(name.get("cs", "")) != "" and str(name.get("en", "")) != "", "%s: a name in both languages" % tag)
		t.ok(str(hs.get("note", "")).contains("F"), "%s: the note carries class F" % tag)

		var refs: Array[String] = [str(hs.house.model), str(hs.bed.model), str(hs.walker), str(hs.sleeper)]
		for a in hs.get("animals", []):
			refs.append(str(a.asset))
		for ref in refs:
			t.ok(Catalogue.has_model(ref), "%s: the catalogue knows %s" % [tag, ref])
			t.ok(ResourceLoader.exists(Catalogue.path(ref)), "%s: %s imports" % [tag, ref])

		# the bed stands in the living room and the sleeper walks to the door without crossing it
		var bed_pos := Vector2(float(hs.bed.pos[0]), float(hs.bed.pos[2]))
		var bed_yaw := float(hs.bed.yaw_deg)
		t.ok(Vector2(bed_anchor.x, bed_anchor.z).distance_to(bed_pos) < 0.05, "%s: the bed stands at the house's bed anchor (%.2f m off)" % [tag, Vector2(bed_anchor.x, bed_anchor.z).distance_to(bed_pos)])
		var foot := bed_footprint(bed_pos, bed_yaw, bed_half)
		var foot_inside := true
		for c in foot:
			foot_inside = foot_inside and inside(c)
		t.ok(foot_inside, "%s: the whole bed footprint lies inside the living room" % tag)
		var stand := sleeper_origin(bed_pos, bed_yaw, sleeper_local)
		t.ok(inside(stand), "%s: the sleeper stands inside the house" % tag)
		var d_bed := Fixture.poly_dist(foot, stand)
		t.ok(d_bed > 0.02, "%s: the sleeper stands beside the bed, not in it (%.2f m)" % [tag, d_bed])
		var a := stand
		var b := Vector2(door.x, door.z)
		t.ok(Fixture.seg_poly_dist(a, b, foot) > 0.02, "%s: the walk to the door does not cross the bed" % tag)
		var walk_inside := true
		for k in range(11):
			walk_inside = walk_inside and inside(a.lerp(b, float(k) / 10.0))
		t.ok(walk_inside, "%s: the walk to the door stays inside the house" % tag)

		# every animal cycle divides the day and every clip exists
		for animal in hs.get("animals", []):
			var total := 0.0
			for e in animal.cycle:
				total += float(e[1])
				t.ok(Catalogue.clip_lengths(str(animal.asset)).has(str(e[0])), "%s: %s has clip %s" % [tag, animal.asset, e[0]])
			t.ok(total > 0.0 and absf(day / total - roundf(day / total)) < 1e-6, "%s: the %s cycle (%.1f s) divides the %.0f s day" % [tag, animal.asset, total, day])
			var p := Vector2(float(animal.pos[0]), float(animal.pos[2]))
			t.ok(inside(p) == false, "%s: %s stands in the yard, not in the house" % [tag, animal.asset])
			t.ok(p.x > house_half.x and absf(p.y) < 6.0, "%s: %s stands beyond the door side of the house" % [tag, animal.asset])

	t.eq(seen.size(), 8, "the eight homesteads use eight different crafts")

	# Control: the same checks reject a bed that would cross the walk (yaw 0 puts the sleeper on the wrong side).
	var broken := bed_footprint(Vector2(-2.425, 6.3), 0.0, bed_half)
	var broken_stand := sleeper_origin(Vector2(-2.425, 6.3), 0.0, sleeper_local)
	t.ok(Fixture.seg_poly_dist(broken_stand, Vector2(door.x, door.z), broken) <= 0.02, "control: a wrongly turned bed is caught by the walk check")
	quit(t.finish("high_medieval_homesteads"))
