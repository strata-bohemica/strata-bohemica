extends RefCounted
## The spatial sound sources of the village (SB-020) as data and pure functions: where the stream, the hearths and the
## animals are, which of them may sound at a camera position, and when an animal calls. No nodes and no state, so the
## same time and camera always give the same plan. The view (view/sound_sources_view.gd) only creates and mixes the
## AudioStreamPlayer3D nodes.
##
## The sounds are synthetic stand-ins (class F) like the ambient layers of SB-019. They are placed from the same data as
## the picture: `stream.points`, each homestead's house model `hearth_spot`, and the homesteads' `animals`.

const Catalogue = preload("res://museum/assets/catalogue.gd")
const Lighting = preload("res://museum/core/lighting.gd")
const Soundscape = preload("res://museum/core/soundscape.gd")
const DayClock = preload("res://museum/core/day_clock.gd")

const DISC_MARGIN_M := 1.5             # keep sources this far inside the village disc, never off the board
const ANIMAL_BUCKET_S := 9.0           # one possible call per source per bucket; divides the 360 s day (40 buckets)
const ANIMAL_HEIGHT_M := 1.0           # a cow's call leaves its head, not its hooves

## Species a homestead may keep. The asset is `ANIMAL-00x/<model>`; young animals use the adult call.
const SPECIES := {
	"cattle": "cattle", "calf": "cattle",
	"pig": "pig", "piglet": "pig",
	"sheep": "sheep", "lamb": "sheep", "goat": "sheep",
	"dog": "dog",
}

## Points along the stream's polyline every `spacing_m`, all inside the disc. The first point is the polyline start.
static func stream_positions(stream: Dictionary, disc_radius_m: float, spacing_m: float, margin_m: float = DISC_MARGIN_M) -> Array[Vector2]:
	var out: Array[Vector2] = []
	var pts: Array = stream.get("points", [])
	if pts.size() < 2 or spacing_m <= 0.0:
		return out
	var limit := maxf(disc_radius_m - margin_m, 0.0)
	var next := 0.0
	var walked := 0.0
	for i in range(1, pts.size()):
		var a := Vector2(float(pts[i - 1][0]), float(pts[i - 1][1]))
		var b := Vector2(float(pts[i][0]), float(pts[i][1]))
		var seg := b - a
		var length := seg.length()
		if length <= 1e-9:
			continue
		var dir := seg / length
		while next <= walked + length + 1e-9:
			var p := a + dir * (next - walked)
			if p.length() <= limit:
				out.append(p)
			next += spacing_m
		walked += length
	return out

## Stream positions on the terrain, with the sound just above the water.
static func stream_sources(village: Dictionary, terrain, spacing_m: float) -> Array:
	var out: Array = []
	var stream: Dictionary = village.get("stream", {})
	var pos := stream_positions(stream, float(village.get("disc_radius_m", 70.0)), spacing_m)
	for i in pos.size():
		var p: Vector2 = pos[i]
		out.append({"id": "stream-%02d" % i, "kind": "stream", "pos": Vector3(p.x, terrain.height_at(p.x, p.y) + 0.4, p.y)})
	return out

## Every occupied homestead's hearth, from the house model's data anchor. Its light follows the same night and flicker
## as SB-017 (view/homestead_view.gd), so the crackle and the fire go out and come up together.
static func fire_sources(occupied: Dictionary, village: Dictionary, terrain) -> Array:
	var out: Array = []
	var ids: Array = occupied.keys()
	ids.sort()
	for id in ids:
		var info: Dictionary = occupied[id]
		var house := _house_record(village, int(id))
		if house.is_empty():
			continue
		var local: Vector3 = Catalogue.anchor(str(info.homestead.house.model), "hearth_spot").get("pos", Vector3.ZERO) + Vector3(0, 0.5, 0)
		var p := _house_to_world(house, terrain, local)
		out.append({"id": "fire-%02d" % int(id), "kind": "fire", "house": int(id), "pos": p, "phase": Lighting.phase_of(int(id), 9)})
	return out

## Animals that stand at a place in their homestead (a pig in its pen, cattle at the byre, the dog by the door). The
## plough team follows the work and is not a stable source; it keeps the ambient/one-shot sound of the scene.
static func animal_sources(occupied: Dictionary, village: Dictionary, terrain) -> Array:
	var out: Array = []
	var ids: Array = occupied.keys()
	ids.sort()
	for id in ids:
		var info: Dictionary = occupied[id]
		var house := _house_record(village, int(id))
		if house.is_empty():
			continue
		var animals: Array = info.homestead.get("animals", [])
		for i in animals.size():
			var a: Dictionary = animals[i]
			if a.has("follow") or not a.has("pos"):
				continue
			var species := species_of(str(a.get("asset", "")))
			if species == "":
				continue
			var local := Vector3(float(a.pos[0]), float(a.pos[1]), float(a.pos[2]))
			var p := _house_to_world(house, terrain, local)
			p.y += ANIMAL_HEIGHT_M
			out.append({"id": "animal-%02d-%02d" % [int(id), i], "kind": "animal", "house": int(id), "species": species, "pos": p})
	return out

