extends Node3D
## A clock-sampled return from the woods, preparation at home, and two deliveries.
## Each object has one location even when time runs backwards or the scene is rebuilt.
const Catalogue = preload("res://museum/assets/catalogue.gd")
const PoseDriver = preload("res://museum/view/pose_driver.gd")
var ground
var bow: Node3D
var quarry: Node3D
var gait := ShaderMaterial.new()
var deer_run := Curve2D.new()
var hunter: Node3D
var butcher: Node3D
var elder: Dictionary
var hunter_pose
var butcher_pose
var deer: Node3D
var meat: Node3D
var hide_roll: Node3D
var woods := Curve2D.new()
var cook := Curve2D.new()
var approach := Curve2D.new()
var skinner := Curve2D.new()

func build(data: Dictionary, terrain, village_elder: Dictionary) -> void:
	ground = terrain
	elder = village_elder
	for pair: Array in [[deer_run, data.deer_run], [woods, data.woods], [cook, data.cook], [approach, data.elder_approach], [skinner, data.skinner]]:
		for point in pair[1]:
			pair[0].add_point(Vector2(point[0], point[1]))
	hunter = Catalogue.instantiate(data.hunter)
	add_child(hunter)
	hunter_pose = PoseDriver.new(hunter)
	bow = Catalogue.instantiate(data.bow)
	hunter.add_child(bow)
	bow.position = Vector3(0.20, 1.10, -0.21)
	bow.rotation.z = 0.50
	quarry = Catalogue.instantiate(data.quarry)
	add_child(quarry)
	gait.shader = preload("res://museum/view/deer_gait.gdshader")
	for mesh in quarry.find_children("*", "MeshInstance3D", true, false):
		mesh.material_override = gait
	butcher = Catalogue.instantiate(data.butcher)
	add_child(butcher)
	butcher_pose = PoseDriver.new(butcher)
	butcher.position = _ground_point(woods.get_point_position(0) + Vector2(0.65, 0.65))
	butcher.rotation.y = -PI * 0.75
	deer = (load(data.carcass_scene) as PackedScene).instantiate()
	add_child(deer)
	hide_roll = Catalogue.instantiate(data.pelt)
	add_child(hide_roll)
	meat = Catalogue.instantiate(data.dish)
	add_child(meat)
	var cut := SphereMesh.new()
	cut.radial_segments = 8
	cut.rings = 3
	var flesh := StandardMaterial3D.new()
	flesh.albedo_color = Color("#985e4c")
	cut.material = flesh
	for i in 3:
		var portion := MeshInstance3D.new()
		portion.mesh = cut
		portion.scale = Vector3(0.15, 0.084, 0.21)
		portion.position = Vector3((i-1)*0.12, 0.06, 0)
		portion.rotation.y = i * 0.7
		meat.add_child(portion)

func _ground_point(at: Vector2) -> Vector3:
	return Vector3(at.x, ground.height_at(at.x, at.y), at.y)

func _walk(actor: Node3D, route: Curve2D, fraction: float, backwards := false) -> void:
	var length := route.get_baked_length()
	var distance := clampf(fraction, 0.0, 1.0) * length
	if backwards:
		distance = length-distance
	var tangent := route.sample_baked(minf(length, distance+0.12))-route.sample_baked(maxf(0, distance-0.12))
	actor.position = _ground_point(route.sample_baked(distance))
	actor.rotation.y = atan2(tangent.x,tangent.y) + (PI if backwards else 0.0)

func _pose(driver, clip: String, t: float) -> void:
	driver.apply(clip, fposmod(t, driver.player.get_animation(clip).length))

