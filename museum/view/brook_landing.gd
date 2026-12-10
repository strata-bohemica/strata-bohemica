extends RefCounted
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
