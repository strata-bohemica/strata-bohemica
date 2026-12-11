extends Node3D
## Fitted to the live height field: no separate patch of soil under either bank.
func build(bend: Dictionary, terrain) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1108
	var trunk := Vector2(bend.trunk[0], bend.trunk[1])
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in 8:
		var spread := lerpf(-2.2, 2.4, i / 7.0)
		var end := trunk + Vector2(-rng.randf_range(0.9, 2.75), spread)
		var shoulder := trunk.lerp(end, 0.30) + Vector2(0, rng.randf_range(-0.2, 0.2))
		var fork := shoulder.lerp(end, 0.49) + Vector2(0, rng.randf_range(-0.18, 0.18))
		var girth := rng.randf_range(0.62, 1.2)
		var high := 0.14 if i % 3 == 0 else -0.02
		var points := _points([trunk, shoulder, fork, end], [0.30, high, 0.06, -0.11], terrain)
		_root(surface, points, [0.17 * girth, 0.085 * girth, 0.045 * girth, 0.008])
		var twig_end := end + Vector2(0.35, rng.randf_range(0.5, 1.15))
		_root(surface, _points([fork, fork.lerp(twig_end, 0.45), twig_end], [0.08, 0.045, -0.06], terrain), [0.06, 0.035, 0.008])
	var roots := MeshInstance3D.new()
	roots.name = "Roots"
	roots.mesh = surface.commit()
	var bark := StandardMaterial3D.new()
	bark.vertex_color_use_as_albedo = true
	bark.cull_mode = BaseMaterial3D.CULL_DISABLED
	roots.material_override = bark
	add_child(roots)

	var gravel := Vector2(bend.gravel[0], bend.gravel[1])
	var stones := MultiMesh.new()
	stones.transform_format = MultiMesh.TRANSFORM_3D
	stones.use_colors = true
	var pebble := SphereMesh.new()
	pebble.radial_segments = 8
	pebble.rings = 3
	stones.mesh = pebble
	stones.instance_count = 180
	for i in stones.instance_count:
		var along := clampf(rng.randfn(0, 1.85), -5.3, 5.3)
		var across := rng.randfn(0, 0.52)
		var at := gravel + Vector2(across - 0.055 * along * along, along)
		var size := rng.randf_range(0.07, 0.19) if i % 9 else rng.randf_range(0.22, 0.39)
		var basis := Basis(Vector3.UP, rng.randf_range(0, TAU)).rotated(Vector3.RIGHT, rng.randf_range(-0.2, 0.2)).scaled_local(Vector3(size * rng.randf_range(1.1, 2.1), size * rng.randf_range(0.36, 0.8), size))
		var y: float = terrain.height_at(at.x, at.y)
		stones.set_instance_transform(i, Transform3D(basis, Vector3(at.x, y + size * 0.08, at.y)))
		stones.set_instance_color(i, Color("#3a3834").lerp(Color("#807768"), rng.randf()))
	var bar := MultiMeshInstance3D.new()
	bar.name = "Gravel"
	bar.multimesh = stones
	var mineral := StandardMaterial3D.new()
	mineral.vertex_color_use_as_albedo = true
	mineral.roughness = 0.78
	bar.material_override = mineral
	add_child(bar)

func _points(plan: Array, heights: Array, terrain) -> PackedVector3Array:
	var result := PackedVector3Array()
	for i in plan.size():
		var at: Vector2 = plan[i]
		result.append(Vector3(at.x, terrain.height_at(at.x, at.y) + heights[i], at.y))
	return result

func _root(surface: SurfaceTool, points: PackedVector3Array, widths: Array) -> void:
	var rings := PackedVector3Array()
	var normals := PackedVector3Array()
	for i in points.size():
		var tangent := (points[mini(i+1, points.size()-1)] - points[maxi(i-1, 0)]).normalized()
		var lateral := tangent.cross(Vector3.UP).normalized()
		var up := lateral.cross(tangent)
		for j in 7:
			var angle := TAU * j / 7.0
			var normal := lateral * cos(angle) + up * sin(angle)
			normals.append(normal)
			rings.append(points[i] + normal * float(widths[i]))
	for i in points.size()-1:
		for j in 7:
			var a := i*7+j
			var b := i*7+(j+1)%7
			for k: int in [a, b, a+7, b, b+7, a+7]:
				surface.set_normal(normals[k])
				surface.set_color(Color("#352f27").lerp(Color("#574c3c"), 0.5 + 0.45 * normals[k].y))
				surface.add_vertex(rings[k])
