extends SceneTree
## The Mini child pilot clip: house 3 selected at the default focus distance, overlay hidden, the first gesture of the
## morning (observe, echo, pause, turn back) with a few seconds either side. Time is set per frame, so the clip is the
## same on every run.
##   godot --path . --resolution 1280x720 --fixed-fps 30 --write-movie OUT.avi --script res://tools/mini_child_capture.gd
const Scene = preload("res://museum/app/museum_village.tscn")
const Watcher = preload("res://museum/core/watcher.gd")
const FPS := 30.0
const LEAD_S := 3.0
const TAIL_S := 2.5

func _initialize() -> void:
	var app = Scene.instantiate()
	root.add_child(app)
	await process_frame
	app.paused = true
	if not app._change_village("bronze_late", true, 0.0):
		quit(2)
		return
	if not app.transition.is_empty():
		app._apply_transition(1.0)
	app.select(3)
	app.set_process(false)
	for layer in app.find_children("*", "CanvasLayer", true, false):
		layer.visible = false
	var child: Dictionary = {}
	for p in app.village.people:
		if p.def.has("watch"):
			child = p
	var sched = app.village.homesteads[3].schedule
	var w: Dictionary = Watcher.window(child.def.watch, sched.durations.worker, sched.craft)
	var day := float(app.period.day_length_s)
	var work_from := 0.0
	for seg in app.period.segments:
		if str(seg.id) == "work":
			work_from = float(seg["from"]) * day
			break
	var t0: float = work_from + float(w.start) - LEAD_S
	var t1: float = work_from + float(w.end) + TAIL_S
	print("child clip: t %.2f .. %.2f s (gesture %.2f .. %.2f)" % [t0, t1, work_from + w.start, work_from + w.end])
	app.t = t0
	for i in 30:                                  # let the camera settle on house 3 before the clip starts
		app._refresh(1.0 / FPS)
	var n := int(ceil((t1 - t0) * FPS))
	for i in n:
		app.t = t0 + i / FPS
		app._refresh(1.0 / FPS)
		await process_frame
	quit(0)
