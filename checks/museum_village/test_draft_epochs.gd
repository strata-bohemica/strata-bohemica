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
	"eneolithic": [8, 0],
	"early_bronze": [5, 0],
	"la_tene": [3, 0],
	"hillfort_age": [5, 0],
	"roman_period": [2, 0],
	"middle_bronze": [3, 0],
	"late_neolithic": [4, 0],
	"final_eneolithic": [2, 0],
	"migration_period": [2, 0],
	"early_state": [4, 0],
	"late_medieval": [3, 0],
}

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
	_state_has_a_church(t)
	var listed: Array = App.dock_epochs(reg)
	for e in listed:
		t.eq(e.draft, drafts.has(e.id), "the switch flags %s as %s" % [e.id, "draft" if e.draft else "finished"])
	t.eq(listed.size(), reg.epochs.size(), "every registered epoch has a manifest label")
	await _start_ignores_saved_choice(t)
	await _app_runs_in_drafts(t, drafts)
	quit(t.finish("draft_epochs"))

## STATE T0: the church stands in the empty village, as a pending homestead (a house without a homestead file is not drawn).
func _state_has_a_church(t) -> void:
	var w := Loader.load_all("early_state")
	var models := []
	for h in w.pending.values():
		models.append(h.house.get("model", ""))
	t.ok(models.has("STATE-CHURCH-001/church_aisleless"), "early_state draws the church (pending homesteads: %s)" % [models])
	t.ok(models.has("STATE-HOUSE-001/house_official"), "early_state still draws the official's house")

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
