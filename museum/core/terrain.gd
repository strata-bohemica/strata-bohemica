extends RefCounted
## The ground as a height grid. Pure data: bilinear height and normal lookups, no nodes.
## Built from museum/data/villages/*-terrain.json: heights_cm[row*size+col], x = x0 + col*step, z = z0 - row*step.

var size := 0
var step := 1.0
var x0 := 0.0
var z0 := 0.0
var heights := PackedFloat32Array()

static func from_dict(d: Dictionary) -> RefCounted:
	var t: RefCounted = (load("res://museum/core/terrain.gd") as GDScript).new()
	t.size = int(d.size)
	t.step = float(d.step_m)
	t.x0 = float(d.x0)
	t.z0 = float(d.z0)
	t.heights.resize(t.size * t.size)
	var raw: Array = d.heights_cm
	for i in range(raw.size()):
		t.heights[i] = float(raw[i]) / 100.0
	for c in d.get("cuts", []):
		if c is Dictionary:
			t._cut(c)
	return t

## Lower the height field under one object (SB-096): flat at `depth_m` inside the cut, a smooth bank over `edge_m`,
## nothing beyond. A cut is a circle (`radius_m`, the default) or a rectangle (`shape: "rect"`, `half_extents_m`,
## optional `yaw_deg`); both take world (x, z). A rectangle is what a sunken store room or a half-dug house pit needs.
func _cut(c: Dictionary) -> void:
	var cx := float(c.get("x", 0.0))
	var cz := float(c.get("z", 0.0))
	var edge := maxf(0.0, float(c.get("edge_m", 0.0)))
	var depth := float(c.get("depth_m", 0.0))
	var shape := str(c.get("shape", "circle"))
	if depth == 0.0:
		return
	if shape == "circle" and float(c.get("radius_m", 0.0)) <= 0.0 and edge == 0.0:
		return
	if shape == "rect" and not (c.get("half_extents_m") is Array):
		return
	var yaw := deg_to_rad(float(c.get("yaw_deg", 0.0)))
	var cos_y := cos(yaw)
	var sin_y := sin(yaw)
	var r := maxf(0.0, float(c.get("radius_m", 0.0)))
	var half := Vector2.ZERO
	if c.get("half_extents_m") is Array and (c.half_extents_m as Array).size() >= 2:
		half = Vector2(maxf(0.0, float(c.half_extents_m[0])), maxf(0.0, float(c.half_extents_m[1])))
	# Bound the scan by the circumscribed radius, including rotated rectangles.
	var reach := (half.length() if shape == "rect" else r) + edge
	var rows := Vector2i(maxi(0, floori((z0-cz-reach)/step)), mini(size, ceili((z0-cz+reach)/step)+1))
	var cols := Vector2i(maxi(0, floori((cx-reach-x0)/step)), mini(size, ceili((cx+reach-x0)/step)+1))
	for row in range(rows.x, rows.y):
		var z := z0 - row * step
		for col in range(cols.x, cols.y):
			var x := x0 + col * step
			var dx := x - cx
			var dz := z - cz
			var outside := 0.0
			if shape == "rect":
				var lx := dx * cos_y + dz * sin_y
				var lz := -dx * sin_y + dz * cos_y
				var ox := maxf(absf(lx) - half.x, 0.0)
				var oz := maxf(absf(lz) - half.y, 0.0)
				outside = sqrt(ox * ox + oz * oz)
			else:
				outside = maxf(Vector2(dx, dz).length() - r, 0.0)
			var factor := 0.0
			if outside <= 1e-6:                       # inside, including a vertex exactly on the cut outline
				factor = 1.0
			elif edge <= 0.0 or outside >= edge:      # a sharp cut, or beyond the bank
				continue
			else:
				factor = 1.0 - smoothstep(0.0, edge, outside)
			heights[row * size + col] -= depth * factor

func _h(col: int, row: int) -> float:
	return heights[clampi(row, 0, size - 1) * size + clampi(col, 0, size - 1)]

## Ground height in metres at world (x, z), bilinear.
func height_at(x: float, z: float) -> float:
	var fc := (x - x0) / step
	var fr := (z0 - z) / step
	var c := int(floor(fc))
	var r := int(floor(fr))
	var tx := fc - c
	var tz := fr - r
	var top := lerpf(_h(c, r), _h(c + 1, r), tx)
	var bottom := lerpf(_h(c, r + 1), _h(c + 1, r + 1), tx)
	return lerpf(top, bottom, tz)

