extends SceneTree
## Only injected into the CI browser. Positions are metres east/south in Mini.
func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var app = load("res://museum/app/museum_village.tscn").instantiate()
	root.add_child(app)
	await process_frame
	if not app.world.mini or app.epoch_id != "bronze_late":
		push_error("Expected the Late Bronze Mini release")
		return
	app.set_process(false)
	app.paused = true
	app.weather.set_enabled(false)
	for layer in app.find_children("*", "CanvasLayer", true, false):
		layer.visible = false
	var views := [
		["riverbank", Vector2(-41.5, -8), Vector3(-8, 6, 9), 0.5],
		["field-path", Vector2(57, -3), Vector3(-8, 11, 12), 0.5],
		["grass-at-night", Vector2(53, 16), Vector3(-5, 4, 7), 0.94],
	]
	for view in views:
		app.t = float(view[3]) * float(app.period.day_length_s)
		app._refresh(0.0)
		var point: Vector2 = view[1]
		var target := Vector3(point.x, app.village.terrain.height_at(point.x, point.y), point.y)
		app.camera.position = target + Vector3(view[2])
		app.camera.look_at(target)
		for frame in 3:
			await RenderingServer.frame_post_draw
		JavaScriptBridge.eval("window.miniView = '%s'" % view[0])
		while JavaScriptBridge.eval("window.miniView") == view[0]:
			await process_frame
