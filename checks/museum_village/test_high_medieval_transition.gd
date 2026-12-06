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

## A number as this suite reads one: an optional sign (ASCII or the Unicode minus), grouped digits, and an
## optional era word. `value` is the number without separators; `negative` says whether a sign was there.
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

## The number followed directly by one of `units`: [] when the text gives `needle` as a duration, the reason
## otherwise. A signed number is a duration too (duration_count counts it) but it is not a gap.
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

## The claims the card requires, as the canonical sentences both panels use. Keyword proximity cannot decide
## what a sentence means ("settlement continued, but the fences are not documented"), so the copy carries the
## claims in these words and the test asserts them; any rewording is a deliberate change of both.
## The two required claims, as the complete sentences the panels carry and as the word each is about: exactly one
## sentence may talk about continuity and exactly one about the hypothetical museum, and it has to be that sentence.
## A qualifier ("... except on this very site") makes it a different sentence and fails; the meaning beyond this
## contract is what the independent review reads for.
const REQUIRED_CLAIMS := {
	"cs": [{"subject": "kontinuit",
			"sentence": "Kontinuita osídlení zde není doložena"},
		{"subject": "hypotetick",
			"sentence": "Jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení Březnice"}],
	"en": [{"subject": "continuity",
			"sentence": "No continuity of settlement is attested here"},
		{"subject": "hypothetical",
			"sentence": "This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice"}],
}

## Case, spacing and the closing punctuation of a sentence do not matter; nothing else is normalised.
static func _letter(c: String) -> bool:
	return c.to_lower() != c.to_upper()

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

## A copy of the approved panels with the same 2000-year gap, used by the negative controls: each mutant starts
## from a valid text, so only the mutated part can explain a reported problem.
const FIXTURE_CS := "Mezi vsí kolem 650 př. n. l. a touto vsí kolem 1320 leží zhruba 2000 let. Kontinuita osídlení zde není doložena. Jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení Březnice."
const FIXTURE_EN := "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."

## What must hold of the text the destination epoch tells a visitor arriving from `from_id`: [] when it does,
## else the names of what failed. `gap` is the year gap the text has to state.
static func text_problems(text: Dictionary, gap_cs: float, gap_en: float,
		years_cs: Array = [["650", "př. n. l."], ["1320", ""]],
		years_en: Array = [["650", "BCE"], ["1320", ""]]) -> Array:
	var bad: Array = []
	var cs := str(text.get("cs", ""))
	var en := str(text.get("en", ""))
	if cs.strip_edges() == "":
		bad.append("cs")
	if en.strip_edges() == "":
		bad.append("en")
	# each language names the gap its own labels give; a comma groups thousands in English but is a decimal
	# separator in Czech ("2,400 let" is 2.4 years)
	for pair in [["cs", cs, ["letech", "lety", "roků", "let"], false, gap_cs, years_cs],
			["en", en, ["years", "year"], true, gap_en, years_en]]:
		if not is_nan(float(pair[4])):
			var problem := gap_problem(pair[1], int(pair[4]), pair[2], pair[3], pair[5])
			if problem != "":
				bad.append("gap " + pair[0] + ": " + problem)
	# the two claims the card requires: no attested continuity of settlement, and a hypothetical open-air museum.
	# The disclaimer has to sit in the sentence that talks about settlement, not anywhere in the card.
	# the required claims, as their own approved sentence (see REQUIRED_CLAIMS)
	for pair in [["cs", cs], ["en", en]]:
		for claim in REQUIRED_CLAIMS[pair[0]]:
			var problem := claim_problem(str(pair[1]), claim)
			if problem != "":
				bad.append("claim " + pair[0] + " " + str(claim["subject"]) + ": " + problem)
	return bad

