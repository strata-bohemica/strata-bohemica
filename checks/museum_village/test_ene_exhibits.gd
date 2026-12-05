extends SceneTree
## SB-212: ten ENE find cards (no 3D pits), each with E/R/F, a page for every E claim, cs/en parity and no human remains.
## At least four cards carry a 3D object for the object viewer; their records, models and anchors are checked here.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Card = preload("res://museum/core/card.gd")
const ObjectView = preload("res://museum/core/object_view.gd")

const DIR := "res://museum/data/exhibits/"
const PERIOD := "res://museum/data/periods/eneolithic.json"
const EXPECTED := ["ene-antler-bone", "ene-copper-axe", "ene-house-4x4", "ene-jug-ansa", "ene-jug-deposit", "ene-long-barrow-house", "ene-silo-emmer", "ene-south-bohemia", "ene-spilite-axe", "ene-weights-whorls"]
const PAGE := "(?:s|p)\\.\\s*\\d+"
const FORBIDDEN_MODEL := ["PERSON", "BURIAL", "SKELETON", "HUMAN"]

func _missing_bilingual(entries: Array) -> Array:
	var missing := []
	for u in entries:
		if not (u is Dictionary and u.has("cs") and u.has("en")):
			missing.append(str(u))
	return missing

func _init() -> void:
	var t := T.new()
	var period: Dictionary = Schema.load_json(PERIOD)
	var listed: Array = period.exhibits.duplicate()
	listed.sort()
	t.eq(listed, EXPECTED, "the ENE manifest lists the ten find cards")

	var seen := []
	for file in DirAccess.get_files_at(DIR):
		if file.ends_with(".json") and file.begins_with("ene-"):
			seen.append(file.get_basename())
	seen.sort()
	t.eq(seen, EXPECTED, "ten ENE exhibit files, and no other ene- files")

	var with_detail := []
	for id in EXPECTED:
		var path: String = DIR + str(id) + ".json"
		var ex = Schema.load_json(path)
		t.ok(ex is Dictionary, "%s: the exhibit reads" % id)
		if not ex is Dictionary:
			continue
		ex = ex as Dictionary
		t.eq(str(ex.id), id, "%s: the id matches the file" % id)
		t.ok(ex.name.has("cs") and ex.name.has("en"), "%s: a name in both languages" % id)
		t.ok(ex.kind.has("cs") and ex.kind.has("en"), "%s: a kind in both languages" % id)
		var card: Dictionary = ex.card
		t.ok(str(card.status) in ["E", "R", "F"], "%s: the card has a status" % id)
		t.ok(card.reconstruction.has("cs") and card.reconstruction.has("en"), "%s: reconstruction in both languages" % id)
		t.ok(card.sources.size() >= 1, "%s: cites at least one source" % id)
		t.eq(_missing_bilingual(card.unknown), [], "%s: every unknown entry has cs and en" % id)
		var classes := {}
		for e in card.evidence:
			t.ok(str(e.get("class", "")) in ["E", "R", "F"], "%s: evidence has a class" % id)
			t.ok(e.text is Dictionary and e.text.has("cs") and e.text.has("en"), "%s: evidence text is bilingual" % id)
			classes[str(e.get("class", ""))] = true
			if str(e.get("class", "")) == "E":
				t.ok(RegEx.create_from_string(PAGE).search(str(e.text.cs)) != null, "%s: cs E claim carries a page" % id)
				t.ok(RegEx.create_from_string(PAGE).search(str(e.text.en)) != null, "%s: en E claim carries a page" % id)
		t.ok(classes.has("E"), "%s: the card separates E evidence" % id)
		if card.has("figures"):
			for fig in card.figures:
				t.eq(Card.figure_problems(fig), [] as Array[String], "%s: the figure is complete" % id)
				t.ok(str(fig.source.cs).contains("vlastní kresba") and str(fig.source.en).contains("our own"), "%s: the figure is our own drawing, not a restricted plan" % id)
				t.ok(str(fig.image.cs) != str(fig.image.en), "%s: each language has its own picture" % id)
		if card.has("detail"):
			with_detail.append(id)
			var detail: Dictionary = card.detail
			t.eq(ObjectView.validate(detail, id).size(), 0, "%s: the object-viewer record validates %s" % [id, ObjectView.validate(detail, id)])
			var ref := str(detail.model)
			t.ok(Catalogue.has_model(ref), "%s: the viewer model exists" % id)
			t.ok(ResourceLoader.exists(Catalogue.path(ref)), "%s: the viewer model imports" % id)
			var anchors := {}
			for n in Catalogue.model(ref).get("anchors", {}):
				anchors[n] = Catalogue.anchor(ref, n)
			for v in detail.views:
				t.ok(anchors.has(str(v.target.anchor)) and not anchors[str(v.target.anchor)].is_empty(), "%s: view %s aims at a readable anchor %s" % [id, v.id, v.target.anchor])
				t.ok(ObjectView.framing(detail, str(v.id), _positions(anchors)).size() > 0, "%s: view %s frames the model" % [id, v.id])
			var note_texts := []
			for n in detail.notes:
				note_texts.append(n.get("text", {}))
			t.eq(_missing_bilingual(note_texts), [], "%s: every viewer note is bilingual" % id)
			for lang in ["cs", "en"]:
				var c := Card.build_exhibit(ex, lang)
				t.ok(str(c.detail) != "", "%s (%s): the card offers the object viewer" % [id, lang])
				t.eq(c.detail, str(detail.button[lang]), "%s (%s): the button text comes from the detail" % [id, lang])

	t.ok(with_detail.size() >= 4, "at least four cards carry a 3D object in the object viewer (%d: %s)" % [with_detail.size(), ", ".join(PackedStringArray(with_detail))])
	for bad in FORBIDDEN_MODEL:
		for id in with_detail:
			var ex: Dictionary = Schema.load_json(DIR + id + ".json")
			t.ok(not str(ex.card.detail.model).contains(bad), "%s: no human-remains model in the viewer" % id)

	# the south-Bohemian card is context only: no claim of Řivnáč settlement there, and the Cham attribution is uncertain
	var south: Dictionary = Schema.load_json(DIR + "ene-south-bohemia.json")
	var scs := JSON.stringify(south).to_lower()
	t.ok(scs.contains("cham") and scs.contains("nejist"), "south Bohemia: the Cham attribution is named as uncertain (cs)")
	t.ok(scs.contains("uncertain") and scs.contains("does not claim"), "south Bohemia: the Cham attribution is named as uncertain (en)")
	t.ok(scs.contains("netvrdí řivnáčské osídlení") and scs.contains("does not claim řivnáč settlement"), "south Bohemia: no claim of Řivnáč settlement in the south")
	t.ok(not scs.contains("bylo řivnáčské osídlení") and not scs.contains("was řivnáč settlement"), "south Bohemia: no positive settlement claim")

	# the deposit and burial-adjacent cards are gated and hold no remains
	var deposit: Dictionary = Schema.load_json(DIR + "ene-jug-deposit.json")
	t.ok(JSON.stringify(deposit).to_lower().contains("gated"), "deposit: the card is gated")
	t.ok(not JSON.stringify(deposit).to_lower().contains("lebka") and not JSON.stringify(deposit).to_lower().contains("kostra"), "deposit: no human remains")

	quit(t.finish("ene_exhibits"))

func _positions(anchors: Dictionary) -> Dictionary:
	var out := {}
	for n in anchors:
		out[n] = anchors[n].pos
	return out
