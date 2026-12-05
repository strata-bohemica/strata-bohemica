extends SceneTree
## SB-146: the five SLAV craft cards. The three lived homesteads use grinding, pottery and pig herding;
## the unfinished house names building; oven is written as the fifth card and is not attached to a homestead
## in this version (the same arrangement as water in the ENE epoch, SB-207).
## Every card: schema, cs/en parity, E claims with a page, the G1 dress note, no digging/plough claim, and the
## props/anchors the scene will bind to.
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")

const DIR := "res://museum/data/crafts/early_slavic/"
const HOMESTEADS := "res://museum/data/homesteads/early_slavic/"
const EXPECTED := ["building", "grinding", "oven", "pig_herding", "pottery"]
const STAFFED := ["building", "grinding", "pig_herding", "pottery"]
const PAGE := "(?:s|p)\\.\\s*\\d+"
const FORBIDDEN := ["byl ustájen", "byli ustájeni", "stáj stála", "vůz jel", "jeli na koni", "orba byla", "pluh byl", "srp byl", "was stabled", "wagon was used", "rode a horse", "was ploughed", "plough was", "sickle was"]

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
	t.eq(seen, EXPECTED, "five SLAV craft cards: building, grinding, oven, pig_herding, pottery")

	# The epoch is deliberately not in the registry yet (SB-148 adds the transition and registration).
	var registry: Dictionary = Schema.load_json("res://museum/data/periods/index.json")
	t.ok(not (registry.get("epochs", []) as Array).has("early_slavic"),
		"the SLAV epoch is still outside the registry")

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
		t.ok(_card_words(craft.card, "cs") <= 240, "%s: cs card is at most 240 words (%d)" % [id, _card_words(craft.card, "cs")])
		t.ok(_card_words(craft.card, "en") <= 240, "%s: en card is at most 240 words (%d)" % [id, _card_words(craft.card, "en")])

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

		# G1: every card that shows a person says the dress is a reconstruction, not evidence.
		var card_text := JSON.stringify(craft.card).to_lower()
		t.ok(card_text.contains("oděv je rekonstrukce"), "%s: cs says the dress is a reconstruction" % id)
		t.ok(card_text.contains("dress is a reconstruction"), "%s: en says the dress is a reconstruction" % id)
		t.ok(not card_text.contains("březnice u bechyně") and not card_text.contains("breznice u bechyně"), "%s: no claim about Březnice u Bechyně" % id)
		for word in FORBIDDEN:
			t.ok(not card_text.contains(word), "%s: no positive claim of %s" % [id, word])
		# F3: a ploughing tool may only be shown with the explicit "unknown" label; these cards do not show ploughing.
		t.ok(not card_text.contains("orba") and not card_text.contains("ploughing"), "%s: no ploughing scene in this craft" % id)

		t.ok(Catalogue.has_model(str(craft.skin)), "%s: the skin exists in the catalogue" % id)
		t.ok(ResourceLoader.exists(Catalogue.path(str(craft.skin))), "%s: the skin imports" % id)
		var clips := Catalogue.clip_lengths(str(craft.skin))
		for key in ["enter", "exit"]:
			if craft.block.has(key) and str(craft.block[key]) != "":
				t.ok(clips.has(str(craft.block[key])), "%s: skin has clip %s" % [id, craft.block[key]])
		for e in craft.block.cycle:
			t.ok(clips.has(str(e[0])), "%s: skin has work clip %s" % [id, e[0]])
		var skin_scene: Node = (load(Catalogue.path(str(craft.skin))) as PackedScene).instantiate()
		var prop_ids := {}
		for prop in craft.props:
			t.ok(Catalogue.has_model(str(prop.asset)), "%s: prop %s exists" % [id, prop.asset])
			t.ok(ResourceLoader.exists(Catalogue.path(str(prop.asset))), "%s: prop %s imports" % [id, prop.asset])
			var node: Node = (load(Catalogue.path(str(prop.asset))) as PackedScene).instantiate()
			if prop.has("place"):
				var place: Dictionary = prop.place
				if place.has("at"):
					t.eq(place["at"].size(), 4, "%s: %s 'at' is [x, y, z, yaw]" % [id, prop.id])
				elif place.has("station"):
					t.ok(node.find_child(str(place.station), true, false) != null, "%s: %s has station node %s" % [id, prop.id, place.station])
				else:
					t.ok(prop_ids.has(str(place.on).trim_prefix("prop:")) or place.on == "skin", "%s: %s is placed on something defined earlier" % [id, prop.id])
			if prop.has("grip"):
				t.ok(node.find_child(str(prop.grip), true, false) != null, "%s: %s has grip node %s" % [id, prop.id, prop.grip])
			for rule in prop.get("held", []):
				t.ok(skin_scene.find_child(str(rule.node), true, false) != null, "%s: %s hand node %s exists on the skin" % [id, prop.id, rule.node])
				t.ok(clips.has(str(rule.clip)), "%s: %s held clip %s exists" % [id, prop.id, rule.clip])
			prop_ids[prop.id] = true
			node.free()
		skin_scene.free()

	# The four staffed/planned homesteads use the four attached cards; oven is the fifth, unattached for now.
	var used := []
	for i in range(1, 5):
		var hs: Dictionary = Schema.load_json(HOMESTEADS + "hs-%02d.json" % i)
		t.ok(STAFFED.has(str(hs.get("craft", ""))), "hs-%02d: its craft is one of the attached cards (%s)" % [i, hs.get("craft")])
		used.append(str(hs.get("craft", "")))
	used.sort()
	t.eq(used, STAFFED, "the four homesteads use four different attached cards")
	t.ok(not used.has("oven"), "oven is the fifth card, not attached to a homestead")

	quit(t.finish("slav_crafts"))
