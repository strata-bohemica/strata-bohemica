extends SceneTree
## SB-211: the transition into the Eneolithic spur settlement (ENE). The mechanism is core/epoch.gd (SB-073, covered by
## test_transition.gd); this suite covers what SB-211 ships: the destination epoch's class-F text for every predecessor
## it can be reached from, the interval layer the transition shows (ENE-INTERVAL-001 states, a memory layer of class F)
## and that a transition out of the real predecessor worlds into ENE is a pure, monotone function whose end points are
## exactly the two epochs.
##
## ENE cannot be loaded yet (it is not in the registry and has no homesteads), so the destination descriptor is built
## from the shipped manifest and layout the way Epoch.describe builds it; _helpers() controls that helper against the
## real loader on an epoch that does load. The number and date reading is the one test_high_medieval_transition.gd
## uses for the MED text, so both suites judge gaps and dates by the same rules.
const T = preload("res://checks/museum_village/t.gd")
const MEDT = preload("res://checks/museum_village/test_high_medieval_transition.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Terrain = preload("res://museum/core/terrain.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const ENE := "eneolithic"
const DATA := "res://museum/data/"
const VILLAGE := "res://museum/data/villages/eneolithic.json"
const TERRAIN := "res://museum/data/villages/eneolithic-terrain.json"
const STEPS := 200
const SEEDS := [0, 7, 11, 12345]
## What the transition shows of the previous occupation: one decayed state of each ENE-INTERVAL-001 model, the state
## the card names for it. The models whose states the museum does not draw are replaced, and the suite says by what:
## the barrows are procedural (SB-079), the palisade ditch is ENE-PALISADE-001 (both already in the museum), and the
## 10 131-tri spur GLB is not imported at all.
const LAYER := {
	"ENE-INTERVAL-001/ene_interval_longhouse_states": "mounds",
	"ENE-INTERVAL-001/ene_interval_ditch_states": "ditch_silted",
	"ENE-INTERVAL-001/ene_interval_terrace_hollows": "baden_hollows",
}
const REPLACED := {
	"ENE-INTERVAL-001/ene_interval_spur_states": "ENE-PALISADE-001/palisade_10m_halfbuilt",
}
## The card's budget for the scene the transition shows (plan 4 NÁVRH-ENE-12): the interval layer stays under 25k tri.
const LAYER_BUDGET := 25000

## The claims the card requires, as the complete sentences both texts carry: no attested continuity of settlement,
## nothing said about lineages or families, and a hypothetical open-air museum of existing models. Each has to be its
## own sentence, exactly one sentence may talk about its subject, and it has to be that sentence; a qualifier makes it
## a different sentence and fails. The meaning beyond this contract is what the independent review reads for.
const REQUIRED_CLAIMS := {
	"cs": [{"subject": "kontinuit", "sentence": "Kontinuita osídlení zde není doložena"},
		{"subject": "rodin", "sentence": "O rodech či rodinách se tu nic netvrdí"},
		{"subject": "hypotetick",
			"sentence": "Jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení konkrétní lokality"}],
	"en": [{"subject": "continuity", "sentence": "No continuity of settlement is attested here"},
		{"subject": "famil", "sentence": "Nothing is claimed about lineages or families"},
		{"subject": "hypothetical",
			"sentence": "This is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at a specific site"}],
}

## Wording that would claim a continuity, a return of the same families or a claim about the site of Březnice u Bechyně.
## The approved denials above carry "continuity", "families" and "lineages", so only affirmative wording is listed.
const FORBIDDEN := ["Březnice", "Bechyně", "pokračov", "nepřetržit", "znovu osídl", "stejné rodin", "stejná rodin",
	"potomk", "descend", "unbroken", "resettled", "continued to live", "same famil", "family continued"]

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
		if not (h is Dictionary) or not (h.get("pos") is Array) or (h.pos as Array).size() < 2:
			out["error"] = "a house of the layout has no position"
			out["houses"] = []
			return out
		houses.append({"id": int(h.id), "pos": [float(h.pos[0]), float(h.pos[1])], "yaw_deg": float(h.get("yaw_deg", 0.0))})
	houses.sort_custom(func(a, b): return a.id < b.id)
	out["houses"] = houses
	return out

## The dates of the two labels, as [digits, era] pairs: the statement about the interval has to name each of them whole,
## so "1650 BCE" is not "650 BCE" and "650 CE" is not "650 BCE".
static func year_tokens(from_label: Variant, to_label: Variant) -> Array:
	var out: Array = []
	for label in [from_label, to_label]:
		var text := str(label)
		var y := MEDT.year_of(text)
		if is_nan(y):
			continue
		var era := ""
		if text.contains("př. n. l."):
			era = "př. n. l."
		elif text.contains("BCE"):
			era = "BCE"
		out.append([str(int(absf(y))), era])
	return out

## The gap as the text has to state it: the labels' distance from this epoch, in years, without a sign and rounded the
## way MEDT.gap_years rounds (the sentence says how far apart the epochs are, not which way round they come).
static func gap_of(from_label: Variant, to_label: Variant) -> float:
	var gap := MEDT.gap_years(str(from_label), str(to_label))
	return NAN if is_nan(gap) else absf(gap)

## Case, spacing and the closing punctuation of a sentence do not matter; nothing else is normalised.
static func _norm(sentence: String) -> String:
	var out := ""
	for part in sentence.to_lower().strip_edges().split(" ", false):
		out += (" " if out != "" else "") + str(part)
	return out.trim_suffix(".").trim_suffix("!").trim_suffix("?").strip_edges()

## Exactly one sentence about `claim.subject`, and it has to be `claim.sentence`.
static func claim_problem(text: String, claim: Dictionary) -> String:
	var about: Array = []
	for sentence in MEDT.sentences(text):
		if sentence.to_lower().contains(str(claim["subject"])):
			about.append(sentence)
	if about.size() != 1:
		return "%d sentences talk about %s" % [about.size(), claim["subject"]]
	if _norm(str(about[0])) != _norm(str(claim["sentence"])):
		return "the sentence about %s is not the approved one: %s" % [claim["subject"], about[0]]
	return ""

## What must hold of the text the destination epoch tells a visitor arriving from `from_id`: [] when it does, else the
## names of what failed. `gap` is the year gap the text has to state, `years` the dates it has to name.
static func text_problems(text: Dictionary, gap_cs: float, gap_en: float, years_cs: Array, years_en: Array) -> Array:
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
			var problem := MEDT.gap_problem(str(pair[1]), int(pair[4]), pair[2], pair[3], pair[5])
			if problem != "":
				bad.append("gap " + str(pair[0]) + ": " + problem)
	# no claim of continuity of settlement or families and nothing about Březnice u Bechyně, in either language
	for pair in [["cs", cs], ["en", en]]:
		for claim in REQUIRED_CLAIMS[pair[0]]:
			var problem := claim_problem(str(pair[1]), claim)
			if problem != "":
				bad.append("claim " + str(pair[0]) + " " + str(claim["subject"]) + ": " + problem)
		for word in FORBIDDEN:
			if str(pair[1]).to_lower().contains(str(word).to_lower()):
				bad.append("forbidden " + str(pair[0]) + ": " + str(word))
	return bad

## The epochs a visitor can arrive from: the registry, without ENE itself.
static func predecessors() -> Array:
	var out: Array = []
	for epoch_id in Loader.registry().get("epochs", []):
		if str(epoch_id) != ENE:
			out.append(str(epoch_id))
	out.sort()
	return out

## Every epoch whose manifest exists and that is not ENE; the transition may only carry text for these.
static func known_epochs() -> Array:
	var out: Array = []
	for file in DirAccess.get_files_at("res://museum/data/periods"):
		if not file.ends_with(".json") or file == "index.json":
			continue
		var id := file.get_basename()
		if id != ENE:
			out.append(id)
	out.sort()
	return out

## The transitions from one descriptor into another over STEPS, sampled twice in a different order: what must hold
## is [] or the names of what failed. E is the module or a mutant of it (test_transition.gd runs the module mutants).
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

## "mounds" -> "State_Mounds": the node name an ENE-INTERVAL-001 state carries in its GLB.
static func state_name(state: String) -> String:
	var out := "State_"
	for part in state.split("_", false):
		out += str(part).substr(0, 1).to_upper() + str(part).substr(1)
	return out

## The model's entry in its asset.json (states, triangles), read through the catalogue the scene uses.
static func model_meta(ref: String) -> Dictionary:
	for m in Fixture.asset_meta(ref).get("models", []):
		if str(m.get("file", "")).get_file().get_basename() == str(ref).split("/")[1]:
			return m
	return {}

## The triangles one state of a model draws, -1 when the asset declares neither the state nor a count.
static func state_triangles(ref: String, state: String) -> int:
	var states: Dictionary = model_meta(ref).get("states", {})
	var entry: Variant = states.get(state_name(state), null)
	if not (entry is Dictionary) or not entry.has("triangles"):
		return -1
	return int(entry["triangles"])

## The triangles the interval layer draws: one selected state per object.
static func layer_triangles(objects: Array) -> int:
	var total := 0
	for o in objects:
		if not (o is Dictionary):
			continue
		total += maxi(state_triangles(str(o.get("ref", "")), str(o.get("state", ""))), 0)
	return total

## What must hold of the interval layer: [] or the names of what failed. `objects` are the layout's memory objects,
## `terrain` the epoch's height field and `disc` its village radius.
static func layer_problems(objects: Array, terrain, disc: float) -> Array:
	var bad: Array = []
	var seen := {}
	for o in objects:
		if not (o is Dictionary):
			bad.append("memory object is not a record")
			continue
		var ref := str(o.get("ref", ""))
		var state := str(o.get("state", ""))
		if not LAYER.has(ref):
			bad.append("%s is not an interval model of the layer" % ref)
			continue
		if state != str(LAYER[ref]):
			bad.append("%s shows '%s', not the decayed state '%s'" % [ref, state, LAYER[ref]])
		if seen.has(ref):
			bad.append("%s is placed twice" % ref)
		seen[ref] = true
		if str(o.get("class", "")) != "F" or not str(o.get("note", "")).contains("(F)"):
			bad.append("%s is not marked as the class-F memory layer" % ref)
		if not (o.get("pos") is Array) or (o.pos as Array).size() < 2:
			bad.append("%s has no position" % ref)
			continue
		var p := Vector2(float(o.pos[0]), float(o.pos[1]))
		if p.length() > disc:
			bad.append("%s stands outside the village disc (%.1f m)" % [ref, p.length()])
		if terrain != null and (not o.has("y") or absf(terrain.height_at(p.x, p.y) - float(o["y"])) > 0.1):
			bad.append("%s does not stand on the terrain (y %s)" % [ref, str(o.get("y"))])
		if not Catalogue.has_model(ref) or not ResourceLoader.exists(Catalogue.path(ref)):
			bad.append("%s is not imported" % ref)
			continue
		var states: Dictionary = model_meta(ref).get("states", {})
		if not states.has(state_name(state)):
			bad.append("%s declares no state %s" % [ref, state_name(state)])
		if not bool(model_meta(ref).get("states_mutually_exclusive", false)):
			bad.append("%s does not declare its states as mutually exclusive" % ref)
		if state_triangles(ref, state) <= 0:
			bad.append("%s/%s has no triangle count" % [ref, state])
	for ref in LAYER:
		if not seen.has(ref):
			bad.append("the layer is missing %s" % ref)
	return bad

## The shipped ENE transition, or {} when it is missing or malformed: the suites then record one failure and stop,
## instead of dereferencing a key the data no longer has (a crash would leave the runner to time out).
static func shipped_transition() -> Dictionary:
	var period = Schema.load_json(DATA + "periods/%s.json" % ENE)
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
		t.ok(false, "the ENE manifest carries transition {class, from {epoch: {text}}}")
	else:
		_helpers(t, tr)
		_real(t, tr)
		_mutants(t, tr)
	quit(t.finish("eneolithic_transition"))

## The shipped destination data: valid manifest, a class-F text for every predecessor the epoch can be reached from,
## the year gap each text states, and the interval layer within its triangle budget.
func _data(t) -> void:
	var period = Schema.load_json(DATA + "periods/%s.json" % ENE)
	t.ok(period is Dictionary, "the ENE manifest loads")
	if not period is Dictionary:
		return
	var validation := Schema.validate_period(period)
	t.eq(validation.size(), 0, "the ENE manifest validates (with its transition): %s" % [validation])
	t.ok(period.has("transition"), "the ENE epoch carries a transition (the schema alone treats it as optional)")
	var raw: Variant = period.get("transition", null)
	t.eq(str(raw.get("class", "")) if raw is Dictionary else "", "F", "the ENE transition is class F (a choice, not a find)")
	var tr := shipped_transition()
	if not validation.is_empty() or tr.is_empty():
		return
	var from: Dictionary = tr.from
	var keys: Array = from.keys()
	keys.sort()
	var registered := predecessors()
	t.ok(not registered.is_empty(), "control: the registry lists at least one predecessor")
	for epoch_id in registered:
		t.ok(from.has(epoch_id), "the ENE epoch has a text for the registered predecessor '%s'" % epoch_id)
	for epoch_id in keys:
		t.ok(known_epochs().has(epoch_id), "the text for '%s' has a manifest (no text for an epoch that does not exist)" % epoch_id)
	var ene_label_cs := str(period.get("label", {}).get("cs", ""))
	var ene_label_en := str(period.get("label", {}).get("en", ""))
	for epoch_id in from:
		var prev = Schema.load_json(DATA + "periods/%s.json" % epoch_id)
		if not prev is Dictionary:
			t.ok(false, "the predecessor '%s' has a manifest" % epoch_id)
			continue
		# each language has to agree with its own labels: a drifted Czech label must not be hidden by the English one
		var gap_cs := gap_of(prev.get("label", {}).get("cs", ""), ene_label_cs)
		var gap_en := gap_of(prev.get("label", {}).get("en", ""), ene_label_en)
		t.ok(not is_nan(gap_cs) and not is_nan(gap_en) and gap_cs > 0.0 and gap_en > 0.0,
			"the gap from '%s' to ENE is readable from both labels (%s / %s years)" % [epoch_id, gap_cs, gap_en])
		# the text names both dates it is about, the one of the predecessor and the one of this epoch
		var years_cs := year_tokens(prev.get("label", {}).get("cs", ""), ene_label_cs)
		var years_en := year_tokens(prev.get("label", {}).get("en", ""), ene_label_en)
		var entry: Variant = from[epoch_id]
		var problems := text_problems(entry.get("text", {}) if entry is Dictionary else {}, gap_cs, gap_en, years_cs, years_en)
		t.eq(problems, [], "the text from '%s' is cs and en, states the gap its labels give, the missing continuity, the families and the hypothetical museum" % epoch_id)
	# the interval layer: the ENE-INTERVAL-001 states the transition shows, on the terrain, inside the budget
	var layout = Schema.load_json(VILLAGE)
	t.ok(layout is Dictionary, "the ENE village layout loads")
	var terrain = Terrain.from_dict(Schema.load_json(TERRAIN))
	t.ok(terrain != null, "the ENE terrain loads")
	if layout is Dictionary and terrain != null:
		var objects: Array = layout.get("memory_objects", [])
		t.eq(objects.size(), LAYER.size(), "the interval layer places one state of each kept ENE-INTERVAL-001 model (%d)" % objects.size())
		t.eq(layer_problems(objects, terrain, float(layout.get("disc_radius_m", 0.0))), [],
			"the interval layer shows the decayed state of each model, class F, on the terrain, inside the disc")
		var tris := layer_triangles(objects)
		t.ok(tris > 0 and tris <= LAYER_BUDGET, "the transition's interval layer is within %d tri (%d)" % [LAYER_BUDGET, tris])
		# the whole imported asset stays inside the budget too, so a state selection cannot push the scene over it
		var asset_tris := 0
		for m in Fixture.asset_meta("ENE-INTERVAL-001/ene_interval_longhouse_states").get("models", []):
			if Catalogue.has_model("ENE-INTERVAL-001/%s" % str(m.get("file", "")).get_file().get_basename()):
				asset_tris += int(m.get("triangles", 0))
		t.ok(asset_tris > 0 and asset_tris <= LAYER_BUDGET, "the whole imported ENE-INTERVAL-001 asset is within %d tri (%d)" % [LAYER_BUDGET, asset_tris])
		t.ok(tris < asset_tris, "the layer draws one state per model, not every state of the asset (%d < %d)" % [tris, asset_tris])
		# replaced: the models whose states this scene does not draw, and what stands in for them
		for ref in REPLACED:
			t.ok(not Catalogue.has_model(ref), "%s is not imported (replaced by %s)" % [ref, REPLACED[ref]])
		t.ok(Catalogue.has_model(str(REPLACED["ENE-INTERVAL-001/ene_interval_spur_states"])),
			"the half-built palisade that replaces the spur states is in the museum")
		t.ok(not Catalogue.has_model("ENE-INTERVAL-001/ene_interval_barrow_states"),
			"the interval barrow states are not imported (the barrows of the scene stay procedural, SB-079)")
		var barrows: Array = layout.get("barrows", [])
		t.ok(barrows.size() == 2, "the two barrows of the scene stay procedural (SB-079)")
		for b in barrows:
			t.ok(str(b.get("note", "")).contains("(F)"), "barrow note carries class F")

## The descriptor helper is what Epoch.describe does: controlled on an epoch the loader can load.
func _helpers(t, tr: Dictionary) -> void:
	var w := Loader.load_all("hallstatt_c")
	t.ok(w.loaded, "control: hallstatt_c loads: %s" % [w.errors])
	if w.loaded:
		t.eq(describe_from_files("hallstatt_c"), Epoch.describe(w), "describing by hand matches Epoch.describe on a loadable epoch")
	var ene := describe_from_files(ENE)
	t.eq(str(ene.get("error", "")), "", "the ENE layout is readable (a house without a position is reported here)")
	t.eq(ene.id, ENE, "the ENE descriptor carries the epoch id")
	t.eq(ene.houses.size(), 8, "and the 8 houses of the layout (SB-205)")
	t.eq(ene.houses.map(func(h): return h.id), [1, 2, 3, 4, 5, 6, 7, 8], "ordered by house id, as Epoch.describe orders them")
	t.ok(not tr.from.is_empty(), "with the transition text")

## The real thing: each registered predecessor world into ENE.
func _real(t, tr: Dictionary) -> void:
	var to := describe_from_files(ENE)
	for epoch_id in predecessors():
		var a := Loader.load_all(epoch_id)
		if not a.loaded:
			t.ok(false, "the predecessor '%s' loads: %s" % [epoch_id, a.errors])
			continue
		var from := Epoch.describe(a)
		t.eq(judge(Epoch, from, to), [], "%s -> ENE is pure, monotone and meets both epochs at its end points (%d steps)" % [epoch_id, STEPS])
		var s := Epoch.transition_state(from, to, 0.5, 11)
		t.eq(s.houses.size(), from.houses.size() + 8, "%s -> ENE lists the %d old houses and the 8 new ones" % [epoch_id, from.houses.size()])
		t.eq(s.text, tr.from.get(epoch_id, {}).get("text", {}), "the panel text is the ENE epoch's data for '%s'" % epoch_id)
		t.eq(s.active, "", "nobody works halfway through")
		var late := incoming(Epoch.transition_state(from, to, 0.8, SEEDS[0]))
		for seed in SEEDS.slice(1):
			t.ok(incoming(Epoch.transition_state(from, to, 0.8, seed)) != late, "%s -> ENE: seed %d moves the incoming houses while they are built" % [epoch_id, seed])
		t.eq(incoming(Epoch.transition_state(from, to, 0.8, SEEDS[0])), late, "%s -> ENE: the same seed gives the same scene" % epoch_id)
		var half := Epoch.transition_state(from, to, 0.5, SEEDS[0])
		for seed in SEEDS.slice(1):
			t.ok(Epoch.transition_state(from, to, 0.5, seed).houses != half.houses, "%s -> ENE: seed %d also spreads the decay" % [epoch_id, seed])
		t.ok(Epoch.transition_state(from, to, 0.25, SEEDS[0]).houses != Epoch.transition_state(from, to, 0.75, SEEDS[0]).houses, "%s -> ENE: progress moves the houses" % epoch_id)
		var s1 := Epoch.transition_state(from, to, 1.0, 11)
		var old_left := 0
		for h in s1.houses:
			if h.epoch == "from" and h.visible:
				old_left += 1
		t.eq(old_left, 0, "%s -> ENE: no old house is left at p = 1" % epoch_id)
		t.eq(Epoch.visible_houses(Epoch.transition_state(from, to, 0.0, 11)).size(), from.houses.size(), "%s -> ENE: p = 0 shows exactly the old houses" % epoch_id)
		t.eq(Epoch.visible_houses(s1).size(), 8, "%s -> ENE: p = 1 shows exactly the 8 new houses" % epoch_id)

## The data and the text judge must fail on broken copies.
func _mutants(t, tr: Dictionary) -> void:
	var period: Dictionary = Schema.load_json(DATA + "periods/%s.json" % ENE)
	if period.is_empty():
		t.ok(false, "the ENE manifest loads for the mutant controls")
		return
	var keys: Array = tr.from.keys()
	keys.sort()
	var first := str(keys[0]) if not keys.is_empty() else ENE
	var broken := [
		["class R", func(d): d.transition.class = "R"],
		["no predecessors", func(d): d.transition.from = {}],
		["only cs", func(d): d.transition.from[first].text.erase("en")],
		["blank en", func(d): d.transition.from[first].text.en = " "],
		["no text key", func(d): d.transition.from[first] = {}],
	]
	for c in broken:
		var d := period.duplicate(true)
		c[1].call(d)
		t.ok(Schema.validate_period(d).size() >= 1, "the manifest refuses %s" % c[0])

	var prev = Schema.load_json(DATA + "periods/%s.json" % first)
	var gap_cs := gap_of(prev.get("label", {}).get("cs", "") if prev is Dictionary else "", period.get("label", {}).get("cs", ""))
	var gap_en := gap_of(prev.get("label", {}).get("en", "") if prev is Dictionary else "", period.get("label", {}).get("en", ""))
	var years_cs := year_tokens(prev.get("label", {}).get("cs", "") if prev is Dictionary else "", period.get("label", {}).get("cs", ""))
	var years_en := year_tokens(prev.get("label", {}).get("en", "") if prev is Dictionary else "", period.get("label", {}).get("en", ""))
	var sample: Dictionary = tr.from[first].get("text", {})
	t.eq(text_problems(sample, gap_cs, gap_en, years_cs, years_en).size(), 0, "control: the shipped text passes the content judge")

	var text := str(sample.get("cs", ""))
	var with_cs := func(body: String) -> Dictionary:
		return sample.merged({"cs": body}, true)
	var replace_cs := func(old: String, new: String) -> Dictionary:
		if not text.contains(old):
			return {"cs": "the mutant fragment is missing", "en": "the mutant fragment is missing"}
		return sample.merged({"cs": text.replace(old, new)}, true)
	var cases := [
		["the duration is wrong", replace_cs.call("1800 let", "1700 let"), ["gap cs: the one duration is not the gap"]],
		["the continuity claim is missing", replace_cs.call("Kontinuita osídlení zde není doložena. ", ""), ["claim cs kontinuit"]],
		["settlement continued", replace_cs.call("Kontinuita osídlení zde není doložena.", "Osídlení tu plynule pokračovalo."), ["claim cs kontinuit", "forbidden cs: pokračov"]],
		["the families claim is missing", replace_cs.call("O rodech či rodinách se tu nic netvrdí. ", ""), ["claim cs rodin"]],
		["the same families lived here", replace_cs.call("O rodech či rodinách se tu nic netvrdí.", "Žily tu stále stejné rodiny."), ["claim cs rodin"]],
		["the hypothetical claim is missing", replace_cs.call(" Jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení konkrétní lokality.", ""), ["claim cs hypotetick"]],
		["a claim about Březnice u Bechyně", replace_cs.call("konkrétní lokality", "Březnice u Bechyně"), ["forbidden cs: Březnice", "claim cs hypotetick"]],
		["no english", sample.merged({"en": ""}, true), ["en"]],
		["no czech", sample.merged({"cs": " "}, true), ["cs"]],
	]
	for c in cases:
		var problems := text_problems(c[1], gap_cs, gap_en, years_cs, years_en)
		var caught := false
		for problem in problems:
			for want in c[2]:
				if str(problem).begins_with(str(want)) or str(problem) == str(want):
					caught = true
		t.ok(caught, "the content judge catches: %s (said %s)" % [c[0], problems])
		var several := ["no english", "no czech", "a claim about Březnice u Bechyně", "settlement continued", "the same families lived here"]
		if not several.has(str(c[0])):
			t.eq(problems.size(), 1, "and reports exactly that one problem: %s" % [problems])

	# the interval layer: swapped states, an unknown model, a missing object, a wrong class and a stray position fail
	var layout = Schema.load_json(VILLAGE)
	if not layout is Dictionary:
		t.ok(false, "the ENE layout loads for the layer controls")
		return
	var terrain = Terrain.from_dict(Schema.load_json(TERRAIN))
	var disc := float(layout.get("disc_radius_m", 0.0))
	var good: Array = layout.get("memory_objects", [])
	var swapped := good.duplicate(true)
	swapped[0].state = str(LAYER[swapped[1].ref])
	swapped[1].state = str(LAYER[good[0].ref])
	var unknown := good.duplicate(true)
	unknown[0].ref = "ENE-INTERVAL-001/ene_interval_spur_states"
	var missing := good.duplicate(true)
	missing.remove_at(0)
	var wrong_class := good.duplicate(true)
	wrong_class[0].class = "R"
	var off_disc := good.duplicate(true)
	off_disc[0].pos = [disc + 5.0, 0.0]
	var layer_cases := [
		["swapped states", swapped],
		["an unimported model", unknown],
		["a missing object", missing],
		["class R", wrong_class],
		["a position outside the disc", off_disc],
	]
	for c in layer_cases:
		t.ok(layer_problems(c[1], terrain, disc).size() >= 1, "the layer judge catches: %s (said %s)" % [c[0], layer_problems(c[1], terrain, disc)])
