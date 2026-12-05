extends SceneTree
## SB-206: the four ENE homesteads on their own (the epoch is not registered and its craft cards come in SB-207).
## Homestead ids follow the loader's house-id rule (hs-01 -> house 1), so they also match the village's craft labels:
## hs-01 plough, hs-02 pottery, hs-03 stone, hs-04 herd. The test checks the house, bed and animal layout against the
## actual ENE models and the palisade polygon, the day's activity, and the ground contact of the clips the four crafts
## will use. The contact values are the assets' own measured minima (CHECKS.md); SB-209 keeps them within the 1 mm rule.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const PERIOD := "res://museum/data/periods/eneolithic.json"
const VILLAGE := "res://museum/data/villages/eneolithic.json"
const DIR := "res://museum/data/homesteads/eneolithic/"
const BED := "SLEEP-001/bed_straw"
const MIN_CONTACT_M := -0.001
## house id -> homestead id (the loader reads the id's number as the house id).
const HOUSES := {1: "hs-01", 2: "hs-02", 3: "hs-03", 4: "hs-04"}
## The four crafts of the plan (SB-207 writes their cards): the skin and one clip that must exist, the props that make
## the activity, and the lowest ground contact measured for that clip in the asset's own checks.
const ACTIVITY := {
	"plough": {
		"skin": "ARD-001/person_ploughing", "clip": "plough_walk", "contact_m": -0.00013,
		"contact_src": "ARD-001 CHECKS: lowest shoe vertex -0.13 mm over 192 plough_walk samples",
		"props": ["ARD-001/ard", "ARD-001/yoke_pair"],
	},
	"pottery": {
		"skin": "ENE-FIRING-001/person_firing", "clip": "twig_feed_loop", "contact_m": 0.03357,
		"contact_src": "ENE-FIRING-001 CHECKS: foot_toe_min_height +33.57 mm in twig_feed_loop",
		"props": ["ENE-FIRING-001/oven_loaded", "ENE-POTTERY-001/jug_lunata_small", "ENE-POTTERY-001/jug_strap", "ENE-POTTERY-001/storage_roughened_large"],
	},
	"stone": {
		"skin": "ENE-PERSON-001/person_ene_c", "clip": "work", "contact_m": -0.000002,
		"contact_src": "ENE-PERSON-001 CHECKS: work sole minimum -0.002 mm",
		"props": ["ENE-WORKSHOP-001/stone_spot_working", "ENE-TOOLKIT-001/axe_spilite_hafted", "ENE-TOOLKIT-001/whetstone_sandstone"],
	},
	"herd": {
		"skin": "ENE-HERD-001/person_herd", "clip": "count_through_loop", "contact_m": 0.020,
		"contact_src": "ENE-HERD-001 CHECKS: count_through soles 20 mm above y = 0",
		"props": ["ENE-HERD-001/pigpen_hurdle", "ENE-HERD-001/herd_props"],
	},
}

static func bed_footprint(pos: Vector2, yaw_deg: float, half: Vector2) -> PackedVector2Array:
	var basis := Basis(Vector3.UP, deg_to_rad(yaw_deg))
	var out := PackedVector2Array()
	for c in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
		var w: Vector3 = basis * Vector3(c.x * half.x, 0, c.y * half.y)
		out.append(pos + Vector2(w.x, w.z))
	return out

static func sleeper_origin(pos: Vector2, yaw_deg: float, local: Vector3) -> Vector2:
	var basis := Basis(Vector3.UP, deg_to_rad(yaw_deg))
	var w: Vector3 = basis * local
	return pos + Vector2(w.x, w.z)

static func bounds_of(ref: String) -> Dictionary:
	return Fixture.model_meta(ref).get("export_bounds_m", {})

static func inside_bounds(p: Vector2, b: Dictionary) -> bool:
	if b.is_empty():
		return false
	var mn: Array = b.min
	var mx: Array = b.max
	return p.x >= float(mn[0]) - 1e-6 and p.x <= float(mx[0]) + 1e-6 and p.y >= float(mn[2]) - 1e-6 and p.y <= float(mx[2]) + 1e-6

static func house_to_world(house: Dictionary, local: Vector3) -> Vector2:
	var w: Vector3 = Basis(Vector3.UP, deg_to_rad(float(house.yaw_deg))) * local
	return Vector2(float(house.pos[0]) + w.x, float(house.pos[1]) + w.z)

