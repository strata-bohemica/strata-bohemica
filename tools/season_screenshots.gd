extends SceneTree
## Renders the same overview at noon in each season (SB-016 evidence). Needs a display, not --headless.
## usage: godot --path . --windowed --resolution 960x540 -s res://tools/season_screenshots.gd -- OUTDIR
const Scene = preload("res://museum/app/museum_village.tscn")
const Season = preload("res://museum/core/season.gd")

func _initialize() -> void:
	await process_frame
	var args := OS.get_cmdline_user_args()
	var out := args[0] if args.size() > 0 else "evidence/SB-016"
	DirAccess.make_dir_recursive_absolute(out)
	var app := Scene.instantiate()
	root.add_child(app)
	await process_frame
	app.paused = true
	app.weather.set_enabled(false)
	app.select(0)
	var day := float(app.period.day_length_s)
	var year := Season.year_length(day)
	for pair in [["spring", 0.0], ["summer", 0.25], ["autumn", 0.5], ["winter", 0.75]]:
		app.t = float(pair[1]) * year + 0.5 * day
		app._refresh(0.0)
		app.cam_target = app._focus_target()
		app.cam_dist = app.OVERVIEW_DIST
		for k in 8:
			await process_frame
		root.get_texture().get_image().save_png("%s/%s.png" % [out, pair[0]])
	quit()
