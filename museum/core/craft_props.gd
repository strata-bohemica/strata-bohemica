extends RefCounted
## What every prop of a craft is doing, as a pure function of (clip, clip time, working).
## A prop entry in the craft data may carry:
##   "held": [{"node": "handstone_hold", "clip": "grind", "from": 0.0, "to": 2.0}, ...]   in the hand while a rule matches
##   "rest": {...}                                                                       where it is otherwise (omit = hidden)
##   "morph": {"clip": "form_exit", "from": 0.0, "to": 2.0}                               blend-shape weight (0-1) while held
## Props with neither are static scenery (quern, loom, hearth).

## -> {prop_id: {"mode": "static"|"held"|"rest"|"hidden", "node": String, "morph": float}}
static func state(craft: Dictionary, clip: String, clip_time: float, working: bool) -> Dictionary:
	var out := {}
	for prop in craft.props:
		var id: String = prop.id
		if not prop.has("held"):
			out[id] = {"mode": "static", "node": ""}
			continue
		var node := ""
		if working:
			for rule in prop.held:
				if rule.clip != clip:
					continue
				if rule.has("from") and clip_time < float(rule["from"]):
					continue
				if rule.has("to") and clip_time >= float(rule["to"]):
					continue
				node = rule.node
				break
		if node != "":
			var held := {"mode": "held", "node": node}
			if prop.has("morph"):
				held["morph"] = morph_weight(prop.morph, clip, clip_time)
			out[id] = held
		elif prop.has("rest"):
			out[id] = {"mode": "rest", "node": ""}
		else:
			out[id] = {"mode": "hidden", "node": ""}
	return out

## Blend-shape weight of a morphing prop: 0 outside the rule's clip or window, smoothstep inside it.
## The easing is the take's own (MUSEUM-019 eased the bowl wall into place), so a prop that changes shape
## under the hands changes at the rate the hands were authored for (POTTERY-001 r002, BREZ-009).
static func morph_weight(rule: Dictionary, clip: String, clip_time: float) -> float:
	if str(rule.get("clip", "")) != clip:
		return 0.0
	var from := float(rule.get("from", 0.0))
	var to := float(rule.get("to", 0.0))
	if to <= from:
		return 1.0 if clip_time >= from else 0.0
	var u := clampf((clip_time - from) / (to - from), 0.0, 1.0)
	return snappedf(u * u * (3.0 - 2.0 * u), 0.0001)   # a state value, not a clock: keeps props comparable across days