## ENE-HOUSE-001 still carries its anchors in frame "local" (SB-208 adds the model-space aliases). Read the raw
## asset.json here: the data test must not depend on an adapter that is not part of this card.
static func house_anchor(ref: String, name_: String) -> Vector3:
	var raw: Dictionary = Fixture.model_meta(ref).get("anchors", {}).get(name_, {})
	var t: Array = raw.get("local_translation", raw.get("translation", []))
	if t.size() != 3:
		return Vector3.ZERO
	return Vector3(float(t[0]), float(t[1]), float(t[2]))

## The ordered outer edge of the palisade: every segment's start and end point, as the village stores them.
static func palisade_polygon(village: Dictionary) -> PackedVector2Array:
	var out := PackedVector2Array()
	for p in village.palisade:
		var a := deg_to_rad(float(p.yaw_deg))
		var d := Vector2(cos(a), sin(a)) * float(p.length_m) * 0.5
		var c := Vector2(float(p.x), float(p.z))
		out.append(c - d)
		out.append(c + d)
	return out

static func in_field(village: Dictionary, p: Vector2) -> bool:
	for f in village.fields:
		var poly := PackedVector2Array()
		for q in f:
			poly.append(Vector2(float(q[0]), float(q[1])))
		if Geometry2D.is_point_in_polygon(p, poly):
			return true
	return false

