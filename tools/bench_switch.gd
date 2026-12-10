extends SceneTree
## The time to switch epoch on this machine (SB-214): load the target epoch's data, build its view, and hand it to the
## transition, exactly as museum_village.switch_epoch() does. usage: godot --path . -s res://tools/bench_switch.gd -- LBA ENE
## Prints, per pair, the data load time, the view build time and their sum. Nothing is drawn: this is the cost the visitor
## pays before the transition starts.
const Loader = preload("res://museum/app/village_loader.gd")
const VillageView = preload("res://museum/view/village_view.gd")

func _initialize() -> void:
	await process_frame
	var args := OS.get_cmdline_user_args()
	var pairs: Array = []
	for i in range(0, args.size() - 1, 2):
		pairs.append([str(args[i]), str(args[i + 1])])
	if pairs.is_empty():
		pairs = [["bronze_late", "eneolithic"]]
	for pair in pairs:
		for round_i in 2:                   # the first run reads cold files; report both, the second is the warm cost
			var t0 := Time.get_ticks_usec()
			var target := Loader.load_all(pair[1])
			var t1 := Time.get_ticks_usec()
			if not target.loaded:
				print("%s -> %s: the target does not load %s" % [pair[0], pair[1], target.errors])
				break
			var view := VillageView.new()
			root.add_child(view)
			view.build(target.village, target.terrain, target.occupied, target.pending)
			var t2 := Time.get_ticks_usec()
			print("%s -> %s\t%s\tload_ms=%.0f\tview_ms=%.0f\ttotal_ms=%.0f" % [pair[0], pair[1], "cold" if round_i == 0 else "warm", float(t1 - t0) / 1000.0, float(t2 - t1) / 1000.0, float(t2 - t0) / 1000.0])
			view.queue_free()
			await process_frame
	quit(0)
