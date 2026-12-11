extends Node3D
## An illustrative daily errand. Sample the whole trip by time so scrubbing,
## pausing and switching seasons never duplicate a load or strand the carrier.
const Catalogue = preload("res://museum/assets/catalogue.gd")
const WALK_SPEED := 1.18
const CARRY_SPEED := 1.04
const HANDLE := 1.5
const PAUSE := 3.0
var route := Curve2D.new()
var drop_distance: float
var start_fraction: float
var tray: Node3D

func build(record: Dictionary) -> void:
	start_fraction = record.start
	for point in record.route:
		route.add_point(Vector2(point[0], point[1]))
	drop_distance = route.get_closest_offset(Vector2(record.drop[0], record.drop[1]))
	tray = Catalogue.instantiate(record.tray)
	add_child(tray)
	var grain := Catalogue.instantiate(record.grain)
	grain.scale = Vector3(0.42, 0.32, 0.42)
	grain.position.y = 0.035
	tray.add_child(grain)

func sample(person: Dictionary, terrain, t: float, day: float) -> void:
	var local := fposmod(t, day) - start_fraction * day
	var length := route.get_baked_length()
	var pickup := length / WALK_SPEED
	var depart := pickup + HANDLE
	var arrive := depart + (length - drop_distance) / CARRY_SPEED
	var leave := arrive + HANDLE + PAUSE
	var along := 0.0
	var clip := "idle"
	var direction := 1.0
	var lift := 0.0
	if local >= 0.0 and local < pickup:
		along = local * WALK_SPEED
		clip = "walk"
	elif local >= pickup and local < depart:
		along = length
		lift = smoothstep(pickup, depart, local)
		clip = "work"
	elif local >= depart and local < arrive:
		along = length - (local - depart) * CARRY_SPEED
		direction = -1.0
		lift = 1.0
		clip = "carry_walk"
	elif local >= arrive and local < leave:
		along = drop_distance
		direction = -1.0
		lift = 1.0 - smoothstep(arrive, arrive + HANDLE, local)
		clip = "work" if local < arrive + HANDLE else "idle"
	elif local >= leave:
		direction = -1.0
		along = maxf(0.0, drop_distance - (local - leave) * WALK_SPEED)
		clip = "walk" if along > 0 else "idle"
	var pos := route.sample_baked(along)
	var forward := _tangent(along)
	var facing := forward * direction
	var pickup_side := _tangent(length).orthogonal()
	var drop_side := -_tangent(drop_distance).orthogonal()
	if local >= pickup and local < depart:
		var turn := (local - pickup) / HANDLE
		facing = forward.slerp(pickup_side, smoothstep(0.0, 0.30, turn))
		facing = facing.slerp(-forward, smoothstep(0.65, 1.0, turn))
		lift = smoothstep(0.30, 0.68, turn)
	elif local >= arrive and local < leave:
		var turn := (local - arrive) / HANDLE
		facing = (-forward).slerp(drop_side, smoothstep(0.0, 0.35, turn))
		lift = 1.0 - smoothstep(0.35, 1.0, turn)
		facing = facing.slerp(-forward, smoothstep(leave - 0.6, leave, local))
	person.root.position = Vector3(pos.x, terrain.height_at(pos.x, pos.y), pos.y)
	person.root.rotation.y = atan2(facing.x, facing.y)
	person.driver.apply(clip, fposmod(t, float(person.lengths[clip])))
	var load_at := pos + facing * 0.56
	if local <= pickup + HANDLE * 0.30:
		load_at = route.sample_baked(length) + pickup_side * 0.56
	elif local >= arrive + HANDLE:
		load_at = route.sample_baked(drop_distance) + drop_side * 0.56
	tray.position = Vector3(load_at.x, terrain.height_at(load_at.x, load_at.y) + lift * 0.91, load_at.y)

func _tangent(along: float) -> Vector2:
	var before := route.sample_baked(maxf(0.0, along - 0.15))
	var after := route.sample_baked(minf(route.get_baked_length(), along + 0.15))
	return (after - before).normalized()
