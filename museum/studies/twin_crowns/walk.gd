extends Node3D
## Standalone terrain scale study. Map coordinates use the handover's north-up
## Blender plan (one plan unit is five metres); Godot -Z is north.
@onready var visitor: CharacterBody3D = $Visitor
@onready var eyes: Camera3D = $Visitor/Eyes
var initialized := false
var route := PackedVector3Array()

func ground(x: float, north: float) -> Dictionary:
	var origin := Vector3(x * 5, 400, -north * 5)
	var query := PhysicsRayQueryParameters3D.create(origin, origin + Vector3.DOWN * 650, 1)
	query.exclude = [visitor.get_rid()]
	return get_world_3d().direct_space_state.intersect_ray(query)

func _ready() -> void:
	$Survey.position = Vector3(140, 740, 620)
	$Survey.look_at(Vector3(0, 40, -20))
	await get_tree().physics_frame
	await get_tree().physics_frame
	# F: an open five-building settlement in two groups. House types and
	# grinding equipment follow museum/data/villages/early_bronze.json and
	# museum/data/crafts/early_bronze/grinding.json (Jiráň 2008).
	var buildings := [$Longhouse, $Settlement/WestLonghouse, $Settlement/UpperLonghouse,
			$Settlement/UpperShortHouse, $Settlement/GrainStore]
	var placements := $Settlement.get_children()
	placements.append($Longhouse)
	for item: Node3D in placements:
		var soil := ground(item.position.x / 5.0, -item.position.z / 5.0)
		if soil.is_empty():
			push_error("Missing terrain below %s" % item.name)
			return
		item.position.y = soil.position.y
	# Worn earth links the east-facing house doors and the grain store to
	# the landing. The northwest opening between houses leads to pasture.
	lay_earth("GrindingYard", PackedVector2Array([
		Vector2(-96,-170), Vector2(-91,-173), Vector2(-87,-172), Vector2(-83,-169),
		Vector2(-84,-163), Vector2(-89,-161), Vector2(-94,-163)]))
	lay_earth("LandingTrack", PackedVector2Array([
		Vector2(-51,-221), Vector2(-66,-201), Vector2(-80,-183), Vector2(-90,-170),
		Vector2(-88,-168), Vector2(-78,-182), Vector2(-64,-200), Vector2(-49,-221)]))
	lay_earth("PastureTrack", PackedVector2Array([
		Vector2(-92,-172), Vector2(-98,-179), Vector2(-114,-188), Vector2(-132,-192),
		Vector2(-145,-197), Vector2(-145,-195), Vector2(-133,-190), Vector2(-115,-186),
		Vector2(-99,-177), Vector2(-94,-170)]))
	for building: Node3D in buildings:
		for mesh in building.find_children("*", "MeshInstance3D", true, false):
			if mesh.mesh != null:
				mesh.create_trimesh_collision()
	var slab: Node3D = $Settlement/GrindingSlab
	slab.get_node("GrainPatch").global_transform = slab.find_child("grain_patch_spot", true, false).global_transform
	var stone: Node3D = slab.get_node("Handstone")
	var grip: Node3D = stone.find_child("handstone_grip", true, false)
	var grip_offset := stone.global_transform.affine_inverse() * grip.global_transform
	stone.global_transform = slab.find_child("handstone_rest", true, false).global_transform * grip_offset.affine_inverse()
	var plan := PackedVector2Array([Vector2(69,12), Vector2(69,34), Vector2(81,36), Vector2(93,33)])
	for i in range(1, 41):
		var t := i / 40.0
		plan.append(Vector2(93-103*t, 18+15*pow(1-t,3)+40*sin(t*PI*0.84)+7*t))
	plan.append(Vector2(-18, 35))
	for i in range(1, plan.size()):
		var steps := ceili(plan[i-1].distance_to(plan[i])*5 / 4.0)
		for j in range(steps):
			var p := plan[i-1].lerp(plan[i], j / float(steps))
			var hit := ground(p.x, p.y)
			if hit.is_empty():
				push_error("Route leaves the terrain at %s" % p)
				return
			route.append(hit.position)
	var end := ground(plan[-1].x, plan[-1].y)
	route.append(end.position)
	var marker := CylinderMesh.new()
	marker.top_radius = 0.16
	marker.bottom_radius = 0.23
	marker.height = 1.1
	var clay := StandardMaterial3D.new()
	clay.albedo_color = Color("#a3542f")
	marker.material = clay
	for i in range(0, route.size(), 4):
		var post := MeshInstance3D.new()
		post.mesh = marker
		post.position = route[i] + Vector3.UP * 0.55
		$Guides.add_child(post)
	reset_walk()
	initialized = true

