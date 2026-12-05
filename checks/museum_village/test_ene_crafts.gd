extends SceneTree
## SB-207: the five ENE craft cards. The four staffed homesteads use stone, pottery, plough and herd; water is written
## as the fifth card but is not attached to a homestead in this version (the village has no water-carrier homestead yet).
## Checks: schema, cs/en parity, E claims with a page, the 120-word limit, no stabling/wagon/riding/cast-metal claim,
## the cards' forbidden subjects, and that the object-viewer anchors are readable for the ENE finds.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")

const DIR := "res://museum/data/crafts/eneolithic/"
const EXPECTED := ["herd", "plough", "pottery", "stone", "water"]
const STAFFED := ["herd", "plough", "pottery", "stone"]
const PAGE := "(?:s|p)\\.\\s*\\d+"
const FORBIDDEN := ["byl ustájen", "byli ustájeni", "stáj stála", "vůz jel", "jeli na koni", "lil kov", "odléval kov", "was stabled", "wagon was used", "rode a horse", "cast the metal"]

func _words(text: String) -> int:
	var n := 0
	for w in text.split(" ", false):
		var clean := w.strip_edges()
		for ch in [".", ",", ";", ":", "(", ")", "[", "]", "{", "}", "–", "—", "!", "?", "\""]:
			clean = clean.replace(ch, "")
		if clean != "":
			n += 1
	return n

func _card_words(card: Dictionary, lang: String) -> int:
	var n := _words(str(card.reconstruction[lang]))
	for e in card.evidence:
		n += _words(str(e.text[lang]))
	for u in card.unknown:
		n += _words(str(u[lang]))
	return n

func _missing_bilingual(entries: Array) -> Array:
	var missing := []
	for u in entries:
		if not (u is Dictionary and u.has("cs") and u.has("en")):
			missing.append(str(u))
	return missing