## The spectator starts climbing before a steep cliff. Bound each axis of
## the clearance surface to 1.8 m per metre while keeping it above the mesh.
var _flight_surface: RefCounted

func flight_height_at(x: float, z: float) -> float:
	if _flight_surface == null:
		_flight_surface = get_script().new()
		_flight_surface.size = size
		_flight_surface.x0 = x0
		_flight_surface.z0 = z0
		_flight_surface.step = step
		var envelope := heights.duplicate()
		var rise := 1.8 * step
		for stride in [1, size]:
			for line in size:
				var first: int = line * size if stride == 1 else line
				for offset in range(1, size):
					var i: int = first + offset * stride
					envelope[i] = maxf(envelope[i], envelope[i - stride] - rise)
				for offset in range(size - 2, -1, -1):
					var i: int = first + offset * stride
					envelope[i] = maxf(envelope[i], envelope[i + stride] - rise)
		_flight_surface.heights = envelope
	return _flight_surface.height_at(x, z)

func normal_at(x: float, z: float) -> Vector3:
	var e := step
	var dx := height_at(x + e, z) - height_at(x - e, z)
	var dz := height_at(x, z + e) - height_at(x, z - e)
	return Vector3(-dx, 2.0 * e, -dz).normalized()

func slope_deg_at(x: float, z: float) -> float:
	return rad_to_deg(acos(clampf(normal_at(x, z).y, -1.0, 1.0)))

## Largest height difference inside a circle of radius r around (x, z) (sampled).
func spread_in_circle(x: float, z: float, r: float) -> float:
	var lo := INF
	var hi := -INF
	var a := -r
	while a <= r:
		var b := -r
		while b <= r:
			if a * a + b * b <= r * r:
				var h := height_at(x + a, z + b)
				lo = minf(lo, h)
				hi = maxf(hi, h)
			b += 0.5
		a += 0.5
	return hi - lo

## Grade an axis-aligned building yard and feather its edge over one sample.
func level_platform(bounds: Array, level: float) -> void:
	var left := maxi(0, floori((float(bounds[0])-step-x0)/step))
	var right := mini(size-1, ceili((float(bounds[2])+step-x0)/step))
	var top := maxi(0, floori((z0-float(bounds[3])-step)/step))
	var bottom := mini(size-1, ceili((z0-float(bounds[1])+step)/step))
	for row in range(top,bottom+1):
		for col in range(left,right+1):
			var x := x0+col*step
			var z := z0-row*step
			var edge := Vector2(x-clampf(x,bounds[0],bounds[2]), z-clampf(z,bounds[1],bounds[3])).length()
			var i := row*size+col
			heights[i] = lerpf(level, heights[i], smoothstep(0,step,edge))

## Excavate the millrace to the designed water profile, including its tailwater.
func grade_channel(course: Dictionary) -> void:
	var points: Array = course.points
	var half_width := float(course.width_m) * 0.5
	var margin := half_width + step * 1.5
	for i in range(1, points.size()):
		var p: Array = points[i-1]
		var q: Array = points[i]
		var a := Vector2(p[0],p[2])
		var b := Vector2(q[0],q[2])
		var lo := a.min(b) - Vector2.ONE * margin
		var hi := a.max(b) + Vector2.ONE * margin
		for row in range(maxi(0, floori((z0-hi.y)/step)), mini(size, ceili((z0-lo.y)/step)+1)):
			for col in range(maxi(0, floori((lo.x-x0)/step)), mini(size, ceili((hi.x-x0)/step)+1)):
				var at := Vector2(x0+col*step,z0-row*step)
				var near := Geometry2D.get_closest_point_to_segment(at,a,b)
				var bank := smoothstep(half_width, margin, at.distance_to(near))
				var t := a.distance_to(near) / a.distance_to(b)
				var bed := lerpf(p[1],q[1],t) - float(course.bed_depth_m)
				var idx := row*size+col
				heights[idx] = minf(heights[idx], lerpf(bed, heights[idx], bank))
