extends Node3D
## The 3D sources of SB-020 on screen: AudioStreamPlayer3D nodes for the stream, every hearth and the homestead animals.
## It decides nothing: core/spatial_sound.gd says where the sources are, which may sound and when an animal calls; this
## view only starts, stops and places players, and makes their short synthetic streams.
##
## The loops are made by script (core/ambient_synth.gd, recipes `stream` and `fire`) in slices, like the ambient layers,
## so nothing is added to the web download. A player is started only while its source is within the budget of
## `sources.max_players` nearest sources; the rest are stopped, not merely turned down. Animal calls are one-shots and
## count against the same budget. Streams are mono (phone speaker / mono output fallback) and all players use the
## `Sources` bus under Master.

const Spatial = preload("res://museum/core/spatial_sound.gd")
const Synth = preload("res://museum/core/ambient_synth.gd")
const SourceSynth = preload("res://museum/core/source_synth.gd")
const Schema = preload("res://museum/core/schema.gd")
const Soundscape = preload("res://museum/core/soundscape.gd")

const DATA_PATH := "res://museum/data/sound.json"
const MAX_ONE_SHOT_WINDOW_S := 5.0
const MAX_ONE_SHOT_SPEED := 10.0
const RENDER_BUDGET_US := 3000

var data: Dictionary
var cfg: Dictionary
var sources: Array = []                # stream and fire sources (Spatial.stream_sources / fire_sources)
var animals: Array = []                # stationary animal sources
var village: Dictionary
var day_length := 360.0
var _players: Dictionary = {}          # source index -> AudioStreamPlayer3D (loop sources)
var _animal_players: Dictionary = {}   # animal index -> AudioStreamPlayer3D
var _animal_calls: Array = []          # [{"source", "end"}] calls still sounding (for the shared budget)
var _streams: Dictionary = {}          # "stream"/"fire" -> Array[AudioStreamWAV], one variant per player slot
var _call_streams: Dictionary = {}     # "animal index/species" -> its call, made once
var _jobs: Dictionary = {}             # "kind#variant" -> AmbientSynth while rendering
var _job_order: Array = []
var _active: Array[int] = []
var _last_t := NAN
var _calls_started := 0
var _calls_skipped := 0

func _init() -> void:
	data = Schema.load_json(DATA_PATH)
	cfg = data.get("sources", {})

## Build the sources from the loaded world (app/village_loader.gd) and the built village view.
func build(world: Dictionary, p_village) -> void:
	_clear()
	village = world.village
	day_length = float(world.period.day_length_s)
	var stream_cfg: Dictionary = cfg.get("stream", {})
	var fire_cfg: Dictionary = cfg.get("fire", {})
	sources.append_array(Spatial.stream_sources(village, world.terrain, float(stream_cfg.get("spacing_m", 16.0))))
	sources.append_array(Spatial.fire_sources(world.occupied, village, world.terrain))
	animals = Spatial.animal_sources(world.occupied, village, world.terrain)
	for s in sources:
		s["base_db"] = float(fire_cfg.get("gain_db", -4.0) if str(s.kind) == "fire" else stream_cfg.get("gain_db", -7.0))
	for i in sources.size():
		_make_player(i)
	for i in animals.size():
		_make_animal_player(i)
	# The stream is the continuous bed; the hearths follow it so a close fire is never left without its crackle.
	# One variant per possible player slot: two sources never play the same loop content at the same time.
	var variants := maxi(int(cfg.get("max_players", 6)), 1)
	for kind in ["stream", "fire"]:
		for v in variants:
			_start_job(kind, v)

## Tests and the first frames: make both loops now instead of a little each frame.
func finish_rendering() -> void:
	for key in _job_order.duplicate():
		var job: Variant = _jobs.get(key)
		if job != null:
			job.run()
			_finish_job(key)
		_job_order.erase(key)

