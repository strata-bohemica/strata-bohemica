extends RefCounted
## JSON loading and structural validation for museum data files.

## One schema version per file type (SB-072): a type moves on without dragging the others along.
const REGISTRY_SCHEMA := 1      # periods/index.json
const PERIOD_SCHEMA := 2        # periods/<epoch>.json, the epoch manifest
const CRAFT_SCHEMA := 2
const HOMESTEAD_SCHEMA := 2

static func load_json(path: String) -> Variant:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return null
	return JSON.parse_string(file.get_as_text())

static func _need(d: Dictionary, keys: Array, where: String, errors: PackedStringArray) -> void:
	for k in keys:
		if not d.has(k):
			errors.append("%s: missing '%s'" % [where, k])

## The registry of epochs: the order of the epochs and the one shown first.
static func validate_registry(d: Dictionary) -> PackedStringArray:
	var errors := PackedStringArray()
	_need(d, ["schema", "epochs"], "epoch registry", errors)
	if not errors.is_empty():
		return errors
	if int(d.schema) != REGISTRY_SCHEMA:
		errors.append("epoch registry: unsupported schema %s" % d.schema)
	if not (d.epochs is Array) or d.epochs.is_empty():
		errors.append("epoch registry: epochs must be a non-empty list")
	if d.has("default"):        # SB-358: the start epoch is the oldest finished one, computed from `year`
		errors.append("epoch registry: the default is computed (the oldest epoch that is not a draft); remove \"default\"")
	if d.has("draft") and d.epochs is Array and not d.epochs.is_empty():          # SB-364: epochs shown with an "in progress" label; finishing an epoch = removing its id here
		if not (d.draft is Array):
			errors.append("epoch registry: draft must be a list of epoch ids")
		else:
			for id in d.draft:
				if not (id is String) or not (d.epochs is Array) or not d.epochs.has(id):
					errors.append("epoch registry: draft '%s' is not a listed epoch" % str(id))
	return errors

## The epochs of a registry as Loader.epoch_entries gives them (id, year or null, draft): every epoch has an integer `year`,
## no two share one, and at least one is finished, so there is an epoch to start in (SB-358).
static func validate_epoch_entries(entries: Array) -> PackedStringArray:
	var errors := PackedStringArray()
	var seen := {}
	var finished := 0
	for e in entries:
		if not _is_year(e.get("year")):
			errors.append("epoch '%s': the manifest needs an integer year (negative before our era)" % e.id)
		else:
			var y := int(e.year)
			if seen.has(y):
				errors.append("epochs '%s' and '%s' have the same year %d" % [seen[y], e.id, y])
			else:
				seen[y] = e.id
		if not e.get("draft", false):
			finished += 1
	if finished == 0:
		errors.append("epochs: at least one epoch must not be a draft, or there is none to start in")
	return errors

static func _is_year(v: Variant) -> bool:
	return (v is int) or ((v is float) and is_equal_approx(v, roundf(v)))

