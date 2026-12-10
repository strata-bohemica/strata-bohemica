extends SceneTree
## Windowed Godot capture. Arguments: output directory, optionally "details".
const Scene = preload("res://museum/app/museum_village.tscn")
const Season = preload("res://museum/core/season.gd")

func _initialize() -> void:
	await process_frame
	var args := OS.get_cmdline_user_args()
	var out := args[0]
	DirAccess.make_dir_recursive_absolute(out)
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1280, 800)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	viewport.own_world_3d = true
	root.add_child(viewport)
	var app := Scene.instantiate()
	viewport.add_child(app)
	await process_frame
	app.set_process(false)
	app.paused = true
	app.toggle_landscape()
	app.weather.set_enabled(false)
	app.select(0)
	app.cam_target = app._focus_target()
	app.cam_dist = app.base_dist()
	var day := float(app.period.day_length_s)
	for season in 4:
		app.t = 0.25 * season * Season.year_length(day) + 0.5 * day
		for yaw in [20, 85, -45]:
			app.orbit_yaw = deg_to_rad(float(yaw))
			app._view_yaw = app.orbit_yaw
			app._refresh(0.0)
			await _save(viewport, "%s/s%d-orbit%d.png" % [out, season, yaw])
	if "details" in args:
		app.t = 0.5 * day
		app._refresh(0)
		for h in app.world.village.houses:
			var id := int(h.id)
			var house: Node3D = app.village.house_roots[id]
			var side := -1.0 if id in [3, 5, 6, 12] else 1.0
			var target := house.global_position + Vector3.UP * 2.4
			app.camera.global_position = target + house.global_basis.z * side * 23.0 + house.global_basis.x * 6.0 + Vector3.UP * 9.0
			app.camera.look_at(target)
			await _save(viewport, "%s/house-%02d.png" % [out, id])
	quit()

func _save(viewport: SubViewport, path: String) -> void:
	await process_frame
	await RenderingServer.frame_post_draw
	var err := viewport.get_texture().get_image().save_png(path)
	if err != OK:
		push_error("Capture failed at %s (%s)" % [path, error_string(err)])
		quit(1)
