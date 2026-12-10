extends SceneTree
## Injected into the exported Web engine by the browser check. No test hooks in the deployed museum.

func _initialize() -> void:
	call_deferred("_visit")

func _visit() -> void:
	var scene = load("res://museum/app/museum_village.tscn")
	var app = scene.instantiate()
	root.add_child(app)
	await process_frame
	app.open_help()
	app.observer.collection_menu.get_popup().id_pressed.emit(0)
	var selected = app.object_stage.model
	if selected == null or selected.mesh == null:
		push_error("Missing initial exhibit preview")
		return
	var deadline := Time.get_ticks_msec() + 30000
	while not selected.detailed and Time.get_ticks_msec() < deadline:
		await process_frame
	if not selected.detailed or selected.mesh != null:
		push_error("Exhibit download failed to replace its preview")
		return
	app.detail_go("side")
	app.close_detail()
	app.open_help()
	app.observer.collection_menu.get_popup().id_pressed.emit(1)
	var fallback = app.object_stage.model
	deadline = Time.get_ticks_msec() + 30000
	while (not fallback.requested or fallback.get_child_count() > 0) and Time.get_ticks_msec() < deadline:
		await process_frame
	if not fallback.requested or fallback.detailed or fallback.mesh == null or fallback.get_child_count() != 0:
		push_error("Missing-file fallback failed")
		return
	JavaScriptBridge.eval("window.collectionCheckPassed = true")