## The manifest of one epoch: its names, its village files, its homesteads and exhibits, and its day.
static func validate_period(d: Dictionary) -> PackedStringArray:
	var errors := PackedStringArray()
	_need(d, ["id", "schema", "name", "label", "year", "village", "homesteads", "exhibits", "day_length_s", "segments"], "period", errors)
	if not errors.is_empty():
		return errors
	if int(d.schema) != PERIOD_SCHEMA:
		errors.append("period: unsupported schema %s" % d.schema)
		return errors
	if not _is_year(d.year):
		errors.append("period: year must be an integer")
	for key in ["name", "label"]:
		if not (d[key] is Dictionary) or not d[key].has("cs") or not d[key].has("en"):
			errors.append("period: %s needs both cs and en" % key)
	if not (d.village is Dictionary):
		errors.append("period: village must list layout, furrows and terrain")
	else:
		_need(d.village, ["layout", "furrows", "terrain"], "period village", errors)
	if d.has("mini_village"):
		if d.mini_village is Dictionary:
			_need(d.mini_village, ["layout", "furrows", "terrain"], "period mini village", errors)
		else:
			errors.append("period: mini_village must list layout, furrows and terrain")
	for key in ["homesteads", "exhibits"]:
		if not (d[key] is Array):
			errors.append("period: %s must be a list" % key)
	if d.homesteads is Array and (d.homesteads as Array).is_empty():
		errors.append("period: homesteads must not be empty")
	if d.has("transition"):
		errors.append_array(_validate_transition(d.transition))
	if not errors.is_empty():
		return errors
	var cursor := 0.0
	for s in d.segments:
		if not (s is Dictionary) or not s.has("id") or not s.has("from") or not s.has("to"):
			errors.append("period: bad segment %s" % [s])
			continue
		if absf(float(s["from"]) - cursor) > 1e-9:
			errors.append("period: segment '%s' starts at %s, expected %s (segments must tile the day)" % [s.id, s["from"], cursor])
		cursor = float(s["to"])
	if absf(cursor - 1.0) > 1e-9:
		errors.append("period: segments end at %s, not 1.0" % cursor)
	return errors

## The optional `transition` of a manifest (SB-073): what the epoch says about arriving from another epoch.
## {"class": "F", "from": {"<epoch id>": {"text": {"cs": ..., "en": ...}}}}; the text is data of the epoch, class F.
static func _validate_transition(tr: Variant) -> PackedStringArray:
	var errors := PackedStringArray()
	if not (tr is Dictionary) or str(tr.get("class", "")) != "F" or not (tr.get("from") is Dictionary) or tr.from.is_empty():
		errors.append("period: transition needs class \"F\" and a non-empty from {epoch id: {text}}")
		return errors
	for from_id in tr.from:
		var text: Variant = tr.from[from_id].get("text") if tr.from[from_id] is Dictionary else null
		if not (text is Dictionary) or str(text.get("cs", "")).strip_edges() == "" or str(text.get("en", "")).strip_edges() == "":
			errors.append("period: transition from '%s' needs a text with both cs and en" % from_id)
	return errors

static func validate_craft(d: Dictionary) -> PackedStringArray:
	var errors := PackedStringArray()
	_need(d, ["id", "schema", "skin", "block", "props", "card"], "craft", errors)
	if not errors.is_empty():
		return errors
	var where := "craft '%s'" % d.id
	if int(d.schema) != CRAFT_SCHEMA:
		errors.append("%s: unsupported schema %s" % [where, d.schema])
	if d.has("travel"):
		_need(d.travel, ["length", "speed", "walk", "enter", "exit", "turn_hold_s"], where + " travel", errors)
	else:
		_need(d.block, ["cycle"], where + " block", errors)
		if d.block.has("cycle") and (not (d.block.cycle is Array) or d.block.cycle.is_empty()):
			errors.append(where + ": block.cycle must be a non-empty list of [clip, seconds|null]")
	var ids := {}
	for p in d.props:
		_need(p, ["id", "asset"], where + " prop", errors)
		if p.has("id"):
			if ids.has(p.id):
				errors.append("%s: duplicate prop id '%s'" % [where, p.id])
			ids[p.id] = true
		if p.has("held"):
			for rule in p.held:
				_need(rule, ["node", "clip"], "%s prop '%s' held rule" % [where, p.get("id", "?")], errors)
		if p.has("morph"):
			_need(p.morph, ["clip", "from", "to"], "%s prop '%s' morph rule" % [where, p.get("id", "?")], errors)
			if p.morph.has("from") and p.morph.has("to") and float(p.morph["to"]) <= float(p.morph["from"]):
				errors.append("%s prop '%s': morph rule needs to > from" % [where, p.get("id", "?")])
	_need(d.card, ["status", "sources", "unknown", "evidence", "reconstruction"], where + " card", errors)
	if d.card.has("unknown"):
		for u in d.card.unknown:
			if not (u is Dictionary) or not u.has("cs") or not u.has("en"):
				errors.append("%s: card.unknown entries need both cs and en" % where)
	if d.card.has("status") and not (str(d.card.status) in ["E", "R", "F"]):
		errors.append("%s: card.status must be E, R or F" % where)
	# SB-016: a craft is either year-round or assigned to seasons with an E/R/F label and a source.
	if d.get("year_round", false) == true and d.has("season"):
		errors.append("%s: a craft cannot be both year_round and seasonal" % where)
	if d.has("season"):
		if not (d.season is Dictionary):
			errors.append("%s: season must be an object" % where)
		else:
			var seasons: Variant = d.season.get("seasons", [])
			if not (seasons is Array) or (seasons as Array).is_empty():
				errors.append("%s: season.seasons must be a non-empty list" % where)
			else:
				for s in seasons:
					if not (str(s) in ["spring", "summer", "autumn", "winter"]):
						errors.append("%s: unknown season '%s'" % [where, s])
			if not (str(d.season.get("class", "")) in ["E", "R", "F"]):
				errors.append("%s: season.class must be E, R or F" % where)
			if str(d.season.get("source", "")).strip_edges() == "":
				errors.append("%s: season.source must not be empty" % where)
	return errors

