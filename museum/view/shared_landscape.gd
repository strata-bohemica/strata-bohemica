extends Node3D
## Survey surface. Both rendering and collision use the same metre grid.
const Terrain = preload("res://museum/core/terrain.gd")
const Schema = preload("res://museum/core/schema.gd")
const BASE := "res://museum/data/landscape/terrace.json"
const BROOK := "res://museum/data/landscape/brook.json"

var terrain
var brook_banks: Array = []
var ground_material: StandardMaterial3D
var surface: StaticBody3D

func _ready() -> void:
	if terrain == null:
		set_cuts([])
	else:
		_build_surface()

func set_cuts(cuts: Array) -> void:
	var grid: Dictionary = Schema.load_json(BASE)
	grid["cuts"] = cuts
	terrain = Terrain.from_dict(grid)
	_build_surface()

func _build_surface() -> void:
	if surface:
		remove_child(surface)
		surface.queue_free()
	surface = StaticBody3D.new()
	add_child(surface)
	var points := PackedVector3Array()
	var indices := PackedInt32Array()
	for row in terrain.size:
		for col in terrain.size:
			var i: int = row * terrain.size + col
			points.append(Vector3(terrain.x0 + col * terrain.step, terrain.heights[i], terrain.z0 - row * terrain.step))
			if col > 0 and row > 0:
				var a: int = i - terrain.size - 1
				indices.append_array(PackedInt32Array([a, i, a + 1, a, i - 1, i]))
	var ground := _mesh(points, indices, Color("#aeb987"))
	ground_material = ground.surface_get_material(0)
	var collision := CollisionShape3D.new()
	collision.shape = ground.create_trimesh_shape()
	surface.add_child(collision)
	points.clear()
	indices.clear()
	if brook_banks.is_empty():
		brook_banks = Schema.load_json(BROOK)
	for p in brook_banks:
		var i := points.size()
		points.append(Vector3(p[0], p[1], p[2]))
		if i >= 3 and i % 2 == 1:
			indices.append_array(PackedInt32Array([i-3, i, i-2, i-3, i-1, i]))
	_mesh(points, indices, Color("#668e9a"))

func _mesh(points: PackedVector3Array, indices: PackedInt32Array, color: Color) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for p in points:
		st.add_vertex(p)
	for i in indices:
		st.add_index(i)
	st.generate_normals()
	var mesh := st.commit()
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	mesh.surface_set_material(0, material)
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	surface.add_child(instance)
	return mesh

func set_ground_color(color: Color) -> void:
	ground_material.albedo_color = color

func add_millrace(course: Dictionary) -> void:
	var points := PackedVector3Array()
	var indices := PackedInt32Array()
	var route: Array = course.points
	for i in route.size():
		var p := Vector3(route[i][0],route[i][1],route[i][2])
		var prev: Array = route[maxi(0,i-1)]
		var next: Array = route[mini(route.size()-1,i+1)]
		var side := Vector3(next[2]-prev[2],0,prev[0]-next[0]).normalized() * float(course.width_m) * 0.5
		points.append(p+side)
		points.append(p-side)
		if i > 0:
			var a := 2*i-2
			indices.append_array(PackedInt32Array([a,a+3,a+1,a,a+2,a+3]))
	_mesh(points,indices,Color("#668e9a"))
