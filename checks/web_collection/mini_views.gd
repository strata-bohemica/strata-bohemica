extends SceneTree
## Only injected into the CI browser. Positions are metres east/south in Mini.
func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1280, 720)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(viewport)
	var app = load("res://museum/app/museum_village.tscn").instantiate()
	viewport.add_child(app)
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
		var point: Vector2 = view[1]
		var offset: Vector3 = view[2]
		var center: Array = app.world.village.get("overview_center", [0, 0])
		app.pan = Vector3(point.x - center[0], 0, point.y - center[1])
		app.orbit_yaw = atan2(offset.x, offset.z)
		app.orbit_pitch = -asin(offset.y / offset.length())
		app.dist_goal = offset.length()
		app._refresh(0.0)
		for frame in 3:
			await RenderingServer.frame_post_draw
		var image := viewport.get_texture().get_image()
		var sample := image.duplicate() as Image
		sample.resize(16, 9)
		var darkest := 1.0
		var brightest := 0.0
		for x in sample.get_width():
			for y in sample.get_height():
				var light := sample.get_pixel(x, y).get_luminance()
				darkest = minf(darkest, light)
				brightest = maxf(brightest, light)
		if brightest - darkest < 0.01:
			JavaScriptBridge.eval("window.miniView = 'empty-frame'")
			return
		var png := Marshalls.raw_to_base64(image.save_png_to_buffer())
		JavaScriptBridge.eval("window.miniPng = '%s'; window.miniView = '%s'" % [png, view[0]])
		while JavaScriptBridge.eval("window.miniView") == view[0]:
			await process_frame