static func validate_homestead(d: Dictionary) -> PackedStringArray:
	var errors := PackedStringArray()
	if d.has("pending") or d.get("craft", "x") == null:         # a house that is not staffed yet
		_need(d, ["id", "schema", "name", "house", "pending"], "pending homestead", errors)
		if d.has("pending") and not (d.pending.has("cs") and d.pending.has("en")):
			errors.append("pending homestead '%s': the reason needs cs and en" % d.get("id", "?"))
		return errors
	_need(d, ["id", "schema", "craft", "house", "workplace", "bed", "walker", "sleeper"], "homestead", errors)
	if d.get("site", false) == true and d.has("workplace") == false:
		errors.append("homestead '%s': a site homestead still lists a workplace placeholder" % d.get("id", "?"))
	if errors.is_empty() and int(d.schema) != HOMESTEAD_SCHEMA:
		errors.append("homestead '%s': unsupported schema %s" % [d.id, d.schema])
	return errors

## Every animal cycle must divide the day, or the scene would not repeat exactly.
static func validate_animals(animals: Array, day_length_s: float, where: String) -> PackedStringArray:
	var errors := PackedStringArray()
	for a in animals:
		_need(a, ["asset"], where + " animal", errors)
		if a.has("follow"):                   # moves with the work (the oxen of a plough): no cycle of its own
			if not a.has("on"):
				errors.append("%s: a following animal needs on" % where)
			continue
		if not a.has("cycle") or a.cycle.is_empty():
			errors.append("%s: an animal needs a cycle" % where)
			continue
		var total := 0.0
		for e in a.cycle:
			if not (e is Array) or e.size() != 3 or not (str(e[2]) in ["loop", "once"]):
				errors.append("%s: animal cycle entries are [clip, seconds, \"loop\"|\"once\"]" % where)
				continue
			total += float(e[1])
		var n := day_length_s / total
		if absf(n - roundf(n)) > 1e-6:
			errors.append("%s: animal cycle of %s s does not divide the %s s day" % [where, total, day_length_s])
		if not (a.has("pos") or a.has("on")):
			errors.append("%s: an animal needs pos or on" % where)
	return errors

