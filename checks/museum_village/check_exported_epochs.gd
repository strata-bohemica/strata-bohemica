extends SceneTree
## Run against --main-pack in an empty directory, so absent files cannot fall
## back to the editor project. Exercise the normal museum and its selector.
var failed := false

func check(ok: bool, message: String) -> void:
	if not ok:
		failed = true
		push_error(message)

func _initialize() -> void:
	call_deferred("_visit")

func _visit() -> void:
	check(not ResourceLoader.exists("res://museum/studies/twin_crowns/walk.tscn"), "walk prototype in Web pack")
	var scene = load("res://museum/app/museum_village.tscn")
	if scene == null:
		quit(1)
		return
	var app = scene.instantiate()
	root.add_child(app)
	await process_frame
	app.set_process(false)
	var initial: String = app.epoch_id
	check(initial == "bronze_late", "unexpected fresh default: " + initial)
	var ids: Array = app.epoch_dock.buttons.keys()
	check(ids.size() == 15, "expected 15 selectable epochs")
	ids.erase(initial)
	ids.append(initial)
	for language in ["en", "cs"]:
		if app.lang != language:
			app.toggle_language()
		var size := Vector2i(1280,720) if language == "en" else Vector2i(390,844)
		root.size = size
		app.apply_layout(size)
		for id in ids:
			app.epoch_dock.toggle.pressed.emit()
			check(app.epoch_dock.is_open(), "selector did not open: " + str(id))
			var row: Button = app.epoch_dock.buttons[id]
			check(row.visible and not row.disabled and not row.text.is_empty(), "missing selector row: " + str(id))
			row.pressed.emit()
			if app.transition.is_empty():
				push_error("selector failed to start transition to " + str(id))
				quit(1)
				return
			app._apply_transition(1)
			app._refresh(1)
			await process_frame
			check(app.epoch_id == id and app.world.village.landscape == "twin_crowns", "wrong destination " + str(id))
			check(app.village.house_roots.size() == app.period.homesteads.size(), "incomplete settlement " + str(id))
			check(app.village.terrain_view._shared_ground.surface != null, "missing valley " + str(id))
			var house: Dictionary = app.world.village.houses[0]
			app.select(int(house.id))
			app._refresh(0)
			check(not app.card_panel.plain_text().is_empty(), "empty household card " + str(id))
			app.select(0)
			app._refresh(0)
		print("Visited %d exported epochs in %s at %s" % [ids.size(), language, size])
	app.queue_free()
	await process_frame
	quit(1 if failed else 0)
