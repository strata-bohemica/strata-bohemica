extends RefCounted
## Fraction of exposed ground within the authored shoreline opening.
static func exposure(at: Vector2, village: Dictionary) -> float:
	var center: Array = village.landing.center
	var radii: Array = village.landing.radii_m
	var offset := (at - Vector2(center[0], center[1])) / Vector2(radii[0], radii[1])
	return 1.0 - smoothstep(0.65, 1.0, offset.length())
