extends SceneTree
## (SB-099) Optional person variants in every epoch: child, elder and a child at play. The data is valid for every
## period manifest (registered or planned), the assets exist, each cycle divides the day, and the view puts them on
## the ground and poses them as a pure function of time. A draft epoch's empty village (T0) may have none yet: its people
## come with its homesteads, and once it leaves the draft list the check applies to it again.

const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Animals = preload("res://museum/core/animals.gd")
const VillageView = preload("res://museum/view/village_view.gd")
const DATA := "res://museum/data/"

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var periods := _periods()
	var drafts: Array = preload("res://museum/app/village_loader.gd").registry().get("draft", [])
	t.ok(periods.size() >= 4, "period manifests found (%d)" % periods.size())
	for period in periods:
		var epoch := str(period.id)
		var village = Schema.load_json(DATA + str(period.village.layout))
		t.ok(village is Dictionary, "%s: village loads" % epoch)
		if not (village is Dictionary):
			continue
		var errors := Schema.validate_village(village, float(period.day_length_s))
		t.eq(errors.size(), 0, "%s: village with people validates (%s)" % [epoch, ", ".join(errors)])
		var people: Array = village.get("people", [])
		if people.is_empty() and drafts.has(epoch):
			# T0: a draft's empty village gets its people with its homesteads (T2); it may not leave the draft list without them
			print("people: %s is a draft without people yet (T0), skipped" % epoch)
			continue
		t.ok(people.size() >= 2, "%s: optional people are present (%d)" % [epoch, people.size()])
		var kinds := {}
		for p in people:
			var ref := str(p.asset)
			t.ok(Catalogue.has_model(ref), "%s: person asset %s is imported" % [epoch, ref])
			var lengths := Catalogue.clip_lengths(ref)
			t.ok(lengths.size() > 0, "%s: %s has clips" % [epoch, ref])
			var pose_a: Dictionary = Animals.pose_at(p, 123.4, lengths)
			var pose_b: Dictionary = Animals.pose_at(p, 123.4, lengths)
			t.eq(str(pose_a), str(pose_b), "%s: %s is a pure function of time" % [epoch, ref])
			t.ok(str(pose_a.clip) != "", "%s: %s gets a clip" % [epoch, ref])
			kinds[str(ref).split("/")[1]] = true
		t.ok(kinds.has("person_child"), "%s: a child is present" % epoch)
		t.ok(kinds.has("person_elder"), "%s: an elder is present" % epoch)
	# The view for the registered epochs: every person on the ground, posed, and different a second later.
	for epoch in ["bronze_late", "hallstatt_c"]:
		var all := Fixture.load_all(self, epoch)
		var view := VillageView.new()
		root.add_child(view)
		view.build(all.village, all.terrain, all.occupied, all.pending)
		t.eq(view.people.size(), (all.village.get("people", []) as Array).size(), "%s: the view builds every optional person" % epoch)
		view.apply(0.0, 0.0, false)
		var before := {}
		for p in view.people:
			var pos: Vector3 = p.root.position
			var ground: float = all.terrain.height_at(pos.x, pos.z)
			t.ok(absf(pos.y - ground) < 1e-4, "%s: %s stands on the ground" % [epoch, str(p.def.asset)])
			before[str(p.def.asset)] = str(p.driver.player.current_animation) + ":" + str(p.driver.player.current_animation_position)
		view.apply(10.0, 0.0, false)
		var changed := 0
		for p in view.people:
			var now := str(p.driver.player.current_animation) + ":" + str(p.driver.player.current_animation_position)
			if now != str(before[str(p.def.asset)]):
				changed += 1
		t.ok(changed >= 2, "%s: the optional people are posed by the time (%d changed)" % [epoch, changed])
		view.free()
	quit(t.finish("people"))

## Every period manifest, registered or planned: the same files the loader reads.
func _periods() -> Array:
	var out := []
	for file in DirAccess.get_files_at(DATA + "periods"):
		if not file.ends_with(".json") or file == "index.json":
			continue
		var d = Schema.load_json(DATA + "periods/" + file)
		if d is Dictionary and d.has("village"):
			out.append(d)
	return out
