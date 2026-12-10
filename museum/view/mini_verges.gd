extends MultiMeshInstance3D
## Ground cover for the compact village. One shared tuft mesh; the authored lanes,
## stream and house frames determine which patches are clear of work and foot traffic.

const BrookLanding = preload("res://museum/view/brook_landing.gd")
const Season = preload("res://museum/core/season.gd")
var grass := StandardMaterial3D.new()

func build(village: Dictionary, terrain) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = int(village.verges.seed)
	var paths: Array[Curve2D] = []
	for points in village.paths:
		paths.append(_curve(points))
	var approach: Curve2D
	if village.has("landing"):
		approach = _curve(village.landing.approach)
	var brook := _curve(village.stream.points)
	var fields: Array[PackedVector2Array] = []
	for ring in village.fields:
		var polygon := PackedVector2Array()
		for p in ring:
			polygon.append(Vector2(p[0], p[1]))
		fields.append(polygon)
	var transforms: Array[Transform3D] = []
	var colors: Array[Color] = []
	var courses := paths.duplicate()
	courses.append(brook)
	for course: Curve2D in courses:
		var wet := course == brook
		var distance := rng.randf_range(0.5, 3.0)
		var length := course.get_baked_length()
		while distance < length - 0.5:
			var center := course.sample_baked(distance)
			var side := (course.sample_baked(distance + 0.5) - center).normalized().orthogonal()
			var margin := float(village.stream.width_m) * 0.5 if wet else 0.85
			var patch := center + side * (margin + rng.randf_range(0.6, 2.2)) * (-1 if rng.randf() < 0.5 else 1)
			for i in rng.randi_range(10, 26):
				var at := patch + side * rng.randf_range(-0.65, 0.65) + side.orthogonal() * rng.randf_range(-2.2, 2.2)
				if at.length() > float(village.disc_radius_m) - 0.7 or at.distance_to(brook.get_closest_point(at)) < float(village.stream.width_m) * 0.5 + 0.25:
					continue
				if not _clear(at, paths, fields, village.houses):
					continue
				var size := rng.randf_range(0.6, 1.25)
				var h := size * (1.1 if wet else 0.55)
				var yaw := rng.randf_range(0, TAU)
				var tint := rng.randf_range(0, 0.42)
				if approach != null:
					if at.distance_squared_to(approach.get_closest_point(at)) < 1.4:
						continue
					var wear := BrookLanding.exposure(at, village)
					if wear >= 1.0 or tint < 0.42 * wear:
						continue
					h *= 1.0 - 0.65 * wear
				if village.has("eroded_bank") and BrookLanding.bank_exposure(at, village.eroded_bank.face) > 0.4:
					continue
				var basis := Basis(Vector3.UP, yaw).scaled(Vector3(size, h, size))
				transforms.append(Transform3D(basis, Vector3(at.x, terrain.height_at(at.x, at.y), at.y)))
				var color := Color("#405f36") if wet else Color("#82763d")
				colors.append(color.lerp(Color("#b8aa62"), tint))
			distance += rng.randf_range(2.6, 5.2) if wet else rng.randf_range(3.0, 8.0)
	var instances := MultiMesh.new()
	instances.transform_format = MultiMesh.TRANSFORM_3D
	instances.use_colors = true
	instances.mesh = _tuft()
	instances.instance_count = transforms.size()
	for i in transforms.size():
		instances.set_instance_transform(i, transforms[i])
		instances.set_instance_color(i, colors[i])
	multimesh = instances
	grass.vertex_color_use_as_albedo = true
	grass.cull_mode = BaseMaterial3D.CULL_DISABLED
	material_override = grass
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

func apply_season(id: String, snow: float) -> void:
	grass.albedo_color = Color.WHITE.lerp(Season.grass_color(id), 0.4)
	visible = snow < 0.65

func _curve(points: Array) -> Curve2D:
	var line := Curve2D.new()
	for p in points:
		line.add_point(Vector2(p[0], p[1]))
	return line

func _clear(at: Vector2, paths: Array[Curve2D], fields: Array[PackedVector2Array], houses: Array) -> bool:
	for path in paths:
		if at.distance_squared_to(path.get_closest_point(at)) < 1.4:
			return false
	for field in fields:
		if Geometry2D.is_point_in_polygon(at, field):
			return false
	for house in houses:
		var local := (at - Vector2(house.pos[0], house.pos[1])).rotated(deg_to_rad(house.yaw_deg))
		if absf(local.x) < 8.5 and local.y > -3.6 and local.y < 8.0:
			return false
	return true

func _tuft() -> ArrayMesh:
	var blades := SurfaceTool.new()
	blades.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in 9:
		var angle := i * 2.4
		var outward := Vector3(cos(angle), 0, sin(angle))
		var across := outward.cross(Vector3.UP) * 0.055
		var foot := outward * (0.03 + 0.018 * (i % 5))
		var tip := foot + outward * (0.11 + 0.04 * (i % 4)) + Vector3.UP * (0.54 + 0.09 * (i % 5))
		for p in [foot - across, foot + across, tip]:
			blades.set_normal(Vector3.UP)
			blades.add_vertex(p)
	return blades.commit()
