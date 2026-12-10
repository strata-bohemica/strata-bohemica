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
	"early_bronze": [5, 1],
	"eneolithic": [9, 1],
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
	_eneolithic_household(t)
	_added_buildings_stand_level(t)
	var listed: Array = App.dock_epochs(reg)
	for e in listed:
		t.eq(e.draft, drafts.has(e.id), "the switch flags %s as %s" % [e.id, "draft" if e.draft else "finished"])
	t.eq(listed.size(), reg.epochs.size(), "every registered epoch has a manifest label")
	await _start_ignores_saved_choice(t)
	await _app_runs_in_drafts(t, drafts)
	await _early_bronze_grinding(t)
	await _visit_eneolithic(t)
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

## Every required building type is drawn, staffed or pending.
func _t0_draws_every_building_type(t) -> void:
	for id in REQUIRED_MODELS:
		var w := Loader.load_all(id)
		var models := []
		for h in w.pending.values():
			models.append(h.house.get("model", ""))
		for household in w.occupied.values():
			models.append(household.homestead.house.get("model", ""))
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
func _eneolithic_household(t) -> void:
	var w := Loader.load_all("eneolithic")
	t.ok(w.occupied.has(3), "ENE house 3 is the working stone household")
	t.eq(w.pending.get(1, {}).get("name", {}).get("cs"), "Oráč", "ENE house 1 remains the ploughman")
	t.eq(w.pending.get(9, {}).get("house", {}).get("model"), "ENE-HOUSE-001/sunken_4x4_abandoned", "ENE house 9 remains abandoned")
	if not w.occupied.has(3):
		return
	var household: Dictionary = w.occupied[3]
	t.eq(household.homestead.id, "hs-03", "ENE preserves the numbered house identity")
	t.eq(household.homestead.name, {"cs": "Kameník", "en": "The stoneworker"}, "ENE household identity is bilingual")
	t.eq(household.craft.id, "stone", "ENE house 3 opens the stone craft")
	t.eq(household.craft.block.cycle[0][0], "rub_handheld", "ENE uses the matched stone-rubbing loop")

func _visit_eneolithic(t) -> void:
	var app = (load("res://museum/app/museum_village.tscn") as PackedScene).instantiate()
	root.add_child(app)
	await process_frame
	app.set_process(false)
	for size in [Vector2i(1280, 720), Vector2i(780, 488)]:
		root.size = size
		await process_frame
		app.apply_layout(Vector2(size))
		_choose_epoch(app, "eneolithic")
		t.eq(app.epoch_id, "eneolithic", "%s: the selector opens the ENE draft" % size)
		app.scrub(0.4)
		app._refresh(0.0)
		t.ok(app.epoch_dock.visible and app.time_bar.visible, "%s: the overview has its HUD" % size)
		var worker: Node3D = app.village.homesteads[3].view.skins.worker.root
		t.ok(worker.visible, "%s: the stoneworker is at work before opening the card" % size)
		var stone: Vector3 = app.village.house_world(3) + Vector3(0, 2, 0)
		_click_house(app, stone)
		t.eq(app.selected, 3, "%s: clicking the roof selects house 3" % size)
		if app.lang != "cs":
			app.toggle_language()
		t.ok(app.card_panel.plain_text().contains("Kameník\nBroušení spilitu"), "%s: Czech stoneworking card" % size)
		app.toggle_language()
		t.ok(app.card_panel.plain_text().contains("The stoneworker\nGrinding spilite"), "%s: English stoneworking card" % size)
		app.select(0)
		app._refresh(0.0)
		var abandoned: Vector3 = app.village.house_world(9) + Vector3(0, 2, 0)
		_click_house(app, abandoned)
		t.eq(app.selected, 9, "%s: clicking the abandoned house selects house 9" % size)
		t.ok(app.card_panel.plain_text().contains("The abandoned house"), "%s: abandoned house opens its pending card" % size)
		app.select(0)
		_choose_epoch(app, "final_eneolithic")
		t.eq(app.epoch_id, "final_eneolithic", "%s: Final Eneolithic is a separate selection" % size)
	_choose_epoch(app, "eneolithic")
	t.ok(app.epoch_id == "eneolithic" and app.village.homesteads.has(3), "returning to ENE restores the same stone household")
	app.queue_free()
	await process_frame

func _choose_epoch(app, id: String) -> void:
	app.epoch_dock.toggle.pressed.emit()
	app.epoch_dock.buttons[id].pressed.emit()
	if not app.transition.is_empty():
		app._apply_transition(1.0)

func _click_house(app, target: Vector3) -> void:
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.position = app.camera.unproject_position(target)
	click.pressed = true
	app._unhandled_input(click)
	click.pressed = false
	app._unhandled_input(click)