static func species_of(asset: String) -> String:
	var model := asset.get_slice("/", asset.get_slice_count("/") - 1).to_lower()
	return str(SPECIES.get(model, ""))

static func _house_record(village: Dictionary, id: int) -> Dictionary:
	for h in village.get("houses", []):
		if int(h.id) == id:
			return h
	return {}

static func _house_to_world(house: Dictionary, terrain, local: Vector3) -> Vector3:
	var basis := Basis(Vector3.UP, deg_to_rad(float(house.yaw_deg)))
	var origin := Vector3(float(house.pos[0]), terrain.height_at(float(house.pos[0]), float(house.pos[1])), float(house.pos[1]))
	return origin + basis * local

## How loud a source is at time t, 0..1. The stream is steady; a fire follows the hearth of SB-017 (silent by day,
## embers at night, fed in the evening and before work) times its own flicker.
static func level(source: Dictionary, t: float, day_length: float = 360.0, speed: float = 1.0) -> float:
	match str(source.get("kind", "")):
		"stream":
			return 1.0
		"fire":
			var h := Lighting.hearth(t, day_length)
			var f := Lighting.fire(t, float(source.get("phase", 0.0)), 1.0, day_length, speed)
			return clampf(h * float(f.energy), 0.0, 1.0)
		"animal":
			return 1.0
	return 0.0

## The engine's inverse-distance law, for the checks and for the README: a source at `distance` is this share of its
## near volume. At `unit_size` it is 0.5 (-6 dB), and it keeps falling smoothly (never silent on paper).
static func attenuation(distance: float, unit_size: float) -> float:
	return unit_size / maxf(unit_size + maxf(distance, 0.0), 1e-9)

## The sources that may have a player now: the nearest `max_players` continuous sources with sound and within
## `max_distance`, nearest first. Ties keep the lower index, so the plan is deterministic. Animal calls are separate
## one-shots (animal_calls) and must still respect the same player budget in the view.
static func audible(sources: Array, camera: Vector3, t: float, day_length: float, max_players: int, max_distance: float, speed: float = 1.0) -> Array[int]:
	var candidates: Array = []
	for i in sources.size():
		var s: Dictionary = sources[i]
		if str(s.get("kind", "")) == "animal":
			continue
		if level(s, t, day_length, speed) <= 0.01:
			continue
		var d := camera.distance_to(s.pos as Vector3)
		if d > max_distance:
			continue
		candidates.append([d, i])
	candidates.sort_custom(func(a, b): return a[0] < b[0] or (a[0] == b[0] and a[1] < b[1]))
	var out: Array[int] = []
	for c in candidates:
		if out.size() >= max_players:
			break
		out.append(int(c[1]))
	return out

## One-shot animal calls with start time in (t0, t1], repeating every day. The time is cut into fixed buckets per
## source; a hash of (source, bucket of the day) decides whether there is a call, where in the bucket it starts and
## which call of the species it is. The same window gives the same plan however it is cut, and scrubbing never replays.
## Calls are likelier by day and rare at night. `cutaway` (houses opened) silences them: the animal would not be seen.
static func animal_calls(sources: Array, t0: float, t1: float, day_length: float = 360.0, cutaway: bool = false, bucket_s: float = ANIMAL_BUCKET_S) -> Array:
	var out: Array = []
	if cutaway or t1 <= t0:
		return out
	var bucket := maxf(bucket_s, 0.1)
	var per_day := maxi(1, int(round(day_length / bucket)))
	var clock := DayClock.new(day_length)
	for i in sources.size():
		var s: Dictionary = sources[i]
		if str(s.get("kind", "")) != "animal":
			continue
		var seed_id := Soundscape.kind_seed(str(s.id))
		var k := int(floor(t0 / bucket)) - 1
		var last := int(floor(t1 / bucket))
		while k <= last:
			var slot := posmod(k, per_day)
			var when := float(k) * bucket + Soundscape.hash01(seed_id, slot * 2 + 1) * bucket
			if when > t0 and when <= t1:
				var p := clampf(0.1 + 0.55 * clock.daylight(when), 0.0, 0.65)
				if Soundscape.hash01(seed_id, slot * 2) < p:
					out.append({"t": when, "source": i, "species": str(s.species), "gain": 0.6 + 0.4 * Soundscape.hash01(seed_id + 7, slot)})
			k += 1
	out.sort_custom(func(a, b): return a.t < b.t)
	return out
