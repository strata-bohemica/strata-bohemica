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
