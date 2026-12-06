extends SceneTree
## SB-016: the year is a pure function of time (core/season.gd). It wraps, stays continuous, gives four seasons and
## the calculated sun path, changes the fields and the leaves, and leaves the day's own cycles (fire, animals) alone.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Season = preload("res://museum/core/season.gd")
const Lighting = preload("res://museum/core/lighting.gd")
const Animals = preload("res://museum/core/animals.gd")
const VillageView = preload("res://museum/view/village_view.gd")

const DAY := 360.0
const YEAR := Season.YEAR_DAYS * DAY

func _mutant(path: String, pairs: Array) -> GDScript:
	var src := FileAccess.get_file_as_string(path)
	for p in pairs:
		if not src.contains(p[0]):
			return null
		src = src.replace(p[0], p[1])
	var s := GDScript.new()
	s.source_code = src
	return s if s.reload() == OK else null

func _snapshot(S: Variant, t: float) -> Array:
	var out: Array = [S.phase(t, DAY), S.season(t, DAY), S.value(t, DAY), S.noon_altitude(t, DAY), S.daylight_hours(t, DAY),
		S.elevation(t, DAY), S.daylight(t, DAY), S.snow_cover(t, DAY)]
	for k in 3:
		out.append(S.field_state(t, k, DAY))
	return out

func _same(a: Array, b: Array, tol := 0.0) -> bool:
	if a.size() != b.size():
		return false
	for i in a.size():
		if a[i] is String or b[i] is String:
			if str(a[i]) != str(b[i]):
				return false
		elif absf(float(a[i]) - float(b[i])) > tol:
			return false
	return true

## -> failures of the year guards against `S` (the shipped season script or a mutant).
func _season_failures(S: Variant, quiet := false) -> int:
	var t := T.new()
	t.quiet = quiet
	var times: Array[float] = []
	for k in range(240):
		times.append(fposmod(k * 97.77, YEAR * 2.0) - 400.0)
	var first := {}
	for x in times:
		first[x] = _snapshot(S, x)
	var impure := 0
	var rev := times.duplicate()
	rev.reverse()
	for x in times + rev:
		if not _same(_snapshot(S, x), first[x], 1e-9):
			impure += 1
	t.eq(impure, 0, "same t gives the same year, evaluated again, backwards and in any order")
	# the year wraps: the same phase, season, sun and fields a year later
	var wrap_bad := 0
	for x in times:
		if not _same(_snapshot(S, x + YEAR), first[x], 1e-9):
			wrap_bad += 1
	t.eq(wrap_bad, 0, "the year wraps after %d days" % Season.YEAR_DAYS)
	# continuity: the annual phase and the sun never jump; the phase is a circle, so compare the shorter way round
	var worst_phase := 0.0
	var worst_elev := 0.0
	var worst_light := 0.0
	var x := -YEAR
	var prev_phase := float(S.phase(x, DAY))
	var prev_e := float(S.elevation(x, DAY))
	var prev_d := float(S.daylight(x, DAY))
	var step := 0.05
	while x < YEAR:
		x += step
		var p := float(S.phase(x, DAY))
		var d := absf(p - prev_phase)
		d = minf(d, 1.0 - d)
		worst_phase = maxf(worst_phase, d)
		worst_elev = maxf(worst_elev, absf(float(S.elevation(x, DAY)) - prev_e))
		worst_light = maxf(worst_light, absf(float(S.daylight(x, DAY)) - prev_d))
		prev_phase = p
		prev_e = float(S.elevation(x, DAY))
		prev_d = float(S.daylight(x, DAY))
	t.ok(worst_phase < 0.0001, "the annual phase is continuous over two years (max step %.6f)" % worst_phase)
	t.ok(worst_elev < 0.05, "the sun's elevation has no jump (max step %.4f)" % worst_elev)
	t.ok(worst_light < 0.05, "daylight has no jump (max step %.4f)" % worst_light)
	return t.failures.size()