func _start_job(kind: String, variant: int) -> void:
	var spec: Dictionary = cfg.get(kind, {})
	if spec.is_empty():
		return
	var rate := int(data.get("ambient", {}).get("rate", 22050))
	var seed_value := int(data.get("ambient", {}).get("seed", 1150)) + Synth.kind_hash(kind) + variant * 7919
	var key := "%s#%d" % [kind, variant]
	_jobs[key] = Synth.new(str(spec.get("recipe", kind)), seed_value, rate, float(spec.get("length_s", 4.0)), false)
	_job_order.append(key)

func _finish_job(key: String) -> void:
	var job: Variant = _jobs.get(key)
	if job == null:
		return
	var kind := key.get_slice("#", 0)
	var variant := int(key.get_slice("#", 1))
	var list: Array = _streams.get(kind, [])
	while list.size() <= variant:
		list.append(null)
	list[variant] = Synth.stream_from_bytes(job.bytes, int(job.rate))
	_streams[kind] = list
	_jobs.erase(key)

func _process(_delta: float) -> void:
	if _job_order.is_empty():
		return
	var t0 := Time.get_ticks_usec()
	while not _job_order.is_empty():
		var key: String = _job_order[0]
		var job: Variant = _jobs.get(key)
		if job == null:
			_job_order.pop_front()
			continue
		job.step(4000)
		if job.is_done():
			_finish_job(key)
			_job_order.pop_front()
		if Time.get_ticks_usec() - t0 >= RENDER_BUDGET_US:
			break

func _make_player(i: int) -> void:
	var s: Dictionary = sources[i]
	var p := AudioStreamPlayer3D.new()
	p.position = s.pos
	p.bus = "Sources"
	p.unit_size = float(cfg.get("unit_size_m", 8.0))
	p.max_distance = float(cfg.get("max_distance_m", 85.0))
	p.attenuation_model = AudioStreamPlayer3D.ATTENUATION_INVERSE_DISTANCE
	p.panning_strength = float(cfg.get("panning_strength", 0.7))    # mono devices keep the middle; no phase-cancelled sides
	p.max_polyphony = 1
	add_child(p)
	_players[i] = p

func _make_animal_player(i: int) -> void:
	var p := AudioStreamPlayer3D.new()
	p.position = animals[i].pos
	p.bus = "Sources"
	p.unit_size = float(cfg.get("unit_size_m", 8.0))
	p.max_distance = float(cfg.get("animals", {}).get("range_m", 60.0))
	p.attenuation_model = AudioStreamPlayer3D.ATTENUATION_INVERSE_DISTANCE
	p.panning_strength = float(cfg.get("panning_strength", 0.7))
	p.max_polyphony = 1
	add_child(p)
	_animal_players[i] = p

