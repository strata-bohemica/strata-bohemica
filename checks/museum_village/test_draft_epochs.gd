extends SceneTree
## SB-364 / T0: every epoch the registry lists as a draft loads without errors, shows all its houses (staffed or pending),
## carries the "in progress" flag in the switch, and is never the default. The expected house counts are the village files'.
## The app also runs in every draft: an epoch with no staffed house still has a day clock, so a frame and a scrub finish.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const App = preload("res://museum/app/museum_village.gd")
## epoch id -> [houses in the village, of them staffed]; a new T0 epoch adds its row here.
const EXPECTED := {
	"eneolithic": [9, 0],
	"early_bronze": [5, 1],
	"la_tene": [3, 0],
	"hillfort_age": [5, 0],
	"roman_period": [3, 0],
	"middle_bronze": [4, 0],
	"late_neolithic": [4, 0],
	"final_eneolithic": [2, 0],
	"migration_period": [2, 0],
	"early_state": [4, 0],
	"late_medieval": [3, 0],
}

## epoch id -> models its empty village must draw (one per building type the plan names; SB-379). Pending homesteads carry them.
const REQUIRED_MODELS := {
	"early_state": ["STATE-CHURCH-001/church_aisleless", "STATE-HOUSE-001/house_official"],
	"eneolithic": ["ENE-HOUSE-001/sunken_4x4_abandoned", "ENE-HOUSE-001/sunken_rockcut", "ENE-HOUSE-002/surface_5x4"],
	"roman_period": ["ROM-HOUSE-001/hut_m_420x340", "ROM-HOUSE-002/house_600x500"],
	"middle_bronze": ["MBA-HOUSE-002/posthut_4x6", "MBA-HOUSE-001/trenchhouse_12x5"],
}

## epoch id -> house ids SB-379 added; each stands on level ground (circle of 3 m, spread <= 0.3 m) at the terrain's height.
const ADDED_BUILDINGS := {"eneolithic": [9], "roman_period": [3], "middle_bronze": [4]}

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var reg: Dictionary = Loader.registry()
	t.eq(Schema.validate_registry(reg).size(), 0, "the registry validates %s" % [Schema.validate_registry(reg)])
	var drafts: Array = reg.get("draft", [])
	var default_id := Epoch.default_id(Loader.epoch_entries(reg))
	t.ok(default_id != "" and not drafts.has(default_id), "the start epoch '%s' is not a draft" % default_id)
	for id in EXPECTED:
		t.ok(drafts.has(id), "%s is listed as a draft" % id)
	for id in drafts:
		t.ok(EXPECTED.has(id), "draft '%s' has a row in this test (house count)" % id)
		var w := Loader.load_all(str(id))
		t.ok(w.loaded and w.errors.is_empty(), "%s loads without errors %s" % [id, w.errors])
		if not w.loaded or not EXPECTED.has(id):
			continue
		var houses: int = w.village.houses.size()
		t.eq([houses, w.occupied.size()], EXPECTED[id], "%s: houses and staffed houses" % id)
		t.eq(w.occupied.size() + w.pending.size(), houses, "%s: every house is drawn, staffed or pending" % id)
		for h in w.pending.values():
			t.ok(h.pending.has("cs") and h.pending.has("en"), "%s %s: the pending reason is in cs and en" % [id, h.id])
	_t0_draws_every_building_type(t)
	_added_buildings_stand_level(t)
	var listed: Array = App.dock_epochs(reg)
	for e in listed:
		t.eq(e.draft, drafts.has(e.id), "the switch flags %s as %s" % [e.id, "draft" if e.draft else "finished"])
	t.eq(listed.size(), reg.epochs.size(), "every registered epoch has a manifest label")
	await _start_ignores_saved_choice(t)
	await _app_runs_in_drafts(t, drafts)
	await _early_bronze_grinding(t)
	quit(t.finish("draft_epochs"))

func _added_buildings_stand_level(t) -> void:
	for id in ADDED_BUILDINGS:
		var w := Loader.load_all(id)
		for house in w.village.houses:
			if not ADDED_BUILDINGS[id].has(int(house.id)):
				continue
			var x := float(house.pos[0])
			var z := float(house.pos[1])
			var spread: float = w.terrain.spread_in_circle(x, z, 3.0)
			t.ok(spread <= 0.3, "%s house %d: terrain spread %.2f m under the plan (<= 0.3)" % [id, int(house.id), spread])
			t.ok(absf(w.terrain.height_at(x, z) - float(house.y)) < 0.05, "%s house %d: y matches the terrain" % [id, int(house.id)])

## T0 draws every building type of REQUIRED_MODELS, as a pending homestead (a house without a homestead file is not drawn).
func _t0_draws_every_building_type(t) -> void:
	for id in REQUIRED_MODELS:
		var w := Loader.load_all(id)
		var models := []
		for h in w.pending.values():
			models.append(h.house.get("model", ""))
		for m in REQUIRED_MODELS[id]:
			t.ok(models.has(m), "%s draws %s (pending homesteads: %s)" % [id, m, models])

