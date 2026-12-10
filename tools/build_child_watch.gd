extends SceneTree
## Builds the Mini child's watching gesture as pose tracks on the shipped PERSON-VAR-001 child rig:
## res://assets/BREZ-CHILD-001/child_watch.tres, an AnimationLibrary with five clips (watch, echo, pause, turn, jump).
## The .tres is plain keyframes; open it on the child's AnimationPlayer to edit a key by hand, or change the pose table
## below and run this again:
##   godot --headless --path . --script res://tools/build_child_watch.gd
## No mesh, skin or texture is added: the clips only turn the child's existing 23 bones.
##
## The echo copies the grinder's own stroke: it samples the WORK-001 grinder's right hand along her front over the
## `grind` clip, and the child's arms reach forward and draw back by that same curve (scaled to a child, and eased in
## and out so the clip starts and ends in the watch pose). The museum plays the echo at the grinder's clip time.
## Pose angles are degrees about the child's model axes (+X its left, +Y up, +Z its front). Class F: a game gesture.

const CHILD := "res://assets/PERSON-VAR-001/r001/models/person_child.glb"
const WORKER := "res://assets/WORK-001/r001/models/person_grinding.glb"
const OUT := "res://assets/BREZ-CHILD-001/child_watch.tres"
const FPS := 5.0
const STROKE_S := 2.0       # the grinder's `grind` clip
const PAUSE_S := 1.2        # museum/core/watcher.gd PAUSE_S
const TURN_S := 0.8         # museum/core/watcher.gd TURN_S

# ---- pose table (degrees) -----------------------------------------------------------------------------------------
# watch: standing, eyes on the quern in front, a slow breath.
const WATCH := {"head": [14, 0, 0], "neck": [6, 0, 0], "chest": [2, 0, 0]}
const BREATH_DEG := 1.2
# echo: one small push-and-draw, hands together low in front, a lean that follows the reach.
const ECHO_BASE := {"spine": [30, 0, 0], "chest": [18, 0, 0], "head": [-10, 0, 0],
	"upper_arm.L": [-68, 0, -9], "upper_arm.R": [-68, 0, 9], "forearm.L": [-16, 0, 0], "forearm.R": [-16, 0, 0],
	"hand.L": [12, 0, 0], "hand.R": [12, 0, 0]}
const ECHO_REACH := {"spine": [15, 0, 0], "upper_arm.L": [-32, 0, 0], "upper_arm.R": [-32, 0, 0],
	"forearm.L": [24, 0, 0], "forearm.R": [24, 0, 0]}      # added at full forward reach, subtracted at full draw
const ECHO_EASE_S := 0.4
# At the jump apex the arms spread for balance and both knees tuck beneath the child.
const JUMP := {"upper_arm.L": [0, 0, 65], "upper_arm.R": [0, 0, -65],
	"thigh.L": [-38, 0, 0], "thigh.R": [-38, 0, 0], "shin.L": [62, 0, 0], "shin.R": [62, 0, 0],
	"chest": [12, 0, 0], "head": [-5, 0, 0]}
# pause: still, looking down at its own hands, a slight tilt of the head.
const PAUSE := {"head": [26, 10, 4], "neck": [8, 0, 0], "chest": [2, 0, 0],
	"upper_arm.L": [-14, 0, -6], "upper_arm.R": [-14, 0, 6], "forearm.L": [-38, 0, 0], "forearm.R": [-38, 0, 0],
	"hand.L": [16, 0, 0], "hand.R": [16, 0, 0]}
const PAUSE_SETTLE_S := 0.45

var _skel: Skeleton3D
var _base: Dictionary = {}       # bone index -> local rotation of the idle pose at t=0 (the child's standing pose)
var _pelvis_pos := Vector3.ZERO
var _prefix := ""                # the skeleton's track path ("…/Skeleton3D") as the GLB's own clips use it

func _initialize() -> void:
	var child := (load(CHILD) as PackedScene).instantiate() as Node3D
	root.add_child(child)
	_skel = child.find_children("*", "Skeleton3D", true, false)[0]
	var player := child.find_children("*", "AnimationPlayer", true, false)[0] as AnimationPlayer
	var idle := player.get_animation("idle")
	_prefix = str(idle.track_get_path(0)).split(":")[0]
	player.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
	player.play("idle")
	player.seek(0.0, true)
	player.advance(0.0)
	for i in _skel.get_bone_count():
		_base[i] = _skel.get_bone_pose_rotation(i)
	_pelvis_pos = _skel.get_bone_pose_position(_skel.find_bone("pelvis"))
	var stroke := _stroke_curve()
	var lib := AnimationLibrary.new()
	lib.add_animation("jump", _clip(1.0, false, func(t): return _blend({}, JUMP, sin(PI * t))))
	lib.add_animation("watch", _clip(STROKE_S, true, func(t): return _watch(t)))
	lib.add_animation("echo", _clip(STROKE_S, false, func(t): return _echo(t, stroke)))
	lib.add_animation("pause", _clip(PAUSE_S, false, func(t): return _blend(_watch(0.0), PAUSE, _ease(t / PAUSE_SETTLE_S))))
	lib.add_animation("turn", _clip(TURN_S, false, func(t): return _blend(PAUSE, _watch(0.0), _ease(t / TURN_S))))
	DirAccess.make_dir_recursive_absolute(OUT.get_base_dir())
	var err := ResourceSaver.save(lib, OUT)
	print("child_watch: saved %s (%s), stroke forward-most at %.1f s" % [OUT, error_string(err), stroke.peak])
	quit(0 if err == OK else 1)

