extends SceneTree
## SB-213 (and the registry half of SB-204): the ENE epoch seen by the museum engine. The epoch must load in the registry,
## and the light budget of museum/README.md (at most 8 live lights, 4 on the lower quality; at most 1 shadow, 0 lower) must
## hold for the ENE hearths themselves, from the village overview and from a camera at a house, by day and by night.
## The ENE homesteads are not filed yet (SB-206 is open on main), so the hearths here stand on the ENE houses of the
## village data: the budget is checked on its own, not through a homestead view.
## The count of positional lights in the data is only informative: bronze_late has 26.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Schema = preload("res://museum/core/schema.gd")
const Lighting = preload("res://museum/core/lighting.gd")
const LightView = preload("res://museum/view/light_view.gd")
const TerrainView = preload("res://museum/view/terrain_view.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")

const ENE := "eneolithic"
const DAY := 360.0

## The cameras of the light budget check: the museum's own overview, and one at the acropolis houses.
const VIEWS := {
	"overview": Vector3(0.0, 48.0, 78.0),
	"at a house": Vector3(12.0, 12.5, 22.0),
}

## A copy of a script with one piece of source replaced. Returns null when the piece is not found (the mutation would be void).
func _mutant(path: String, from: String, to: String) -> GDScript:
	var src := FileAccess.get_file_as_string(path)
	if not src.contains(from):
		return null
	var s := GDScript.new()
	s.source_code = src.replace(from, to)
	return s if s.reload() == OK else null

## ENE hearths as core/lighting.gd gives them: a lit door of every house, a hearth inside every occupied one.
static func _hearths(village: Dictionary) -> Array:
	var lights: Array = []
	for h in village.houses:
		var p := Vector3(float(h.pos[0]), float(h.y), float(h.pos[1]))
		lights.append({"pos": p + Vector3(0.0, 1.2, 0.0), "energy": 1.0, "interior": false, "casts": true})
		if bool(h.get("occupied", false)):
			lights.append({"pos": p + Vector3(0.0, 1.0, 0.0), "energy": 1.0, "interior": true, "casts": true})
	return lights

## A light view with one light per ENE hearth, standing in the world as the app's homestead views would leave them.
## `solid`: the lights start visible, as a frame's lights do before the budget has run over them.
func _build(lights: Array, parent: Node, solid := false) -> LightView:
	var lv := LightView.new()
	parent.add_child(lv)
	for l in lights:
		var o := OmniLight3D.new()
		lv.add_child(o)
		o.global_position = l.pos
		o.light_energy = float(l.energy)
		o.visible = solid
		lv.entries.append({"light": o, "kind": "hearth" if bool(l.interior) else "fire", "view": null})
	return lv

## What the frame shows after the budget ran: the lights that are on, and those of them with a shadow.
static func _shown(lv: LightView) -> Dictionary:
	var live := 0
	var shadow := 0
	for e in lv.entries:
		var l: OmniLight3D = e.light
		if l.visible and l.light_energy > 0.0:
			live += 1
		if l.visible and l.shadow_enabled:
			shadow += 1
	return {"live": live, "shadow": shadow}

## The light descriptions the budget reads, taken from the view's own lights (as the app takes them each frame).
static func _lights_for(lv: LightView) -> Array:
	var out: Array = []
	for e in lv.entries:
		var l: OmniLight3D = e.light
		out.append({"pos": l.global_position, "energy": l.light_energy, "interior": e.kind == "hearth", "casts": e.kind != "door"})
	return out

## One frame of the budget: what a scene with this lighting limit asks for, and what the frame then shows.
## -> failures against the camera: more lights than asked, more shadows than allowed, or a frame that does not show
## what the budget chose (a light it picked left dark, a shadow it did not pick left on).
static func _frame(L: Variant, lv: LightView, camera: Vector3, live_max: int, shadow_max: int, night: bool) -> Array:
	var b: Dictionary = L.call("budget", _lights_for(lv), camera, live_max, shadow_max if night else 0, false)
	var bad := []
	for i in lv.entries.size():
		lv.entries[i].light.visible = b.live.has(i)
		lv.entries[i].light.shadow_enabled = b.shadow.has(i)
	var got := _shown(lv)
	if int(got.live) > live_max or int(got.shadow) > shadow_max:
		bad.append("shows %d lights and %d shadows (cap %d/%d)" % [int(got.live), int(got.shadow), live_max, shadow_max])
	if int(got.live) != b.live.size() or int(got.shadow) != b.shadow.size():
		bad.append("shows %d lights and %d shadows, the budget asked for %d and %d" % [int(got.live), int(got.shadow), b.live.size(), b.shadow.size()])
	return bad