## Optional village people (SB-099): children, elders and helpers who are not a homestead's worker. Each loops one
## cycle, and the cycle must divide the day so the whole scene still repeats exactly every day.
static func validate_people(people: Array, day_length_s: float, where: String) -> PackedStringArray:
	var errors := PackedStringArray()
	for p in people:
		if not (p is Dictionary):
			errors.append("%s: a person must be an object" % where)
			continue
		_need(p, ["asset", "cycle", "watch"] if p.has("watch") else ["asset", "pos", "cycle"], where + " person", errors)
		if (p.has("watch") or p.has("play_start")) and not str(p.get("animation_library", "")).ends_with(".tres"):
			errors.append("%s: child performance needs an animation library" % where)
		if p.has("play_start") and (typeof(p.play_start) not in [TYPE_INT, TYPE_FLOAT] or float(p.play_start) < 0.0 or float(p.play_start) >= 1.0):
			errors.append("%s: play_start must be a day fraction in [0, 1)" % where)
		if p.has("watch"):
			errors.append_array(validate_watch(p.watch, where))
		if not p.has("cycle"):
			continue
		if not (p.cycle is Array) or p.cycle.is_empty():
			errors.append("%s: a person needs a non-empty cycle" % where)
			continue
		var total := 0.0
		for e in p.cycle:
			if not (e is Array) or e.size() != 3 or not (str(e[2]) in ["loop", "once"]):
				errors.append("%s: person cycle entries are [clip, seconds, \"loop\"|\"once\"]" % where)
				continue
			total += float(e[1])
		if total <= 0.0:
			errors.append("%s: a person cycle must last longer than 0 s" % where)
			continue
		var n := day_length_s / total
		if absf(n - roundf(n)) > 1e-6:
			errors.append("%s: person cycle of %s s does not divide the %s s day" % [where, total, day_length_s])
	return errors

## A person who watches a homestead worker (core/watcher.gd): the house, a place in its frame, the worker's stroke clip,
## the gesture library and its four clips. The house must exist and be staffed: the view skips watchers of unstaffed houses.
static func validate_watch(w: Variant, where: String) -> PackedStringArray:
	var errors := PackedStringArray()
	if not (w is Dictionary):
		return PackedStringArray(["%s: a person's watch must be an object" % where])
	_need(w, ["house", "at", "stroke", "clips"], where + " watch", errors)
	if w.has("at") and not (w.at is Array and (w.at as Array).size() == 2):
		errors.append("%s: watch.at is [x, z] in the house frame" % where)
	if w.has("clips"):
		for k in ["watch", "echo", "pause", "turn"]:
			if not (w.clips is Dictionary and (w.clips as Dictionary).has(k)):
				errors.append("%s: watch.clips needs %s" % [where, k])
	return errors

## SB-380: the village's objects that are not houses (palisade, gate, ditch, rondel, fence...). Shape, a name in both
## languages, a class E/R/F and a position inside the disc; the model is the loader's check (the catalogue is not core).
static func validate_structures(list: Variant, disc_radius_m: float) -> PackedStringArray:
	var errors := PackedStringArray()
	if not list is Array:
		errors.append("village: structures must be a list")
		return errors
	for i in range(list.size()):
		var s = list[i]
		var where := "village structure %d" % i
		if not s is Dictionary:
			errors.append("%s: must be an object" % where)
			continue
		_need(s, ["model", "pos", "yaw_deg", "name", "class"], where, errors)
		if s.has("pos"):
			if not (s.pos is Array and s.pos.size() == 2 and (s.pos[0] is float or s.pos[0] is int) and (s.pos[1] is float or s.pos[1] is int)):
				errors.append("%s: pos is [x, z]" % where)
			elif Vector2(float(s.pos[0]), float(s.pos[1])).length() > disc_radius_m:
				errors.append("%s: pos %s is outside the %s m disc" % [where, s.pos, disc_radius_m])
		if s.has("parcel") and not ((s.parcel is int or s.parcel is float) and float(s.parcel) >= 1.0 and float(s.parcel) == floorf(float(s.parcel))):
			errors.append("%s: parcel is the id (a whole number from 1) of a parcel" % where)
		if s.has("yaw_deg") and not (s.yaw_deg is float or s.yaw_deg is int):
			errors.append("%s: yaw_deg must be a number" % where)
		if s.has("scale") and not ((s.scale is float or s.scale is int) and float(s.scale) > 0.0):
			errors.append("%s: scale must be a positive number" % where)
		if s.has("open_gate") and not (s.open_gate is bool and s.get("model") == "ENE-PALISADE-001/gate_corridor_12m"):
			errors.append("%s: open_gate is a boolean for the corridor gate" % where)
		if s.has("name") and not (s.name is Dictionary and s.name.has("cs") and s.name.has("en")):
			errors.append("%s: name needs cs and en" % where)
		if s.has("class") and not str(s["class"]) in ["E", "R", "F"]:
			errors.append("%s: class '%s' is not E, R or F" % [where, s["class"]])
	return errors

