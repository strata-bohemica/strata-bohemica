extends SceneTree
## Capture the paused Mini at noon. Supply an output directory after --.
const Scene = preload("res://museum/app/museum_village.tscn")
func _initialize():
	await process_frame
	var args := OS.get_cmdline_user_args()
	if args.size() != 1 or DirAccess.make_dir_recursive_absolute(args[0]) != OK:
		push_error("Supply a writable output directory")
		quit(1)
		return
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1280, 720)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(viewport)
	var app = Scene.instantiate()
	viewport.add_child(app)
	await process_frame
	app.paused = true
	if not app._change_village("bronze_late", true, 0.0):
		quit(2)
		return
	if not app.transition.is_empty():
		app._apply_transition(1.0)
	app.select(0)
	app.t = 0.5 * float(app.period.day_length_s)
	for layer in app.find_children("*", "CanvasLayer", true, false):
		layer.visible = false
	for angle in [20, -40, 80]:
		app.orbit_yaw = deg_to_rad(angle)
		app._view_yaw = app.orbit_yaw
		app._refresh(0.0)
		for frame in 8:
			await process_frame
		await RenderingServer.frame_post_draw
		if angle == 20:
			for point in [Vector2(59.02, -3.55), Vector2(53, 15.7)]:
				var h: float = app.village.terrain.height_at(point.x, point.y)
				print("field mark ", app.camera.unproject_position(Vector3(point.x, h, point.y)))
		var path = args[0] + "/yaw-%d.webp" % angle
		if viewport.get_texture().get_image().save_webp(path, true, 0.88) != OK:
			quit(3)
			return
		print("angle ",angle," dist ",app.cam_dist," draws ",Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)," primitives ",Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME))
	app.orbit_yaw = deg_to_rad(20.0)
	app._view_yaw = app.orbit_yaw
	for day in [12, 24, 36]:
		app.t = (day + 0.5) * float(app.period.day_length_s)
		app._refresh(0.0)
		await process_frame
		await RenderingServer.frame_post_draw
		if viewport.get_texture().get_image().save_webp(args[0] + "/day-%d.webp" % day, true, 0.88) != OK:
			quit(3)
			return
	quit()
