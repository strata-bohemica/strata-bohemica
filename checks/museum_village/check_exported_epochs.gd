extends SceneTree
## Run against --main-pack in an empty directory, so absent files cannot fall
## back to the editor project. Exercise the normal museum and its selector.
const Catalogue = preload("res://museum/assets/catalogue.gd")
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
	check(app.world.mini, "fresh web museum must open in Mini")
	check(app.epoch_dock.buttons.keys() == ["bronze_late"] and app.epoch_dock.toggle.disabled, "epoch selection must be disabled")
	check(not app.switch_epoch("hallstatt_c") and app.world.mini and app.transition.is_empty(), "disabled epoch changed the scene")
	# A missing or corrupt optional file leaves the same exhibit preview and caption usable.
	var detail_root := OS.get_environment("MUSEUM_DETAIL_ROOT")
	OS.set_environment("MUSEUM_DETAIL_ROOT", detail_root.path_join("missing"))
	app.open_artefact(0)
	await process_frame
	var offline = app.object_stage.model
	var original_mesh = offline.mesh
	check(original_mesh != null and not offline.detailed, "missing download removed the preview")
	offline._install(PackedByteArray([0]))
	check(offline.mesh == original_mesh and not offline.detailed, "invalid bytes replaced the preview")
	app.close_detail()
	OS.set_environment("MUSEUM_DETAIL_ROOT", detail_root)
	for language in ["en", "cs"]:
		if app.lang != language:
			app.toggle_language()
		var size := Vector2i(1280,720) if language == "en" else Vector2i(390,844)
		root.size = size
		app.apply_layout(size)
		for index in app.observer.collection.size():
			app.open_help()
			app.observer.collection_menu.get_popup().id_pressed.emit(index)
			await process_frame
			var record: Dictionary = app.observer.collection[index]
			check(app.object_viewer.visible and app.object_stage.model != null, "unavailable object " + str(record.model))
			check(not ResourceLoader.exists(Catalogue.path(record.model)), "inspection GLB included in startup pack")
			check(app.object_stage.model_ref == record.model and app.object_stage.model.detailed, "missing detail download: " + str(record.model))
			check(app.object_viewer.current.caption == record.caption[language], "missing collection label")
			var notes: Array = app.object_viewer.current.notes
			check(notes.size() == 2 and notes[0]["class"] == "E" and notes[1]["class"] == "R"
				and notes[0].text == record.notes[0].text[language] and notes[1].text == record.notes[1].text[language],
				"missing evidence for " + str(record.model))
			app.detail_go("side")
			check(app.detail_state.view == "side", "collection side view unavailable")
			app.close_detail()
		check(app.observer.collection.size() == 10, "missing collection records")
		app.select(int(app.world.village.houses[0].id))
		app._refresh(0)
		check(not app.card_panel.plain_text().is_empty(), "empty Mini household card")
		app.select(0)
		app._refresh(0)
		check(app.world.village.disc_radius_m == 70 and app.village.house_roots.size() == 12, "original Late Bronze village missing from Web export")
		var woman := app.village.assemblies.get_node_or_null("BREZ-WOMAN-001") as Node3D
		check(woman != null, "carved woman missing from the exported Mini")
		if woman != null:
			app.village.assemblies.update_camera(woman.global_position)
			await process_frame
			check(woman.find_children("*", "Skeleton3D", true, false).size() == 1, "doorway figure detail missing from the exported Mini")
			check(not ResourceLoader.exists(Catalogue.path("BREZ-WOMAN-001/standing")), "doorway figure detail included in startup pack")
		var bank = app.village.terrain_view.get_node("BrookBend")
		check(bank.get_node("Roots").mesh != null and bank.get_node("Gravel").multimesh.instance_count > 100, "missing fitted brook shore")
		print("Verified exported Late Bronze Mini in %s at %s" % [language, size])
	app.queue_free()
	await process_frame
	quit(1 if failed else 0)