static func validate_village(d: Dictionary, day_length_s: float = 360.0) -> PackedStringArray:
	var errors := PackedStringArray()
	_need(d, ["id", "schema", "disc_radius_m", "houses", "paths", "fields", "stream", "trees"], "village", errors)
	if not errors.is_empty():
		return errors
	for tr in d.trees:
		_need(tr, ["kind", "pos", "yaw_deg", "scale"], "village tree", errors)
	for h in d.houses:
		_need(h, ["id", "pos", "yaw_deg", "door"], "village house", errors)
	for p in d.get("abandoned_platforms", []):
		_need(p, ["pos", "orig_house_id", "note"], "abandoned platform", errors)
		if p is Dictionary and p.has("state") and not str(p.state) in ["roof_in", "walls_down", "grassed", "dig", "frame", "abandoned", "refuse", "levelled"]:
			errors.append("abandoned platform: unknown state '%s'" % p.state)
	for platform in d.get("platforms", []):
		if not platform is Dictionary or not platform.get("bounds") is Array or platform.bounds.size() != 4 or not platform.has("level_m"):
			errors.append("village: a platform needs four bounds and a level")
		elif platform.bounds[0] >= platform.bounds[2] or platform.bounds[1] >= platform.bounds[3]:
			errors.append("village: inverted platform bounds")
	errors.append_array(validate_structures(d.get("structures", []), float(d.disc_radius_m)))
	if (d.has("barrows") or d.has("abandoned_platforms")) and str(d.get("memory_class", "")) != "F":
		errors.append("village: a memory layer needs memory_class \"F\"")
	for b in d.get("barrows", []):
		_need(b, ["pos", "yaw_deg", "diameter_m", "height_m", "note"], "barrow", errors)
		if b is Dictionary and b.has("diameter_m"):
			if float(b.diameter_m) < 4.0 or float(b.diameter_m) > 20.0:
				errors.append("barrow: diameter %s is outside 4-20 m" % b.diameter_m)
		if b is Dictionary and b.has("height_m"):
			if float(b.height_m) < 0.5 or float(b.height_m) > 2.0:
				errors.append("barrow: height %s is outside 0.5-2 m" % b.height_m)
		if b is Dictionary and b.has("note") and not str(b.note).contains("(F)"):
			errors.append("barrow: the note must carry class (F)")
	if d.has("people"):
		if not (d.people is Array):
			errors.append("village: people must be a list")
		else:
			errors.append_array(validate_people(d.people, day_length_s, "village"))
	for p in d.get("crop_patches", []):
		_need(p, ["asset", "pos"], "crop patch", errors)
	return errors

## The furrows of the fields (SB-008): one record per field, every dimension inside the range of the cited experiment.
## SB-037: the irregularity parameters must lie in the ranges of research note E-furrow-irregularity.md (section 3.2).
const FURROW_PARAM_RANGES := {
	"spacing_m": [0.24, 0.28], "depth_m": [0.095, 0.105], "wet": [0.0, 1.0], "rho": [0.70, 0.85], "wander_lambda_m": [10.0, 16.0],
	"turn_deg": [3.0, 7.0], "turn_len_m": [2.0, 5.0], "lambda_m": [4.0, 12.0], "u_share": [0.3, 0.7], "patch_p": [0.0, 0.3],
	"interrupt_per_10m": [0.0, 1.0], "interrupt_gap_m": [0.2, 0.8],
}

