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
	var facing := (route.sample_baked(minf(length, along + 0.15)) - route.sample_baked(maxf(0, along - 0.15))).normalized() * direction
	person.root.position = Vector3(pos.x, terrain.height_at(pos.x, pos.y), pos.y)
	person.root.rotation.y = atan2(facing.x, facing.y)
	person.driver.apply(clip, fposmod(t, float(person.lengths[clip])))
	var load_at := route.sample_baked(clampf(along, drop_distance, length))
	if local < pickup:
		load_at = route.sample_baked(length)
	var grip := (route.sample_baked(maxf(0, route.get_closest_offset(load_at) - 0.15)) - load_at).normalized()
	load_at += grip * 0.36
	tray.position = Vector3(load_at.x, terrain.height_at(load_at.x, load_at.y) + lift * 0.91, load_at.y)
