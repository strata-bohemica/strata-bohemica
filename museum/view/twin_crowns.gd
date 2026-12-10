extends Node3D
## The shared Blender valley, with the current epoch's graded yards and cuts.
const VALLEY := preload("res://museum/studies/twin_crowns/valley.glb")
const METRES_PER_UNIT := 5.0
const LEAVES := preload("res://museum/view/woodland.gdshader")
const PALETTES := {
	"spring": ["#83985c", "#71874e", "#97a568"],
	"summer": ["#637c49", "#506e49", "#819252"],
	"autumn": ["#ac8146", "#857947", "#b7995a"],
	"winter": ["#726f5a", "#646a58", "#827b67"],
}
var crowns: Array[ShaderMaterial] = []
var terrain
var surface: StaticBody3D
var soil_material: StandardMaterial3D

func build(grid) -> void:
	terrain = grid
	var valley := VALLEY.instantiate()
	valley.scale = Vector3.ONE * METRES_PER_UNIT
	add_child(valley)
	var woodland: MeshInstance3D = valley.get_node("Woodland")
	for i in woodland.mesh.get_surface_count():
		var imported := woodland.mesh.surface_get_material(i)
		if imported.resource_name.begins_with("Canopy"):
			var leaves := ShaderMaterial.new()
			leaves.shader = LEAVES
			crowns.append(leaves)
			woodland.set_surface_override_material(i, leaves)
	set_canopy_season("summer", 0.0)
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

func set_canopy_season(season_id: String, snow: float) -> void:
	var palette: Array = PALETTES.get(season_id, PALETTES.summer)
	for i in crowns.size():
		crowns[i].set_shader_parameter("leaf_color", Color(palette[i % palette.size()]))
		crowns[i].set_shader_parameter("snow_cover", snow)

func set_canopy_wind(t: float, strength: float, direction: Vector2) -> void:
	for leaves in crowns:
		leaves.set_shader_parameter("museum_time", t)
		leaves.set_shader_parameter("wind", strength)
		leaves.set_shader_parameter("wind_direction", direction)
