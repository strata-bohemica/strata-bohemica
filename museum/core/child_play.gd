extends RefCounted
## A short running jump across a line the child traces in the dirt. The child
## walks away, looks down the same line and takes a second run from the far side.
## Distances follow the authored speed of CHILDPLAY-001's locomotion clips.
const RUN_M_S := 1.8
const RUN_S := 1.4
const AIR_S := 0.65
const LAND_S := RUN_S
const LOOK_S := 1.2
const CROSS_S := RUN_S + AIR_S + LAND_S + LOOK_S
const HALF_M := RUN_M_S * (RUN_S + AIR_S * 0.5)
const BACK_S := HALF_M / 0.9
const DURATION := 2.0 + BACK_S + 2.0 * CROSS_S

static func at(t: float, day: float, start_fraction: float, lengths: Dictionary) -> Dictionary:
	var s := fposmod(t, day) - start_fraction * day
	var pose := {"visible": s >= 0.0 and s < DURATION, "x": 0.0, "lift": 0.0, "yaw": PI / 2.0,
		"clip": "crouch_enter", "time": 0.0}
	if not pose.visible:
		return pose
	if s < 2.0:
		pose.clip = "crouch_enter" if s < 1.0 else "crouch_exit"
		pose.time = fposmod(s, 1.0) * float(lengths[pose.clip])
		return pose
	s -= 2.0
	if s < BACK_S:
		pose.yaw = -PI / 2.0
		pose.x = -s * 0.9
		pose.clip = "follow_walk"
		pose.time = fposmod(s, float(lengths.follow_walk))
		return pose
	s -= BACK_S
	var direction := 1.0 if s < CROSS_S else -1.0
	s = fposmod(s, CROSS_S)
	pose.yaw = direction * PI / 2.0
	pose.x = -direction * HALF_M
	if s < RUN_S:
		pose.x += direction * RUN_M_S * s
		pose.clip = "chase_run"
		pose.time = fposmod(s, float(lengths.chase_run))
	elif s < RUN_S + AIR_S:
		var air := (s - RUN_S) / AIR_S
		pose.x = direction * RUN_M_S * AIR_S * (air - 0.5)
		pose.lift = 1.4 * air * (1.0 - air)
		pose.time = float(lengths.crouch_enter) * 0.35 * sin(PI * air)
	else:
		var land := s - RUN_S - AIR_S
		var stop := clampf(land / LAND_S, 0.0, 1.0)
		pose.x = direction * (RUN_M_S * AIR_S * 0.5 + (HALF_M - RUN_M_S * AIR_S * 0.5) * stop)
		pose.clip = "chase_run" if land < LAND_S else "crouch_enter"
		pose.time = fposmod(RUN_S + land, float(lengths.chase_run)) if land < LAND_S else 0.0
		pose.yaw += PI * smoothstep(0.0, LOOK_S, land - LAND_S)
	return pose
