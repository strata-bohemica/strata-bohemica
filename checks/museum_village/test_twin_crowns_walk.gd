extends SceneTree

const WALK := preload("res://museum/studies/twin_crowns/walk.tscn")

func _initialize() -> void:
	call_deferred("_cross_valley")

func _cross_valley() -> void:
	var walk := WALK.instantiate()
	root.add_child(walk)
	for i in range(8):
		await physics_frame
	if not walk.initialized or walk.route.size() < 100:
		push_error("Missing ford-to-plateau route")
		quit(1)
		return
	# World Y is five times the authored brook profile at the marked ford.
	var water_height := 5.0 * (-0.55 + 0.009 * 69.0)
	var ford: Dictionary = walk.ground(69.0, 25.0)
	if ford.is_empty() or not (water_height - ford.position.y > 0.0 and water_height - ford.position.y < 0.65):
		push_error("The ford must have shallow water over the gravel bed")
		quit(1)
		return
	var visitor: CharacterBody3D = walk.visitor
	var start_height := visitor.position.y
	var key := InputEventKey.new()
	key.physical_keycode = KEY_W
	key.pressed = true
	Input.parse_input_event(key)
	var target := 1
	for tick in range(36000):
		await physics_frame
		var waypoint: Vector3 = walk.route[target]
		var offset := waypoint - visitor.position
		if Vector2(offset.x, offset.z).length() < 0.6:
			target += 1
			if target == walk.route.size():
				break
		else:
			visitor.rotation.y = atan2(-offset.x, -offset.z)
	key.pressed = false
	Input.parse_input_event(key)
	var house: Node3D = walk.get_node("Longhouse")
	if target != walk.route.size() or visitor.position.y - start_height < 60 or visitor.position.distance_to(house.position) > 25:
		push_error("Walk stopped at waypoint %d of %d, position %s" % [target,walk.route.size(),visitor.position])
		quit(1)
		return
	print("PASS Twin Crowns: walked %d waypoints, gained %.1f m, reached the house yard." % [target, visitor.position.y - start_height])
	quit(0)