## The gap has to be stated in the one sentence that gives a duration in years: a card that says the villages
## were 1900 years apart and mentions a 2000-year-old object elsewhere does not state the gap.
static func gap_problem(text: String, gap: int, units: Array, comma_groups: bool, years: Array) -> String:
	var durations := duration_count(text, units, comma_groups)
	if durations != 1:
		return "%d durations in years are given" % durations
	if not states_duration(text, gap, units, comma_groups):
		return "the one duration is not the gap"
	# and it has to be the statement about the interval itself: the same sentence names both epochs
	# ("mezi vsí kolem 650 př. n. l. a touto vsí kolem 1320 leží zhruba 2000 let",
	#  "roughly 2000 years lie between ... 650 BCE ... 1320")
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
			return "the duration does not state the gap between the epochs (it does not name %s): %s" % [digits, with_duration[0]]
	return ""

## Whether the sentence names this date completely: the year as one number (not "1,650" for 650) and the era
## the label used — an unmarked label ("kolem 1320") is CE, so "1320 BCE" does not match it.
static func _names_date(sentence: String, year: String, era: String) -> bool:
	var want := era.to_lower()
	if want == "":
		want = "ce"
	for n in numbers_in(sentence, true):
		if int(n["value"]) != int(year) or bool(n["negative"]):
			continue
		var got := str(n["era"])
		if got == "":
			got = "ce"
		if got.replace(" ", "").replace("\u00a0", "") == want.replace(" ", "").replace("\u00a0", ""):
			return true
	return false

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

## The transition from one descriptor into another over STEPS, sampled twice in a different order: what must hold
## is [] or the names of what failed. E is the module or a mutant of it.
## The incoming houses' progress, which is what a seed that only varies the decay would leave identical.
static func incoming(state: Dictionary) -> Array:
	var out: Array = []
	for h in state.houses:
		if h.epoch == "to":
			out.append([h.id, h.build])
	return out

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
	# a construction that ignores the seed would pass every other check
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
	var drafts: Array = registry.get("draft", [])      # a draft epoch has no transition yet (T3)
	for epoch_id in registry.get("epochs", []):
		if str(epoch_id) != MED and not drafts.has(str(epoch_id)):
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
		# each language has to agree with its own labels: a drifted Czech label must not be hidden by the English one
		var gap_cs := gap_years(str(prev.get("label", {}).get("cs", "")), str(period.get("label", {}).get("cs", "")))
		var gap_en := gap_years(str(prev.get("label", {}).get("en", "")), str(period.get("label", {}).get("en", "")))
		t.ok(not is_nan(gap_cs) and not is_nan(gap_en) and gap_cs > 0.0 and gap_en > 0.0,
			"the gap from '%s' to MED is readable from both labels (%s / %s years, '%s')" % [epoch_id, gap_cs, gap_en, med_label])
		var entry: Variant = from[epoch_id]
		var problems := text_problems(entry.get("text", {}) if entry is Dictionary else {}, gap_cs, gap_en,
			year_tokens(prev.get("label", {}).get("cs", ""), period.get("label", {}).get("cs", "")),
			year_tokens(prev.get("label", {}).get("en", ""), period.get("label", {}).get("en", "")))
		t.eq(problems, [], "the text from '%s' is cs and en, states the gap its labels give, the missing continuity and the hypothetical museum" % epoch_id)

