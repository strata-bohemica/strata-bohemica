extends SceneTree
## SB-176: the transition into the high medieval village. The mechanism is core/epoch.gd (SB-073, covered by
## test_transition.gd); this suite covers what SB-176 ships: the destination epoch's class-F text for every
## predecessor it can be reached from, the year gap the text states, and that a transition out of the real
## predecessor worlds into MED is a pure, monotone function whose end points are exactly the two epochs.
##
## MED cannot be loaded yet (its homesteads come with SB-168), so the destination descriptor is built from the
## shipped manifest and layout the way Epoch.describe builds it; _helpers() controls that helper against the
## real loader on an epoch that does load.
const T = preload("res://checks/museum_village/t.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const MED := "high_medieval"
const DATA := "res://museum/data/"
const STEPS := 200
const SEEDS := [0, 7, 11, 12345]

## The epoch descriptor Epoch.describe would give, from the shipped data alone: id, houses (sorted by id) and the
## epoch's own transition text. Only the fields the transition reads.
static func describe_from_files(epoch_id: String) -> Dictionary:
	var period = Schema.load_json(DATA + "periods/%s.json" % epoch_id)
	if not period is Dictionary:
		return {"id": epoch_id, "houses": [], "transition": {}}
	var layout = Schema.load_json(DATA + str(period.get("village", {}).get("layout", "")))
	var houses: Array = []
	if layout is Dictionary:
		for h in layout.get("houses", []):
			houses.append({"id": int(h.id), "pos": [float(h.pos[0]), float(h.pos[1])], "yaw_deg": float(h.yaw_deg)})
	houses.sort_custom(func(a, b): return a.id < b.id)
	var tr: Variant = period.get("transition", {})
	return {"id": str(period.id), "houses": houses, "transition": (tr as Dictionary).duplicate(true) if tr is Dictionary else {}}

## The year a label names: "kolem 650 př. n. l." / "around 650 BCE" -> -650, "kolem 1320" -> 1320.
static func year_of(label: String) -> float:
	var re := RegEx.create_from_string("(\\d+)")
	var m := re.search(label)
	if m == null:
		return NAN
	var y := float(m.get_string(1))
	return -y if (label.contains("př. n. l.") or label.contains("BCE")) else y

## How many years the text claims: the gap rounded to the nearest hundred, or NAN.
static func gap_years(from_label: String, to_label: String) -> float:
	var a := year_of(from_label)
	var b := year_of(to_label)
	if is_nan(a) or is_nan(b):
		return NAN
	return roundf((b - a) / 100.0) * 100.0

## `needle` written with its thousands separators ("2000", "2 000", "2,000") and followed directly by one of
## `units`: the whole grouped number has to be the gap, so "1 002 000 let" is not 2000, "0.2000 years" is not
## either, and a card that names 2000 as a calendar year does not state how long the gap was.
static func states_duration(text: String, needle: int, units: Array) -> bool:
	# every grouped number in the text, taken whole; a decimal point or a digit right before it rules it out
	var re := RegEx.create_from_string("(?<![0-9.,])(?:[0-9]{1,3}(?:[ \u00a0,][0-9]{3})+|[0-9]+)(?![0-9])")
	var from := 0
	while true:
		var m := re.search(text, from)
		if m == null:
			return false
		from = m.get_end()
		var token := m.get_string(0).replace(" ", "").replace("\u00a0", "").replace(",", "")
		if token != str(needle):
			continue
		var tail := text.substr(m.get_end(), 24).strip_edges().strip_edges(false, true).to_lower()
		if tail.begins_with("-"):            # "2000-year"
			tail = tail.substr(1)
		for unit in units:
			# a complete word form: "yearbooks" is not "years", "lety" is its own form
			var u := str(unit)
			if tail.begins_with(u) and (tail.length() == u.length() or not _letter(tail[u.length()])):
				return true
	return false

## Whether the text says the continuity is not attested: the negation has to belong to the clause that holds the
## word continuity and stand near it, so "settlement continued, but the fences are not documented" does not count.
const CONTINUITY_CLAIMS := {
	"cs": ["není doložen", "nejsou doložen", "nelze doložit", "není prokázán"],
	"en": ["not attested", "no continuity", "not documented", "cannot be traced", "not proven"],
}

static func _negates_continuity(text: String, subject: String) -> bool:
	var low := text.to_lower()
	var claims: Array = CONTINUITY_CLAIMS["cs" if subject.contains("kontinuit") else "en"]
	var at := low.find(subject)
	while at >= 0:
		var start := at
		while start > 0 and not ".;:!?".contains(low[start - 1]):
			start -= 1
		var stop := at
		while stop < low.length() and not ".;:!?".contains(low[stop]):
			stop += 1
		var clause := low.substr(start, stop - start)
		for claim in claims:
			var claim_at := clause.find(str(claim))
			if claim_at >= 0 and absi(claim_at - (at - start)) <= 60:
				return true
		at = low.find(subject, at + 1)
	return false

static func _letter(c: String) -> bool:
	return c.to_lower() != c.to_upper()

static func digits(s: String) -> String:
	return s.replace(",", "").replace(" ", "").replace("\u00a0", "")

## What must hold of the text the destination epoch tells a visitor arriving from `from_id`: [] when it does,
## else the names of what failed. `gap` is the year gap the text has to state.
static func text_problems(text: Dictionary, gap: float) -> Array:
	var bad: Array = []
	var cs := str(text.get("cs", ""))
	var en := str(text.get("en", ""))
	if cs.strip_edges() == "":
		bad.append("cs")
	if en.strip_edges() == "":
		bad.append("en")
	for pair in [["cs", cs, ["letech", "lety", "roků", "let"]], ["en", en, ["years", "year"]]]:
		if not is_nan(gap) and not states_duration(pair[1], int(gap), pair[2]):
			bad.append("gap " + pair[0])
	# the two claims the card requires: no attested continuity of settlement, and a hypothetical open-air museum.
	# The disclaimer has to sit in the sentence that talks about settlement, not anywhere in the card.
	# the negation has to belong to the word continuity itself, not merely share a sentence with "settlement"
	if not _negates_continuity(cs, "kontinuit"):
		bad.append("continuity cs")
	if not _negates_continuity(en, "continuity"):
		bad.append("continuity en")
	if not cs.contains("hypotetick"):
		bad.append("hypothetical cs")
	if not en.contains("hypothetical"):
		bad.append("hypothetical en")
	return bad

## The transition from one descriptor into another over STEPS, sampled twice in a different order: what must hold
## is [] or the names of what failed. E is the module or a mutant of it.
static func judge(E, a: Dictionary, b: Dictionary) -> Array:
	var bad: Array = []
	var seed := 11
	var ref := {}
	for k in range(STEPS + 1):
		ref[k] = E.transition_state(a, b, float(k) / STEPS, seed)
	var shuffled := []
	for k in range(STEPS + 1):
		shuffled.append((k * 37) % (STEPS + 1))
	shuffled.reverse()
	for k in shuffled:
		E.transition_state(b, a, 0.3, seed + 1)
		if E.transition_state(a, b, float(k) / STEPS, seed) != ref[k]:
			bad.append("pure")
			break
	if E.visible_houses(ref[0]) != E.rest(a, "from"):
		bad.append("endpoint start")
	if E.visible_houses(ref[STEPS]) != E.rest(b, "to"):
		bad.append("endpoint end")
	if E.cover(ref[0]) != 0.0 or E.cover(ref[STEPS]) != 0.0:
		bad.append("endpoint ground")
	for k in range(1, STEPS + 1):
		var prev: Dictionary = ref[k - 1]
		var cur: Dictionary = ref[k]
		if cur.regrow < prev.regrow or cur.clearing < prev.clearing:
			bad.append("monotone ground")
		for i in cur.houses.size():
			var h: Dictionary = cur.houses[i]
			var g: Dictionary = prev.houses[i]
			if h.decay < g.decay or h.build < g.build:
				bad.append("monotone houses")
			if (g.epoch == "from" and not g.visible and h.visible) or (g.epoch == "to" and g.visible and not h.visible):
				bad.append("monotone visibility")
	return bad

static func _compile(source: String) -> GDScript:
	var script := GDScript.new()
	script.source_code = source
	script.reload()
	return script

static func mutate(src: String, old: String, new: String) -> GDScript:
	assert(src.count(old) == 1, "mutation site: " + old)
	return _compile(src.replace(old, new))

## The shipped MED transition, or {} when it is missing or malformed: the suites below then record one failure
## and stop, instead of dereferencing a key the data no longer has (a crash would leave the runner to time out).
static func shipped_transition() -> Dictionary:
	var period = Schema.load_json(DATA + "periods/%s.json" % MED)
	if not period is Dictionary:
		return {}
	var tr: Variant = period.get("transition", null)
	if not (tr is Dictionary) or not (tr.get("from") is Dictionary) or (tr.from as Dictionary).is_empty():
		return {}
	for epoch_id in tr.from:
		if not (tr.from[epoch_id] is Dictionary) or not (tr.from[epoch_id].get("text") is Dictionary):
			return {}
	return tr

func _initialize() -> void:
	await process_frame
	var t := T.new()
	_data(t)
	var tr := shipped_transition()
	if tr.is_empty():
		t.ok(false, "the MED manifest carries transition {class, from {epoch: {text}}}")
	else:
		_helpers(t, tr)
		_real(t, tr)
		_mutants(t, tr)
	quit(t.finish("high_medieval_transition"))

## The shipped destination data: valid manifest, a class-F text for every predecessor the epoch can be reached
## from, and the year gap each text states coming from the two labels.
func _data(t) -> void:
	var period = Schema.load_json(DATA + "periods/%s.json" % MED)
	t.ok(period is Dictionary, "the MED manifest loads")
	if not period is Dictionary:
		return
	var validation := Schema.validate_period(period)
	t.eq(validation.size(), 0, "the MED manifest validates (with its transition): %s" % [validation])
	t.ok(period.has("transition"), "the MED epoch carries a transition (the schema alone treats it as optional)")
	var raw: Variant = period.get("transition", null)
	t.eq(str(raw.get("class", "")) if raw is Dictionary else "", "F", "the MED transition is class F (a choice, not a find)")
	var registry := Loader.registry()
	var tr := shipped_transition()
	# everything below dereferences the transition: without a valid one the suite records that and stops
	if not validation.is_empty() or tr.is_empty():
		return
	var from: Dictionary = tr.from
	# exactly the epochs a visitor can arrive from: the registered ones, MED itself removed (it is the destination)
	var expected: Array = []
	for epoch_id in registry.get("epochs", []):
		if str(epoch_id) != MED:
			expected.append(str(epoch_id))
	expected.sort()
	var keys: Array = from.keys()
	keys.sort()
	t.ok(not expected.is_empty(), "control: the registry lists at least one predecessor")
	t.eq(keys, expected, "the MED epoch has a text for exactly the epochs you can arrive from")
	var med_label := str(period.get("label", {}).get("cs", ""))
	for epoch_id in from:
		var prev = Schema.load_json(DATA + "periods/%s.json" % epoch_id)
		if not prev is Dictionary:
			t.ok(false, "the predecessor '%s' has a manifest" % epoch_id)
			continue
		var gap := gap_years(str(prev.get("label", {}).get("en", "")), str(period.get("label", {}).get("en", "")))
		t.ok(not is_nan(gap) and gap > 0.0, "the gap from '%s' to MED is readable from the labels (%s years, '%s')" % [epoch_id, gap, med_label])
		var entry: Variant = from[epoch_id]
		var problems := text_problems(entry.get("text", {}) if entry is Dictionary else {}, gap)
		t.eq(problems, [], "the text from '%s' is cs and en, states the %d-year gap, the missing continuity and the hypothetical museum" % [epoch_id, gap])

## The epochs a visitor can arrive from: the registry, without MED itself.
static func predecessors() -> Array:
	var out: Array = []
	for epoch_id in Loader.registry().get("epochs", []):
		if str(epoch_id) != MED:
			out.append(str(epoch_id))
	out.sort()
	return out

## The descriptor helper is what Epoch.describe does: controlled on an epoch the loader can load.
func _helpers(t, tr: Dictionary) -> void:
	var w := Loader.load_all("hallstatt_c")
	t.ok(w.loaded, "control: hallstatt_c loads: %s" % [w.errors])
	if w.loaded:
		t.eq(describe_from_files("hallstatt_c"), Epoch.describe(w), "describing by hand matches Epoch.describe on a loadable epoch")
	var med := describe_from_files(MED)
	t.eq(med.id, MED, "the MED descriptor carries the epoch id")
	t.eq(med.houses.size(), 8, "and the 8 homesteads of the layout (SB-167)")
	t.eq(med.houses.map(func(h): return h.id), [1, 2, 3, 4, 5, 6, 7, 8], "ordered by house id, as Epoch.describe orders them")
	if med.houses.is_empty():
		t.ok(false, "the MED layout lists at least one house (the checks below read the first one)")
		return
	t.ok(not med.houses[0].pos.is_empty() and not tr.from.is_empty(), "with positions and the transition text")
	t.eq(str(med.houses[0].pos[0]), "-25.75", "the first house stands at the layout's position")
	t.eq(Catalogue.anchor("MED-FARMHOUSE-001/farmhouse_three_part", "entry").is_empty(), false, "control: the catalogue is available to the suite")

## The real thing: each predecessor world into MED.
func _real(t, tr: Dictionary) -> void:
	var to := describe_from_files(MED)
	for epoch_id in predecessors():
		var a := Loader.load_all(epoch_id)
		if not a.loaded:
			t.ok(false, "the predecessor '%s' loads: %s" % [epoch_id, a.errors])
			continue
		var from := Epoch.describe(a)
		t.eq(judge(Epoch, from, to), [], "%s -> MED is pure, monotone and meets both epochs at its end points (%d steps)" % [epoch_id, STEPS])
		var s := Epoch.transition_state(from, to, 0.5, 11)
		t.eq(s.houses.size(), from.houses.size() + 8, "%s -> MED lists the %d old houses and the 8 new ones" % [epoch_id, from.houses.size()])
		t.eq(s.text, tr.from.get(epoch_id, {}).get("text", {}), "the panel text is the MED epoch's data for '%s'" % epoch_id)
		t.eq(s.active, "", "nobody works halfway through")
		# the seed matters at a fixed progress, and the same seed gives the same scene (as test_transition.gd checks)
		var half := Epoch.transition_state(from, to, 0.5, SEEDS[0])
		for seed in SEEDS.slice(1):
			t.ok(Epoch.transition_state(from, to, 0.5, seed).houses != half.houses, "%s -> MED: seed %d moves the houses at the same progress" % [epoch_id, seed])
		t.eq(Epoch.transition_state(from, to, 0.5, SEEDS[0]).houses, half.houses, "%s -> MED: the same seed gives the same scene" % epoch_id)
		t.ok(Epoch.transition_state(from, to, 0.25, SEEDS[0]).houses != Epoch.transition_state(from, to, 0.75, SEEDS[0]).houses, "%s -> MED: progress moves the houses" % epoch_id)
		# the old village is on show at p = 0 and gone by p = 1, the new one the other way round
		var s0 := Epoch.transition_state(from, to, 0.0, 11)
		var s1 := Epoch.transition_state(from, to, 1.0, 11)
		var old_left := 0
		for h in s1.houses:
			if h.epoch == "from":
				old_left += 1 if h.visible else 0
		t.eq(old_left, 0, "%s -> MED: no old house is left at p = 1" % epoch_id)
		t.eq(Epoch.visible_houses(s0).size(), from.houses.size(), "%s -> MED: p = 0 shows exactly the old houses" % epoch_id)
		t.eq(Epoch.visible_houses(s1).size(), 8, "%s -> MED: p = 1 shows exactly the 8 new houses" % epoch_id)

## The data and the text judge must fail on broken copies, and the MED pair must catch a broken module too.
func _mutants(t, tr: Dictionary) -> void:
	var period: Dictionary = Schema.load_json(DATA + "periods/%s.json" % MED)
	var found_keys: Array = tr.from.keys()
	found_keys.sort()
	var keys := found_keys if not found_keys.is_empty() else [MED]
	var broken := [
		["class R", func(d): d.transition.class = "R"],
		["no predecessors", func(d): d.transition.from = {}],
		["only cs", func(d): d.transition.from[keys[0]].text.erase("en")],
		["blank en", func(d): d.transition.from[keys[0]].text.en = " "],
		["no text key", func(d): d.transition.from[keys[0]] = {}],
	]
	for c in broken:
		var d := period.duplicate(true)
		c[1].call(d)
		t.ok(Schema.validate_period(d).size() >= 1, "the manifest refuses %s" % c[0])
	var sample_entry: Variant = tr.from[keys[0]]
	var sample: Dictionary = sample_entry.get("text", {}) if sample_entry is Dictionary else {}
	var prev_period = Schema.load_json(DATA + "periods/%s.json" % keys[0])
	var sample_gap := gap_years(str(prev_period.get("label", {}).get("en", "")) if prev_period is Dictionary else "", str(period.get("label", {}).get("en", "")))
	t.eq(text_problems(sample, sample_gap).size(), 0, "control: the shipped text passes the content judge")
	# the negative controls use their own fixture, so re-wording the published copy cannot break this test
	var fixture := {"cs": "Zhruba 2000 let; kontinuita osídlení není doložena; hypotetický skanzen.",
		"en": "About 2000 years; no continuity of settlement is attested; a hypothetical open-air museum."}
	t.eq(text_problems(fixture, 2000.0), [], "control: the fixture passes the content judge")
	var cases := [
		["the gap is wrong", fixture.merged({"cs": "Zhruba 1999 let; kontinuita osídlení není doložena; hypotetický skanzen."}, true), "gap cs"],
		["the continuity claim is missing", fixture.merged({"en": "About 2000 years; settlement continued; a hypothetical open-air museum."}, true), "continuity en"],
		["the hypothetical claim is missing", fixture.merged({"cs": "Zhruba 2000 let; kontinuita osídlení není doložena; konkrétní skanzen."}, true), "hypothetical cs"],
		["a longer number that merely contains the gap", fixture.merged({"cs": "Zhruba 12000 let; kontinuita osídlení není doložena; hypotetický skanzen."}, true), "gap cs"],
		["a larger grouped number that ends in the gap", fixture.merged({"cs": "Zhruba 1 002 000 let; kontinuita osídlení není doložena; hypotetický skanzen."}, true), "gap cs"],
		["a decimal point before the number", fixture.merged({"en": "About 0.2000 years; no continuity of settlement is attested; a hypothetical open-air museum."}, true), "gap en"],
		["a word that merely starts with the unit", fixture.merged({"en": "About 2000 yearbooks; no continuity of settlement is attested; a hypothetical open-air museum."}, true), "gap en"],
		["a decimal comma that is not a thousands separator", fixture.merged({"cs": "Zhruba 20,00 let; kontinuita osídlení není doložena; hypotetický skanzen."}, true), "gap cs"],
		["the gap number used as a calendar year", fixture.merged({"cs": "Kolem roku 2000; kontinuita osídlení není doložena; před 1900 lety; hypotetický skanzen."}, true), "gap cs"],
		["a year unit that belongs to another number", fixture.merged({"en": "In the year 2000, two years later; no continuity of settlement is attested; a hypothetical open-air museum."}, true), "gap en"],
		["no english", fixture.merged({"en": ""}, true), "en"],
		["no czech", fixture.merged({"cs": " "}, true), "cs"],
		["a disclaimer about something else", fixture.merged({"cs": "Kontinuita osídlení trvala; ploty nejsou doloženy; zhruba 2000 let; hypotetický skanzen."}, true), "continuity cs"],
		["a disclaimer in the same sentence as a positive claim", fixture.merged({"en": "About 2000 years; settlement continued, but the fences are not documented; a hypothetical open-air museum."}, true), "continuity en"],
	]
	for c in cases:
		var problems := text_problems(c[1], 2000.0)   # the fixture's own gap, not the shipped one
		t.ok(problems.has(c[2]), "the content judge catches: %s (said %s)" % [c[0], problems])
	# the module itself, on the MED pair: a broken epoch.gd must not slip through for this transition
	var src := FileAccess.get_file_as_string("res://museum/core/epoch.gd")
	var from := Epoch.describe(Loader.load_all("hallstatt_c"))
	var to := describe_from_files(MED)
	for c in [
		["old houses that never quite go", "const DECAY_SPAN := 0.35", "const DECAY_SPAN := 0.95", "endpoint end"],
		["new houses unfinished at the end", "const BUILD_SPAN := 0.20", "const BUILD_SPAN := 0.40", "endpoint end"],
	]:
		var found := judge(mutate(src, c[1], c[2]), from, to)
		t.ok(found.has(c[3]), "mutant (%s) is caught on the MED pair as '%s' (judge said %s)" % [c[0], c[3], found])