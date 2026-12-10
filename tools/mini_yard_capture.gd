extends SceneTree
## Run with --windowed --script res://tools/mini_yard_capture.gd -- OUTPUT_DIRECTORY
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
	var audit = FileAccess.open(args[0] + "/workers.csv", FileAccess.WRITE)
	audit.store_line("day_fraction,house,x,y,z")
	for fraction in [0.05, 0.20, 0.25, 0.32, 0.50, 0.65, 0.75, 0.95]:
		app.t = fraction * float(app.period.day_length_s)
		app._refresh(0.0)
		for id in app.village.homesteads:
			var at: Vector3 = app.village.character_world(id)
			audit.store_line("%s,%s,%.2f,%.2f,%.2f" % [fraction, id, at.x, at.y, at.z])
	audit.close()
	app.t = 0.5 * float(app.period.day_length_s)
	for layer in app.find_children("*", "CanvasLayer", true, false):
		layer.visible = false
	for angle in [20, -40, 80]:
		app.orbit_yaw = deg_to_rad(angle)
		app._refresh(0.0)
		for frame in 8:
			await process_frame
		await RenderingServer.frame_post_draw
		var path = args[0] + "/yaw-%d.png" % angle
		if viewport.get_texture().get_image().save_png(path) != OK:
			quit(3)
			return
		print("angle ",angle," dist ",app.cam_dist," draws ",Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)," primitives ",Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME))
	# Both seasonal pilot assets are outside during autumn.
	app.t = 24.5 * float(app.period.day_length_s)
	app.orbit_yaw = deg_to_rad(20.0)
	app._refresh(0.0)
	await RenderingServer.frame_post_draw
	var pilot := viewport.get_texture().get_image()
	if pilot.save_png(args[0] + "/autumn-pilots.png") != OK:
		quit(3)
		return
	app.set_process(false)
	var target: Vector3 = (app.village.workplace_world(10) + app.village.workplace_world(11)) * 0.5
	app.camera.position = target + Vector3(0, 25, -33)
	app.camera.look_at(target)
	await process_frame
	await RenderingServer.frame_post_draw
	var pair := viewport.get_texture().get_image()
	if pair.save_png(args[0] + "/autumn-pilots-close.png") != OK:
		quit(3)
		return
	quit()
