extends SceneTree
## Level 1c: the move between epochs (SB-073). core/epoch.gd is a pure function of (from, to, p, seed): the same input gives the
## same state in any order, the end points are the epochs themselves, and nothing runs backwards as p grows. The judge below
## checks that on the real module and on deliberately broken copies (mutants), which it must fail. Then the UI around it:
## the epoch dock at phone widths, and the app's transition path.
const T = preload("res://checks/museum_village/t.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")
const I18n = preload("res://museum/core/i18n.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Schema = preload("res://museum/core/schema.gd")
const VillageView = preload("res://museum/view/village_view.gd")
const SEEDS := [0, 1, 7, 11, 12345, -3, 2147483647]
const STEPS := 400

static func epoch_a() -> Dictionary:
	var houses := []
	for i in [1, 2, 3, 4, 5, 6]:
		houses.append({"id": i, "pos": [float(i) * 7.0, float(i)], "yaw_deg": 10.0 * i})
	return {"id": "epoch_a", "houses": houses, "transition": {}}

static func epoch_b() -> Dictionary:
	var houses := []
	for i in [1, 2, 3, 4]:
		houses.append({"id": i, "pos": [float(i) * 11.0, float(-i)], "yaw_deg": 20.0 * i})
	return {"id": "epoch_b", "houses": houses, "transition": {"class": "F", "from": {"epoch_a": {"text": {"cs": "Opuštěno, později nové osídlení (F).", "en": "Abandoned, settled anew later (F)."}}}}}

## What must hold of any implementation: [] when it does, else the names of what failed. E is the module (or a mutant of it).
static func judge(E) -> Array:
	var bad: Array = []
	var a := epoch_a()
	var b := epoch_b()
	for seed in SEEDS:
		# pure: the same input, the same state; and calls with other inputs in between change nothing (no hidden state)
		var ref := {}
		for k in range(STEPS + 1):
			ref[k] = E.transition_state(a, b, float(k) / STEPS, seed)
		var order := range(STEPS + 1)
		order.reverse()
		var shuffled := []
		for k in range(STEPS + 1):
			shuffled.append((k * 37) % (STEPS + 1))     # 37 is coprime to 401: a permutation
		for seq in [order, shuffled]:
			for k in seq:
				E.transition_state(b, a, 0.3, seed + 1)
				if E.transition_state(a, b, float(k) / STEPS, seed) != ref[k]:
					bad.append("pure")
					break
		# the end points are the epochs
		if E.visible_houses(ref[0]) != E.rest(a, "from") or E.visible_houses(ref[STEPS]) != E.rest(b, "to"):
			bad.append("endpoints")
		if ref[0].regrow != 0.0 or ref[0].clearing != 0.0 or ref[STEPS].regrow != 1.0 or ref[STEPS].clearing != 1.0 or E.cover(ref[STEPS]) != 0.0 or E.cover(ref[0]) != 0.0:
			bad.append("endpoint ground")
		if ref[0].active != "from" or ref[STEPS].active != "to" or ref[STEPS / 2].active != "":
			bad.append("active")
		# monotone in p: decay, build, regrow, clearing never fall; a house that is gone stays gone, one that stands stays
		for k in range(1, STEPS + 1):
			var prev: Dictionary = ref[k - 1]
			var cur: Dictionary = ref[k]
			if cur.regrow < prev.regrow or cur.clearing < prev.clearing:
				bad.append("monotone ground")
			for i in cur.houses.size():
				var h: Dictionary = cur.houses[i]
				var g: Dictionary = prev.houses[i]
				if h.id != g.id or h.epoch != g.epoch or h.decay < g.decay or h.build < g.build:
					bad.append("monotone houses")
				if (g.epoch == "from" and not g.visible and h.visible) or (g.epoch == "to" and g.visible and not h.visible):
					bad.append("monotone visibility")
				if h.decay < 0.0 or h.decay > 1.0 or h.build < 0.0 or h.build > 1.0:
					bad.append("range")
		# p outside [0, 1] or not a number is the nearest end
		if E.transition_state(a, b, -5.0, seed) != ref[0] or E.transition_state(a, b, 9.0, seed) != ref[STEPS] or E.transition_state(a, b, NAN, seed) != ref[0]:
			bad.append("clamp")
	var unique := {}
	for k in range(STEPS + 1):
		unique[str(E.transition_state(a, b, float(k) / STEPS, 1).houses)] = true
	if unique.size() < 50:
		bad.append("moves")
	var out: Array = []
	for name in bad:
		if not out.has(name):
			out.append(name)
	return out

static func _compile(source: String) -> GDScript:
	var script := GDScript.new()
	script.source_code = source
	script.reload()
	return script

## `src` with one line replaced, which must be there exactly once.
static func mutate(src: String, old: String, new: String) -> GDScript:
	assert(src.count(old) == 1, "mutation site: " + old)
	return _compile(src.replace(old, new))

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var src := FileAccess.get_file_as_string("res://museum/core/epoch.gd")
	_pure_core(t, src)
	_epoch_one_untouched(t)
	_text_and_schema(t)
	await _dock(t)
	await _app(t)
	await _real_epoch_two(t)
	quit(t.finish("transition"))

func _pure_core(t, src: String) -> void:
	t.eq(judge(Epoch), [], "the transition is pure, monotone, clamped and meets the epochs at its end points (7 seeds, %d steps, 3 orders)" % STEPS)
	# the seed matters, and the same seed gives the same scene
	var a := epoch_a()
	var b := epoch_b()
	t.ok(Epoch.transition_state(a, b, 0.5, 1).houses != Epoch.transition_state(a, b, 0.5, 2).houses, "control: another seed gives another transition")
	t.ok(Epoch.transition_state(a, b, 0.5, 1).houses == Epoch.transition_state(a, b, 0.5, 1).houses, "the same seed gives the same one")
	var lo := 1.0
	var hi := 0.0
	for seed in [-9, 0, 5, 99999]:
		for side in [0, 1]:
			for id in range(1, 40):
				var u := Epoch.unit(seed, side, id)
				lo = minf(lo, u)
				hi = maxf(hi, u)
	t.ok(lo >= 0.0 and hi < 1.0 and hi - lo > 0.9, "unit() stays in [0, 1) and spreads (%.3f .. %.3f)" % [lo, hi])
	t.ok(Epoch.step(0.0, 3.0, 30.0) == 0.1 and Epoch.step(0.95, 9.0, 30.0) == 1.0 and Epoch.step(0.5, -4.0, 30.0) == 0.5 and Epoch.step(0.2, 0.0, 0.0) == 1.0, "step: progress grows with time, never backwards, never past 1")
	# mutants: each breaks one property and the judge must say which
	var cases := [
		["decay that rises and falls again", "var decay := smooth((p - start) / DECAY_SPAN)", "var decay := 0.5 - 0.5 * cos(p * 12.0)", "monotone houses"],
		["build that falls back", "var build := smooth((p - start) / BUILD_SPAN)", "var build := 1.0 - smooth((p - start) / BUILD_SPAN)", "monotone houses"],
		["regrowth that stops growing", "\"regrow\": smooth((p - REGROW_FROM) / REGROW_SPAN),", "\"regrow\": smooth((p - REGROW_FROM) / REGROW_SPAN) * (1.0 - smooth((p - 0.8) / 0.1)),", "monotone ground"],
		["hidden state (an engine random number)", "return float(x) / 4294967296.0", "return randf()", "pure"],
		["old houses that never quite go", "const DECAY_SPAN := 0.35", "const DECAY_SPAN := 0.95", "endpoints"],
		["new houses unfinished at the end", "const BUILD_SPAN := 0.20", "const BUILD_SPAN := 0.40", "endpoints"],
		["no clamping of p", "return 0.0 if is_nan(p) else clampf(p, 0.0, 1.0)", "return p", "clamp"],
		["the epoch is not the start at p = 0", "\"active\": \"from\" if p <= 0.0 else (\"to\" if p >= 1.0 else \"\")", "\"active\": \"\"", "active"],
	]
	for c in cases:
		var mutant := mutate(src, c[1], c[2])
		var found: Array = judge(mutant)
		t.ok(found.has(c[3]), "mutant (%s) is caught as '%s' (judge said %s)" % [c[0], c[3], found])

func _epoch_one_untouched(t) -> void:
	var w := Loader.load_all("bronze_late")
	var before := str([w.village, w.period, w.terrain_data]).sha256_text()
	var d := Epoch.describe(w)
	t.eq(d.houses.size(), 12, "epoch 1 describes its 12 houses")
	t.eq(d.id, "bronze_late", "and its id")
	t.eq(Epoch.describe(w), d, "describing it twice gives the same descriptor")
	var s := Epoch.transition_state(d, epoch_b(), 0.5, 11)
	t.ok(s.houses.size() == 16, "a transition out of epoch 1 lists its 12 houses and the 4 new ones")
	for p in [0.0, 0.3, 1.0]:
		Epoch.transition_state(d, epoch_b(), p, 11)
	t.eq(str([w.village, w.period, w.terrain_data]).sha256_text(), before, "running transitions leaves the epoch's data as it was")
	t.eq(Epoch.visible_houses(Epoch.transition_state(d, epoch_b(), 0.0, 11)), Epoch.rest(d, "from"), "p = 0 out of the real epoch 1 shows exactly its houses")
	t.eq(w.period.has("transition"), false, "epoch 1 carries no transition text (nothing comes before it)")
	t.eq(Epoch.transition_state(d, epoch_b(), 0.5, 11).text, {}, "and a transition into an epoch without text for it says nothing of its own")

func _text_and_schema(t) -> void:
	var a := epoch_a()
	var b := epoch_b()
	var s := Epoch.transition_state(a, b, 0.5, 1)
	t.ok(str(s.text.cs) != "" and str(s.text.en) != "", "the text of the transition is the destination epoch's data, in cs and en")
	t.eq(Epoch.transition_state(b, a, 0.5, 1).text, {}, "going the other way (no text for it) gives none")
	var other := epoch_b()
	other.transition.from.epoch_a.text.en = "Another text."
	t.eq(Epoch.transition_state(a, other, 0.5, 1).text.en, "Another text.", "the text follows the data, not the code")
	var manifest: Dictionary = Loader.load_all("bronze_late").period.duplicate(true)
	t.eq(Schema.validate_period(manifest).size(), 0, "control: the real manifest validates")
	manifest["transition"] = epoch_b().transition
	t.eq(Schema.validate_period(manifest).size(), 0, "a manifest with a valid transition validates")
	var broken := [
		{"class": "R", "from": {"epoch_a": {"text": {"cs": "a", "en": "b"}}}},
		{"class": "F", "from": {}},
		{"class": "F", "from": {"epoch_a": {"text": {"cs": "a"}}}},
		{"class": "F", "from": {"epoch_a": {"text": {"cs": "a", "en": " "}}}},
		{"class": "F", "from": {"epoch_a": {}}},
		"text",
	]
	for tr in broken:
		manifest["transition"] = tr
		t.ok(Schema.validate_period(manifest).size() >= 1, "a bad transition is refused: %s" % [tr])

## The dock at the phone widths: every control at least 44 x 44 px, nothing outside the screen, and clear of the time bar.
func _dock(t) -> void:
	var app = (load("res://museum/app/museum_village.tscn") as PackedScene).instantiate()
	root.add_child(app)
	for i in 3:
		await process_frame
	app.set_process(false)             # the dock is driven by sync() here; a running _process would hide the panel again
	t.eq(app.epoch_id, "bronze_late", "the app starts in the default epoch")
	t.eq(app.epoch_dock.toggle.visible, Loader.registry().get("epochs", []).size() >= 2, "the switch visibility matches the number of registered epochs")
	var epochs := []
	for i in 5:
		epochs.append({"id": "e%d" % i, "label": {"cs": "kolem %d př. n. l." % (1100 - 300 * i), "en": "around %d BCE" % (1100 - 300 * i)}})
	var state := Epoch.transition_state(epoch_a(), epoch_b(), 0.5, 1)
	for n in [2, 5]:
		app.epoch_dock.set_epochs(epochs.slice(0, n), "e0")
		for sz in [Vector2i(320, 640), Vector2i(360, 740), Vector2i(400, 800), Vector2i(1280, 720)]:
			root.size = sz
			for lang in ["cs", "en"]:
				app.lang = lang
				app.epoch_dock.sync("e0", state, lang)
				await process_frame
				await process_frame
				var tag := "%d epochs %dx%d %s" % [n, sz.x, sz.y, lang]
				var vp := Rect2(Vector2.ZERO, Vector2(sz))
				t.ok(app.epoch_dock.toggle.visible and app.epoch_dock.buttons.size() == n, "%s: the switch is shown with one list row per epoch" % tag)
				var dock_r: Rect2 = app.epoch_dock.get_global_rect()
				var bar_r: Rect2 = app.time_bar.get_global_rect()
				var tr: Rect2 = app.epoch_dock.toggle.get_global_rect()
				t.ok(tr.size.x >= 44.0 and tr.size.y >= 44.0 and vp.encloses(tr), "%s: the closed switch is at least 44 x 44 px and on screen %s" % [tag, tr])
				t.ok(vp.encloses(dock_r), "%s: the epoch switch is on screen %s" % [tag, dock_r])
				t.ok(dock_r.end.y <= bar_r.position.y + 0.5, "%s: the switch is above the time bar (%.0f vs %.0f)" % [tag, dock_r.end.y, bar_r.position.y])
				t.ok(app.epoch_dock.toggle.disabled == true, "%s: the switch is disabled during the transition" % tag)
				t.ok(not app.epoch_dock.is_open(), "%s: the list is closed while a transition runs" % tag)
				app.epoch_dock.sync("e0", {}, lang)
				t.ok(not app.epoch_dock.toggle.disabled and not app.epoch_dock.buttons.values()[0].disabled, "%s: the switch is enabled when no transition runs" % tag)
				app.epoch_dock.toggle.pressed.emit()
				await process_frame
				await process_frame
				var lr: Rect2 = app.epoch_dock.list_panel.get_global_rect()
				t.ok(app.epoch_dock.is_open() and vp.encloses(lr), "%s: the open list is on screen %s" % [tag, lr])
				for b in app.epoch_dock.buttons.values():
					var r: Rect2 = b.get_global_rect()
					t.ok(r.size.x >= 44.0 and r.size.y >= 44.0 and lr.encloses(r), "%s: '%s' is at least 44 x 44 px and inside the list %s" % [tag, b.text, r])
				var asked: Array = []
				var rec := func(id): asked.append(id)
				app.epoch_dock.epoch_chosen.connect(rec)
				app.epoch_dock.buttons["e1"].pressed.emit()
				app.epoch_dock.epoch_chosen.disconnect(rec)
				t.eq(asked, ["e1"], "%s: choosing a row reports that epoch" % tag)
				t.ok(not app.epoch_dock.is_open(), "%s: choosing a row closes the list" % tag)
				app.epoch_dock.toggle.pressed.emit()
				app.epoch_dock.toggle.pressed.emit()
				t.ok(not app.epoch_dock.is_open(), "%s: the switch button closes the open list" % tag)
				app.epoch_dock.toggle.pressed.emit()
				var esc := InputEventKey.new()
				esc.keycode = KEY_ESCAPE
				esc.pressed = true
				app.epoch_dock._input(esc)
				t.ok(not app.epoch_dock.is_open(), "%s: Escape closes the list" % tag)
				app.epoch_dock.toggle.pressed.emit()
				var away := InputEventMouseButton.new()
				away.button_index = MOUSE_BUTTON_LEFT
				away.pressed = true
				away.position = Vector2(sz) - Vector2(1, 1)
				app.epoch_dock._input(away)
				t.ok(not app.epoch_dock.is_open(), "%s: a click elsewhere closes the list" % tag)
				app.epoch_dock.toggle.pressed.emit()
				var inside := InputEventMouseButton.new()
				inside.button_index = MOUSE_BUTTON_LEFT
				inside.pressed = true
				inside.position = app.epoch_dock.list_panel.get_global_rect().get_center()
				app.epoch_dock._input(inside)
				t.ok(app.epoch_dock.is_open(), "%s: a click inside the list keeps it open" % tag)
				app.epoch_dock.close()
				app.epoch_dock.sync("e0", state, lang)
	# a language switch re-measures the closed switch: the label is never cut (clip_text hides what does not fit)
	app.epoch_dock.set_epochs(app.dock_epochs(Loader.registry()), "bronze_late")
	for sz in [Vector2i(320, 568), Vector2i(1280, 720)]:
		root.size = sz
		for lang in ["cs", "en", "cs"]:
			if app.lang != lang:
				app.toggle_language()
			app._refresh(0.0)               # what a running app does each frame: layout, then the dock's sync
			for i in 5:
				await process_frame
			var tg: Button = app.epoch_dock.toggle
			var font := tg.get_theme_font("font")
			var need: float = font.get_string_size(tg.text, HORIZONTAL_ALIGNMENT_LEFT, -1, tg.get_theme_font_size("font_size")).x + tg.get_theme_stylebox("normal").get_minimum_size().x + tg.icon.get_width()
			t.ok(need <= tg.size.x + 0.5, "language switch %dx%d %s: the closed switch shows '%s' uncut (%.0f needed, %.0f px)" % [sz.x, sz.y, lang, tg.text, need, tg.size.x])
	# SB-364: the registry's draft list reaches the dock's epoch list (the real registry may have no draft yet).
	var listed: Array = app.dock_epochs({"schema": 1, "epochs": ["hallstatt_c", "bronze_late"], "draft": ["hallstatt_c"]})
	t.eq(listed.map(func(e): return [e.id, e.draft]), [["bronze_late", false], ["hallstatt_c", true]], "dock_epochs: oldest first whatever the registry order, and the draft flag follows the registry")
	t.eq(app.dock_epochs({"schema": 1, "epochs": ["bronze_late"]}).map(func(e): return e.draft), [false], "dock_epochs: no draft list means no draft")
	# SB-364: an epoch in progress carries the label in both languages (a second line), a finished one does not.
	epochs[1]["draft"] = true
	for sz in [Vector2i(320, 640), Vector2i(400, 800), Vector2i(1280, 720)]:
		root.size = sz
		for lang in ["cs", "en"]:
			app.lang = lang
			app.epoch_dock.set_epochs(epochs.slice(0, 3), "e0")
			app.epoch_dock.sync("e0", {}, lang)
			await process_frame
			await process_frame
			var label: String = I18n.tr_("ui.epoch_draft", lang)
			var tag := "draft label %dx%d %s" % [sz.x, sz.y, lang]
			t.ok(label != "" and label != "ui.epoch_draft", "%s: the label is translated ('%s')" % [tag, label])
			t.ok(app.epoch_dock.buttons["e1"].text.contains(label) and not app.epoch_dock.buttons["e1"].text.contains("\n"), "%s: the epoch in progress shows it on one line" % tag)
			t.ok(not app.epoch_dock.buttons["e0"].text.contains(label) and not app.epoch_dock.buttons["e2"].text.contains(label), "%s: the finished epochs do not" % tag)
			t.eq(app.epoch_dock.buttons.keys(), ["e0", "e2", "e1"], "%s: the epoch in progress is listed after the finished ones" % tag)
			app.epoch_dock.toggle.pressed.emit()
			await process_frame
			await process_frame
			var vp := Rect2(Vector2.ZERO, Vector2(sz))
			var lr: Rect2 = app.epoch_dock.list_panel.get_global_rect()
			for b in app.epoch_dock.buttons.values():
				var r: Rect2 = b.get_global_rect()
				t.ok(r.size.x >= 44.0 and r.size.y >= 44.0 and vp.encloses(r) and lr.encloses(r), "%s: '%s' is at least 44 x 44 px, on screen and inside the list %s" % [tag, b.text, r])
			t.ok(vp.encloses(app.epoch_dock.get_global_rect()), "%s: the switch is on screen" % tag)
			app.epoch_dock.close()
	# SB-364: the real registry (drafts included) in the switch: on screen and above the time bar from 320 px up.
	var real: Array = app.dock_epochs(Loader.registry())
	for sz in [Vector2i(320, 640), Vector2i(360, 740), Vector2i(400, 800), Vector2i(1280, 720)]:
		root.size = sz
		for lang in ["cs", "en"]:
			app.lang = lang
			app.epoch_dock.set_epochs(real, "bronze_late")
			app.epoch_dock.sync("bronze_late", {}, lang)
			await process_frame
			await process_frame
			var tag := "real registry %dx%d %s" % [sz.x, sz.y, lang]
			var vp := Rect2(Vector2.ZERO, Vector2(sz))
			var dock_r: Rect2 = app.epoch_dock.get_global_rect()
			t.ok(vp.encloses(dock_r), "%s: the switch is on screen %s" % [tag, dock_r])
			t.ok(dock_r.end.y <= app.time_bar.get_global_rect().position.y + 0.5, "%s: the switch is above the time bar (%.0f vs %.0f)" % [tag, dock_r.end.y, app.time_bar.get_global_rect().position.y])
			t.ok(dock_r.size.y <= 44.0 + 24.0, "%s: the closed switch is one row high (%.0f px)" % [tag, dock_r.size.y])
			app.epoch_dock.toggle.pressed.emit()
			await process_frame
			await process_frame
			var lr: Rect2 = app.epoch_dock.list_panel.get_global_rect()
			t.ok(vp.encloses(lr) and lr.position.y >= dock_r.end.y - 0.5, "%s: the open list is on screen, below the switch %s" % [tag, lr])
			t.ok(lr.size.y <= sz.y * app.epoch_dock.LIST_MAX_SHARE + 1.0, "%s: the list takes at most %d %% of the screen height (%.0f of %d px)" % [tag, int(app.epoch_dock.LIST_MAX_SHARE * 100), lr.size.y, sz.y])
			for b in app.epoch_dock.buttons.values():
				t.ok(b.get_combined_minimum_size().x >= 44.0 and b.get_combined_minimum_size().y >= 44.0, "%s: '%s' is at least 44 x 44 px" % [tag, b.text])
			# whatever does not fit scrolls: the last row can be brought into the list
			app.epoch_dock.scroll.scroll_vertical = 100000
			await process_frame
			var last: Rect2 = app.epoch_dock.buttons[app.epoch_dock.buttons.keys()[app.epoch_dock.buttons.size() - 1]].get_global_rect()
			t.ok(lr.encloses(last), "%s: scrolled down, the last row is inside the list %s in %s" % [tag, last, lr])
			app.epoch_dock.scroll.scroll_vertical = 0
			await process_frame
			# Rows use their short name when present. Date labels are abbreviated on phones.
			var around: String = I18n.tr_("ui.epoch_around", lang) + " "
			for e in real:
				var label: String = I18n.pick(e.label, lang)
				var shown: String = app.epoch_dock.buttons[e.id].text.split(" · ")[0]
				var want := label
				if e.menu_name is Dictionary:
					want = I18n.pick(e.menu_name, lang)
				elif sz.x < 700 and label.begins_with(around):
					want = "~ " + label.substr(around.length())
				t.eq(shown, want, "%s: %s shows its list label as '%s'" % [tag, e.id, want])
			t.ok(app.epoch_dock.toggle.text == app.epoch_dock.buttons["bronze_late"].text, "%s: the closed switch shows the current epoch" % tag)
			app.epoch_dock.close()
			# the web build has no system fonts: every character on a button must be in the UI font itself
			var font: Font = load(MuseumTheme.BODY_FONT)
			for b in app.epoch_dock.buttons.values():
				for ch in b.text:
					if ch != " ":
						t.ok(font.has_char(ch.unicode_at(0)), "%s: '%s' (U+%04X) is in the UI font" % [tag, ch, ch.unicode_at(0)])
	app.queue_free()
	await process_frame

## The app: a refused switch changes nothing; the synthetic same-epoch transition (the real epoch-2 switch is in _real_epoch_two).
func _app(t) -> void:
	root.size = Vector2i(390, 844)
	var app = (load("res://museum/app/museum_village.tscn") as PackedScene).instantiate()
	root.add_child(app)
	for i in 3:
		await process_frame
	var before := [app.epoch_id, app.village, app.world.period.id]
	var wired := false
	for c in app.epoch_dock.epoch_chosen.get_connections():
		if c.callable.get_method() == "switch_epoch":
			wired = true
	t.ok(wired, "the dock's epoch_chosen is wired to the app's switch_epoch")
	var asked := []
	app.epoch_dock.epoch_chosen.connect(func(id): asked.append(id))
	app.epoch_dock.epoch_chosen.emit("no_such_epoch")
	t.eq(asked, ["no_such_epoch"], "the dock reports the epoch that was asked for")
	t.ok(app.transition.is_empty() and [app.epoch_id, app.village, app.world.period.id] == before, "an unknown epoch asked through the dock changes nothing")
	for bad in ["bronze_late", "no_such_epoch", "", "../periods/bronze_late"]:
		t.ok(not app.switch_epoch(bad) and app.transition.is_empty() and [app.epoch_id, app.village, app.world.period.id] == before, "switch to '%s' is refused and changes nothing" % bad)
	app.paused = false
	var view := VillageView.new()
	app.add_child(view)
	view.build(app.world.village, app.world.terrain, app.world.occupied, app.world.pending)
	view.set_landscape_visible(false)
	t.ok(not view.terrain_view.visible and (view.trees.is_empty() or not view.trees[0].visible), "the incoming landscape waits for p = 1")
	var old_village = app.village
	app.transition = {"from": Epoch.describe(app.world), "to": Epoch.describe(app.world), "world": app.world, "view": view, "p": 0.0, "duration_s": 10.0}
	var t0: float = app.t
	app._apply_transition(0.0)
	t.ok(old_village.house_roots[1].visible and not view.house_roots[1].visible, "p = 0: the old village stands whole, the new one is not there")
	app._apply_transition(0.5)
	app.select(3)
	t.eq(app.selected, 0, "nobody can be selected while the village changes")
	var mid_old := 0
	for id in old_village.house_roots:
		mid_old += 1 if old_village.house_roots[id].visible else 0
	t.ok(mid_old < 12, "halfway the old village is partly gone (%d of 12 still stand)" % mid_old)
	app._apply_transition(0.7)
	var late_new := 0
	for id in view.house_roots:
		late_new += 1 if view.house_roots[id].visible else 0
	t.ok(late_new > 0 and late_new < 12, "later in the transition the new village is partly built (%d of 12 stand)" % late_new)
	await process_frame
	t.eq(app.t, t0, "time stands still during the transition: the people do not work")
	app._apply_transition(1.0)
	t.ok(app.transition.is_empty() and app.village == view and old_village.is_queued_for_deletion(), "p = 1: the new village takes over and the old one is released")
	t.ok(view.terrain_view.visible and (view.trees.is_empty() or view.trees[0].visible), "p = 1: the incoming landscape is shown")
	for id in view.house_roots:
		t.ok(view.house_roots[id].visible and view.house_roots[id].scale.y == 1.0, "p = 1: house %d of the new village stands whole" % id)
	t.ok(not FileAccess.file_exists("user://epoch.cfg"), "switching epochs saves nothing: the next start is the oldest epoch again (SB-358)")
	await process_frame
	await process_frame
	app.queue_free()
	await process_frame

## The real epoch-2 switch: load hallstatt_c, build its view, and use the real transition state.
func _real_epoch_two(t) -> void:
	var a := Loader.load_all("bronze_late")
	var b := Loader.load_all("hallstatt_c")
	if not b.loaded:
		t.ok(false, "the real epoch 2 loads: %s" % [b.errors])
		return
	var view := VillageView.new()
	root.add_child(view)
	view.build(b.village, b.terrain, b.occupied, b.pending)
	t.eq(view.house_roots.size(), 5, "the real epoch-2 world builds 5 houses")
	var s := Epoch.transition_state(Epoch.describe(a), Epoch.describe(b), 0.5, 11)
	t.eq(s.houses.size(), 17, "the real transition lists 12 old and 5 new houses")
	var text: Dictionary = s.get("text", {})
	t.ok(str(text.get("cs", "")) != "" and str(text.get("en", "")) != "", "the real transition carries text in cs and en")
	view.queue_free()
	await process_frame
