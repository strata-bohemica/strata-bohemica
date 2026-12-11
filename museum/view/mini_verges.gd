extends MultiMeshInstance3D
## Ground cover for the compact village. One shared tuft mesh; the authored lanes,
## stream and house frames determine which patches are clear of work and foot traffic.

const Season = preload("res://museum/core/season.gd")
var grass := StandardMaterial3D.new()

func build(village: Dictionary, terrain) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = int(village.verges.seed)
	var paths: Array[Curve2D] = []
	for points in village.paths:
		paths.append(_curve(points))
	var brook := _curve(village.stream.points)
	var fields: Array[PackedVector2Array] = []
	for ring in village.fields:
		var polygon := PackedVector2Array()
		for p in ring:
			polygon.append(Vector2(p[0], p[1]))
		fields.append(polygon)
	var access := Vector2(village.water_access[0], village.water_access[1])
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
			var count := rng.randi_range(18, 40) if wet else rng.randi_range(10, 26)
			for i in count:
				var at := patch + side * rng.randf_range(-0.65, 0.65) + side.orthogonal() * rng.randf_range(-2.2, 2.2)
				if at.length() > float(village.disc_radius_m) - 0.7 or at.distance_to(brook.get_closest_point(at)) < float(village.stream.width_m) * 0.5 + 0.25:
					continue
				if at.distance_squared_to(access) < 9.0 or not _clear(at, paths, fields, village.houses):
					continue
				var size := rng.randf_range(0.6, 1.25)
				var density := exp(-at.distance_squared_to(patch) * 0.55)
				var h := size * (0.25 + 0.95 * density if wet else 0.55)
				var basis := Basis(Vector3.UP, rng.randf_range(0, TAU)).scaled(Vector3(size, h, size))
				transforms.append(Transform3D(basis, Vector3(at.x, terrain.height_at(at.x, at.y), at.y)))
				var color := Color("#405f36") if wet else Color("#82763d")
				colors.append(color.lerp(Color("#b8aa62"), rng.randf_range(0, 0.42)))
			distance += rng.randf_range(2.6, 5.2) if wet else rng.randf_range(3.0, 8.0)
	_woodland_floor(village, terrain, brook, access, paths, fields, rng)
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

## Batch low leaf clusters and fallen sticks on dry ground beneath the brook trees.
func _woodland_floor(village: Dictionary, terrain, brook: Curve2D, access: Vector2, paths: Array[Curve2D], fields: Array[PackedVector2Array], rng: RandomNumberGenerator) -> void:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for tree in village.trees:
		var trunk := Vector2(tree.pos[0], tree.pos[1])
		if trunk.distance_to(brook.get_closest_point(trunk)) > 8.0:
			continue
		for i in 65:
			var at := trunk + Vector2.from_angle(rng.randf_range(0, TAU)) * sqrt(rng.randf()) * 3.2
			if at.distance_to(brook.get_closest_point(at)) < village.stream.width_m * 0.5 or at.distance_squared_to(access) < 9.0 or not _clear(at, paths, fields, village.houses):
				continue
			var twig := i % 9 == 0
			var axis := Vector2.from_angle(rng.randf_range(0, TAU))
			var tip := axis * (rng.randf_range(0.20, 0.49) if twig else rng.randf_range(0.04, 0.11))
			var side := axis.orthogonal() * (0.014 if twig else 0.038)
			var color := Color("#4c4031") if twig else Color("#926b3d").lerp(Color("#594b36"), rng.randf())
			for q: Vector2 in [at-tip, at+side, at+tip, at-tip, at+tip, at-side]:
				surface.set_normal(Vector3.UP)
				surface.set_color(color)
				surface.add_vertex(Vector3(q.x, terrain.height_at(q.x, q.y) + 0.035, q.y))
	var floor_mesh := MeshInstance3D.new()
	floor_mesh.name = "WoodlandFloor"
	floor_mesh.mesh = surface.commit()
	var material := StandardMaterial3D.new()
	material.vertex_color_use_as_albedo = true
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	floor_mesh.material_override = material
	floor_mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(floor_mesh)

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
