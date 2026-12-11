extends SceneTree
## The Mini child at the grinder's yard (core/watcher.gd, assets/BREZ-CHILD-001): it replaces the standing child of the
## Mini tableau, stands clear of the quern, the worn ground, the pig and the paths, is a 7-9 year old beside the 1.70 m
## adult, and once in each work segment observes one stroke, echoes the next in step with the grinder's own clip,
## pauses and turns back to her. Maxi keeps its people as they were.

const T = preload("res://checks/museum_village/t.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Schema = preload("res://museum/core/schema.gd")
const Watcher = preload("res://museum/core/watcher.gd")
const ChildPlay = preload("res://museum/core/child_play.gd")
const Scene = preload("res://museum/app/museum_village.tscn")
const VillageView = preload("res://museum/view/village_view.gd")
const LIBRARY := "res://assets/BREZ-CHILD-001/child_watch.tres"
const ADULT_M := 1.70                       # PERSON-001 r002
const CHILD_REST_TOP_M := 1.1448            # PERSON-VAR-001 person_child, rest head top (asset.json)
# The working-yards wear patch at house 3 (house frame; feat/mini-working-yards yard_wear "3"). Our spot keeps clear of it.
const WEAR_CENTER := Vector2(-1, 6)
const WEAR_RADII := Vector2(2, 1.3)
const STEP := 0.05

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var mini := Loader.load_all("bronze_late", true)
	var maxi := Loader.load_all("bronze_late", false)
	t.ok(mini.get("loaded", false) and maxi.get("loaded", false), "Mini and Maxi load")
	if not (mini.get("loaded", false) and maxi.get("loaded", false)):
		quit(t.finish("child_watch"))
		return
	_check_data(t, mini.village, maxi.village, float(mini.period.day_length_s))
	var view := VillageView.new()
	root.add_child(view)
	view.build(mini.village, mini.terrain, mini.occupied, mini.pending)
	var child: Dictionary = {}
	for p in view.people:
		if p.def.has("watch"):
			child = p
	t.ok(not child.is_empty(), "the view builds the watching child")
	if child.is_empty():
		quit(t.finish("child_watch"))
		return
	_check_site(t, view, child, mini)
	_check_scale(t, child)
	_check_timeline(t, view, child, mini)
	_check_library(t, child)
	_check_play(t, view, mini)
	view.free()
	await _switch_paused(t)
	quit(t.finish("child_watch"))

func _check_data(t, village: Dictionary, maxi_village: Dictionary, day: float) -> void:
	t.eq(Schema.validate_village(village, day).size(), 0, "the Mini village validates: %s" % [", ".join(Schema.validate_village(village, day))])
	var watchers := 0
	var standing_children := 0
	var kinds := {}
	for p in village.people:
		kinds[str(p.asset)] = true
		if p.has("watch"):
			watchers += 1
		elif str(p.asset) == "PERSON-VAR-001/person_child":
			standing_children += 1
	t.eq(watchers, 1, "Mini has one watching child")
	t.eq(standing_children, 0, "the standing child of the Mini tableau is replaced")
	t.ok(kinds.has("PERSON-VAR-001/person_elder") and kinds.has("CHILDPLAY-001/person_childplay"), "the elder and the child at play stay")
	var maxi_children := 0
	for p in maxi_village.people:
		t.ok(not p.has("watch"), "Maxi has no watcher")
		if str(p.asset) == "PERSON-VAR-001/person_child":
			maxi_children += 1
	t.eq(maxi_children, 1, "Maxi keeps its standing child")

func _check_site(t, view, child: Dictionary, world: Dictionary) -> void:
	var w: Dictionary = child.def.watch
	var at := Vector2(float(w.at[0]), float(w.at[1]))
	var house: Node3D = view.house_roots[int(w.house)]
	var local: Vector3 = house.transform.affine_inverse() * (child.root as Node3D).position
	t.ok(Vector2(local.x, local.z).distance_to(at) < 1e-3, "the child stands at its place in the house frame")
	t.ok(absf((child.root as Node3D).position.y - world.terrain.height_at(child.root.position.x, child.root.position.z)) < 1e-4, "the child stands on the ground")
	var workplace: Vector3 = view.homesteads[int(w.house)].view.workplace.origin
	var d := at.distance_to(Vector2(workplace.x, workplace.z))
	t.ok(d >= 1.8 and d <= 3.5, "near enough to see the stroke, clear of the quern and the kneeling worker (%.2f m)" % d)
	var q := (at - WEAR_CENTER) / WEAR_RADII
	t.ok(q.length() > 1.0, "outside the working-yards wear patch (%.2f)" % q.length())
	var box: AABB = view.house_boxes[int(w.house)].grow(1.0)
	t.ok(not box.has_point(Vector3(at.x, box.get_center().y, at.y)), "clear of the house and its eaves")
	for a in view.homesteads[int(w.house)].data.get("animals", []):
		t.ok(at.distance_to(Vector2(float(a.pos[0]), float(a.pos[2]))) >= 1.5, "clear of the %s" % str(a.asset))
	var nearest := INF
	var xz := Vector2(child.root.position.x, child.root.position.z)
	for path in world.village.paths:
		for i in range(path.size() - 1):
			var p0 := Vector2(path[i][0], path[i][1])
			var p1 := Vector2(path[i + 1][0], path[i + 1][1])
			nearest = minf(nearest, xz.distance_to(Geometry2D.get_closest_point_to_segment(xz, p0, p1)))
	t.ok(nearest >= 1.0, "clear of the shared paths (%.2f m)" % nearest)
	# the worker's own walk from the door to the quern
	var sched = view.homesteads[int(w.house)].schedule
	var route: Array = sched.route_in
	var walk := INF
	for i in range(route.size() - 1):
		var a: Vector3 = route[i]
		var b: Vector3 = route[i + 1]
		walk = minf(walk, at.distance_to(Geometry2D.get_closest_point_to_segment(at, Vector2(a.x, a.z), Vector2(b.x, b.z))))
	t.ok(walk >= 1.0, "clear of the grinder's walk to the quern (%.2f m)" % walk)

func _check_scale(t, child: Dictionary) -> void:
	var top := CHILD_REST_TOP_M * float(child.def.get("scale", 1.0))
	t.ok(top >= 1.18 and top <= 1.30, "stature of a 7-9 year old (%.3f m)" % top)
	var ratio := top / ADULT_M
	t.ok(ratio >= 0.69 and ratio <= 0.77, "beside the 1.70 m adult (%.2f)" % ratio)
	t.ok(absf(child.root.scale.x - child.root.scale.y) < 1e-6 and absf(child.root.scale.y - child.root.scale.z) < 1e-6, "scaled evenly: narrow shoulders and the large head stay")

func _check_timeline(t, view, child: Dictionary, world: Dictionary) -> void:
	var w: Dictionary = child.def.watch
	var home: Dictionary = view.homesteads[int(w.house)]
	var sched = home.schedule
	var day := float(world.period.day_length_s)
	var segs: Array = world.period.segments
	var gestures := 0
	var first_work := INF
	for seg in segs:
		if str(seg.id) != "work":
			continue
		var t0 := float(seg["from"]) * day
		first_work = minf(first_work, t0)
		var t1 := float(seg["to"]) * day
		var order: Array[String] = []
		var echo_from := INF
		var echo_to := -INF
		var synced := true
		var view_synced := true
		var faced := true
		var aside_ok := true
		var x := t0
		while x < t1:
			var s: Dictionary = Watcher.state_at(child.def, sched, x, child.lengths)
			if order.is_empty() or order[order.size() - 1] != s.stage:
				order.append(s.stage)
			var to_w: Vector3 = (s.worker.pos as Vector3) - Vector3(float(w.at[0]), 0, float(w.at[1]))
			var facing := atan2(to_w.x, to_w.z)
			var off := wrapf(float(s.yaw) - facing, -PI, PI)
			if s.stage == "echo":
				echo_from = minf(echo_from, x)
				echo_to = maxf(echo_to, x)
				synced = synced and str(s.worker.clip) == str(w.stroke) and absf(float(s.clip_time) - float(s.worker.clip_time)) < 1e-6
				if absf(x - roundf(x)) < 1e-6:          # a few frames through the view: the child's player and hers
					view.apply(x, 0.0, false)
					var hers: AnimationPlayer = home.view.skins.worker.driver.player
					var its: AnimationPlayer = child.driver.player
					view_synced = view_synced and its.current_animation.ends_with("/echo") and hers.current_animation == str(w.stroke) \
						and absf(its.current_animation_position - hers.current_animation_position) < 1e-4
			elif s.stage == "pause":
				aside_ok = aside_ok and absf(angle_difference(s.yaw, s.worker.yaw)) < 1e-3
			elif s.stage == "watch" and s.clip != "walk":
				faced = faced and absf(off) < 1e-4
			x += STEP
		var expect: Array[String] = ["watch", "observe", "echo", "pause", "turn", "watch"]
		t.eq(order, expect, "work at %.1f s: watch, observe, echo once, pause, turn back, watch" % t0)
		if order == expect:
			gestures += 1
		t.ok(absf(echo_to - echo_from + STEP - 4.0) < STEP * 1.5, "the echo spans two strokes (%.2f s)" % (echo_to - echo_from + STEP))
		t.ok(synced, "the echo plays at the grinder's own clip time on her stroke")
		t.ok(view_synced, "on screen the child's echo and her grind are at the same clip position")
		t.ok(faced, "while it watches, the child faces her")
		t.ok(aside_ok, "it pauses parallel to the worker")
		var end := t0 + float(Watcher.window(w, sched.durations.worker, sched.craft).end) + 0.01
		var after: Dictionary = Watcher.state_at(child.def, sched, end, child.lengths)
		t.eq(after.stage, "watch", "after the turn it watches her again")
	t.eq(gestures, 2, "one gesture in each of the two work segments, none elsewhere")
	# a pure function of time, the same every day
	for x in [3.0, 115.9, 117.3, 119.1, 121.0, 200.0]:
		var a: Dictionary = Watcher.state_at(child.def, sched, x, child.lengths)
		var b: Dictionary = Watcher.state_at(child.def, sched, x + day, child.lengths)
		t.eq([a.stage, a.clip, snappedf(a.clip_time, 1e-6), snappedf(a.yaw, 1e-6)], [b.stage, b.clip, snappedf(b.clip_time, 1e-6), snappedf(b.yaw, 1e-6)], "same state a day later at %.1f s" % x)
	# Outside work and on either side of the visit, the child is absent.
	var night: Dictionary = Watcher.state_at(child.def, sched, 10.0, child.lengths)
	t.ok(not night.visible, "child is absent outside the grinder's work")
	var window := Watcher.window(w, sched.durations.worker, sched.craft)
	var start := first_work + float(window.start)
	for sample in [[-Watcher.APPROACH_S - 0.1, false], [-Watcher.APPROACH_S + 0.1, true], [0.0, true], [float(window.end) - float(window.start) + Watcher.APPROACH_S + 0.001, false]]:
		view.apply(start + float(sample[0]), 0.0, false)
		t.ok(child.root.visible, "child stays in the daytime yard")
		t.eq(child.performing, sample[1], "the interaction runs only during the visit at offset %.1f" % float(sample[0]))

## Clip joins: the echo, pause and turn meet each other and the watch loop in the same pose; no texture, small file.
func _check_library(t, child: Dictionary) -> void:
	var bytes := FileAccess.get_file_as_bytes(LIBRARY).size()
	t.ok(bytes > 0 and bytes < 50 * 1024, "gesture library under 50 KB (%d bytes)" % bytes)
	var lib: AnimationLibrary = load(LIBRARY)
	for clip in ["watch", "echo", "pause", "turn"]:
		t.ok(lib.has_animation(clip), "library has %s" % clip)
	t.eq(lib.get_animation("echo").length, 2.0, "echo is one grind stroke long")
	t.ok(is_equal_approx(lib.get_animation("pause").length + lib.get_animation("turn").length, 2.0), "pause and turn take one stroke")
	var text := FileAccess.get_file_as_string(LIBRARY)
	t.ok(not text.contains("Image") and not text.contains("Texture"), "the library carries no image")
	var joins := [["watch", 0.0, "echo", 0.0], ["echo", 1.999, "pause", 0.0], ["pause", 1.199, "turn", 0.0], ["turn", 0.799, "watch", 0.0]]
	var lib_name := LIBRARY.get_file().get_basename()
	for j in joins:
		var a := _pose(child, "%s/%s" % [lib_name, j[0]], j[1])
		var b := _pose(child, "%s/%s" % [lib_name, j[2]], j[3])
		var worst := 0.0
		for i in a.size():
			worst = maxf(worst, (a[i] as Quaternion).angle_to(b[i]))
		t.ok(rad_to_deg(worst) < 3.0, "%s ends where %s starts (%.2f deg)" % [j[0], j[2], rad_to_deg(worst)])

func _pose(child: Dictionary, clip: String, at: float) -> Array:
	child.driver.apply(clip, at)
	var sk: Skeleton3D = child.driver.skeleton
	var out := []
	for i in sk.get_bone_count():
		out.append(sk.get_bone_pose_rotation(i))
	return out

func _check_play(t, view, world) -> void:
	var player: Dictionary = {}
	for p in view.people:
		if p.def.has("play_start"):
			player = p
	t.ok(not player.is_empty(), "one child initiates play in Mini")
	if player.is_empty():
		return
	var day := float(world.period.day_length_s)
	var start := day * float(player.def.play_start)
	var watcher: Dictionary = {}
	for p in view.people:
		if p.def.has("watch"):
			watcher = p
	var schedule = view.homesteads[int(watcher.def.watch.house)].schedule
	var overlapping := 0
	for tick in ceili(day * 2.0):
		var time := tick * 0.5
		var shared := Watcher.state_at(watcher.def, schedule, time, watcher.lengths)
		var solo := ChildPlay.at(time, day, float(player.def.play_start), player.lengths)
		if shared.visible and solo.visible:
			overlapping += 1
	t.eq(overlapping, 0, "the camera never has to choose between simultaneous child moments")
	var first_crossing := start + 2.0 + ChildPlay.BACK_S + ChildPlay.RUN_S + ChildPlay.AIR_S * 0.5
	var origin := Vector2(float(player.def.pos[0]), float(player.def.pos[1]))
	for season_day in [0, 12, 24, 36]:
		var crossing: float = first_crossing + season_day * day
		view.apply(crossing, 0.0, false)
		var position: Vector3 = player.root.position
		var expected := Vector3(origin.x, world.terrain.height_at(origin.x, origin.y) + 0.35, origin.y)
		t.ok(player.root.visible and position.is_equal_approx(expected), "first jump crosses the same mark at its apex")
		var forward: float = player.root.rotation.y
		var clip_time: float = player.driver.player.current_animation_position
		view.apply(crossing, 0.0, false)
		t.eq(player.root.position, position, "paused jump holds position")
		t.eq(player.driver.player.current_animation_position, clip_time, "paused jump holds pose")
		view.apply(crossing + ChildPlay.CROSS_S, 0.0, false)
		t.ok(player.root.position.is_equal_approx(expected) and cos(player.root.rotation.y - forward) < -0.99, "child jumps back across the mark facing the other way")
		view.apply(start + ChildPlay.DURATION + 1.0, 0.0, false)
		t.ok(player.root.visible and not player.performing, "child returns to quiet play after the jump")
		view.apply(crossing, 0.0, false)
		t.eq(player.root.position, position, "jumping back in time restores position")
		t.eq(player.driver.player.current_animation_position, clip_time, "jumping back in time restores pose")

func _switch_paused(t) -> void:
	var app = Scene.instantiate()
	root.add_child(app)
	await process_frame
	app.paused = true
	app._change_village("bronze_late", true, 0.0)
	for time in [90.0, 108.0, 180.0, 269.9, 270.0, 10.0]:
		app.t = time
		app._refresh(0.0)
		var count := 0
		for p in app.village.people:
			if p.def.has("watch") or p.def.has("play_start"):
				count += int(p.root.is_visible_in_tree())
		t.eq(count, 2 if time >= 90.0 and time < 270.0 else 0, "daytime children at %s" % time)
	app.t = 190.0
	app._refresh(0.0)
	t.ok(app.observer.child_camera.visible and not app.observer.child_camera.button_pressed, "closer views are offered and off by default in Mini")
	t.eq(app.cam_dist, app.base_dist(), "the running child does not change ordinary spectator zoom")
	app.observer.child_camera.button_pressed = true
	app._refresh(0.0)
	var close_dist: float = app.CHILD_CAMERA_DIST * (1.35 if app.narrow else 1.0)
	t.ok(is_equal_approx(app.cam_dist, close_dist), "opt-in frames the play at a readable distance")
	var play_target: Vector3 = app.cam_target
	app.t = 130.0
	app._refresh(0.0)
	t.ok(is_equal_approx(app.cam_dist, close_dist), "opt-in also frames the shared visit")
	t.ok(app.cam_target.distance_to(play_target) > 10.0, "the two moments have distinct targets")
	app.t = 10.0
	app._refresh(0.0)
	t.eq(app.cam_dist, app.dist_goal, "between visits the viewer's distance returns")
	app.t = 190.0
	app._refresh(0.0)
	t.eq(app.cam_target, play_target, "a time jump restores the same framing")
	app.observer.child_camera.button_pressed = false
	app._refresh(0.0)
	t.eq(app.cam_dist, app.dist_goal, "disabling close views restores the overview immediately")
	var first: Vector3
	for p in app.village.people:
		if p.def.has("play_start"):
			first = p.root.position
			_check_orbits(t, app, p)
			t.ok(p.root.visible, "child visible at play time in Mini")
	app._change_village("bronze_late", false, 0.0)
	app._refresh(0.0)
	t.ok(not app.observer.child_camera.visible, "Maxi hides the Mini camera setting")
	t.ok(app.village.people.all(func(p): return not p.def.has("watch") and not p.def.has("play_start")), "switch to Maxi removes both Mini performances")
	app._change_village("bronze_late", true, 0.0)
	app.t = 190.0
	app._refresh(0.0)
	for p in app.village.people:
		if p.def.has("play_start"):
			t.ok(p.root.visible and p.root.position.is_equal_approx(first), "returning to paused Mini rebuilds the same child pose")
	app.free()

## Five samples along the entire run must remain in sight at ordinary overview angles.
func _check_orbits(t, app, p: Dictionary) -> void:
	var obstacles: Array[AABB] = []
	for id in app.village.house_roots:
		var frame: Transform3D = app.village.house_roots[id].global_transform
		obstacles.append(frame * app.village.house_boxes[id])
	for tree in app.village.trees:
		for mesh in tree.find_children("*", "MeshInstance3D", true, false):
			obstacles.append(mesh.global_transform * mesh.get_aabb())
	app.select(0)
	for yaw in [-40, 20, 80]:
		app.orbit_yaw = deg_to_rad(yaw)
		app._refresh(0.0)
		var clear := true
		for fraction in [-1.0, -0.5, 0.0, 0.5, 1.0]:
			var x := float(p.def.pos[0]) + float(fraction) * ChildPlay.HALF_M
			var z := float(p.def.pos[1])
			var point := Vector3(x, app.village.terrain.height_at(x, z) + 0.3, z)
			for box in obstacles:
				if box.grow(0.5).intersects_segment(app.camera.global_position, point) != null:
					clear = false
		t.ok(clear, "play path clears roofs and trees at overview yaw %d" % yaw)