func lay_earth(label: String, outline: PackedVector2Array) -> void:
	var triangles := Geometry2D.triangulate_polygon(outline)
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for index in range(0, triangles.size(), 3):
		var a := outline[triangles[index]]
		var b := outline[triangles[index + 1]]
		var c := outline[triangles[index + 2]]
		var divisions := maxi(1, ceili(maxf(a.distance_to(b), maxf(b.distance_to(c), c.distance_to(a))) / 2.0))
		var ab := (b - a) / divisions
		var ac := (c - a) / divisions
		for row in range(divisions):
			for column in range(divisions - row):
				var corner := a + row * ab + column * ac
				for point in [corner, corner + ab, corner + ac]:
					add_ground_vertex(surface, point)
				if column + row + 1 < divisions:
					for point in [corner + ab, corner + ab + ac, corner + ac]:
						add_ground_vertex(surface, point)
	var patch := MeshInstance3D.new()
	patch.name = label
	patch.mesh = surface.commit()
	var earth := StandardMaterial3D.new()
	earth.albedo_color = Color("#ad9172")
	earth.cull_mode = BaseMaterial3D.CULL_DISABLED
	patch.material_override = earth
	add_child(patch)

func add_ground_vertex(surface: SurfaceTool, point: Vector2) -> void:
	var soil := ground(point.x / 5.0, -point.y / 5.0)
	surface.set_normal(soil.normal)
	surface.add_vertex(soil.position + Vector3.UP * 0.035)

func reset_walk() -> void:
	visitor.position = route[0] + Vector3.UP * 0.08
	visitor.velocity = Vector3.ZERO
	visitor.rotation.y = 0
	eyes.rotation.x = 0
	eyes.current = true

func _unhandled_input(event: InputEvent) -> void:
	if not initialized:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		match event.physical_keycode:
			KEY_M:
				if eyes.current:
					$Survey.current = true
				else:
					eyes.current = true
			KEY_J:
				reset_walk()
				visitor.position = route[-1] + Vector3.UP * 0.08
				var slab: Node3D = $Settlement/GrindingSlab
				visitor.look_at(Vector3(slab.position.x, visitor.position.y, slab.position.z))
				eyes.rotation.x = -0.18
			KEY_G: $Guides.visible = not $Guides.visible
			KEY_R: reset_walk()
			KEY_ESCAPE: Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event is InputEventMouseMotion and eyes.current and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		visitor.rotate_y(-event.relative.x * 0.002)
		eyes.rotation.x = clampf(eyes.rotation.x - event.relative.y * 0.002, -1.35, 1.35)

func _physics_process(delta: float) -> void:
	if not initialized or not eyes.current:
		return
	visitor.rotate_y(Input.get_axis("ui_right", "ui_left") * 1.6 * delta)
	var ahead := float(Input.is_physical_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP)) - float(Input.is_physical_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN))
	var side := float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A))
	var move := visitor.basis * Vector3(side, 0, -ahead).normalized()
	var speed := 7.0 if Input.is_key_pressed(KEY_SHIFT) else 2.0
	visitor.velocity.x = move.x * speed
	visitor.velocity.z = move.z * speed
	visitor.velocity.y -= 9.81 * delta
	visitor.move_and_slide()
	if visitor.position.y < -75:
		reset_walk()