func sample(t: float, day: float) -> void:
	var f := fposmod(t, day)/day
	hunter.visible = f >= 0.22 and f < 0.90
	butcher.visible = f >= 0.485 and f < 0.64
	deer.visible = f >= 0.371 and f < 0.62
	meat.visible = f >= 0.62 and f < 0.90
	hide_roll.visible = f >= 0.62 and f < 0.96
	var home := _ground_point(woods.get_point_position(0))
	var clip := "idle"
	if f < 0.39:
		# Pause on the far bank for the encounter, then walk to the fallen deer.
		var outward := minf(0.90, (f-0.22)/0.12)
		outward += 0.10 * smoothstep(0.371, 0.386, f)
		_walk(hunter, woods, outward)
		clip = "walk"
		if f >= 0.328 and f < 0.371:
			clip = "idle"
			var target := _ground_point(deer_run.sample_baked(deer_run.get_baked_length() * smoothstep(0.35,0.368,f)))
			hunter.rotation.y = atan2(target.x-hunter.position.x,target.z-hunter.position.z)
	elif f < 0.49:
		_walk(hunter, woods, (f-0.39)/0.10, true)
		clip = "carry_walk"
	else:
		_walk(hunter, cook, (f-0.65)/0.13)
		if f >= 0.78:
			_walk(hunter, cook, (f-0.79)/0.11, true)
			clip = "walk" if f >= 0.79 else "idle"
		elif f >= 0.65:
			clip = "carry_walk"
	quarry.visible = f >= 0.27 and f < 0.371
	if quarry.visible:
		_walk(quarry, deer_run, smoothstep(0.35,0.368,f))
		quarry.rotation.z = PI * 0.5 * smoothstep(0.365,0.371,f)
		gait.set_shader_parameter("stride", sin(t*6.0) if f >= 0.35 and f < 0.365 else 0.0)
	var gesture := smoothstep(0.333,0.345,f) - smoothstep(0.355,0.362,f)
	bow.position = Vector3(0.20,1.10,-0.21).lerp(Vector3(0.24,1.08,0.40), gesture)
	if hunter.visible:
		_pose(hunter_pose, clip, t)
	if deer.visible:
		var settle := smoothstep(0.49,0.498,f)
		var back := hunter.position + hunter.transform.basis * Vector3(-0.12,1.19,-0.27)
		var fallen := _ground_point(deer_run.get_point_position(deer_run.point_count-1)) + Vector3.UP*0.32
		back = fallen.lerp(back, smoothstep(0.386,0.39,f))
		deer.position = back.lerp(home + Vector3(0.25,0.38,0.52), settle)
		var end_index := deer_run.point_count - 1
		var heading := deer_run.get_point_position(end_index) - deer_run.get_point_position(end_index - 1)
		var carry_yaw := lerp_angle(atan2(heading.x,heading.y), hunter.rotation.y + PI*0.5, smoothstep(0.386,0.39,f))
		deer.rotation = Vector3(0, lerp_angle(carry_yaw, PI*0.65, settle), PI*0.50)
	if butcher.visible:
		var work_time := (f-0.485)*day
		if work_time < 1.4:
			butcher_pose.apply("butcher_kneel_enter", work_time)
		elif f >= 0.62:
			butcher_pose.apply("butcher_exit", minf(1.39,(f-0.62)*day))
		else:
			_pose(butcher_pose, "butcher_cut", work_time-1.4)
	var meat_spot := _ground_point(cook.get_point_position(cook.point_count-1)+Vector2(0.5,0.4))
	meat.position = home + Vector3(0.4,0.03,-0.2)
	if f >= 0.78:
		meat.position = meat_spot
	elif f >= 0.65:
		var carried := hunter.position + hunter.transform.basis * Vector3(0,0.9,0.42)
		meat.position = meat.position.lerp(carried, smoothstep(0.65,0.654,f)).lerp(meat_spot,smoothstep(0.777,0.78,f))
	hide_roll.position = home + Vector3(-0.48,0.04,0.1)
	if f >= 0.66 and f < 0.99:
		# The grain trip has ended at the elder's usual home position.
		if f < 0.77:
			_walk(elder.root, approach, (f-0.66)/0.11)
			_pose(elder.driver, "walk", t)
		elif f < 0.835:
			_walk(elder.root, skinner, (f-0.77)/0.065)
			_pose(elder.driver, "carry_walk", t)
		elif f < 0.89:
			_walk(elder.root, skinner, (f-0.835)/0.055, true)
			_pose(elder.driver, "walk", t)
		else:
			_walk(elder.root, approach, (f-0.89)/0.10, true)
			_pose(elder.driver, "walk", t)
	if f >= 0.835:
		hide_roll.position = _ground_point(skinner.get_point_position(skinner.point_count-1)+Vector2(0.5,0.2))
	elif f >= 0.77:
		var carried_hide: Vector3 = elder.root.position + elder.root.transform.basis * Vector3(0,0.84,0.36)
		var settled := _ground_point(skinner.get_point_position(skinner.point_count-1)+Vector2(0.5,0.2))
		hide_roll.position = hide_roll.position.lerp(carried_hide,smoothstep(0.77,0.774,f)).lerp(settled,smoothstep(0.831,0.835,f))
