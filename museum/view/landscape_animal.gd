extends RefCounted
## A short excursion from cover (wildlife) or a grazing patch (livestock).
## Sampling the clock sets the complete pose, including when seeking backwards.
const PoseDriver = preload("res://museum/view/pose_driver.gd")
const DeerGait = preload("res://museum/view/deer_gait.gdshader")

var root: Node3D
var model: Node3D
var routine: Dictionary
var home: Vector2
var destination: Vector2
var driver: PoseDriver
var gait_material: ShaderMaterial
var present := true

func _init(anchor: Node3D, body: Node3D, animal: Dictionary) -> void:
	root = anchor
	model = body
	model.scale *= float(animal.get("scale", 1.0))
	routine = animal.get("routine", {})
	destination = Vector2(animal.pos[0], animal.pos[1])
	if routine.is_empty():
		return
	home = Vector2(routine.from[0], routine.from[1])
	driver = PoseDriver.new(model)
	if routine.motion == "stride":
		gait_material = ShaderMaterial.new()
		gait_material.shader = DeerGait
		gait_material.set_shader_parameter("fawn", bool(animal.get("fawn", false)))
		for mesh in model.find_children("*", "MeshInstance3D", true, false):
			mesh.material_override = gait_material

func sample(t: float, day_length: float, terrain, landscape_visible: bool) -> void:
	if routine.is_empty():
		root.visible = landscape_visible
		return
	var day_time := fposmod(t, day_length)
	var travel := float(routine.travel_s)
	var stop := float(routine.stop_s)
	var elapsed := -1.0
	for start in routine.starts:
		var age := day_time - float(start) * day_length
		if age >= 0.0 and age < 2.0 * travel + stop + 0.7:
			elapsed = age
			break
	present = elapsed >= 0.0 or not routine.cover
	if routine.has("visible_hours"):
		var hour := day_time * 24.0 / day_length
		present = present or (hour >= float(routine.visible_hours[0]) and hour < float(routine.visible_hours[1]))
	root.visible = present and landscape_visible
	var returning := elapsed >= travel + stop
	var moving := elapsed >= 0.0 and (elapsed < travel or (returning and elapsed < 2.0 * travel + stop))
	var progress := clampf(elapsed / travel, 0, 1)
	if returning:
		progress = maxf(0.0, 1.0 - (elapsed - travel - stop) / travel)
	var pos := home.lerp(destination, progress)
	root.position = Vector3(pos.x, terrain.height_at(pos.x, pos.y), pos.y)
	var heading := atan2(destination.x - home.x, destination.y - home.y)
	# Turn while paused at the far end. Finish the homeward turn as the outing ends.
	var turn := smoothstep(travel + stop - 1.0, travel + stop, elapsed)
	turn -= smoothstep(2.0 * travel + stop, 2.0 * travel + stop + 0.7, elapsed)
	root.rotation.y = heading + PI * turn
	var step_time := elapsed if not returning else elapsed - travel - stop
	var phase := TAU * step_time / travel * float(routine.steps)
	var lift := absf(sin(phase)) if moving else 0.0
	model.position.y = 0.13 * lift if routine.motion == "hop" else 0.0
	if gait_material != null:
		gait_material.set_shader_parameter("stride", sin(phase) if moving else 0.0)
	if driver.player != null:
		var clip := str(routine.move_clip if moving else routine.rest_clip)
		if not moving and (day_time < day_length * 0.18 or day_time >= day_length * 0.86):
			clip = "idle"
		var clip_length: float = driver.player.get_animation(clip).length
		var clock := step_time / travel * float(routine.steps) * clip_length if moving else day_time
		driver.apply(clip, fposmod(clock, clip_length))