## Call every frame after the camera has moved. `t` is museum time; `night` is 0..1; `cutaway` opens the houses and
## silences animals; `speed` is the game speed (a scrub or fast-forward does not fire a burst of calls).
func apply(t: float, camera: Vector3, night: float = 0.0, cutaway: bool = false, paused: bool = false, speed: float = 1.0) -> void:
	# A scrub (backwards or a jump) is not a stretch of heard time: no call from the old moment may keep a player.
	if not is_nan(_last_t) and (t < _last_t or t - _last_t > MAX_ONE_SHOT_WINDOW_S):
		_animal_calls.clear()
		for ai in _animal_players:
			_animal_players[ai].stop()
	_prune_calls(t)
	var max_players := int(cfg.get("max_players", 6))
	var max_distance := float(cfg.get("max_distance_m", 85.0))
	var loop_budget := maxi(max_players - _animal_calls.size(), 0)
	_active = Spatial.audible(sources, camera, t, day_length, loop_budget, max_distance, speed)
	for i in sources.size():
		if not _active.has(i) and _players[i].playing:
			_players[i].stop()
	for rank in _active.size():
		var i: int = _active[rank]
		var kind := str(sources[i].kind)
		var variants: Array = _streams.get(kind, [])
		if rank >= variants.size():
			continue                                  # this slot's unique variant is still rendering: stay silent, never share a buffer
		var p: AudioStreamPlayer3D = _players[i]
		var stream: AudioStreamWAV = variants[rank]
		if stream == null:
			continue
		if p.stream != stream:
			p.stop()
			p.stream = stream
		p.volume_db = float(sources[i].base_db) + _gain_db(Spatial.level(sources[i], t, day_length, speed))
		if not p.playing:
			p.play()
	# Animal calls: deterministic from the same time plan as the tests. They share the player budget with the loops.
	if not paused and not is_nan(_last_t) and speed <= MAX_ONE_SHOT_SPEED and t > _last_t and t - _last_t <= MAX_ONE_SHOT_WINDOW_S:
		var bucket := float(cfg.get("animals", {}).get("bucket_s", Spatial.ANIMAL_BUCKET_S))
		for e in Spatial.animal_calls(animals, _last_t, t, day_length, cutaway, bucket):
			var ai := int(e.source)
			var src: Dictionary = animals[ai]
			if camera.distance_to(src.pos as Vector3) > float(cfg.get("animals", {}).get("range_m", 60.0)):
				continue
			if cutaway:
				continue
			if _call_running(ai):
				continue
			while _active.size() + _animal_calls.size() >= max_players and not _active.is_empty():
				var drop: int = _active.pop_back()           # an animal call takes the farthest loop's place, never a 7th source
				if _players[drop].playing:
					_players[drop].stop()
			if _active.size() + _animal_calls.size() >= max_players:
				_calls_skipped += 1
				continue
			_play_call(ai, t, e)
	_last_t = t

func _play_call(ai: int, t: float, e: Dictionary) -> void:
	var p: AudioStreamPlayer3D = _animal_players[ai]
	var key := "%d/%s" % [ai, str(e.species)]
	var stream: AudioStreamWAV = _call_streams.get(key)
	if stream == null:
		stream = SourceSynth.animal_call(str(e.species), int(Soundscape.kind_seed(str(animals[ai].id))))
		_call_streams[key] = stream
	p.stream = stream
	p.volume_db = float(cfg.get("animals", {}).get("gain_db", -5.0)) + _gain_db(float(e.gain))
	p.play()
	_calls_started += 1
	var seconds := float(stream.data.size() / 2) / float(stream.mix_rate)
	_animal_calls.append({"source": ai, "end": t + seconds})

func _call_running(ai: int) -> bool:
	for c in _animal_calls:
		if int(c.source) == ai:
			return true
	return false

func _prune_calls(t: float) -> void:
	var keep: Array = []
	for c in _animal_calls:
		if float(c.end) > t:
			keep.append(c)
	_animal_calls = keep

func _clear() -> void:
	for i in _players:
		var p: AudioStreamPlayer3D = _players[i]
		p.stop()
		remove_child(p)
		p.free()
	for i in _animal_players:
		var p: AudioStreamPlayer3D = _animal_players[i]
		p.stop()
		remove_child(p)
		p.free()
	_players.clear()
	_animal_players.clear()
	_animal_calls.clear()
	_streams.clear()
	_call_streams.clear()
	_jobs.clear()
	_job_order.clear()
	sources.clear()
	animals.clear()
	_active.clear()
	_last_t = NAN
	_calls_started = 0
	_calls_skipped = 0

## How many sources are sounding from the last apply: loops plus animal calls (never above max_players).
func active_count() -> int:
	return _active.size() + _animal_calls.size()

## The loop players alone (animal calls come on top, within the same budget).
func loop_count() -> int:
	return _active.size()

## All source players, for the checks: source -> player.
func players() -> Dictionary:
	return _players

func animal_players() -> Dictionary:
	return _animal_players

func calls_started() -> int:
	return _calls_started

func calls_skipped() -> int:
	return _calls_skipped

func calls_sounding() -> int:
	return _animal_calls.size()

func streams() -> Dictionary:
	return _streams

static func _gain_db(g: float) -> float:
	return -80.0 if g <= 0.0001 else maxf(linear_to_db(g), -80.0)