func _init() -> void:
	var t := T.new()
	var seen := []
	for file in DirAccess.get_files_at(DIR):
		if file.ends_with(".json"):
			seen.append(file.get_basename())
	seen.sort()
	t.eq(seen, EXPECTED, "five ENE craft cards: herd, plough, pottery, stone, water")

	for id in EXPECTED:
		var path: String = DIR + str(id) + ".json"
		var craft = Schema.load_json(path)
		t.ok(craft is Dictionary, "%s: the craft reads" % id)
		if not craft is Dictionary:
			continue
		craft = craft as Dictionary
		var errors := Schema.validate_craft(craft)
		t.eq(errors.size(), 0, "%s: the craft validates %s" % [id, errors])
		t.eq(str(craft.id), id, "%s: the id matches the file" % id)
		t.ok(str(craft.name.cs) != "" and str(craft.name.en) != "", "%s: a name in both languages" % id)
		t.eq(str(craft.card.status), "R", "%s: the card is a reconstruction" % id)
		t.ok(str(craft.card.reconstruction.cs) != "" and str(craft.card.reconstruction.en) != "", "%s: reconstruction in both languages" % id)
		t.eq(_missing_bilingual(craft.card.get("unknown", [])), [], "%s: every unknown entry has cs and en" % id)
		t.ok(craft.card.unknown.size() >= 1, "%s: says what is unknown" % id)
		t.ok(craft.card.sources.size() >= 2, "%s: cites at least two sources" % id)
		t.ok(_card_words(craft.card, "cs") <= 120, "%s: cs card is at most 120 words (%d)" % [id, _card_words(craft.card, "cs")])
		t.ok(_card_words(craft.card, "en") <= 120, "%s: en card is at most 120 words (%d)" % [id, _card_words(craft.card, "en")])
		var classes := {}
		for e in craft.card.evidence:
			classes[e["class"]] = true
			t.ok(e.text is Dictionary and e.text.has("cs") and e.text.has("en"), "%s: evidence text is bilingual" % id)
			if str(e["class"]) == "E":
				var cs: String = str(e.text.cs)
				var en: String = str(e.text.en)
				t.ok(RegEx.create_from_string(PAGE).search(cs) != null, "%s: cs E claim carries a page (%s)" % [id, cs])
				t.ok(RegEx.create_from_string(PAGE).search(en) != null, "%s: en E claim carries a page (%s)" % [id, en])
		t.ok(classes.has("E"), "%s: the card separates E evidence" % id)
		var blob := JSON.stringify(craft).to_lower()
		for word in FORBIDDEN:
			t.ok(not blob.contains(word), "%s: no positive claim of %s" % [id, word])
		t.ok(not blob.contains("březnice u bechyně") and not blob.contains("breznice u bechyně"), "%s: no claim about Březnice u Bechyně" % id)
		t.ok(not blob.contains("náramek") and not blob.contains("bracelet"), "%s: the N1 bracelet stays out of this card" % id)
		t.ok(Catalogue.has_model(str(craft.skin)), "%s: the skin exists in the catalogue" % id)
		t.ok(ResourceLoader.exists(Catalogue.path(str(craft.skin))), "%s: the skin imports" % id)
		var clips := Catalogue.clip_lengths(str(craft.skin))
		if craft.has("travel"):
			for key in ["walk", "enter", "exit"]:
				t.ok(clips.has(str(craft.travel[key])), "%s: skin has travel clip %s" % [id, craft.travel[key]])
		else:
			for e in craft.block.cycle:
				t.ok(clips.has(str(e[0])), "%s: skin has work clip %s" % [id, e[0]])
		var skin_scene: Node = (load(Catalogue.path(str(craft.skin))) as PackedScene).instantiate()
		for prop in craft.props:
			t.ok(Catalogue.has_model(str(prop.asset)), "%s: prop %s exists" % [id, prop.asset])
			t.ok(ResourceLoader.exists(Catalogue.path(str(prop.asset))), "%s: prop %s imports" % [id, prop.asset])
			var node: Node = (load(Catalogue.path(str(prop.asset))) as PackedScene).instantiate()
			if prop.has("place") and prop.place.has("at"):
				t.eq(prop.place["at"].size(), 4, "%s: %s 'at' is [x, y, z, yaw]" % [id, prop.id])
			if prop.has("grip"):
				t.ok(node.find_child(str(prop.grip), true, false) != null, "%s: %s has grip node %s" % [id, prop.id, prop.grip])
			for rule in prop.get("held", []):
				t.ok(skin_scene.find_child(str(rule.node), true, false) != null, "%s: %s hand node %s exists on the skin" % [id, prop.id, rule.node])
				t.ok(clips.has(str(rule.clip)), "%s: %s held clip %s exists" % [id, prop.id, rule.clip])
			node.free()
		skin_scene.free()

	# the four staffed homesteads use four different cards; water is the fifth, not staffed in this version
	var period: Dictionary = Schema.load_json("res://museum/data/periods/eneolithic.json")
	t.eq(period.homesteads.size(), 4, "the ENE manifest lists four homesteads")
	for hs_id in period.homesteads:
		var hs: Dictionary = Schema.load_json("res://museum/data/homesteads/eneolithic/%s.json" % hs_id)
		t.ok(STAFFED.has(str(hs.craft)), "%s: its craft is one of the staffed cards" % hs_id)
	t.ok(STAFFED.size() == 4 and not STAFFED.has("water"), "water is the fifth card, not attached to a homestead")

	# Catalogue.anchor reads a model-root anchor (frame local) but still refuses a bone-local one (SB-224)
	for ref in ["ENE-POTTERY-001/jug_lunata_large", "ENE-TOOLKIT-001/axe_spilite_hafted", "ENE-HOUSE-001/sunken_4x4"]:
		t.ok(not Catalogue.anchor(ref, "grip" if not ref.begins_with("ENE-HOUSE") else "entry").is_empty(), "%s: the model-root anchor is readable" % ref)
	t.ok(Catalogue.anchor("ENE-ADORN-001/bone_disc_1hole", "origin").is_empty(), "a bone-local anchor is still refused")
	t.ok(Catalogue.anchor("HAL-PERSON-001/person_hal_a", "carry_anchor").is_empty(), "control: a bone-local person anchor is still refused")

	quit(t.finish("ene_crafts"))