## The grinder's stroke over her `grind` clip: her right hand along her front, -1 (drawn back) .. +1 (pushed forward).
func _stroke_curve() -> Dictionary:
	var worker := (load(WORKER) as PackedScene).instantiate() as Node3D
	root.add_child(worker)
	var sk := worker.find_children("*", "Skeleton3D", true, false)[0] as Skeleton3D
	var ap := worker.find_children("*", "AnimationPlayer", true, false)[0] as AnimationPlayer
	ap.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
	var hand := sk.find_bone("hand.R")
	var z: Array[float] = []
	var n := int(round(STROKE_S * FPS))
	for k in n + 1:
		ap.play("grind")
		ap.seek(minf(k / FPS, STROKE_S - 0.001), true)
		ap.advance(0.0)
		sk.force_update_all_bone_transforms()
		z.append(sk.get_bone_global_pose(hand).origin.z)
	var lo: float = z.min()
	var hi: float = z.max()
	var s: Array[float] = []
	for v in z:
		s.append(0.0 if hi - lo < 1e-5 else (v - lo) / (hi - lo) * 2.0 - 1.0)
	worker.free()
	return {"s": s, "peak": s.find(s.max()) / FPS}

func _ease(x: float) -> float:
	return smoothstep(0.0, 1.0, clampf(x, 0.0, 1.0))

func _watch(t: float) -> Dictionary:
	var pose: Dictionary = WATCH.duplicate(true)
	var b := BREATH_DEG * sin(TAU * t / STROKE_S)
	pose["chest"] = [pose.chest[0] + b, 0, 0]
	return pose

func _echo(t: float, stroke: Dictionary) -> Dictionary:
	var s: float = stroke.s[clampi(int(round(t * FPS)), 0, stroke.s.size() - 1)]
	var env := _ease(t / ECHO_EASE_S) * (1.0 - _ease((t - (STROKE_S - ECHO_EASE_S)) / ECHO_EASE_S))
	var held := {}
	for bone in ECHO_BASE:
		var a: Array = ECHO_BASE[bone]
		var r: Array = ECHO_REACH.get(bone, [0, 0, 0])
		held[bone] = [a[0] + r[0] * s, a[1] + r[1] * s, a[2] + r[2] * s]
	return _blend(_watch(0.0), held, env)

## Per-bone angles from a to b by k (bones missing in one side count as 0).
func _blend(a: Dictionary, b: Dictionary, k: float) -> Dictionary:
	var out := {}
	for bone in a.keys() + b.keys():
		var x: Array = a.get(bone, [0, 0, 0])
		var y: Array = b.get(bone, [0, 0, 0])
		out[bone] = [lerpf(x[0], y[0], k), lerpf(x[1], y[1], k), lerpf(x[2], y[2], k)]
	return out

## Local bone rotations for a pose: each listed bone is turned about the model axes on top of its parent's new pose.
func _locals(pose: Dictionary) -> Dictionary:
	var global := {}
	var out := {}
	for i in _skel.get_bone_count():
		var p := _skel.get_bone_parent(i)
		var parent_g: Basis = global[p] if p >= 0 else Basis.IDENTITY
		var base_local := Basis(_base[i] as Quaternion)
		var g := parent_g * base_local
		var deg: Array = pose.get(_skel.get_bone_name(i), [0, 0, 0])
		if deg != [0, 0, 0]:
			var r := Basis.from_euler(Vector3(deg_to_rad(deg[0]), deg_to_rad(deg[1]), deg_to_rad(deg[2])))
			g = r * g
		global[i] = g
		out[i] = (parent_g.inverse() * g).get_rotation_quaternion()
	return out

## One clip: a rotation track per bone (one key when the bone does not move) and the pelvis height of the idle pose.
func _clip(length: float, loop: bool, pose_at: Callable) -> Animation:
	var anim := Animation.new()
	anim.length = length
	anim.loop_mode = Animation.LOOP_LINEAR if loop else Animation.LOOP_NONE
	var n := int(round(length * FPS))
	var frames: Array = []
	for k in n + 1:
		frames.append(_locals(pose_at.call(minf(k / FPS, length))))
	var pos_track := anim.add_track(Animation.TYPE_POSITION_3D)
	anim.track_set_path(pos_track, NodePath("%s:pelvis" % _prefix))
	anim.position_track_insert_key(pos_track, 0.0, _pelvis_pos)
	for i in _skel.get_bone_count():
		var track := anim.add_track(Animation.TYPE_ROTATION_3D)
		anim.track_set_path(track, NodePath("%s:%s" % [_prefix, _skel.get_bone_name(i)]))
		var still := true
		for f in frames:
			still = still and (f[i] as Quaternion).is_equal_approx(frames[0][i])
		if still:
			anim.rotation_track_insert_key(track, 0.0, frames[0][i])
			continue
		for k in frames.size():
			anim.rotation_track_insert_key(track, minf(k / FPS, length), frames[k][i])
	return anim