static func validate_furrows(d: Dictionary, field_count: int) -> PackedStringArray:
	var errors := PackedStringArray()
	_need(d, ["schema", "evidence", "source", "source_ranges", "fields"], "furrows", errors)
	if not errors.is_empty():
		return errors
	if d.fields.size() != field_count:
		errors.append("furrows: %d records for %d fields" % [d.fields.size(), field_count])
		return errors
	if str(d.source).strip_edges().is_empty():
		errors.append("furrows: no source")
	for i in range(d.fields.size()):
		var f: Dictionary = d.fields[i]
		_need(f, ["dir", "depth_m", "width_m", "spacing_m", "seed", "wet", "rho", "wander_lambda_m", "arc", "turn_deg", "turn_len_m", "lambda_m", "u_share", "patch_p", "interrupt_per_10m", "interrupt_gap_m", "clods"], "furrows field %d" % i, errors)
		if not errors.is_empty():
			return errors
		if not f.clods.has("cover") or not f.clods.has("size_m"):
			return PackedStringArray(["furrows field %d: clods need cover and size_m" % i])
		for key in FURROW_PARAM_RANGES:
			var r: Array = FURROW_PARAM_RANGES[key]
			if float(f[key]) < r[0] - 1e-9 or float(f[key]) > r[1] + 1e-9:
				errors.append("furrows field %d: %s %s is outside the note's range %s" % [i, key, f[key], r])
		if absf(float(f.arc)) < 0.010 - 1e-9 or absf(float(f.arc)) > 0.025 + 1e-9:
			errors.append("furrows field %d: |arc| %s is outside 0.010-0.025" % [i, f.arc])
		if float(f.clods.cover) < 0.0 or float(f.clods.cover) > 0.08 or float(f.clods.size_m) < 0.10 or float(f.clods.size_m) > 0.25:
			errors.append("furrows field %d: clods are outside 0-8 %% cover, 10-25 cm" % i)
		for key in ["depth_m", "width_m", "spacing_m"]:
			var r: Array = d.source_ranges.get(key, [])
			if r.size() != 2 or float(f[key]) < float(r[0]) or float(f[key]) > float(r[1]):
				errors.append("furrows field %d: %s %s is outside the source range %s" % [i, key, f[key], r])
	return errors

static func validate_terrain(d: Dictionary) -> PackedStringArray:
	var errors := PackedStringArray()
	_need(d, ["schema", "size", "step_m", "x0", "z0", "heights_cm"], "terrain", errors)
	if errors.is_empty() and d.heights_cm.size() != int(d.size) * int(d.size):
		errors.append("terrain: %d heights for a %d x %d grid" % [d.heights_cm.size(), d.size, d.size])
	if d.has("cuts"):
		if not (d.cuts is Array):
			errors.append("terrain: cuts must be a list")
		else:
			for c in d.cuts:
				if not (c is Dictionary):
					errors.append("terrain: a cut must be an object")
					continue
				for key in ["x", "z", "depth_m"]:
					if not c.has(key):
						errors.append("terrain: a cut needs %s" % key)
				if float(c.get("depth_m", 0.0)) <= 0.0:
					errors.append("terrain: a cut needs a positive depth_m")
				if float(c.get("edge_m", 0.0)) < 0.0:
					errors.append("terrain: a cut edge_m must not be negative")
				var shape := str(c.get("shape", "circle"))
				if not (shape in ["circle", "rect"]):
					errors.append("terrain: unknown cut shape '%s'" % shape)
				if shape == "circle":
					if not c.has("radius_m"):
						errors.append("terrain: a circle cut needs radius_m")
					elif float(c.get("radius_m", 0.0)) <= 0.0:
						errors.append("terrain: a cut needs a positive radius_m")
				else:
					var h: Variant = c.get("half_extents_m")
					if not (h is Array) or (h as Array).size() != 2:
						errors.append("terrain: a rect cut needs half_extents_m [x, z]")
					elif float(h[0]) <= 0.0 or float(h[1]) <= 0.0:
						errors.append("terrain: a rect cut needs positive half extents")
	return errors
