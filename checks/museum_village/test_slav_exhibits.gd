extends SceneTree
## SB-153: the SLAV find cards (Skramníky house 6 and its oven, Štítary house 520 and its oven, the fill
## section, and the corner oven that stands in hs-01). No 3D pit and no new model: the section card uses the existing SLAV-HOUSE-002/house_fill_section.
## Each card has E/R/F, a page for every E claim and cs/en parity; the fill and the house cycle are marked as an
## interpretation (R).
const T = preload("res://checks/museum_village/t.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Card = preload("res://museum/core/card.gd")
const ObjectView = preload("res://museum/core/object_view.gd")

const DIR := "res://museum/data/exhibits/"
const PERIOD := "res://museum/data/periods/early_slavic.json"
const EXPECTED := ["slav-corner-oven", "slav-house-fill-section", "slav-skramniky-house-6", "slav-skramniky-oven-6", "slav-stitary-house-520", "slav-stitary-oven-520"]
const PAGE := "(?:s|p)\\.\\s*\\d+"
const SECTION_MODEL := "SLAV-HOUSE-002/house_fill_section"

func _missing_bilingual(entries: Array) -> Array:
	var missing := []
	for u in entries:
		if not (u is Dictionary and u.has("cs") and u.has("en")):
			missing.append(str(u))
	return missing

func _positions(anchors: Dictionary) -> Dictionary:
	var out := {}
	for n in anchors:
		out[n] = anchors[n].pos
	return out

func _init() -> void:
	var t := T.new()
	var period: Dictionary = Schema.load_json(PERIOD)
	var listed: Array = period.exhibits.duplicate()
	listed.sort()
	t.eq(listed, EXPECTED, "the SLAV manifest lists the six find cards")

	var seen := []
	for file in DirAccess.get_files_at(DIR):
		if file.ends_with(".json") and file.begins_with("slav-"):
			seen.append(file.get_basename())
	seen.sort()
	t.eq(seen, EXPECTED, "five SLAV exhibit files, and no other slav- files")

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
		var blob := JSON.stringify(card).to_lower()
		t.ok(not blob.contains("březnice u bechyně") and not blob.contains("breznice u bechyně"), "%s: no claim about Březnice u Bechyně" % id)
		if card.has("figures"):
			for fig in card.figures:
				t.eq(Card.figure_problems(fig), [] as Array[String], "%s: the figure is complete" % id)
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

	# The corner oven that stands in hs-01 keeps the device card of the former `oven` craft (SB-146 follow-up).
	var corner: Dictionary = Schema.load_json(DIR + "slav-corner-oven.json")
	t.ok(corner is Dictionary and not (corner as Dictionary).is_empty(), "corner oven: the card reads")
	if corner is Dictionary:
		t.eq(str(corner.get("id", "")), "slav-corner-oven", "corner oven: the card names itself")
		t.eq(_missing_bilingual(corner.card.unknown), [], "corner oven: every unknown is cs and en")
		t.ok(corner.card.evidence.size() >= 4, "corner oven: it carries the oven's evidence")
		var corner_text := JSON.stringify(corner.card).to_lower()
		for needle in ["roztok", "skramn", "60 × 40", "100–150"]:
			t.ok(corner_text.contains(needle), "corner oven: carries %s" % needle)

	# The four find cards carry the measured rows H3-H5 and H11; the section card carries H15.
	var h3: Dictionary = Schema.load_json(DIR + "slav-skramniky-house-6.json")
	var h3_text := JSON.stringify(h3.card).to_lower()
	for needle in ["312", "298", "26", "9,3"]:
		t.ok(h3_text.contains(needle), "Skramníky house 6: carries %s" % needle)
	var h11: Dictionary = Schema.load_json(DIR + "slav-skramniky-oven-6.json")
	var h11_text := JSON.stringify(h11.card).to_lower()
	for needle in ["60 × 60", "severovýchod", "ortorul"]:
		t.ok(h11_text.contains(needle), "Skramníky oven: carries %s" % needle)
	var h4: Dictionary = Schema.load_json(DIR + "slav-stitary-house-520.json")
	var h4_text := JSON.stringify(h4.card).to_lower()
	for needle in ["394", "366", "22", "640", "297", "288", "48"]:
		t.ok(h4_text.contains(needle), "Štítary house 520: carries %s" % needle)
	var h4_oven: Dictionary = Schema.load_json(DIR + "slav-stitary-oven-520.json")
	var h4_oven_text := JSON.stringify(h4_oven.card).to_lower()
	for needle in ["1,3", "1,1", "30"]:
		t.ok(h4_oven_text.contains(needle), "Štítary oven: carries %s" % needle)

	# The fill and the life cycle are explicitly an interpretation (R), not observation.
	var section = Schema.load_json(DIR + "slav-house-fill-section.json")
	t.ok(section is Dictionary, "fill section: the card reads")
	if not section is Dictionary:
		quit(t.finish("slav_exhibits"))
		return
	section = section as Dictionary
	t.eq(str(section.card.status), "R", "fill section: the card is a reconstruction")
	t.ok(str(section.card.reconstruction.cs).contains("výklad"), "fill section (cs): the sequence is called an interpretation")
	t.ok(str(section.card.reconstruction.en).contains("interpretation"), "fill section (en): the sequence is called an interpretation")
	var section_text := JSON.stringify(section.card).to_lower()
	for needle in ["p–g–c–b", "vrstva c", "vrstva b"]:
		t.ok(section_text.contains(needle), "fill section: carries %s" % needle)
	t.eq(with_detail, ["slav-house-fill-section"], "only the fill section carries a 3D model")
	t.eq(str(section.card.detail.model), SECTION_MODEL, "the section card uses the existing house_fill_section model")
	t.ok(not str(section.card.detail.model).begins_with("SLAV-HOUSE-002/house_state_"), "the section card does not open a 3D pit state")

	quit(t.finish("slav_exhibits"))
