extends SceneTree
## Capture the actual Mini in a fixed-size spectator viewport, independent of the window manager.
## godot --path . --script res://tools/mini_child_capture.gd -- OUTPUT_DIR shared|play YAW_DEG SEASON_INDEX [closer]
## Frames are written at 12 fps. Season indices 0..3 select spring through winter.
const Scene = preload("res://museum/app/museum_village.tscn")
const Watcher = preload("res://museum/core/watcher.gd")
const ChildPlay = preload("res://museum/core/child_play.gd")
const FPS := 12.0

func _initialize() -> void:
	await process_frame
	var args := OS.get_cmdline_user_args()
	if args.size() < 4:
		quit(2)
		return
	var output := args[0]
	DirAccess.make_dir_recursive_absolute(output)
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
	app.observer.child_camera.button_pressed = args.size() > 4 and args[4] == "closer"
	app.set_process(false)
	app.orbit_yaw = deg_to_rad(float(args[2]))
	for layer in app.find_children("*", "CanvasLayer", true, false):
		layer.visible = false
	var day := float(app.period.day_length_s)
	var start := 0.0
	var duration := 0.0
	for p in app.village.people:
		if args[1] == "shared" and p.def.has("watch"):
			var sched = app.village.homesteads[int(p.def.watch.house)].schedule
			var w := Watcher.window(p.def.watch, sched.durations.worker, sched.craft)
			for seg in app.period.segments:
				if str(seg.id) == "work":
					start = day * float(seg.from) - float(sched.day_offset_s) + float(w.start) - Watcher.APPROACH_S - 0.5
					break
			duration = float(w.end) - float(w.start) + 2.0 * Watcher.APPROACH_S + 1.0
		if args[1] == "play" and p.def.has("play_start"):
			start = day * float(p.def.play_start) - 0.5
			duration = ChildPlay.DURATION + 1.0
	if duration <= 0.0:
		quit(3)
		return
	start += 12.0 * int(args[3]) * day
	var closest := INF
	for i in ceili(duration * FPS):
		app.t = start + i / FPS
		app._refresh(0.0 if i == 0 else 1.0 / FPS)
		closest = minf(closest, app.cam_dist)
		await process_frame
		await RenderingServer.frame_post_draw
		var frame := viewport.get_texture().get_image()
		if frame.save_jpg(output.path_join("%04d.jpg" % i), 0.95) != OK:
			quit(4)
			return
	print("captured ", args[1], ", closest camera ", closest, " m, yaw ", args[2], ", ", app.season_id)
	quit()
