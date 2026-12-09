extends Node3D
## The shared Blender valley, with the current epoch's graded yards and cuts.
const VALLEY := preload("res://museum/studies/twin_crowns/valley.glb")
const METRES_PER_UNIT := 5.0
var terrain
var surface: StaticBody3D
var soil_material: StandardMaterial3D

func build(grid) -> void:
	terrain = grid
	var valley := VALLEY.instantiate()
	valley.scale = Vector3.ONE * METRES_PER_UNIT
	add_child(valley)
	var top: MeshInstance3D = valley.get_node("Valley")
	surface = top.get_node("StaticBody3D")
	var original := top.mesh
	var shaped := ArrayMesh.new()
	for i in original.get_surface_count():
		var arrays := original.surface_get_arrays(i)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
		for j in vertices.size():
			var p := vertices[j] * METRES_PER_UNIT
			vertices[j].y = grid.height_at(p.x, p.z) / METRES_PER_UNIT
			normals[j] = grid.normal_at(p.x, p.z)
		arrays[Mesh.ARRAY_VERTEX] = vertices
		arrays[Mesh.ARRAY_NORMAL] = normals
		shaped.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		var mat := original.surface_get_material(i)
		if i == 0:
			soil_material = mat.duplicate()
			mat = soil_material
		shaped.surface_set_material(i, mat)
	top.mesh = shaped
	surface.get_node("CollisionShape3D").shape = shaped.create_trimesh_shape()

func set_ground_color(color: Color) -> void:
	soil_material.albedo_color = Color("#d0bd9e").lerp(color, 0.45)