## The dates of the two labels, as [digits, era pattern] pairs: the statement about the interval has to name each
## of them whole, so "1650 BCE" is not "650 BCE" and "650 CE" is not "650 BCE".
static func year_tokens(from_label: Variant, to_label: Variant) -> Array:
	var out: Array = []
	for label in [from_label, to_label]:
		var text := str(label)
		var y := year_of(text)
		if is_nan(y):
			continue
		var era := ""
		if text.contains("př. n. l."):
			era = "př. n. l."
		elif text.contains("BCE"):
			era = "BCE"
		elif text.contains("n. l."):
			era = "n. l."
		elif text.contains("CE"):
			era = "CE"
		out.append([str(int(absf(y))), era])
	return out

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
	t.eq(str(med.get("error", "")), "", "the MED layout is readable (a house without a position is reported here)")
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
		# the seed matters for the incoming houses while they are being built (not just for the decay at p = 0.5),
		# and the same seed gives the same scene (as test_transition.gd checks)
		var late := incoming(Epoch.transition_state(from, to, 0.8, SEEDS[0]))
		for seed in SEEDS.slice(1):
			t.ok(incoming(Epoch.transition_state(from, to, 0.8, seed)) != late, "%s -> MED: seed %d moves the incoming houses while they are built" % [epoch_id, seed])
		t.eq(incoming(Epoch.transition_state(from, to, 0.8, SEEDS[0])), late, "%s -> MED: the same seed gives the same scene" % epoch_id)
		var half := Epoch.transition_state(from, to, 0.5, SEEDS[0])
		for seed in SEEDS.slice(1):
			t.ok(Epoch.transition_state(from, to, 0.5, seed).houses != half.houses, "%s -> MED: seed %d also spreads the decay" % [epoch_id, seed])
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
## The data and the text judge must fail on broken copies.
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
	var sample_cs := gap_years(str(prev_period.get("label", {}).get("cs", "")) if prev_period is Dictionary else "", str(period.get("label", {}).get("cs", "")))
	var sample_en := gap_years(str(prev_period.get("label", {}).get("en", "")) if prev_period is Dictionary else "", str(period.get("label", {}).get("en", "")))
	t.eq(text_problems(sample, sample_cs, sample_en,
		year_tokens(prev_period.get("label", {}).get("cs", "") if prev_period is Dictionary else "", period.get("label", {}).get("cs", "")),
		year_tokens(prev_period.get("label", {}).get("en", "") if prev_period is Dictionary else "", period.get("label", {}).get("en", ""))).size(), 0,
		"control: the shipped text passes the content judge")

	var fixture := {"cs": FIXTURE_CS, "en": FIXTURE_EN}
	t.eq(text_problems(fixture, 2000.0, 2000.0), [], "control: the fixture passes the content judge")
	var med_label := str(period.get("label", {}).get("en", ""))
	t.eq(gap_years("around 650 BCE", med_label), 2000.0, "control: the fixture's gap is the one the Hallstatt label gives")

	# a mutant that changes only the duration inside the otherwise valid interval sentence
	var with_duration := func(lang: String, old_fragment: String, new_fragment: String) -> Dictionary:
		var text := str(fixture[lang])
		if not text.contains(old_fragment):
			return {"cs": "the mutant fragment is missing", "en": "the mutant fragment is missing"}
		return fixture.merged({lang: text.replace(old_fragment, new_fragment)}, true)
	var with_text := func(lang: String, body: String) -> Dictionary:
		return fixture.merged({lang: body}, true)
	var cases := [
		["the duration is wrong", with_duration.call("cs", "2000 let", "1999 let"), "gap cs: the one duration is not the gap"],
		["the continuity claim is missing", with_text.call("cs", "Mezi vsí kolem 650 př. n. l. a touto vsí kolem 1320 leží zhruba 2000 let. Jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení Březnice."), "claim cs kontinuit"],
		["the hypothetical claim is missing", with_text.call("cs", "Mezi vsí kolem 650 př. n. l. a touto vsí kolem 1320 leží zhruba 2000 let. Kontinuita osídlení zde není doložena. Konkrétní skanzen."), "claim cs hypotetick"],
		["no english", fixture.merged({"en": ""}, true), "en"],
		["no czech", fixture.merged({"cs": " "}, true), "cs"],
		["a larger grouped number that ends in the gap", with_duration.call("cs", "2000 let", "1 002 000 let"), "gap cs: the one duration is not the gap"],
		["a Czech decimal comma read as grouping", with_duration.call("cs", "2000 let", "2,400 let"), "gap cs: 0 durations in years are given"],
		["a decimal comma that is not a thousands separator", with_duration.call("cs", "2000 let", "20,00 let"), "gap cs: 0 durations in years are given"],
		["the gap number used as a calendar year", with_text.call("cs", "Kolem roku 2000. Před 1900 lety. Kontinuita osídlení zde není doložena. Jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení Březnice."), "gap cs: the one duration is not the gap"],
		["a decimal point before the number", with_duration.call("en", "2000 years", "0.2000 years"), "gap en: 0 durations in years are given"],
		["a negative duration", with_duration.call("en", "2000 years", "-2000 years"), "gap en: the one duration is not the gap"],
		["a negative duration with a Unicode minus", with_duration.call("en", "2000 years", "\u22122000 years"), "gap en: the one duration is not the gap"],
		["a negative grouped number that ends in the gap", with_duration.call("en", "2000 years", "-1 002 000 years"), "gap en: the one duration is not the gap"],
		["an extra negative duration", with_text.call("en", "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320; -1900 years earlier. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: 2 durations in years are given"],
		["an era-marked number used as a duration", with_duration.call("en", "2000 years", "2000 BCE years"), "gap en: 0 durations in years are given"],
		["a Czech word that only starts with the unit", with_duration.call("cs", "2000 let", "2000 letům"), "gap cs: 0 durations in years are given"],
		["a word that merely starts with the unit", with_duration.call("en", "2000 years", "2000 yearbooks"), "gap en: 0 durations in years are given"],
		["a year unit that belongs to another number", with_text.call("en", "In the year 2000, two years later. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: 0 durations in years are given"],
		["two durations in the text", with_text.call("en", "The villages were 1900 years apart. A 2000-year-old object is on display. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: 2 durations in years are given"],
		["a year that merely ends in the label's year", with_text.call("en", "Roughly 2000 years lie between the village of around 1650 BCE and this village of around 1320. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: the duration does not state the gap between the epochs"],
		["a grouped year that contains the label's year", with_text.call("en", "Roughly 2000 years lie between the village of around 1,650 BCE and this village of around 1320. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: the duration does not state the gap between the epochs"],
		["the destination year in the wrong era", with_text.call("en", "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320 BCE. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: the duration does not state the gap between the epochs"],
		["a year in the wrong era", with_text.call("en", "Roughly 2000 years lie between the village of around 650 CE and this village of around 1320. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: the duration does not state the gap between the epochs"],
		["the years and the duration in different sentences", with_text.call("en", "The villages date to 650 BCE and 1320. A 2000-year-old object is on display. No continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "gap en: the duration does not state the gap between the epochs"],
		["settlement continued, with an unrelated disclaimer", with_text.call("en", "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320. Settlement continued, but the fences are not documented. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "claim en continuity"],
		["the claim reversed inside its own sentence", with_text.call("en", "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320. It is not the case that no continuity of settlement is attested here. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "claim en continuity"],
		["a qualifier added to the claim", with_text.call("en", "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320. No continuity of settlement is attested here, except on this very site. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "claim en continuity"],
		["a second sentence about continuity", with_text.call("en", "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320. No continuity of settlement is attested here. Continuity was claimed by others. This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice."), "claim en continuity"],
		["the adjective applies to something else", with_text.call("en", "Roughly 2000 years lie between the village of around 650 BCE and this village of around 1320. No continuity of settlement is attested here. This is a hypothetical fence line."), "claim en hypothetical"],
	]
	for c in cases:
		var problems := text_problems(c[1], 2000.0, 2000.0)
		var caught := false
		for problem in problems:
			if str(problem).begins_with(str(c[2])):
				caught = true
		t.ok(caught, "the content judge catches: %s with '%s' (said %s)" % [c[0], c[2], problems])
		if c[0] != "no english" and c[0] != "no czech":   # an empty language fails everything
			t.eq(problems.size(), 1, "and reports exactly that one problem: %s" % [problems])
