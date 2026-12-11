extends SceneTree

const T = preload("res://checks/museum_village/t.gd")
const Scene = preload("res://museum/app/museum_village.tscn")
const REF := "BREZ-OAK-001/oak_tree_whittled"
const MASTER_GREEN := Color("#56663b")

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var app := Scene.instantiate()
	root.add_child(app)
	app.set_process(false)
	var variants := {}
	var shared_crown: Mesh
	for i in app.world.village.trees.size():
		var placement: Dictionary = app.world.village.trees[i]
		if placement.get("asset") != REF:
			continue
		var tree: Node3D = app.village.trees[i]
		var crown := tree.find_child("Oak_Canopy", true, false) as MeshInstance3D
		var trunk := tree.find_child("Oak_Trunk", true, false) as MeshInstance3D
		t.ok(crown != null and trunk != null, "both oak meshes load at the planted site")
		if crown == null or trunk == null:
			continue
		t.ok(tree.scale.is_equal_approx(Vector3(placement.scale, placement.height_scale, placement.scale)), "instance uses its authored proportions")
		t.ok(tree.scale.x > tree.scale.y, "oak has the broad crown profile")
		if shared_crown == null:
			shared_crown = crown.mesh
		t.eq(crown.mesh, shared_crown, "variants share one crown mesh")
		app.village.apply_season("summer", 0.25, 0)
		var mat := crown.get_surface_override_material(0) as StandardMaterial3D
		var expected := Color(str(placement.summer_tint)) / MASTER_GREEN
		t.ok(mat != null and mat.albedo_color.is_equal_approx(expected), "summer tint preserves baked facet contrast")
		variants[placement.summer_tint] = true
		app.village.apply_season("winter", 0.75, 1)
		mat = crown.get_surface_override_material(0) as StandardMaterial3D
		t.ok(mat != null and is_zero_approx(mat.albedo_color.a), "winter clears the carved crown")
		t.ok(trunk.get_surface_override_material(0) == null, "bark retains its baked finish")
	t.eq(variants.size(), 4, "four distinct summer palettes visible in Mini")
	app.toggle_landscape()
	for tree in app.world.village.trees:
		t.ok(tree.get("asset") != REF, "full landscape keeps its own vegetation")
	app.queue_free()
	await process_frame
	quit(t.finish("mini_oaks"))
