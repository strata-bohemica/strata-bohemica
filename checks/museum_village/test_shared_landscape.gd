extends SceneTree

const T = preload("res://checks/museum_village/t.gd")
const Study = preload("res://museum/view/shared_landscape.tscn")

func _initialize() -> void:
	await process_frame
	var t := T.new()
	const Loader = preload("res://museum/app/village_loader.gd")
	var first := Loader.load_all("early_bronze")
	var second := Loader.load_all("eneolithic")
	var returned := Loader.load_all("early_bronze")
	for point in [Vector2(104,70), Vector2(-85,12), Vector2(-40,-140)]:
		var y: float = first.terrain.height_at(point.x,point.y)
		t.eq(second.terrain.height_at(point.x,point.y), y, "landmark height persists across pilots")
		t.eq(returned.terrain.height_at(point.x,point.y), y, "return visit preserves landmark height")
	var yard: Array = first.village.houses[0].pos
	var edge := Vector2(yard[0]+12, yard[1])
	t.ok(absf(first.terrain.height_at(edge.x,edge.y)-second.terrain.height_at(edge.x,edge.y)) > 0.02, "only Early Bronze grades its longhouse yard")
	t.eq(first.terrain.height_at(edge.x,edge.y), returned.terrain.height_at(edge.x,edge.y), "the longhouse yard is restored on return")
	var landscape = Study.instantiate()
	root.add_child(landscape)
	var base: float = landscape.terrain.height_at(0, 0)
	var ford: float = landscape.terrain.height_at(104, 70)
	t.ok(ford > 2.0 and ford < 2.3, "ford bed is just below the brook")
	landscape.set_cuts([{"x":0, "z":0, "radius_m":3, "depth_m":1.5}])
	t.ok(absf(landscape.terrain.height_at(0,0) - base + 1.5) < 0.001, "local excavation reaches its requested depth")
	t.eq(landscape.terrain.height_at(104,70), ford, "ford keeps its elevation across the excavation")
	await physics_frame
	await physics_frame
	var query := PhysicsRayQueryParameters3D.create(Vector3(0,40,0), Vector3(0,-5,0))
	var hit: Dictionary = root.world_3d.direct_space_state.intersect_ray(query)
	t.ok(not hit.is_empty(), "ray reaches the terrain from above")
	if not hit.is_empty():
		t.ok(absf(hit.position.y - base + 1.5) < 0.01, "collision follows excavation")
	landscape.set_cuts([])
	t.eq(landscape.terrain.height_at(0,0), base, "returning to the base restores the initial height")
	landscape.queue_free()
	await process_frame
	for id in ["eneolithic", "early_bronze", "high_medieval"]:
		var pilot = preload("res://museum/view/landscape_pilot.tscn").instantiate()
		pilot.epoch = id
		root.add_child(pilot)
		var minimum: int = {"eneolithic": 10, "early_bronze": 5, "high_medieval": 8}[id]
		t.ok(pilot.get_child_count() >= minimum + 3, "%s loads the survey models" % id)
		pilot.queue_free()
		await process_frame
	quit(t.finish("shared_landscape"))
