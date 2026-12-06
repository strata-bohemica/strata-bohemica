extends SceneTree
## SB-148: the transition from the earlier epochs into the early Slavic village. The mechanism is core/epoch.gd
## (SB-073, covered by test_transition.gd); this suite covers what SB-148 ships: the destination epoch's class-F
## text for every predecessor the epoch can be reached from, the year gap each text states, that the transition is
## a pure, monotone function whose end points are exactly the two epochs, that nobody works while it runs, and how
## long it takes.
##
## The SLAV epoch is registered (SB-359), so the destination descriptor is checked against the real loader as well
## as built from the shipped manifest and layout the way Epoch.describe builds it; _helpers() controls that helper
## against the real loader on an epoch that loads.
const T = preload("res://checks/museum_village/t.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Schema = preload("res://museum/core/schema.gd")
const SLAV := "early_slavic"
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
	var tr: Variant = period.get("transition", {})
	var out := {"id": str(period.id), "houses": [], "transition": (tr as Dictionary).duplicate(true) if tr is Dictionary else {}}
	if not layout is Dictionary:
		out["error"] = "cannot read the village layout"
		return out
	var houses: Array = []
	for h in layout.get("houses", []):
		# a house without a position would crash every check that reads it: report it instead
		if not (h is Dictionary) or not (h.get("pos") is Array) or (h.pos as Array).size() < 2:
			out["error"] = "a house of the layout has no position"
			out["houses"] = []
			return out
		houses.append({"id": int(h.id), "pos": [float(h.pos[0]), float(h.pos[1])], "yaw_deg": float(h.get("yaw_deg", 0.0))})
	houses.sort_custom(func(a, b): return a.id < b.id)
	out["houses"] = houses
	return out

## The year a label names: "kolem 650 př. n. l." / "around 650 BCE" -> -650, "kolem 600 n. l." -> 600.
static func year_of(label: String) -> float:
	var re := RegEx.create_from_string("(\\d+)")
	var m := re.search(label)
	if m == null:
		return NAN
	var y := float(m.get_string(1))
	return -y if (label.contains("př. n. l.") or label.contains("BCE")) else y

## How many years the text claims: the gap rounded to the nearest hundred (as in SB-176's suite; a gap of 1250
## rounds to 1300), or NAN. The switch is free in both directions, so an arrival from a later epoch states the
## interval, not a direction: the gap is the absolute difference of the two labels.
static func gap_years(from_label: String, to_label: String) -> float:
	var a := year_of(from_label)
	var b := year_of(to_label)
	if is_nan(a) or is_nan(b):
		return NAN
	return roundf(absf(b - a) / 100.0) * 100.0

## The era a label carries, as the words the panels use: "př. n. l.", "BCE", "n. l." or "CE".
static func era_of(label: String) -> String:
	if label.contains("př. n. l."):
		return "př. n. l."
	if label.contains("BCE"):
		return "BCE"
	if label.contains("n. l."):
		return "n. l."
	return "CE"

## The dates of the two labels, as [digits, era] pairs: the statement about the interval has to name each of them
## whole, so "1650 BCE" is not "650 BCE" and "650 CE" is not "650 BCE".
static func year_tokens(from_label: Variant, to_label: Variant) -> Array:
	var out: Array = []
	for label in [from_label, to_label]:
		var text := str(label)
		var y := year_of(text)
		if is_nan(y):
			continue
		out.append([str(int(absf(y))), era_of(text)])
	return out

## A number as this suite reads one: an optional sign (ASCII or the Unicode minus), grouped digits, and an
## optional era word.
const NUMBER_PATTERN := "([-\u2212]?)((?:[0-9]{1,3}(?:[ \u00a0,][0-9]{3})+)|[0-9]+)(?:\\s*(př\\.\\s*n\\.\\s*l\\.|bce|ce|n\\.\\s*l\\.))?"

## A number without an era: a duration is "2000 years", never "2000 BCE years".
const NUMBER_ONLY_PATTERN := "([-\u2212]?)((?:[0-9]{1,3}(?:[ \u00a0,][0-9]{3})+)|[0-9]+)"

static func numbers_in(text: String, comma_groups: bool) -> Array:
	var sep := "[ \u00a0,]" if comma_groups else "[ \u00a0]"
	var pattern := NUMBER_PATTERN.replace("[ \u00a0,]", sep)
	var re := RegEx.create_from_string("(?<![0-9.,])" + pattern)
	var out: Array = []
	for m in re.search_all(text.to_lower()):
		var digits := m.get_string(2).replace(" ", "").replace("\u00a0", "")
		if comma_groups:
			digits = digits.replace(",", "")
		out.append({"value": int(digits), "negative": m.get_string(1) != "", "era": m.get_string(3).strip_edges(),
			"start": m.get_start(), "end": m.get_end()})
	return out

## Whether the text gives `needle` as an unsigned duration followed directly by one of `units`.
static func states_duration(text: String, needle: int, units: Array, comma_groups: bool) -> bool:
	var unit_pattern := ""
	for unit in units:
		unit_pattern += ("|" if unit_pattern != "" else "") + str(unit)
	var sep := "[ \u00a0,]" if comma_groups else "[ \u00a0]"
	var re := RegEx.create_from_string("(?<![0-9.,])" + NUMBER_ONLY_PATTERN.replace("[ \u00a0,]", sep) + "[ \u00a0-]*(?:%s)(?![\\p{L}])" % unit_pattern)
	for m in re.search_all(text.to_lower()):
		var digits := m.get_string(2).replace(" ", "").replace("\u00a0", "")
		if comma_groups:
			digits = digits.replace(",", "")
		if int(digits) == needle and m.get_string(1) == "":
			return true
	return false

## How many times the text gives a duration in years (any number, signed or not).
static func duration_count(text: String, units: Array, comma_groups: bool) -> int:
	var unit_pattern := ""
	for unit in units:
		unit_pattern += ("|" if unit_pattern != "" else "") + str(unit)
	var sep := "[ \u00a0,]" if comma_groups else "[ \u00a0]"
	var re := RegEx.create_from_string("(?<![0-9.,])" + NUMBER_ONLY_PATTERN.replace("[ \u00a0,]", sep) + "[ \u00a0-]*(?:%s)(?![\\p{L}])" % unit_pattern)
	return re.search_all(text.to_lower()).size()

## Sentences, split after . ! ? only when a space and a capital letter (or the end of the text) follow, so a date
## ("650 př. n. l.") or a decimal number ("0.2000") does not end a sentence.
static func sentences(text: String) -> Array:
	var out: Array = []
	var start := 0
	var i := 0
	while i < text.length():
		if ".!?".contains(text[i]):
			var j := i + 1
			while j < text.length() and text[j] == " ":
				j += 1
			var at_text_end := j >= text.length()
			var starts_upper: bool = not at_text_end and j > i + 1 and text[j] != text[j].to_lower() and text[j].to_upper() == text[j]
			if at_text_end or starts_upper:
				out.append(text.substr(start, i + 1 - start).strip_edges())
				start = j
				i = j
				continue
		i += 1
	if start < text.length():
		out.append(text.substr(start).strip_edges())
	return out

## The claims the card requires, as the canonical sentences both panels use. Keyword proximity cannot decide what
## a sentence means, so the copy carries the claims in these words and the test asserts them; any rewording is a
## deliberate change of both. Exactly one sentence may talk about each subject, and it has to be that sentence.
const REQUIRED_CLAIMS := {
	"cs": [{"subject": "kontinuit",
			"sentence": "Kontinuita osídlení zde není doložena"},
		{"subject": "rodin",
			"sentence": "O tehdejších rodinách nic nevíme"},
		{"subject": "skanzen",
			"sentence": "Vesnice je naše složená rekonstrukce podle Kolínska, terén je z muzea a jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení Březnice"}],
	"en": [{"subject": "continuity",
			"sentence": "No continuity of settlement is attested here"},
		{"subject": "families",
			"sentence": "We know nothing about the families of that time"},
		{"subject": "hypothetical",
			"sentence": "The village is our composed reconstruction after the Kolín region and the terrain is the museum's: this is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice"}],
}

## Case, spacing and the closing punctuation of a sentence do not matter; nothing else is normalised.
static func _norm(sentence: String) -> String:
	var out := ""
	for part in sentence.to_lower().strip_edges().split(" ", false):
		out += (" " if out != "" else "") + str(part)
	return out.trim_suffix(".").trim_suffix("!").trim_suffix("?").strip_edges()

## Exactly one sentence about `claim.subject`, and it has to be `claim.sentence`.
static func claim_problem(text: String, claim: Dictionary) -> String:
	var re := RegEx.create_from_string("[^.!?]+")
	var about: Array = []
	for m in re.search_all(text.to_lower()):
		var sentence := m.get_string(0).strip_edges()
		if sentence.contains(str(claim["subject"])):
			about.append(sentence)
	if about.size() != 1:
		return "%d sentences talk about %s" % [about.size(), claim["subject"]]
	if _norm(str(about[0])) != _norm(str(claim["sentence"])):
		return "the sentence about %s is not the approved one: %s" % [claim["subject"], about[0]]
	return ""

## The gap has to be stated in the one sentence that gives a duration in years, and that sentence has to name both
## epochs' dates whole.
static func gap_problem(text: String, gap: int, units: Array, comma_groups: bool, years: Array) -> String:
	var durations := duration_count(text, units, comma_groups)
	if durations != 1:
		return "%d durations in years are given" % durations
	if not states_duration(text, gap, units, comma_groups):
		return "the one duration is not the gap"
	var with_duration: Array = []
	for sentence in sentences(text):
		if duration_count(sentence, units, comma_groups) > 0:
			with_duration.append(sentence.to_lower())
	if with_duration.size() != 1:
		return "the duration is not in one statement: %s" % [with_duration]
	for year in years:
		var digits := str(year[0]) if year is Array else str(year)
		var era := str(year[1]) if year is Array and (year as Array).size() > 1 else ""
		if not _names_date(str(with_duration[0]), digits, era):
			return "the duration does not state the gap between the epochs (it does not name %s %s): %s" % [digits, era, with_duration[0]]
	return ""

## Whether the sentence names this date completely: the year as one number (not "1,650" for 650) and the era the
## label used.
static func _names_date(sentence: String, year: String, era: String) -> bool:
	var want := era.to_lower()
	for n in numbers_in(sentence, true):
		if int(n["value"]) != int(year) or bool(n["negative"]):
			continue
		var got := str(n["era"])
		if got == "":
			got = "ce"                 # an unmarked label ("kolem 1320") is CE, so "1320 BCE" does not match it
		if got.replace(" ", "").replace("\u00a0", "") == want.replace(" ", "").replace("\u00a0", ""):
			return true
	return false

## What must hold of the text the destination epoch tells a visitor arriving from a predecessor: [] when it does,
## else the names of what failed. `gap` is the year gap the text has to state.
static func text_problems(text: Dictionary, gap_cs: float, gap_en: float,
		years_cs: Array = [], years_en: Array = []) -> Array:
	var bad: Array = []
	var cs := str(text.get("cs", ""))
	var en := str(text.get("en", ""))
	if cs.strip_edges() == "":
		bad.append("cs")
	if en.strip_edges() == "":
		bad.append("en")
	# each language names the gap its own labels give; a comma groups thousands in English but is a decimal
	# separator in Czech ("1,700 let" is 1.7 years)
	for pair in [["cs", cs, ["letech", "lety", "roků", "let"], false, gap_cs, years_cs],
			["en", en, ["years", "year"], true, gap_en, years_en]]:
		if not is_nan(float(pair[4])):
			var problem := gap_problem(pair[1], int(pair[4]), pair[2], pair[3], pair[5])
			if problem != "":
				bad.append("gap " + pair[0] + ": " + problem)
	for pair in [["cs", cs], ["en", en]]:
		for claim in REQUIRED_CLAIMS[pair[0]]:
			var problem := claim_problem(str(pair[1]), claim)
			if problem != "":
				bad.append("claim " + pair[0] + " " + str(claim["subject"]) + ": " + problem)
	return bad

## The incoming houses' progress, which is what a seed that only varies the decay would leave identical.
static func incoming(state: Dictionary) -> Array:
	var out: Array = []
	for h in state.houses:
		if h.epoch == "to":
			out.append([h.id, h.build])
	return out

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
	if incoming(E.transition_state(a, b, 0.8, 11)) == incoming(E.transition_state(a, b, 0.8, 12)):
		bad.append("seed build")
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

## The shipped SLAV transition, or {} when it is missing or malformed: the suites below then record one failure
## and stop, instead of dereferencing a key the data no longer has (a crash would leave the runner to time out).
static func shipped_transition() -> Dictionary:
	var period = Schema.load_json(DATA + "periods/%s.json" % SLAV)
	if not period is Dictionary:
		return {}
	var tr: Variant = period.get("transition", null)
	if not (tr is Dictionary) or not (tr.get("from") is Dictionary) or (tr.from as Dictionary).is_empty():
		return {}
	for epoch_id in tr.from:
		if not (tr.from[epoch_id] is Dictionary) or not (tr.from[epoch_id].get("text") is Dictionary):
			return {}
	return tr

## The epochs a visitor can arrive from: the registry, without SLAV itself.
static func predecessors() -> Array:
	var out: Array = []
	var drafts: Array = Loader.registry().get("draft", [])      # a draft has no transition yet (T3)
	for epoch_id in Loader.registry().get("epochs", []):
		if str(epoch_id) != SLAV and not drafts.has(str(epoch_id)):
			out.append(str(epoch_id))
	out.sort()
	return out

func _initialize() -> void:
	await process_frame
	var t := T.new()
	_data(t)
	var tr := shipped_transition()
	if tr.is_empty():
		t.ok(false, "the SLAV manifest carries transition {class, from {epoch: {text}}}")
	else:
		_helpers(t, tr)
		_real(t, tr)
		_mutants(t, tr)
	_performance(t)
	quit(t.finish("slav_transition"))

## The shipped destination data: valid manifest, a class-F text for every predecessor the epoch can be reached
## from, and the year gap each text states coming from the two labels.
func _data(t) -> void:
	var period = Schema.load_json(DATA + "periods/%s.json" % SLAV)
	t.ok(period is Dictionary, "the SLAV manifest loads")
	if not period is Dictionary:
		return
	var validation := Schema.validate_period(period)
	t.eq(validation.size(), 0, "the SLAV manifest validates (with its transition): %s" % [validation])
	t.ok(period.has("transition"), "the SLAV epoch carries a transition (the schema alone treats it as optional)")
	var raw: Variant = period.get("transition", null)
	t.eq(str(raw.get("class", "")) if raw is Dictionary else "", "F", "the SLAV transition is class F (a choice, not a find)")
	# SB-359: the epoch is registered and loads, so the texts for its predecessors are what a visitor actually sees
	var registered: bool = Loader.registry().get("epochs", []).has(SLAV)
	t.ok(registered, "the SLAV epoch is in the registry (SB-359)")
	if registered:
		var world := Loader.load_all(SLAV)
		t.ok(world.get("loaded", false) and world.get("errors", []).size() == 0,
			"the registered SLAV epoch loads without errors %s" % [world.get("errors")])
		if world.get("loaded", false):
			t.eq(describe_from_files(SLAV), Epoch.describe(world), "describing the registered epoch by hand matches Epoch.describe")
	var tr := shipped_transition()
	if not validation.is_empty() or tr.is_empty():
		return
	var from: Dictionary = tr.from
	var expected := predecessors()
	expected.sort()
	var keys: Array = from.keys()
	keys.sort()
	t.ok(not expected.is_empty(), "control: the registry lists at least one predecessor")
	t.eq(keys, expected, "the SLAV epoch has a text for exactly the epochs you can arrive from")
	for epoch_id in from:
		var prev = Schema.load_json(DATA + "periods/%s.json" % epoch_id)
		if not prev is Dictionary:
			t.ok(false, "the predecessor '%s' has a manifest" % epoch_id)
			continue
		# each language has to agree with its own labels: a drifted Czech label must not be hidden by the English one
		var gap_cs := gap_years(str(prev.get("label", {}).get("cs", "")), str(period.get("label", {}).get("cs", "")))
		var gap_en := gap_years(str(prev.get("label", {}).get("en", "")), str(period.get("label", {}).get("en", "")))
		t.ok(not is_nan(gap_cs) and not is_nan(gap_en) and gap_cs > 0.0 and gap_en > 0.0,
			"the gap from '%s' to SLAV is readable from both labels (%s / %s years)" % [epoch_id, gap_cs, gap_en])
		var entry: Variant = from[epoch_id]
		var problems := text_problems(entry.get("text", {}) if entry is Dictionary else {}, gap_cs, gap_en,
			year_tokens(prev.get("label", {}).get("cs", ""), period.get("label", {}).get("cs", "")),
			year_tokens(prev.get("label", {}).get("en", ""), period.get("label", {}).get("en", "")))
		t.eq(problems, [], "the text from '%s' is cs and en, states the gap its labels give, the missing continuity and families and the hypothetical museum" % epoch_id)

## The descriptor helper is what Epoch.describe does: controlled on an epoch the loader can load.
func _helpers(t, tr: Dictionary) -> void:
	var w := Loader.load_all("hallstatt_c")
	t.ok(w.loaded, "control: hallstatt_c loads: %s" % [w.errors])
	if w.loaded:
		t.eq(describe_from_files("hallstatt_c"), Epoch.describe(w), "describing by hand matches Epoch.describe on a loadable epoch")
	var slav := describe_from_files(SLAV)
	t.eq(str(slav.get("error", "")), "", "the SLAV layout is readable (a house without a position is reported here)")
	t.eq(slav.id, SLAV, "the SLAV descriptor carries the epoch id")
	t.eq(slav.houses.size(), 4, "and the four homesteads of the layout (SB-144)")
	t.eq(slav.houses.map(func(h): return h.id), [1, 2, 3, 4], "ordered by house id, as Epoch.describe orders them")
	t.ok(not slav.houses.is_empty() and not tr.from.is_empty(), "with positions and the transition text")
	if not slav.houses.is_empty():
		t.ok(Vector2(slav.houses[0].pos[0], slav.houses[0].pos[1]).length() > 0.0, "the first house stands at the layout's position")
	# the transition carries no work: nobody is in the state, so no worker can be shown working
	var state := Epoch.transition_state(Epoch.describe(w), slav, 0.5, 11)
	var keys: Array = state.keys()
	keys.sort()
	t.eq(keys, ["active", "clearing", "houses", "p", "regrow", "text"], "the transition state carries no worker, schedule or time: nobody works while the village changes")
	t.eq(state.active, "", "nobody is active halfway through")

## The real thing: each predecessor world into SLAV.
func _real(t, tr: Dictionary) -> void:
	var to := describe_from_files(SLAV)
	for epoch_id in predecessors():
		var a := Loader.load_all(epoch_id)
		if not a.loaded:
			t.ok(false, "the predecessor '%s' loads: %s" % [epoch_id, a.errors])
			continue
		var from := Epoch.describe(a)
		t.eq(judge(Epoch, from, to), [], "%s -> SLAV is pure, monotone and meets both epochs at its end points (%d steps)" % [epoch_id, STEPS])
		var s := Epoch.transition_state(from, to, 0.5, 11)
		t.eq(s.houses.size(), from.houses.size() + 4, "%s -> SLAV lists the %d old houses and the 4 new ones" % [epoch_id, from.houses.size()])
		t.eq(s.text, tr.from.get(epoch_id, {}).get("text", {}), "the panel text is the SLAV epoch's data for '%s'" % epoch_id)
		t.eq(s.active, "", "nobody works halfway through")
		var late := incoming(Epoch.transition_state(from, to, 0.8, SEEDS[0]))
		for seed in SEEDS.slice(1):
			t.ok(incoming(Epoch.transition_state(from, to, 0.8, seed)) != late, "%s -> SLAV: seed %d moves the incoming houses while they are built" % [epoch_id, seed])
		t.eq(incoming(Epoch.transition_state(from, to, 0.8, SEEDS[0])), late, "%s -> SLAV: the same seed gives the same scene" % epoch_id)
		var half := Epoch.transition_state(from, to, 0.5, SEEDS[0])
		for seed in SEEDS.slice(1):
			t.ok(Epoch.transition_state(from, to, 0.5, seed).houses != half.houses, "%s -> SLAV: seed %d also spreads the decay" % [epoch_id, seed])
		t.ok(Epoch.transition_state(from, to, 0.25, SEEDS[0]).houses != Epoch.transition_state(from, to, 0.75, SEEDS[0]).houses, "%s -> SLAV: progress moves the houses" % epoch_id)
		var s0 := Epoch.transition_state(from, to, 0.0, 11)
		var s1 := Epoch.transition_state(from, to, 1.0, 11)
		var old_left := 0
		for h in s1.houses:
			if h.epoch == "from":
				old_left += 1 if h.visible else 0
		t.eq(old_left, 0, "%s -> SLAV: no old house is left at p = 1" % epoch_id)
		t.eq(Epoch.visible_houses(s0).size(), from.houses.size(), "%s -> SLAV: p = 0 shows exactly the old houses" % epoch_id)
		t.eq(Epoch.visible_houses(s1).size(), 4, "%s -> SLAV: p = 1 shows exactly the 4 new houses" % epoch_id)

## The data and the text judge must fail on broken copies.
func _mutants(t, tr: Dictionary) -> void:
	var period: Dictionary = Schema.load_json(DATA + "periods/%s.json" % SLAV)
	var found_keys: Array = tr.from.keys()
	found_keys.sort()
	var keys := found_keys if not found_keys.is_empty() else [SLAV]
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
	var sample_cs := gap_years(str(prev_period.get("label", {}).get("cs", "")) if prev_period is Dictionary else "", str(period.get("label", {}).get("cs", "")))
	var sample_en := gap_years(str(prev_period.get("label", {}).get("en", "")) if prev_period is Dictionary else "", str(period.get("label", {}).get("en", "")))
	var sample_years_cs := year_tokens(prev_period.get("label", {}).get("cs", "") if prev_period is Dictionary else "", period.get("label", {}).get("cs", ""))
	var sample_years_en := year_tokens(prev_period.get("label", {}).get("en", "") if prev_period is Dictionary else "", period.get("label", {}).get("en", ""))
	t.eq(text_problems(sample, sample_cs, sample_en, sample_years_cs, sample_years_en).size(), 0,
		"control: the shipped text passes the content judge")

	# a copy of the approved panels with the same gap, used by the negative controls: each mutant starts from a
	# valid text, so only the mutated part can explain a reported problem
	var fixture := {"cs": str(sample.get("cs", "")), "en": str(sample.get("en", ""))}
	t.eq(text_problems(fixture, sample_cs, sample_en, sample_years_cs, sample_years_en), [], "control: the fixture passes the content judge")
	if is_nan(sample_cs) or is_nan(sample_en):
		t.ok(false, "the sample predecessor's labels give a gap in both languages")
		return
	var duration_cs := "%d let" % int(sample_cs)
	var duration_en := "%d years" % int(sample_en)
	var with_duration := func(lang: String, old_fragment: String, new_fragment: String) -> Dictionary:
		var text := str(fixture[lang])
		if not text.contains(old_fragment):
			return {"cs": "the mutant fragment is missing", "en": "the mutant fragment is missing"}
		return fixture.merged({lang: text.replace(old_fragment, new_fragment)}, true)
	var with_text := func(lang: String, body: String) -> Dictionary:
		return fixture.merged({lang: body}, true)
	var continuity_cs := "Kontinuita osídlení zde není doložena"
	var families_cs := "O tehdejších rodinách nic nevíme"
	var continuity_en := "No continuity of settlement is attested here"
	var families_en := "We know nothing about the families of that time"
	var cases := [
		["the duration is wrong", with_duration.call("cs", duration_cs, "1999 let"), "gap cs: the one duration is not the gap"],
		["the continuity claim is missing", with_text.call("cs", str(fixture.cs).replace(continuity_cs + ". ", "")), "claim cs kontinuit"],
		["the families claim is missing", with_text.call("cs", str(fixture.cs).replace(families_cs + ". ", "")), "claim cs rodin"],
		["the continuity claim is reversed", with_text.call("en", str(fixture.en).replace(continuity_en, "Continuity of settlement is attested here")), "claim en continuity"],
		["settlement continued, with an unrelated disclaimer", with_text.call("en", str(fixture.en).replace(continuity_en, "Settlement continued, but the fences are not documented")), "claim en continuity"],
		["no english", fixture.merged({"en": ""}, true), "en"],
		["no czech", fixture.merged({"cs": " "}, true), "cs"],
		["a larger grouped number that ends in the gap", with_duration.call("cs", duration_cs, "1 002 000 let"), "gap cs: the one duration is not the gap"],
		["a Czech decimal comma read as grouping", with_duration.call("cs", duration_cs, "2,400 let"), "gap cs: 0 durations in years are given"],
		["the gap number used as a calendar year", with_text.call("cs", "Kolem roku %d. Před 1900 lety. %s. %s. %s." % [int(sample_cs), continuity_cs, families_cs, str(REQUIRED_CLAIMS.cs[2].sentence)]), "gap cs: the one duration is not the gap"],
		["a negative duration", with_duration.call("en", duration_en, "-%d years" % int(sample_en)), "gap en: the one duration is not the gap"],
		["an extra negative duration", with_text.call("en", str(fixture.en).replace(continuity_en, "-1900 years earlier. " + continuity_en)), "gap en: 2 durations in years are given"],
		["an era-marked number used as a duration", with_duration.call("en", duration_en, "%d BCE years" % int(sample_en)), "gap en: 0 durations in years are given"],
		["a word that merely starts with the unit", with_duration.call("en", duration_en, "%d yearbooks" % int(sample_en)), "gap en: 0 durations in years are given"],
		["a qualifier added to the claim", with_text.call("en", str(fixture.en).replace(continuity_en, continuity_en + ", except on this very site")), "claim en continuity"],
		["a second sentence about continuity", with_text.call("en", str(fixture.en).replace(continuity_en, continuity_en + ". Continuity was claimed by others")), "claim en continuity"],
		["the adjective applies to something else", with_text.call("en", str(fixture.en).replace("this is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice", "this is a hypothetical fence line")), "claim en hypothetical"],
	]
	for c in cases:
		var problems := text_problems(c[1], sample_cs, sample_en, sample_years_cs, sample_years_en)
		var caught := false
		for problem in problems:
			if str(problem).begins_with(str(c[2])):
				caught = true
		t.ok(caught, "the content judge catches: %s with '%s' (said %s)" % [c[0], c[2], problems])

## How long the transition takes (the card asks for the cost of the transition, not a claim about frames).
func _performance(t) -> void:
	var to := describe_from_files(SLAV)
	var from := Epoch.describe(Loader.load_all("bronze_late"))
	var started := Time.get_ticks_usec()
	for k in range(STEPS + 1):
		Epoch.transition_state(from, to, float(k) / STEPS, 11)
	var state_us := Time.get_ticks_usec() - started
	var started_build := Time.get_ticks_usec()
	var world = Schema.load_json(DATA + "villages/early_slavic.json")
	var terrain = Schema.load_json(DATA + "villages/early_slavic-terrain.json")
	var build_us := Time.get_ticks_usec() - started_build
	var per_step_ms := state_us / 1000.0 / float(STEPS + 1)
	print("slav_transition: %d state steps in %.1f ms (%.3f ms per step, %.1f %% of a 60 Hz frame); the SLAV village and terrain data load in %.1f ms; sizes %d / %d bytes" % [
		STEPS + 1, state_us / 1000.0, per_step_ms, per_step_ms / 16.7 * 100.0, build_us / 1000.0,
		FileAccess.get_file_as_bytes(DATA + "villages/early_slavic.json").size(),
		FileAccess.get_file_as_bytes(DATA + "villages/early_slavic-terrain.json").size()])
	t.ok(state_us < 2000000, "the transition state stays cheap: %d steps in %.1f ms (< 2 s)" % [STEPS + 1, state_us / 1000.0])
	t.ok(world is Dictionary and terrain is Dictionary, "the SLAV village and terrain read for the measurement")
	# the state is a pure function of (from, to, p, seed): the same call twice costs the same and gives the same state
	t.eq(Epoch.transition_state(from, to, 0.5, 11), Epoch.transition_state(from, to, 0.5, 11), "the measured state is reproducible")