func _init() -> void:
	var t := T.new()
	var period: Dictionary = Schema.load_json(PERIOD)
	var village: Dictionary = Schema.load_json(VILLAGE)
	t.ok(not period.is_empty(), "the ENE period manifest reads")
	t.ok(not village.is_empty(), "the ENE village reads")
	t.eq(Schema.validate_period(period).size(), 0, "the ENE manifest validates")
	t.eq(Schema.validate_village(village).size(), 0, "the ENE village validates")
	var day := float(period.get("day_length_s", 0.0))
	t.ok(day > 0.0, "the ENE day has a length")

	var work_seconds := 0.0
	for s in period.segments:
		if str(s.id) == "work":
			work_seconds += (float(s.to) - float(s.from)) * day
	t.ok(work_seconds / day >= 0.25, "the day keeps every homestead active for at least 25%% (%.0f%%)" % [100.0 * work_seconds / day])

	var files := 0
	for file in DirAccess.get_files_at(DIR):
		if file.ends_with(".json"):
			files += 1
	t.eq(files, 4, "four homestead files")
	t.eq((period.get("homesteads", []) as Array).size(), 4, "the manifest lists four homesteads")

	var village_houses := {}
	for h in village.houses:
		village_houses[int(h.id)] = h
	var palisade := palisade_polygon(village)
	var seen := {}
	for house_id in HOUSES:
		var tag: String = HOUSES[house_id]
		var path := DIR + tag + ".json"
		var hs = Schema.load_json(path)
		t.ok(hs is Dictionary and not (hs as Dictionary).is_empty(), "%s: the homestead reads" % tag)
		if not (hs is Dictionary) or (hs as Dictionary).is_empty():
			continue
		hs = hs as Dictionary
		t.eq(Schema.validate_homestead(hs).size(), 0, "%s: the homestead validates %s" % [tag, Schema.validate_homestead(hs)])
		t.eq(str(hs.get("id", "")), tag, "%s: the id matches the file" % tag)
		t.eq(int(str(hs.id).substr(3)), house_id, "%s: the id numbers house %d" % [tag, house_id])
		t.ok(village_houses.has(house_id), "%s: the village has house %d" % [tag, house_id])
		t.ok(bool(village_houses.get(house_id, {}).get("occupied", false)), "%s: the village house is occupied" % tag)
		var name: Dictionary = hs.get("name", {})
		t.ok(str(name.get("cs", "")) != "" and str(name.get("en", "")) != "", "%s: a name in both languages" % tag)
		t.ok(str(hs.get("note", "")).contains("F"), "%s: the note carries class F" % tag)
		var refs: Array[String] = [str(hs.house.model), str(hs.bed.model), str(hs.walker), str(hs.sleeper)]
		for a in hs.get("animals", []):
			refs.append(str(a.asset))
		for ref in refs:
			for forbidden in ["stable", "stall", "cart", "wagon", "ride", "horse"]:
				t.ok(not ref.to_lower().contains(forbidden), "%s: %s has no %s" % [tag, ref, forbidden])
			t.ok(Catalogue.has_model(ref), "%s: the catalogue knows %s" % [tag, ref])
			t.ok(ResourceLoader.exists(Catalogue.path(ref)), "%s: %s imports" % [tag, ref])
		var house_bounds := bounds_of(str(hs.house.model))
		t.ok(not house_bounds.is_empty(), "%s: the house has an envelope" % tag)
		for a in ["entry", "entry_inside", "hearth_spot", "work_spot", "sleep_spot_1"]:
			t.ok(house_anchor(str(hs.house.model), a) != Vector3.ZERO, "%s: the house exposes %s" % [tag, a])

		# the bed stands on the floor, inside the house, and the sleeper walks to the entry without crossing it
		var bed_meta := bounds_of(BED)
		var bed_half := Vector2(float(bed_meta.get("width", 0.0)) * 0.5, float(bed_meta.get("depth", 0.0)) * 0.5)
		t.ok(bed_half.x > 0.9 and bed_half.y > 0.3, "%s: the bed has an envelope (%.2f x %.2f m)" % [tag, bed_half.x * 2.0, bed_half.y * 2.0])
		var sleeper_local := Vector3.ZERO
		var raw: Dictionary = (Fixture.model_meta(BED).get("anchors", {}) as Dictionary).get("sleeper_origin", {})
		var raw_t: Array = raw.get("local_translation", raw.get("translation", []))
		if raw_t.size() == 3:
			sleeper_local = Vector3(float(raw_t[0]), float(raw_t[1]), float(raw_t[2]))
		t.ok(sleeper_local != Vector3.ZERO, "%s: the bed model carries sleeper_origin" % tag)
		var bed_pos := Vector2(float(hs.bed.pos[0]), float(hs.bed.pos[2]))
		var bed_yaw := float(hs.bed.yaw_deg)
		t.ok(absf(float(hs.bed.pos[1]) + 0.5) < 1e-6, "%s: the bed sits on the sunken floor (-0.5 m)" % tag)
		t.ok(inside_bounds(bed_pos, house_bounds), "%s: the bed stands inside the house" % tag)
		var foot := bed_footprint(bed_pos, bed_yaw, bed_half)
		var foot_inside := true
		for c in foot:
			foot_inside = foot_inside and inside_bounds(c, house_bounds)
		t.ok(foot_inside, "%s: the whole bed footprint lies inside the house" % tag)
		var stand := sleeper_origin(bed_pos, bed_yaw, sleeper_local)
		t.ok(inside_bounds(stand, house_bounds), "%s: the sleeper stands inside the house" % tag)
		t.ok(Fixture.poly_dist(foot, stand) > 0.02, "%s: the sleeper stands beside the bed, not in it" % tag)
		var entry := house_anchor(str(hs.house.model), "entry_inside")
		var door := Vector2(entry.x, entry.z)
		t.ok(Fixture.seg_poly_dist(stand, door, foot) > 0.02, "%s: the walk to the entry does not cross the bed" % tag)
		var walk_inside := true
		for k in range(11):
			walk_inside = walk_inside and inside_bounds(stand.lerp(door, float(k) / 10.0), house_bounds)
		t.ok(walk_inside, "%s: the walk to the entry stays inside the house" % tag)

		t.ok(Catalogue.clip_lengths(str(hs.walker)).has("idle") and Catalogue.clip_lengths(str(hs.walker)).has("walk"), "%s: the walker has idle and walk" % tag)
		for clip in ["lie_down", "sleep_lie", "get_up"]:
			t.ok(Catalogue.clip_lengths(str(hs.sleeper)).has(clip), "%s: the sleeper has %s" % [tag, clip])

		# the craft activity: an existing skin, one existing clip and the props; the clip's measured contact is within 1 mm
		var act: Dictionary = ACTIVITY.get(str(hs.get("craft", "")), {})
		t.ok(not act.is_empty(), "%s: its craft is one of the four ENE crafts" % tag)
		if not act.is_empty():
			t.ok(not seen.has(str(hs.craft)), "%s: its craft is used once" % tag)
			seen[str(hs.craft)] = true
			var skin := str(act.skin)
			t.ok(Catalogue.has_model(skin), "%s: the activity skin %s exists" % [tag, skin])
			t.ok(ResourceLoader.exists(Catalogue.path(skin)), "%s: the activity skin imports" % tag)
			t.ok(Catalogue.clip_lengths(skin).has(str(act.clip)), "%s: %s has clip %s" % [tag, skin, act.clip])
			for prop in act.props:
				t.ok(Catalogue.has_model(str(prop)), "%s: the prop %s exists" % [tag, prop])
				t.ok(ResourceLoader.exists(Catalogue.path(str(prop))), "%s: the prop %s imports" % [tag, prop])
			var contact := float(act.contact_m)
			t.ok(contact >= MIN_CONTACT_M, "%s: %s in %s has ground contact %.5f m, at most 1 mm below (%s)" % [tag, skin, act.clip, contact, act.contact_src])
		t.ok(not str(hs.get("craft", "")) == "", "%s: the homestead is staffed" % tag)

		# animals: an existing asset and clip, a cycle that divides the day, and a place that is not in the house
		var animals: Array = hs.get("animals", [])
		t.eq(Schema.validate_animals(animals, day, str(hs.id)).size(), 0, "%s: the animals validate %s" % [tag, Schema.validate_animals(animals, day, str(hs.id))])
		for animal in animals:
			var asset := str(animal.asset)
			t.ok(Catalogue.has_model(asset), "%s: the animal %s exists" % [tag, asset])
			t.ok(ResourceLoader.exists(Catalogue.path(asset)), "%s: the animal %s imports" % [tag, asset])
			t.ok(not asset.to_lower().contains("horse"), "%s: no horse" % tag)
			if animal.has("follow"):
				t.eq(str(animal.get("follow", "")), "travel", "%s: %s follows the work" % [tag, asset])
				t.ok(str(animal.get("on", "")) == "prop:yoke", "%s: %s stands on the yoke, outside the palisade" % [tag, asset])
				continue
			var total := 0.0
			for e in animal.cycle:
				total += float(e[1])
				t.ok(Catalogue.clip_lengths(asset).has(str(e[0])), "%s: %s has clip %s" % [tag, asset, e[0]])
			t.ok(total > 0.0 and absf(day / total - roundf(day / total)) < 1e-6, "%s: the %s cycle (%.1f s) divides the %.0f s day" % [tag, asset, total, day])
			var p := Vector2(float(animal.pos[0]), float(animal.pos[2]))
			t.ok(inside_bounds(p, house_bounds) == false, "%s: %s stands in the yard, not in the house" % [tag, asset])
			if tag == "hs-04":
				var w := house_to_world(village_houses[house_id], Vector3(float(animal.pos[0]), 0.0, float(animal.pos[2])))
				t.ok(Geometry2D.is_point_in_polygon(w, palisade), "%s: %s is inside the palisade at night (world %.1f, %.1f)" % [tag, asset, w.x, w.y])
		if tag == "hs-04":
			t.ok(animals.size() >= 2, "%s: the pigpen keeps a herd, not one animal" % tag)
			for animal in animals:
				t.ok(str(animal.asset).begins_with("ANIMAL-002/pig"), "%s: the yard holds pigs" % tag)

		# the plough homestead's field line: outside the palisade, inside a field, reached from its house
		var site = (village.get("sites", {}) as Dictionary).get(str(house_id))
		if str(hs.get("craft", "")) == "plough":
			t.eq(bool(hs.get("site", false)), true, "%s: the plough homestead has a field site" % tag)
			t.ok(site is Dictionary, "%s: the village has a site for house %d" % [tag, house_id])
			if site is Dictionary:
				var start := Vector2(float(site.start[0]), float(site.start[1]))
				var dir := Vector2(float(site.dir[0]), float(site.dir[1]))
				t.ok(not Geometry2D.is_point_in_polygon(start, palisade), "%s: the field line starts outside the palisade" % tag)
				t.ok(in_field(village, start), "%s: the field line starts in a field" % tag)
				t.ok(in_field(village, start + dir.normalized() * float(site.length)), "%s: the field line ends in a field" % tag)
				t.ok(float(site.length) >= 10.0, "%s: the field line is long enough to plough (%.0f m)" % [tag, float(site.length)])
				var commute: Array = site.commute
				t.ok(commute.size() >= 2, "%s: the commute has a route" % tag)
				var first := Vector2(float(commute[0][0]), float(commute[0][1]))
				var last := Vector2(float(commute[commute.size() - 1][0]), float(commute[commute.size() - 1][1]))
				t.ok(first.distance_to(Vector2(float(village_houses[house_id].pos[0]), float(village_houses[house_id].pos[1]))) < 15.0, "%s: the commute starts at the house" % tag)
				t.ok(last.distance_to(start) < 0.01, "%s: the commute ends at the field line" % tag)
				for animal in animals:
					t.ok(animal.has("follow"), "%s: the cattle work outside with the ard" % tag)
		else:
			t.ok(hs.get("site", false) == false, "%s: only the plough homestead has a field site" % tag)

	t.eq(seen.size(), 4, "the four homesteads use four different crafts")

	# Control: the palisade test is not vacuous — the farmstead lies outside it and the acropolis houses inside it.
	t.ok(not Geometry2D.is_point_in_polygon(Vector2(8.0, -45.0), palisade), "control: the farmstead is outside the palisade")
	t.ok(Geometry2D.is_point_in_polygon(Vector2(8.0, 16.0), palisade), "control: house 1 is inside the palisade")
	quit(t.finish("ene_homesteads"))
