extends SceneTree
## Bake the editable primitive scenes to one vertex-coloured surface per yard.
const DIR := "res://assets/BREZ-YARDS-001/"

func _initialize() -> void:
	await process_frame
	for id in ["pole_stock", "sheaf_reserve", "pottery_boards"]:
		var yard: Node3D = load(DIR + id + ".tscn").instantiate()
		root.add_child(yard)
		var surface := SurfaceTool.new()
		surface.begin(Mesh.PRIMITIVE_TRIANGLES)
		for part: MeshInstance3D in yard.find_children("*", "MeshInstance3D", true, false):
			var mesh := part.mesh
			var xf := part.global_transform
			for i in mesh.get_surface_count():
				var material := part.get_active_material(i) as StandardMaterial3D
				var data := mesh.surface_get_arrays(i)
				for index in data[Mesh.ARRAY_INDEX]:
					surface.set_color(material.albedo_color)
					surface.set_normal((xf.basis.inverse().transposed() * data[Mesh.ARRAY_NORMAL][index]).normalized())
					surface.add_vertex(xf * data[Mesh.ARRAY_VERTEX][index])
		var baked_material := StandardMaterial3D.new()
		baked_material.vertex_color_use_as_albedo = true
		surface.set_material(baked_material)
		surface.index()
		var result := ResourceSaver.save(surface.commit(), DIR + id + ".res", ResourceSaver.FLAG_COMPRESS)
		yard.free()
		if result != OK:
			quit(1)
			return
	quit()