func _initialize() -> void:
	await process_frame
	var t := T.new()
	t.eq(_season_failures(Season), 0, "the year guards pass on the shipped season")
	var path := "res://museum/core/season.gd"
	var mutant := _mutant(path, [["const YEAR_DAYS", "static var _calls := 0\nconst YEAR_DAYS"],
		["static func phase(t: float, day_length: float = 360.0) -> float:\n\treturn fposmod(t / year_length(day_length), 1.0)",
			"static func phase(t: float, day_length: float = 360.0) -> float:\n\t_calls += 1\n\treturn fposmod(t / year_length(day_length) + 0.001 * (_calls % 2), 1.0)"]])
	t.ok(mutant != null, "mutant 'a counter between calls (hidden state)' applies")
	if mutant != null:
		t.ok(_season_failures(mutant, true) > 0, "mutant 'a counter between calls (hidden state)' is caught")

	# four seasons, evenly spaced, all present in one year
	var seen := {}
	for k in 400:
		seen[Season.season(float(k) * YEAR / 400.0, DAY)] = true
	t.eq(seen.size(), 4, "four seasons in a year (%s)" % [seen.keys()])
	t.eq(Season.season(0.0, DAY), "spring", "phase 0 is spring")
	t.eq(Season.season(0.25 * YEAR, DAY), "summer", "phase 0.25 is summer")
	t.eq(Season.season(0.5 * YEAR, DAY), "autumn", "phase 0.5 is autumn")
	t.eq(Season.season(0.75 * YEAR, DAY), "winter", "phase 0.75 is winter")

	# the calculated sun path for about 49 N, used as a target (not a source)
	var summer := 0.25 * YEAR
	var winter := 0.75 * YEAR
	t.ok(absf(Season.noon_altitude(summer, DAY) - 64.0) < 0.5, "summer noon is ~64 degrees (%.1f)" % Season.noon_altitude(summer, DAY))
	t.ok(absf(Season.noon_altitude(winter, DAY) - 18.0) < 0.5, "winter noon is ~18 degrees (%.1f)" % Season.noon_altitude(winter, DAY))
	t.ok(absf(Season.daylight_hours(summer, DAY) - 16.0) < 0.1, "summer day is ~16 h (%.2f)" % Season.daylight_hours(summer, DAY))
	t.ok(absf(Season.daylight_hours(winter, DAY) - 8.0) < 0.1, "winter day is ~8 h (%.2f)" % Season.daylight_hours(winter, DAY))
	t.ok(absf((Season.sunset(summer, DAY) - Season.sunrise(summer, DAY)) * 24.0 - 16.0) < 0.1, "the sunrise-to-sunset span is the daylight length")
	t.ok(absf(Season.elevation(summer + 0.5 * DAY, DAY) - 1.0) < 1e-6, "the sun is at its highest at noon")
	t.ok(absf(Season.elevation(summer + Season.sunrise(summer, DAY) * DAY, DAY)) < 0.01, "the sun is on the horizon at sunrise")
	var ls := Lighting.base(summer + 0.5 * DAY, DAY, 1.0)
	var lw := Lighting.base(winter + 0.5 * DAY, DAY, 0.0)
	t.ok(absf(float(ls.sun_pitch_deg) + 64.0) < 0.5, "the light puts the summer noon sun at ~64 degrees (%.1f)" % -float(ls.sun_pitch_deg))
	t.ok(absf(float(lw.sun_pitch_deg) + 18.0) < 0.5, "the light puts the winter noon sun at ~18 degrees (%.1f)" % -float(lw.sun_pitch_deg))

	# fields: all six states appear over the year; winter is fallow, summer has green and ripe
	var states := {}
	var winter_states := {}
	for k in 400:
		var x := float(k) * YEAR / 400.0
		var s := Season.field_state(x, 0, DAY)
		states[s] = true
		if Season.season(x, DAY) == "winter":
			winter_states[s] = true
	t.eq(states.size(), 6, "the fields pass through six states (%s)" % [states.keys()])
	t.eq(winter_states.keys(), ["fallow"], "in winter the fields are fallow")
	for s in states:
		t.ok(s in Season.FIELD_STATES, "field state '%s' is known" % s)

	# leaves: four distinct tints; winter is bare, summer full; the hazel loses more in autumn than the oak
	var tints := {}
	for s in Season.SEASONS:
		tints[Season.foliage_tint(s, "oak_summer").to_html(false)] = true
		t.ok(Season.foliage_density(s, "oak_summer") >= 0.0 and Season.foliage_density(s, "oak_summer") <= 1.0, "%s: leaf density is 0..1" % s)
	t.eq(tints.size(), 4, "the four seasons have four leaf tints")
	t.eq(Season.foliage_density("winter", "oak_summer"), 0.0, "the oak is bare in winter")
	t.eq(Season.foliage_density("summer", "oak_summer"), 1.0, "the oak is full in summer")
	t.ok(Season.foliage_density("autumn", "hazel_leafed") < Season.foliage_density("autumn", "oak_summer"), "the hazel loses its leaves before the oak")
	t.ok(Season.snow_cover(winter, DAY) > 0.9 and Season.snow_cover(summer, DAY) == 0.0 and Season.snow_cover(0.0, DAY) == 0.0,
		"snow lies in midwinter, not in summer or at the spring equinox")

	# the year slider keeps the time of day
	var at := Season.time_at_year(0.4 * DAY, 0.75, DAY)
	t.ok(absf(Season.phase(at, DAY) - 0.75) < 1e-9, "time_at_year sets the annual phase")

	# the day's own cycles still divide the day: fire, hearth and animals repeat a day later
	var bad := 0
	for x in [0.0, 12.3, 0.31 * DAY, 0.72 * DAY, -0.2 * DAY]:
		var f1: Dictionary = Lighting.fire(x, 0.7)
		var f2: Dictionary = Lighting.fire(x + DAY, 0.7)
		if absf(float(f1.energy) - float(f2.energy)) > 1e-9 or (f1.offset as Vector3).distance_to(f2.offset) > 1e-9 or absf(Lighting.hearth(x) - Lighting.hearth(x + DAY)) > 1e-9:
			bad += 1
	t.eq(bad, 0, "fire and hearth repeat a day later")
	var animal := {"asset": "DOG-001/dog", "pos": [0, 0, 0], "cycle": [["idle", 8.0, "loop"]]}
	var lens := {"idle": 2.0}
	var animal_bad := 0
	for x in [0.0, 1.7, 0.4 * DAY, 0.9 * DAY]:
		var a1: Dictionary = Animals.pose_at(animal, x, lens)
		var a2: Dictionary = Animals.pose_at(animal, x + DAY, lens)
		if a1.clip != a2.clip or absf(float(a1.clip_time) - float(a2.clip_time)) > 1e-9:
			animal_bad += 1
	t.eq(animal_bad, 0, "an animal repeats a day later")

	# the view: four ground/field colours, snow whitens the winter ground, and the leaves fall
	var all := Fixture.load_all(self)
	var view := VillageView.new()
	root.add_child(view)
	view.build(all.village, all.terrain, all.occupied, all.pending)
	var poly: Array = all.village.fields[0]
	var centre := Vector2.ZERO
	for q in poly:
		centre += Vector2(float(q[0]), float(q[1]))
	centre /= float(poly.size())
	var h: float = all.terrain.height_at(centre.x, centre.y)
	var n: Vector3 = all.terrain.normal_at(centre.x, centre.y)
	var grounds := {}
	for pair in [["spring", 0.0, 0.0], ["summer", 0.25, 0.0], ["autumn", 0.5, 0.0], ["winter", 0.75, 1.0]]:
		view.apply_season(str(pair[0]), float(pair[1]), float(pair[2]))
		var c: Color = view.terrain_view._ground_color(centre.x, centre.y, h, n, str(pair[0]), float(pair[1]), float(pair[2]))
		grounds[c.to_html(false)] = true
	t.eq(grounds.size(), 4, "the same field has four ground colours over the year")
	var dry: Color = view.terrain_view._ground_color(centre.x, centre.y, h, n, "winter", 0.75, 0.0)
	var snowy: Color = view.terrain_view._ground_color(centre.x, centre.y, h, n, "winter", 0.75, 1.0)
	t.ok(snowy.get_luminance() > dry.get_luminance() + 0.1, "snow whitens the winter ground (%.2f against %.2f)" % [snowy.get_luminance(), dry.get_luminance()])
	var leaf: Dictionary = {}
	for e in view.tree_entries:
		for srf in e.surfaces:
			if bool(srf.leaf):
				leaf = srf
				break
		if not leaf.is_empty():
			break
	t.ok(not leaf.is_empty(), "a tree has leaf surfaces")
	if not leaf.is_empty():
		view.apply_season("summer", 0.25, 0.0)
		var ms: StandardMaterial3D = (leaf.mesh as MeshInstance3D).get_surface_override_material(int(leaf.index))
		var mw: StandardMaterial3D = ms
		view.apply_season("winter", 0.75, 1.0)
		mw = (leaf.mesh as MeshInstance3D).get_surface_override_material(int(leaf.index))
		t.ok(ms != null and mw != null and ms.albedo_color.a > 0.9 and mw.albedo_color.a < 0.01, "leaves are full in summer and gone in winter (%.2f, %.2f)" % [ms.albedo_color.a if ms else -1.0, mw.albedo_color.a if mw else -1.0])
	view.queue_free()
	await process_frame

	quit(t.finish("season"))
