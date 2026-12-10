extends RefCounted
## A villager who watches a homestead worker, as a pure function of time and that worker's own schedule.
## The Mini child at the grinder's yard (house 3) uses it: it stands at `at` in the house frame and faces the worker
## wherever the schedule puts her. Once in each work segment, after `after_strokes` full strokes, it observes one stroke,
## echoes the next one in step with her (the echo clip is played at the worker's own clip time), pauses, and turns back.
##
##   "watch": {"house": 3, "at": [x, z], "stroke": "grind", "after_strokes": 5, "aside_deg": 35,
##             "clips": {"watch": "...", "echo": "...", "pause": "...", "turn": "..."}}
##
## Timeline of one gesture, in seconds into a work segment (E = the worker's enter clip, S = one stroke):
##   [g, g+S)            observe   (watch clip, facing her)            g = E + after_strokes * S
##   [g+S, g+2S)         echo      (echo clip at her clip time; turns aside by aside_deg over TURN_S)
##   [g+2S, g+2S+PAUSE)  pause     (holds still, looks at its hands)
##   [.., +TURN_S)       turn      (turns back toward her; the turn clip ends in the watch pose)
## PAUSE_S + TURN_S is one stroke, so the watch clip resumes at clip time 0 on her stroke. Outside her work the child
## keeps the person's own cycle (idle and rest). The choreography and timings are class F.

const Animals = preload("res://museum/core/animals.gd")
const APPROACH_S := 4.0
const APPROACH_M := 3.2
const PAUSE_S := 1.2
const TURN_S := 0.8

## Seconds into the work segment and the segment's length, or {} when the worker is not in a work segment.
static func _work_clock(schedule, t: float) -> Dictionary:
	var tt: float = t + float(schedule.day_offset_s)
	var idx: int = schedule.segment_index_at(tt)
	var seg: Dictionary = schedule.period.segments[idx]
	if str(seg.id) != "work":
		return {}
	var day: float = schedule.clock.day_length
	return {"local": (schedule.clock.fraction(tt) - float(seg["from"])) * day, "len": (float(seg["to"]) - float(seg["from"])) * day}

## Where the gesture starts in a work segment, from the worker's clip lengths: {"start", "stroke", "end"}.
static func window(watch: Dictionary, worker_durations: Dictionary, craft: Dictionary) -> Dictionary:
	var enter := float(worker_durations.get(str(craft.block.get("enter", "")), 0.0))
	var stroke := float(worker_durations.get(str(watch.stroke), 2.0))
	var start := enter + float(watch.get("after_strokes", 5)) * stroke
	return {"enter": enter, "start": start, "stroke": stroke, "end": start + 2.0 * stroke + PAUSE_S + TURN_S}

## The person's state at t: {stage, clip, clip_time, yaw (house frame, radians), worker (her state)}.
## person: the village `people` entry (its cycle is used outside her work); lengths: the person's clip lengths.
static func state_at(person: Dictionary, schedule, t: float, lengths: Dictionary) -> Dictionary:
	var watch: Dictionary = person.watch
	var clips: Dictionary = watch.clips
	var worker: Dictionary = schedule.state_at(t)
	var at := Vector3(float(watch.at[0]), 0.0, float(watch.at[1]))
	var to_worker: Vector3 = (worker.pos as Vector3) - at
	var facing := atan2(to_worker.x, to_worker.z)
	var aside := deg_to_rad(float(watch.get("aside_deg", 35.0)))
	var out := {"stage": "rest", "clip": "", "clip_time": 0.0, "yaw": facing, "worker": worker, "offset_x": APPROACH_M, "visible": false}
	var wc := _work_clock(schedule, t)
	if wc.is_empty():
		var pose: Dictionary = Animals.pose_at(person, t, lengths)
		out.clip = pose.clip
		out.clip_time = pose.clip_time
		return out
	var w := window(watch, schedule.durations.worker, schedule.craft)
	var local: float = wc.local
	var watch_len := float(lengths.get(str(clips.watch), w.stroke))
	# the watch loop is in step with her strokes, so the echo and the turn meet it at clip time 0
	out.stage = "watch"
	out.clip = clips.watch
	out.clip_time = fposmod(local - float(w.enter), watch_len)
	if float(w.end) > float(wc.len) - float(schedule.durations.worker.get(str(schedule.craft.block.get("exit", "")), 0.0)):
		return out          # the segment is too short for the whole gesture: the child only watches
	var u: float = local - float(w.start)
	var elapsed: float = float(w.end) - float(w.start)
	if u >= -APPROACH_S and u < elapsed + APPROACH_S:
		out.visible = true
		out.offset_x = 0.0
		if u < 0.0 or u >= elapsed:
			var leaving := u >= elapsed
			var step_time := u - elapsed if leaving else APPROACH_S + u
			out.offset_x = APPROACH_M * (step_time if leaving else APPROACH_S - step_time) / APPROACH_S
			out.yaw = PI / 2.0 if leaving else -PI / 2.0
			out.clip = "walk"
			out.clip_time = fposmod(step_time, float(lengths.walk))
			return out
	if u < 0.0 or u >= elapsed:
		return out
	if u < w.stroke:
		out.stage = "observe"
	elif u < 2.0 * w.stroke:
		out.stage = "echo"
		out.clip = clips.echo
		# her own clip time: the echo moves with the stroke it copies (she is on the stroke clip here)
		out.clip_time = float(worker.clip_time) if str(worker.clip) == str(watch.stroke) else u - w.stroke
		out.yaw = facing + aside * smoothstep(0.0, TURN_S, u - w.stroke)
	elif u < 2.0 * w.stroke + PAUSE_S:
		out.stage = "pause"
		out.clip = clips.pause
		out.clip_time = minf(u - 2.0 * w.stroke, PAUSE_S - 0.001)
		out.yaw = facing + aside
	else:
		var k: float = u - 2.0 * w.stroke - PAUSE_S
		out.stage = "turn"
		out.clip = clips.turn
		out.clip_time = minf(k, TURN_S - 0.001)
		out.yaw = facing + aside * (1.0 - smoothstep(0.0, TURN_S, k))
	return out
