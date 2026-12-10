extends Node3D
## Reference planting in the terrain study. Playable villages carry their own vegetation.
const Catalogue = preload("res://museum/assets/catalogue.gd")

func _ready() -> void:
	# The parent prepares its terrain after its children enter the tree.
	call_deferred("_plant")

func _plant() -> void:
	var terrain = get_parent().terrain
	var rng := RandomNumberGenerator.new()
	rng.seed = 8184
	for stand in [Vector3(-82,-133,19),Vector3(-38,-155,16),Vector3(26,-146,24),Vector3(76,-110,10),Vector3(-80,55,5)]:
		for i in int(stand.z):
			var x := rng.randfn(stand.x,10)
			var z := rng.randfn(stand.y,6)
			if Vector2(x,z).length() > 181:
				continue
			var tree := Catalogue.instantiate("VEG-001/hazel_leafed" if i%4 == 0 else "VEG-001/oak_summer")
			tree.position = Vector3(x,terrain.height_at(x,z),z)
			tree.rotation.y = rng.randf()*TAU
			tree.scale = Vector3.ONE*rng.randf_range(0.68,1.17)
			add_child(tree)
