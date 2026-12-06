extends SceneTree
## SB-169: the eight MED craft cards. Every card loads, cites its sources, and the whole epoch builds
## in the view, so every prop, held node and clip the cards name is found.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Schema = preload("res://museum/core/schema.gd")
const Card = preload("res://museum/core/card.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const VillageView = preload("res://museum/view/village_view.gd")
const DIR := "res://museum/data/crafts/high_medieval/"
const CONTACT_EVIDENCE := "res://checks/museum_village/med_craft_contacts.json"
const CRAFTS := ["ploughing", "threshing", "milking", "spinning", "weaving", "woodworking", "cooking", "hide"]

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var all := Fixture.load_all(self, "high_medieval")
	t.eq(all.errors.size(), 0, "the MED epoch loads without errors %s" % [all.errors])
	t.eq(all.occupied.size(), 8, "all eight MED homesteads are staffed")
	var used := {}
	for id in all.occupied:
		used[str(all.occupied[id].craft.id)] = true
	t.eq(used.keys().size(), CRAFTS.size(), "the eight cards are the eight crafts")
	# the MED epoch exhibits the iron axe (SB-169): a registered, bilingual find card on an existing model
	var exhibits: Array = all.period.get("exhibits", [])
	t.eq(exhibits, ["med-iron-axe"], "the MED epoch registers its iron-axe exhibit")
	var ex = Schema.load_json("res://museum/data/exhibits/med-iron-axe.json")
	t.ok(ex is Dictionary, "the iron-axe exhibit reads")
	t.eq(str(ex.get("id", "")), "med-iron-axe", "the exhibit file names itself")
	t.ok(ex.get("card", {}).has("evidence") and ex.card.sources.size() >= 2 and ex.card.unknown.size() >= 1, "the exhibit cites sources and says what is unknown")
	for lang in ["cs", "en"]:
		var built := Card.build_exhibit(ex, lang)
		t.ok(built.title != "" and built.craft != "", "%s: the exhibit builds its bilingual card" % lang)
		var ev: Array = built.sections[0].items
		t.eq(ev.size(), ex.card.evidence.size(), "%s: the exhibit keeps its evidence" % lang)
	# the exhibited model exists in the catalogue (an existing model, not a new one)
	t.ok(Catalogue.has_model("MED-IRONKIT-001/axe_felling"), "the exhibited axe model is in the catalogue")
	t.ok(ResourceLoader.exists(Catalogue.path("MED-IRONKIT-001/axe_felling")), "the exhibited axe model imports")
	# SB-174: the used models and clips are the measured ones; the four FAILED rows are on unused variants
	var ce = Schema.load_json(CONTACT_EVIDENCE)
	t.ok(ce is Dictionary and not (ce as Dictionary).is_empty(), "the MED craft contact evidence loads")
	if ce is Dictionary:
		t.eq(str(ce.get("epoch", "")), "high_medieval", "the contact evidence names the epoch")
		t.eq((ce.get("crafts", {}) as Dictionary).size(), CRAFTS.size(), "the contact evidence covers the eight crafts")
		t.eq((ce.get("unused_failed", []) as Array).size(), 4, "the evidence lists the four unused FAILED rows")
	for name in CRAFTS:
		var path: String = DIR + str(name) + ".json"
		var d = Schema.load_json(path)
		t.ok(d is Dictionary, "%s: the card reads" % name)
		if not d is Dictionary:
			continue
		t.eq(str(d.get("id", "")), name, "%s: the card names its file" % name)
		var errors := Schema.validate_craft(d)
		t.eq(errors.size(), 0, "%s: the card validates %s" % [name, errors])
		t.ok(used.has(name), "%s: a MED homestead uses the card" % name)
		t.ok(str(d.card.get("status", "")) in ["E", "R", "F"], "%s: the card has a status" % name)
		t.ok(d.card.get("sources", []).size() >= 2, "%s: the card cites at least two sources" % name)
		t.ok(d.card.get("unknown", []).size() >= 1, "%s: the card says what is unknown" % name)
		t.ok(d.card.get("evidence", []).size() >= 1, "%s: the card has evidence" % name)
		t.ok(d.card.get("reconstruction", {}).has("cs") and d.card.reconstruction.has("en"), "%s: the reconstruction is in both languages" % name)
		for e in d.card.get("evidence", []):
			t.ok(str(e.get("class", "")) in ["E", "R", "F"], "%s: an evidence entry has a class" % name)
			t.ok(e.get("text", {}).has("cs") and e.text.has("en"), "%s: an evidence entry is in both languages" % name)
		for u in d.card.get("unknown", []):
			t.ok(u.has("cs") and u.has("en"), "%s: an unknown entry is in both languages" % name)
		# every asset and clip the card names exists
		t.ok(Catalogue.has_model(str(d.skin)), "%s: the skin %s is in the catalogue" % [name, d.skin])
		t.ok(ResourceLoader.exists(Catalogue.path(str(d.skin))), "%s: the skin imports" % name)
		var lengths: Dictionary = Catalogue.clip_lengths(str(d.skin))
		var clips: Array = []
		if d.has("travel"):
			clips = [d.travel.walk, d.travel.enter, d.travel.exit]
		else:
			for e in d.block.cycle:
				clips.append(e[0])
		for clip in clips:
			if str(clip) != "":
				t.ok(lengths.has(str(clip)), "%s: the skin has clip %s" % [name, clip])
		for p in d.props:
			t.ok(Catalogue.has_model(str(p.asset)), "%s: prop %s is in the catalogue" % [name, p.get("id", "?")])
			t.ok(ResourceLoader.exists(Catalogue.path(str(p.asset))), "%s: prop %s imports" % [name, p.get("id", "?")])
		var ce_row: Dictionary = (ce.get("crafts", {}) as Dictionary).get(name, {}) if ce is Dictionary else {}
		t.ok(not ce_row.is_empty(), "%s: the contact evidence has a row" % name)
		if not ce_row.is_empty():
			t.eq(str(ce_row.get("skin", "")), str(d.skin), "%s: the evidence names the used skin" % name)
			var cycle_clips: Array = []
			for e in d.block.cycle:
				cycle_clips.append(str(e[0]))
			t.ok(cycle_clips.has(str(ce_row.get("clip", ""))), "%s: the evidence clip is in the card cycle" % name)
	# the woodworking card shows the imported iron axe, not the Bronze Age one
	var wood = Schema.load_json(DIR + "woodworking.json")
	var axe := ""
	for p in wood.props:
		if p.get("id") == "axe":
			axe = str(p.asset)
	t.eq(axe, "MED-IRONKIT-001/axe_felling", "woodworking uses the MED iron axe")
	# the whole epoch builds in the view: every prop, held node and clip the cards name is found
	var view := VillageView.new()
	root.add_child(view)
	view.build(all.village, all.terrain, all.occupied, all.pending)
	t.eq(view.homesteads.size(), 8, "the view builds all eight MED homesteads")
	for time in [0.0, 120.0, 240.0]:
		view.apply(time, 0.5, false)
	quit(t.finish("high_medieval_crafts"))