## The whole day from both cameras: no frame of ENE may break the light budget.
static func _day_failures(L: Variant, lv: LightView, live_max: int, shadow_max: int) -> Array:
	var bad := []
	for vname in VIEWS:
		var cam: Vector3 = VIEWS[vname]
		var x := 0.0
		while x <= DAY:
			var night := not (x > 0.25 * DAY and x < 0.75 * DAY)      # night keeps the shadows on
			var f := _frame(L, lv, cam, live_max, shadow_max, night)
			if not f.is_empty():
				bad.append("%s at t=%.0f: %s" % [vname, x, "; ".join(f)])
				break
			x += 15.0
	return bad

## WCAG 2.1 contrast ratio of two sRGB colours (1 : 1 to 21 : 1).
static func _contrast(a: Color, b: Color) -> float:
	var la := _luminance(a)
	var lb := _luminance(b)
	return (maxf(la, lb) + 0.05) / (minf(la, lb) + 0.05)

static func _luminance(c: Color) -> float:
	return 0.2126 * _linear(c.r) + 0.7152 * _linear(c.g) + 0.0722 * _linear(c.b)

static func _linear(v: float) -> float:
	return v / 12.92 if v <= 0.04045 else pow((v + 0.055) / 1.055, 2.4)

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var reg: Dictionary = Schema.load_json("res://museum/data/periods/index.json")
	# the epoch loads and stands in the registry (SB-204 planned it; the engine has to carry it now)
	t.ok(reg.epochs.has(ENE), "the registry lists the ENE epoch")
	var all := Fixture.load_all(self, ENE)
	t.eq(all.errors.size(), 0, "the ENE epoch loads without errors %s" % [all.errors])
	t.eq(str(all.period.id), ENE, "the ENE manifest is the one that loaded")
	t.eq(all.village.houses.size(), 8, "the ENE village has its eight houses")
	t.eq(int(all.period.day_length_s), int(DAY), "the ENE day is the day these checks assume (360 s)")
	t.eq(all.occupied.keys().size(), int(all.period.homesteads.size()), "every ENE homestead of the manifest is staffed")

	# the hearths of ENE: a door per house and a hearth per occupied one, more lights than the budget may show at once
	var lights := _hearths(all.village)
	var occupied := 0
	for h in all.village.houses:
		if bool(h.get("occupied", false)):
			occupied += 1
	t.ok(occupied <= 5, "at most five occupied houses (%d, S4)" % occupied)
	t.eq(lights.size(), all.village.houses.size() + occupied, "ENE hearths: a door per house, a hearth per occupied one (%d)" % lights.size())
	t.ok(lights.size() > Lighting.PER_OBJECT_LIMIT, "ENE has more positional lights in its data (%d) than the cap (%d): the cap matters" % [lights.size(), Lighting.PER_OBJECT_LIMIT])

	# the budget holds for ENE: 8 lights and 1 shadow higher, 4 and 0 lower, day and night, both cameras
	var world := Node3D.new()
	root.add_child(world)
	for q in ["high", "low"]:
		var live_max := int(Lighting.QUALITY[q].live)
		var shadow_max := int(Lighting.QUALITY[q].shadows)
		var lv := _build(lights, world)
		t.eq(_day_failures(Lighting, lv, live_max, shadow_max), [], "%s: the ENE light budget holds from the overview and from a house, all day (8/4 lights, 1/0 shadows)" % q)
		# at night at a house both caps are reached: the budget is not held by having too few lights on
		t.eq(_frame(Lighting, lv, VIEWS["at a house"], live_max, shadow_max, true), [], "%s: at night at a house the ENE scene shows exactly %d lights and %d shadows" % [q, live_max, shadow_max])
		var got := _shown(lv)
		t.eq([int(got.live), int(got.shadow)], [live_max, shadow_max], "%s: at night at a house the ENE frame is full (%d/%d)" % [q, live_max, shadow_max])
		# the houses cut away is the other extreme: still no more than the cap
		t.eq(_frame(Lighting, lv, VIEWS["overview"], live_max, shadow_max, true), [], "%s: with the houses cut away the ENE scene stays within the budget" % q)
		world.remove_child(lv)
		lv.free()

	# The mutant the card asks for ("the cap of 8 removed, or a shadow on the lower quality"): a shadow on the lower
	# quality must break the check. A loaded copy of core/lighting.gd keeps the preloaded original's fields until its first
	# call compiles it, so this copy is asked once on a scene where no shadow is allowed anyway, then judged on ENE.
	var unshadowed := _mutant("res://museum/core/lighting.gd", "var shadowed := bool(lights[i].get(\"casts\", false)) and shadow.size() < shadow_max", "var shadowed := bool(lights[i].get(\"casts\", false))")
	t.ok(unshadowed != null, "the shadow line of core/lighting.gd is where the mutant expects it")
	if unshadowed != null:
		unshadowed.call("budget", _lights_for(_build(lights, world, true)), VIEWS["overview"], 1, 1, false)
		var lvs := _build(lights, world, true)
		t.ok(not _day_failures(unshadowed, lvs, int(Lighting.QUALITY.low.live), int(Lighting.QUALITY.low.shadows)).is_empty(), "mutant: a shadow on the lower quality breaks the ENE check")
		world.remove_child(lvs)
		lvs.free()
	# the positive control: the unmutated budget passes the very check the mutants fail
	var lvc := _build(lights, world, true)
	t.eq(_day_failures(Lighting, lvc, int(Lighting.QUALITY.low.live), int(Lighting.QUALITY.low.shadows)), [], "control: the unmutated budget passes the ENE check the mutants fail")
	world.remove_child(lvc)
	lvc.free()

	# the ground draws the ENE paths, whose records wrap the points ({points, kind}: high_medieval and eneolithic);
	# bronze_late and hallstatt_c still give a bare list, and both must draw (SB-213 found the record shape unhandled)
	t.ok(all.village.paths[0] is Dictionary and all.village.paths[0].has("points"), "ENE paths are records around their points")
	var tv := TerrainView.new()
	root.add_child(tv)
	tv.build(all.terrain, all.village)
	var ribbons := 0
	for child in tv.get_children():
		if child is MeshInstance3D and (child as MeshInstance3D).mesh != null:
			ribbons += 1
	t.ok(ribbons >= 3, "the ENE ground builds its paths and stream (%d surfaces)" % ribbons)
	tv.queue_free()
	for other in ["bronze_late", "hallstatt_c", "high_medieval"]:
		var w := Fixture.load_all(self, other)
		t.ok(w.get("loaded", false), "%s loads" % other)
		var tv2 := TerrainView.new()
		root.add_child(tv2)
		tv2.build(w.terrain, w.village)
		var n := 0
		for child in tv2.get_children():
			if child is MeshInstance3D:
				n += 1
		t.ok(n >= 3, "%s: the ground draws its paths and stream too (%d surfaces)" % [other, n])
		tv2.queue_free()

	# the LBA epoch and its ground are untouched by ENE: the same bytes as before this branch
	const SHA := {
		"res://museum/data/periods/bronze_late.json": "8430047306a5dcf59c0bef8e31bae293325ceb72342e4c4783705da478293e52",
		"res://museum/data/villages/breznice-terrain.json": "28de1c37ae05dcfe06614e6b35282c6ebdcb740f6ae8219d79424850b89b1822",
	}
	for path in SHA:
		t.eq(FileAccess.get_sha256(path), SHA[path], "%s is unchanged by the ENE epoch (sha256)" % path.get_file())

	# the ENE epoch's own words: a hypothetical, composed reconstruction in both languages, and no claim about a real site
	var label: Dictionary = all.period.label
	var note: Dictionary = all.period.class_note
	for lang in ["cs", "en"]:
		t.ok(str(label.get(lang, "")) != "", "%s: the epoch has its label" % lang)
		var text := str(note.get(lang, "")).to_lower()
		t.ok(text != "", "%s: the epoch has its class note" % lang)
		t.ok(text.contains("hypothetical") or text.contains("hypotetick"), "%s: the class note calls the reconstruction hypothetical" % lang)
		t.ok(text.contains("composed") or text.contains("složen"), "%s: the class note calls the reconstruction composed" % lang)
		t.ok(text.contains("museum terrain") or text.contains("terén muzea"), "%s: the class note says the terrain is the museum's" % lang)
		t.ok(not text.contains("březnice u bechyně") and not text.contains("breznice u bechyn"), "%s: the class note makes no claim about a real site" % lang)

	# the epoch switch's label on a phone: the button text against the panel it sits on, WCAG contrast at least 4.5 : 1
	# (the dock's panel is the theme's panel style, its buttons take the theme's font colours; the labels are the years)
	for fg in [MuseumTheme.BONE, MuseumTheme.STRAW]:
		for bg in [MuseumTheme.INK, MuseumTheme.SOIL]:
			t.ok(_contrast(fg, bg) >= 4.5, "the epoch label (%s) on the panel (%s) reads at %.2f : 1 on a phone" % [fg.to_html(false), bg.to_html(false), _contrast(fg, bg)])

	# the day length of the epoch reaches the soundscape (SB-072): the daily bucket divides the ENE day
	var sound: Dictionary = Schema.load_json("res://museum/data/sound.json")
	for k in sound.one_shots:
		var bucket := float(k.bucket_s)
		t.ok(absf(float(all.period.day_length_s) / bucket - round(float(all.period.day_length_s) / bucket)) < 1e-9, "one-shot %s: its bucket divides the ENE day" % k.id)

	world.free()
	quit(t.finish("ene_epoch"))