## SB-358: the app starts in the oldest finished epoch even when an older build saved another one (nothing reads or writes it).
func _start_ignores_saved_choice(t) -> void:
	var pref := "user://epoch.cfg"
	var had := FileAccess.file_exists(pref)
	var before: PackedByteArray = FileAccess.get_file_as_bytes(pref) if had else PackedByteArray()
	var cfg := ConfigFile.new()
	cfg.set_value("museum", "epoch", "hallstatt_c")
	cfg.save(pref)
	var app = (load("res://museum/app/museum_village.tscn") as PackedScene).instantiate()
	root.add_child(app)
	for i in 3:
		await process_frame
	t.eq(app.epoch_id, Epoch.default_id(Loader.epoch_entries()), "the start epoch is the oldest finished one, not the saved hallstatt_c")
	app.queue_free()
	await process_frame
	if had:
		FileAccess.open(pref, FileAccess.WRITE).store_buffer(before)
	else:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(pref))

## Switch the real app into each draft (an instant transition) and run a frame: _refresh reaches its end (the switch
## shows the draft as current) and scrubbing the day moves the clock, although no house is staffed.
func _app_runs_in_drafts(t, drafts: Array) -> void:
	var app = (load("res://museum/app/museum_village.tscn") as PackedScene).instantiate()
	root.add_child(app)
	for i in 3:
		await process_frame
	app.set_process(false)
	for id in drafts:
		var switched: bool = app.switch_epoch(str(id), 0.0)
		if switched:
			app._apply_transition(1.0)
		t.ok(switched and app.epoch_id == str(id), "the app switches to %s" % id)
		t.eq(app.world.occupied.size(), EXPECTED.get(id, [0, 0])[1], "%s: the app has the expected staffed houses" % id)
		for b in app.epoch_dock.buttons.values():
			b.set_pressed_no_signal(false)
		app._refresh(0.0)
		t.ok(app.epoch_dock.buttons.has(str(id)) and app.epoch_dock.buttons[str(id)].button_pressed, "%s: a frame runs to its end (the switch shows it as current)" % id)
		app.scrub(0.75)
		t.ok(absf(app.DayClock.new(float(app.period.day_length_s)).fraction(app.t) - 0.75) < 1e-6, "%s: scrubbing the day works without a staffed house" % id)
	app.queue_free()
	await process_frame

func _early_bronze_grinding(t) -> void:
	var app = (load("res://museum/app/museum_village.tscn") as PackedScene).instantiate()
	root.add_child(app)
	await process_frame
	app.set_process(false)
	var initial: String = app.epoch_id
	app.switch_epoch("early_bronze", 0.0)
	app._apply_transition(1.0)
	t.ok(app.epoch_dock.buttons["early_bronze"].text.contains("Starší doba bronzová"), "the Czech selector names Early Bronze")
	t.eq(app.focus_ids, [1], "the 21 m longhouse is the sole staffed household")
	app.scrub(0.40)
	var worker: Dictionary = app.world.occupied[1].schedule.state_at(app.t)
	t.eq(worker.phase, "work", "the grinder is at work in the morning")
	t.eq(worker.clip, "grind", "the worker plays the grinding cycle")
	app.select(1)
	t.ok(app.card_panel.plain_text().contains("Mletí obilí"), "the occupied house opens the Czech grinding card")
	app.toggle_language()
	t.ok(app.card_panel.plain_text().contains("Grinding grain"), "the same card opens in English")
	t.ok(app.epoch_dock.buttons["early_bronze"].text.contains("Early Bronze Age"), "the English selector names Early Bronze")
	var previous_size := root.size
	root.size = Vector2i(440, 760)
	await process_frame
	app._refresh(0.0)
	var station_on_screen: Vector2 = app.camera.unproject_position(app.village.workplace_world(1))
	var card_top: float = app.card_panel.get_global_rect().position.y
	t.ok(station_on_screen.y < card_top - 24.0, "the narrow card leaves the quern visible above the sheet")
	root.size = previous_size
	await process_frame
	for id in range(2, 6):
		app.select(id)
		t.ok(app.card_panel.plain_text().contains("Not occupied yet"), "house %d still opens its pending explanation" % id)
	app.switch_epoch(initial, 0.0)
	app._apply_transition(1.0)
	t.eq(app.epoch_id, initial, "the selector can leave Early Bronze")
	app.switch_epoch("early_bronze", 0.0)
	app._apply_transition(1.0)
	t.eq(app.selected, 0, "returning opens the overview")
	var work: Vector3 = app.village.workplace_world(1)
	t.ok(absf(work.y - app.village.terrain.height_at(work.x, work.z)) <= 0.03, "the grinding station is seated on its yard")
	# Full roof bounds, including the east porch, from the house assets.
	var bounds := [Vector3(-11.31, 12.05, 4.31), Vector3(-8.81, 9.55, 4.11),
		Vector3(-8.81, 9.55, 4.11), Vector3(-4.45, 4.45, 3.19), Vector3(-4.45, 4.45, 3.19)]
	for house in app.world.village.houses:
		var id := int(house.id)
		var roof: Vector3 = bounds[id - 1]
		for x in [roof.x, roof.y]:
			for z in [-roof.z, roof.z]:
				var elevation: float = app.village.terrain.height_at(house.pos[0] + x, house.pos[1] + z)
				t.ok(absf(elevation - float(house.y)) <= 0.03, "house %d: the platform extends to its full roof footprint" % id)
	app.queue_free()
	await process_frame
