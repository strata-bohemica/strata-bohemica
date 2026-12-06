extends SceneTree
## SB-020: the 3D sources. The stream, every hearth and the homestead animals are placed from the same data as the
## picture; the nearest N sources sound (N in data/sound.json), a fire follows the night and SB-017's flicker, and animal
## calls are a deterministic function of time (and silent in cutaway). The loops and calls are made by script and mono.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Spatial = preload("res://museum/core/spatial_sound.gd")
const Synth = preload("res://museum/core/ambient_synth.gd")
const SourceSynth = preload("res://museum/core/source_synth.gd")
const SoundSourcesView = preload("res://museum/view/sound_sources_view.gd")
const Lighting = preload("res://museum/core/lighting.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Schema = preload("res://museum/core/schema.gd")

const DAY := 360.0
const RATE := 22050

func _dist_to_polyline(p: Vector2, pts: Array) -> float:
	var best := INF
	for i in range(1, pts.size()):
		var a := Vector2(float(pts[i - 1][0]), float(pts[i - 1][1]))
		var b := Vector2(float(pts[i][0]), float(pts[i][1]))
		best = minf(best, p.distance_to(Geometry2D.get_closest_point_to_segment(p, a, b)))
	return best

func _house_record(village: Dictionary, id: int) -> Dictionary:
	for h in village.houses:
		if int(h.id) == id:
			return h
	return {}

func _xz(v: Vector3) -> Vector2:
	return Vector2(v.x, v.z)

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var all := Fixture.load_all(self)
	var world: Dictionary = all
	var village: Dictionary = all.village
	var disc := float(village.disc_radius_m)
	var data: Dictionary = Schema.load_json("res://museum/data/sound.json")
	var cfg: Dictionary = data.get("sources", {})

	# data: the budget and the recipes are present and sane
	t.ok(int(cfg.get("max_players", 0)) >= 1, "N (max_players) is written in data/sound.json and at least 1 (%s)" % cfg.get("max_players"))
	t.ok(float(cfg.get("max_distance_m", 0.0)) > float(cfg.get("unit_size_m", 0.0)), "max distance is beyond the unit distance")
	t.ok(float(cfg.get("stream", {}).get("spacing_m", 0.0)) > 0.0, "the stream spacing is positive")
	var ab := float(cfg.get("animals", {}).get("bucket_s", 0.0))
	t.ok(ab > 0.0 and absf(DAY / ab - round(DAY / ab)) < 1e-9, "the animal bucket divides the day (%s s)" % ab)
	for kind in ["stream", "fire"]:
		var recipe := str(cfg.get(kind, {}).get("recipe", ""))
		t.ok(Synth.RECIPES.has(recipe), "%s uses a generator recipe (%s)" % [kind, recipe])

	# placements: built from the stream polyline, the house hearth anchors and the homestead animals, not put by hand
	var stream_src: Array = Spatial.stream_sources(village, all.terrain, float(cfg.stream.spacing_m))
	var fire_src: Array = Spatial.fire_sources(all.occupied, village, all.terrain)
	var animal_src: Array = Spatial.animal_sources(all.occupied, village, all.terrain)
	t.ok(stream_src.size() >= 3, "the stream has several sources (%d)" % stream_src.size())
	t.eq(fire_src.size(), all.occupied.size(), "one hearth source per occupied homestead")
	t.ok(animal_src.size() >= 1, "homestead animals give sources (%d)" % animal_src.size())
	var outside := 0
	for s in stream_src + fire_src + animal_src:
		if Vector2(s.pos.x, s.pos.z).length() > disc - Spatial.DISC_MARGIN_M + 1e-6:
			outside += 1
	t.eq(outside, 0, "every source lies inside the village disc, off the edge")
	var far_from_stream := 0.0
	for s in stream_src:
		far_from_stream = maxf(far_from_stream, _dist_to_polyline(_xz(s.pos), village.stream.points))
	t.ok(far_from_stream <= float(cfg.stream.spacing_m) * 0.5 + 0.01, "a stream source is at most half a spacing from the brook (%.2f m)" % far_from_stream)
	var wrong_fire := 0.0
	for s in fire_src:
		var house := _house_record(village, int(s.house))
		var local: Vector3 = Catalogue.anchor(str(all.occupied[int(s.house)].homestead.house.model), "hearth_spot").pos + Vector3(0, 0.5, 0)
		var want := Fixture.house_to_world(house, all.terrain, local)
		wrong_fire = maxf(wrong_fire, _xz(want).distance_to(_xz(s.pos)))
	t.ok(wrong_fire < 1e-4, "a hearth source stands on its data hearth_spot (worst %.5f m)" % wrong_fire)
	var wrong_animal := 0.0
	for s in animal_src:
		var info: Dictionary = all.occupied[int(s.house)]
		var house := _house_record(village, int(s.house))
		var found := false
		for a in info.homestead.get("animals", []):
			if not a.has("pos") or a.has("follow"):
				continue
			var want := Fixture.house_to_world(house, all.terrain, Vector3(float(a.pos[0]), float(a.pos[1]), float(a.pos[2])))
			if _xz(want).distance_to(_xz(s.pos)) < 1e-4:
				found = true
		if not found:
			wrong_animal += 1.0
	t.eq(wrong_animal, 0.0, "every animal source stands at an animal's data position")

	# budget: nearest first, at most N, nothing beyond the range, and soundless fires do not take a place
	var dummy: Array = []
	for i in range(10):
		dummy.append({"id": "d%d" % i, "kind": "stream", "pos": Vector3(float(i) * 10.0, 0, 0)})
	var a := Spatial.audible(dummy, Vector3.ZERO, 100.0, DAY, 4, 1000.0)
	t.eq(a, [0, 1, 2, 3], "the four nearest sources are chosen, in distance order")
	var b := Spatial.audible(dummy, Vector3(55, 0, 0), 100.0, DAY, 4, 1000.0)
	t.eq(b, [5, 6, 4, 7], "moving the camera changes the chosen sources")
	var near := Spatial.audible(dummy, Vector3.ZERO, 100.0, DAY, 4, 25.0)
	t.eq(near, [0, 1, 2], "a source beyond max_distance is not played")
	var fires := [{"id": "f", "kind": "fire", "pos": Vector3.ZERO, "phase": 0.0}]
	t.eq(Spatial.audible(fires, Vector3.ZERO, 180.0, DAY, 4, 100.0).size(), 0, "a hearth by day is silent and takes no player")
	t.eq(Spatial.audible(fires, Vector3.ZERO, 0.0, DAY, 4, 100.0).size(), 1, "a hearth at night is heard")
	t.ok(Spatial.level(fires[0], 0.0, DAY) > Spatial.level(fires[0], 180.0, DAY), "fire loudness falls from night to noon")
	t.ok(Lighting.hearth(0.0, DAY) > Lighting.hearth(180.0, DAY), "the fire follows SB-017's hearth")
	var h0 := Lighting.hearth(0.0, DAY)
	var f0 := Lighting.fire(0.0, 0.0, 1.0, DAY, 1.0)
	t.ok(absf(Spatial.level(fires[0], 0.0, DAY) - clampf(h0 * float(f0.energy), 0.0, 1.0)) < 1e-9, "the fire source uses the same hearth and flicker as SB-017")
	t.ok(absf(Spatial.level(fires[0], 0.7, DAY) - Spatial.level(fires[0], 1.3, DAY)) > 1e-5, "the crackle follows the flicker, not a constant night level")

	# attenuation: inverse-distance, strictly falling from the near volume
	var prev := 1.0
	for d in [0.0, 1.0, 8.0, 20.0, 60.0, 200.0]:
		var g := Spatial.attenuation(d, float(cfg.unit_size_m))
		t.ok(g > 0.0 and g <= prev, "attenuation does not rise with distance (%.2f m -> %.3f)" % [d, g])
		prev = g

	# animal calls: the same window gives the same plan, cutting the window changes nothing, the day repeats, cutaway is silent
	var c1 := Spatial.animal_calls(animal_src, 100.0, 140.0, DAY, false, float(cfg.animals.bucket_s))
	var c2 := Spatial.animal_calls(animal_src, 100.0, 140.0, DAY, false, float(cfg.animals.bucket_s))
	t.eq(c1, c2, "the same animal window plans the same calls")
	var pieces: Array = []
	var x := 100.0
	while x < 140.0:
		var w := 3.7 if int(x) % 2 == 0 else 0.9
		pieces.append_array(Spatial.animal_calls(animal_src, x, minf(x + w, 140.0), DAY, false, float(cfg.animals.bucket_s)))
		x += w
	t.eq(pieces.size(), c1.size(), "cutting the window into pieces gives the same number of calls")
	var same := pieces.size() == c1.size()
	if same:
		for i in c1.size():
			same = same and is_equal_approx(pieces[i].t, c1[i].t) and int(pieces[i].source) == int(c1[i].source)
	t.ok(same, "and the same calls")
	t.eq(Spatial.animal_calls(animal_src, 0.0, DAY, DAY, true, float(cfg.animals.bucket_s)).size(), 0, "cutaway silences animal calls")
	var d0 := Spatial.animal_calls(animal_src, 0.0, DAY, DAY, false, float(cfg.animals.bucket_s))
	var d1 := Spatial.animal_calls(animal_src, DAY, 2.0 * DAY, DAY, false, float(cfg.animals.bucket_s))
	t.eq(d0.size(), d1.size(), "animal calls repeat every day")
	for i in mini(d0.size(), d1.size()):
		t.ok(is_equal_approx(float(d0[i].t) + DAY, float(d1[i].t)) and int(d0[i].source) == int(d1[i].source) and str(d0[i].species) == str(d1[i].species), "day 2 call %d equals day 1" % i)
	t.ok(d0.size() > 0, "animals do call over a day")
	var last := -1.0
	for e in d0:
		t.ok(float(e.t) > last, "calls are sorted and strictly increasing")
		last = float(e.t)
		t.ok(["cattle", "pig", "sheep", "dog"].has(str(e.species)), "call species is known (%s)" % e.species)

	# loops and calls are made by script: deterministic, mono, seamless, non-silent
	for kind in ["stream", "fire"]:
		var samples: PackedFloat32Array = Synth.new(kind, 1150, RATE, float(cfg.get(kind, {}).get("length_s", 4.0)), false).run()
		var again: PackedFloat32Array = Synth.new(kind, 1150, RATE, float(cfg.get(kind, {}).get("length_s", 4.0)), false).run()
		t.ok(samples == again, "%s loop is deterministic from its seed" % kind)
		var rms := 0.0
		for v in samples:
			rms += v * v
		rms = sqrt(rms / maxf(samples.size(), 1))
		t.ok(rms > 0.005, "%s loop is not silent (rms %.3f)" % [kind, rms])
		var seam: Dictionary = Synth.seam_report(samples)
		t.ok(float(seam.jump) < 8.0, "%s loop has no cut at the seam (jump %.2f)" % [kind, seam.jump])
		t.ok(float(seam.slope_jump) < 12.0, "%s loop has no slope cut at the seam (%.2f)" % [kind, seam.slope_jump])
		var stream := Synth.stream_from_bytes(_bytes(samples), RATE)
		t.ok(not stream.stereo and stream.loop_mode == AudioStreamWAV.LOOP_FORWARD, "%s is a mono looping stream (headphones and a mono speaker)" % kind)
	for species in ["cattle", "pig", "sheep", "dog"]:
		var call := SourceSynth.animal_call(species, 7)
		var same_call := SourceSynth.animal_call(species, 7)
		t.ok(not call.stereo and call.loop_mode == AudioStreamWAV.LOOP_DISABLED, "%s call is mono and one-shot" % species)
		t.ok(call.data == same_call.data, "%s call is deterministic" % species)
		var peak := 0
		for i in range(0, call.data.size(), 2):
			peak = maxi(peak, absi(call.data.decode_s16(i)))
		t.ok(peak > 1000, "%s call is audible (peak %d)" % [species, peak])

	# the view: one player per source, all on Sources, mono streams, the budget respected, fires only at night
	var view := SoundSourcesView.new()
	root.add_child(view)
	view.build(world, null)
	t.eq(view.players().size(), view.sources.size(), "a player for every loop source")
	t.eq(view.animal_players().size(), view.animals.size(), "a player for every animal source")
	view.finish_rendering()
	t.eq(view.streams().size(), 2, "both source loop kinds rendered")
	for kind in view.streams():
		t.eq(view.streams()[kind].size(), int(cfg.max_players), "%s has one loop variant per player slot" % kind)
	for i in view.players():
		var p: AudioStreamPlayer3D = view.players()[i]
		t.eq(p.bus, &"Sources", "source %d plays on the Sources bus" % i)
		t.eq(p.attenuation_model, AudioStreamPlayer3D.ATTENUATION_INVERSE_DISTANCE, "source %d attenuates with distance" % i)
		t.eq(p.unit_size, float(cfg.unit_size_m), "source %d uses the unit distance from data" % i)
		t.eq(p.max_distance, float(cfg.max_distance_m), "source %d uses the max distance from data" % i)
	var first: Vector3 = view.sources[0].pos + Vector3(0, 2, 0)
	view.apply(200.0, first, 0.0, false, false, 1.0)
	t.ok(view.active_count() <= int(cfg.max_players), "the view never sounds more than N sources (%d <= %s)" % [view.active_count(), cfg.max_players])
	t.ok(view.active_count() >= 1, "a camera at a source hears something")
	var used := {}
	for i in view.players():
		var p: AudioStreamPlayer3D = view.players()[i]
		if p.playing:
			t.ok(p.stream != null and not p.stream.stereo, "active source %d has a mono stream" % i)
			used[p.stream] = true
	t.eq(used.size(), view.loop_count(), "no two active loop sources play the same stream")
	var fire_i := -1
	for i in view.sources.size():
		if str(view.sources[i].kind) == "fire":
			fire_i = i
			break
	t.ok(fire_i >= 0 and view.players()[fire_i].playing == false, "the hearth is off by day")
	var fpos: Vector3 = view.sources[fire_i].pos + Vector3(0, 2, 0)
	view.apply(0.0, fpos, 1.0, false, false, 1.0)
	t.ok(view.players()[fire_i].playing, "the hearth is heard at night")
	t.ok(view.active_count() <= int(cfg.max_players), "at night too, no more than N sources")
	used.clear()
	for i in view.players():
		if view.players()[i].playing:
			used[view.players()[i].stream] = true
	t.eq(used.size(), view.loop_count(), "at night no two active loop sources play the same stream either")
	view.apply(0.0, fpos, 1.0, true, false, 1.0)
	t.ok(view.active_count() <= int(cfg.max_players), "cutaway keeps the same player budget")

	# calls reach the view and share the budget; a fresh view with cutaway never starts one
	var view2 := SoundSourcesView.new()
	root.add_child(view2)
	view2.build(world, null)
	view2.finish_rendering()
	var ai := 0
	var apos: Vector3 = view2.animals[ai].pos + Vector3(0, 2, 0)
	var tt := 0.0
	while tt <= DAY:
		view2.apply(tt, apos, 1.0 - Lighting.elevation(tt, DAY) * 0.5, false, false, 1.0)
		t.ok(view2.active_count() <= int(cfg.max_players), "no more than N sources at t=%s (got %d)" % [tt, view2.active_count()])
		tt += 1.0
	t.ok(view2.calls_started() > 0, "an animal call is played over a day (%d)" % view2.calls_started())
	view2.apply(0.0, apos, 1.0, false, false, 1.0)       # scrub back: a call from the later moment must not hold a player
	t.eq(view2.calls_sounding(), 0, "a scrub back clears the calls that were sounding")
	var view3 := SoundSourcesView.new()
	root.add_child(view3)
	view3.build(world, null)
	view3.finish_rendering()
	var tt2 := 0.0
	while tt2 <= DAY:
		view3.apply(tt2, apos, 1.0, true, false, 1.0)
		tt2 += 1.0
	t.eq(view3.calls_started(), 0, "cutaway starts no animal call")
	root.remove_child(view)
	view.free()
	root.remove_child(view2)
	view2.free()
	root.remove_child(view3)
	view3.free()
	await create_timer(0.2).timeout
	quit(t.finish("spatial_sound"))

## 16-bit mono bytes of float samples, for the stream-shape check above.
func _bytes(samples: PackedFloat32Array) -> PackedByteArray:
	var data := PackedByteArray()
	data.resize(samples.size() * 2)
	for i in samples.size():
		data.encode_s16(i * 2, clampi(int(roundf(samples[i] * 32767.0)), -32768, 32767))
	return data
