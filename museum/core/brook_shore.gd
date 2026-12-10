extends RefCounted
## Bind an editable shoreline profile to a village without rewriting its seeded lanes.
static func attach(village: Dictionary, profile: Variant) -> String:
	if not profile is Dictionary or not profile.get("landing") is Dictionary or not profile.get("eroded_bank") is Dictionary:
		return "the shoreline needs a landing and an eroded bank"
	var landing: Dictionary = profile.landing
	var face = profile.eroded_bank.get("face")
	var approach = landing.get("approach")
	if not _line(approach) or not _line(face):
		return "the approach and cut face need at least two [x, z] points"
	if not _pair(landing.get("center")) or not _pair(landing.get("radii_m")):
		return "the landing needs a centre and two radii"
	if minf(landing.radii_m[0], landing.radii_m[1]) <= 0.0 or not (landing.get("end_width_m") is float or landing.get("end_width_m") is int) or float(landing.end_width_m) <= 0.0:
		return "the landing radii and terminal width must be positive"
	for i in range(1, face.size()):
		if face[i][1] <= face[i - 1][1]:
			return "cut-face stations must run from north to south"
	var joins := 0
	for path in village.paths:
		var points: Array = path.points if path is Dictionary else path
		if points.has(approach.front()):
			joins += 1
	if joins != 1:
		return "the approach must join exactly one existing lane"
	village["landing"] = landing
	village["eroded_bank"] = profile.eroded_bank
	village["water_access"] = approach.back()
	return ""

static func _pair(value: Variant) -> bool:
	return value is Array and value.size() == 2 and (value[0] is float or value[0] is int) and (value[1] is float or value[1] is int)

static func _line(value: Variant) -> bool:
	if not value is Array or value.size() < 2:
		return false
	for point in value:
		if not _pair(point):
			return false
	return true

## Fraction of exposed ground within the authored shoreline opening.
static func exposure(at: Vector2, village: Dictionary) -> float:
	var center: Array = village.landing.center
	var radii: Array = village.landing.radii_m
	var offset := (at - Vector2(center[0], center[1])) / Vector2(radii[0], radii[1])
	return 1.0 - smoothstep(0.65, 1.0, offset.length())

## Resolve the last few metres of the household lane. The original course also
## seeds the meadow scatter, so changing the toe must not reseed the whole brook.
static func route(points: Array, approach: Array) -> Array:
	var join := points.find(approach.front())
	if join < 0:
		return points
	return points.slice(0, join) + approach

## Distance from the eroded face along the outside of the bend. Its ends taper
## into the vegetated bank. The tree and root fan retain their original anchors.
static func bank_exposure(at: Vector2, face: Array) -> float:
	var z := at.y
	if z <= face.front()[1] or z >= face.back()[1]:
		return 0.0
	for i in range(1, face.size()):
		var end: Array = face[i]
		if z > float(end[1]):
			continue
		var start: Array = face[i - 1]
		var along := inverse_lerp(float(start[1]), float(end[1]), z)
		var x := lerpf(float(start[0]), float(end[0]), along)
		var taper := smoothstep(0.0, 2.6, minf(z - face.front()[1], face.back()[1] - z))
		return taper * (1.0 - smoothstep(0.85, 2.25, absf(at.x - x)))
	return 0.0
