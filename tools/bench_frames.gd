extends SceneTree
## Frame time of one epoch at "noon, overview" (SB-214), measured the same way for every epoch of a run and interleaved.
## usage: godot --path . --windowed --resolution 1280x800 -s res://tools/bench_frames.gd -- N FRAMES LBA ENE LBA ENE ...
## Prints one line per run: epoch, scene, median frame time (ms), mean, and the frame count. vsync is off, the window may
## be somewhere else; the scene is built from the epoch's own data, exactly as the museum builds it, then left standing at
## noon with the camera in the overview position: no input, no audio, no time advancing between frames.
const Scene = preload("res://museum/app/museum_village.tscn")

func _initialize() -> void:
	await process_frame
	var args := OS.get_cmdline_user_args()
	var frames := int(args[0]) if args.size() > 0 else 300
	var epochs: Array = []
	for i in range(1, args.size()):
		epochs.append(str(args[i]))
	if epochs.is_empty():
		epochs = ["bronze_late"]
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	for epoch in epochs:
		await _run(epoch, frames)
	quit(0)

## One run: build the epoch, freeze it at noon in the overview, then time `frames` frames.
func _run(epoch: String, frames: int) -> void:
	var app := Scene.instantiate()
	app.epoch_id = epoch                             # the preset wins over the saved choice (museum_village.gd)
	root.add_child(app)
	await process_frame
	await process_frame
	app.paused = true
	app.weather.set_enabled(false)                    # the weather is a separate card (SB-015)
	app.t = 0.5 * float(app.period.day_length_s)      # noon: the sun at its highest, the fires out
	app._refresh(0.0)
	await process_frame
	var times: Array = []
	var last := Time.get_ticks_usec()
	for i in frames:
		await process_frame
		var now := Time.get_ticks_usec()
		if i > 0:                                     # the first frame includes the first draw of everything
			times.append(float(now - last) / 1000.0)
		last = now
	times.sort()
	var median := float(times[times.size() / 2]) if not times.is_empty() else 0.0
	var total := 0.0
	for v in times:
		total += float(v)
	var mean := total / float(maxi(times.size(), 1))
	print("%s\tframes=%d\tmedian_ms=%.2f\tmean_ms=%.2f" % [epoch, times.size(), median, mean])
	app.queue_free()
	await process_frame
