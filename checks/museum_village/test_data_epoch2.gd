extends SceneTree
## Level 2: data for Epoch 2 (Hallstatt C).
## Verifies that hallstatt_c schema, houses, platforms, paths and terrain platform levels validate cleanly.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Schema = preload("res://museum/core/schema.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const BarrowView = preload("res://museum/view/barrow_view.gd")

func _init() -> void:
	var t := T.new()
	var all := Fixture.load_all(self, "hallstatt_c")
	t.eq(all.errors.size(), 0, "hallstatt_c loads without error %s" % [all.errors])
	var village: Dictionary = all.village
	var terrain = all.terrain
	var houses: Array = village.houses
	t.eq(houses.size(), 5, "epoch 2 has 5 dispersed houses as decided")

	# Verify each house has an honest note or label with E/R/F class
	t.ok(str(village.note).contains("(F)"), "village note carries class F")
	t.ok(village.has("abandoned_platforms"), "village has abandoned_platforms list")
	t.eq(village.abandoned_platforms.size(), 7, "7 former platforms from epoch 1 remain as traces (F)")

	# Verify platforms are on level ground
	for h in houses:
		var p := Vector2(h.pos[0], h.pos[1])
		var tag := "house %d (orig %d)" % [int(h.id), int(h.orig_house_id)]
		t.ok(terrain.spread_in_circle(p.x, p.y, 3.0) < 0.35, "%s stands on level floor" % tag)
		t.ok(terrain.height_at(p.x, p.y) > 0.0, "%s has positive height" % tag)

	# Verify former platforms
	for p_info in village.abandoned_platforms:
		var p := Vector2(p_info.pos[0], p_info.pos[1])
		t.ok(str(p_info.note).contains("třída F"), "former platform note carries class F")
		t.ok(terrain.spread_in_circle(p.x, p.y, 3.0) < 0.35, "former platform orig %d is level" % int(p_info.orig_house_id))

	# Verify homesteads
	var homesteads := Fixture.all_homesteads("hallstatt_c")
	t.eq(homesteads.size(), 5, "5 homestead files in hallstatt_c")
	for hid in homesteads:
		var hs: Dictionary = homesteads[hid]
		var n_str: String = str(hs.get("note", ""))
		t.ok(n_str.contains("(F)") or n_str.contains(" F"), "homestead hs-%02d note carries class F (got: %s)" % [hid, n_str])
		t.ok(hs.name.has("cs") and hs.name.has("en"), "hs-%02d has names in cs and en" % hid)
		t.ok(Catalogue.has_model(hs.house.model), "hs-%02d house model exists" % hid)

	# Verify manifest
	var period: Dictionary = all.period
	t.eq(period.id, "hallstatt_c", "manifest id is hallstatt_c")
	t.ok(str(period.note).contains("(F)"), "manifest note carries class F")
	t.ok(period.has("transition"), "manifest has transition block")
	t.eq(period.transition.get("class"), "F", "transition has class F")


	# Paths go round the houses (same check as test_terrain, for the 5 Ha C houses),
	# using the model that HomesteadView actually renders, not the bronze_late alternation rule.
	const PATH_MARGIN := 0.5
	for h in houses:
		var hid := int(h.id)
		var asset_id := str(all.occupied[hid].homestead.house.model).split("/")[0]
		var half := Fixture.wall_half(asset_id)
		t.ok(half.x > 0.0 and half.y > 0.0, "house %d: walls found for %s (%s)" % [hid, asset_id, half])
		var walls := Fixture.footprint(h, half + Vector2(PATH_MARGIN, PATH_MARGIN))
		var crossed := 0
		for path in village.paths:
			for k in range(path.size() - 1):
				if Fixture.seg_poly_dist(Vector2(path[k][0], path[k][1]), Vector2(path[k + 1][0], path[k + 1][1]), walls) <= 0.0:
					crossed += 1
		t.eq(crossed, 0, "house %d: no path segment enters its %s walls (+%.1f m)" % [hid, asset_id, PATH_MARGIN])

	# The 7 abandoned platforms are exactly the epoch-1 houses not reused, at their original positions.
	var old: Dictionary = Fixture.load_all(self, "bronze_late").village
	var old_pos := {}
	for h in old.houses:
		old_pos[int(h.id)] = h.pos
	var reused := {}
	for h in houses:
		reused[int(h.orig_house_id)] = true
	var abandoned := {}
	for p_info in village.abandoned_platforms:
		var oid := int(p_info.orig_house_id)
		abandoned[oid] = true
		if not old_pos.has(oid):
			t.ok(false, "abandoned platform %d is not an epoch-1 house" % oid)
			continue
		t.ok(Vector2(p_info.pos[0], p_info.pos[1]).distance_to(Vector2(old_pos[oid][0], old_pos[oid][1])) < 0.01, "abandoned platform %d keeps its epoch-1 position" % oid)
	for id in old_pos:
		t.ok(reused.has(id) or abandoned.has(id), "epoch-1 house %d is either reused or an abandoned platform" % id)
	t.eq(reused.size() + abandoned.size(), old_pos.size(), "reused + abandoned covers every epoch-1 house once")

	# The real bronze_late -> hallstatt_c transition is a function and carries the destination text.
	var a := Fixture.load_all(self, "bronze_late")
	var st := Epoch.transition_state(Epoch.describe(a), Epoch.describe(all), 0.5, 11)
	t.eq(st.houses.size(), 12 + 5, "the real transition lists 12 old and 5 new houses")
	var text: Dictionary = st.get("text", {})
	t.ok(str(text.get("cs", "")) != "" and str(text.get("en", "")) != "", "the real transition carries the destination epoch's text in cs and en")


	# SB-076: the Ha C houses use the new Hradiště-type HOUSE-006, not the reused LBA houses.
	for h in houses:
		var hs: Dictionary = all.occupied[int(h.id)].homestead
		t.ok(str(hs.house.model).begins_with("HOUSE-006/"), "house %d uses HOUSE-006 (%s)" % [int(h.id), hs.house.model])
		t.ok(Catalogue.has_model(str(hs.house.model)), "house %d model exists in the catalogue" % int(h.id))
		var bed_c := Vector2(float(hs.bed.pos[0]), float(hs.bed.pos[2]))
		var bed_half := Vector2(1.025, 0.41)       # SLEEP-001/bed_straw, measured
		var door := Catalogue.anchor(str(hs.house.model), "door_inside")
		var door_p := Vector2(float(door.pos.x), float(door.pos.z))
		t.ok(absf(bed_c.x - door_p.x) > bed_half.x or absf(bed_c.y - door_p.y) > bed_half.y, "house %d bed does not block the door path" % int(h.id))
		t.ok(bed_c.x - bed_half.x >= 0.5 + 0.5 and bed_c.x + bed_half.x <= 4.2 - 0.05, "house %d bed stays in the south room east of the partition" % int(h.id))
		t.ok(absf(bed_c.y) + bed_half.y <= 2.35 - 0.05, "house %d bed stays inside the long walls" % int(h.id))

	# SB-078: the walkers are the Hallstatt person; the craft and sleeping poses remain the documented fallback.
	for h in houses:
		var hs: Dictionary = all.occupied[int(h.id)].homestead
		t.ok(str(hs.walker).begins_with("HAL-PERSON-001/"), "house %d walker is HAL-PERSON-001 (%s)" % [int(h.id), hs.walker])
		t.ok(Catalogue.clip_lengths(str(hs.walker)).has("walk"), "house %d walker has the walk clip" % int(h.id))
		t.eq(str(hs.sleeper), "SLEEP-001/person_sleep", "house %d keeps the sleeping fallback (documented)" % int(h.id))

	# SB-078: the Hallstatt person is on the PERSON r002 rig, with the generic clips the museum uses for walking and rest.
	var person: Dictionary = { }
	for h in houses:
		var hs: Dictionary = all.occupied[int(h.id)].homestead
		person = Schema.load_json("res://assets/HAL-PERSON-001/r001/asset.json")
		for clip in ["walk", "idle", "rest", "work", "carry_walk"]:
			t.ok(Catalogue.clip_lengths(str(hs.walker)).has(clip), "HAL-PERSON walker has the %s clip" % clip)
		t.ok(Catalogue.model(str(hs.walker)).get("anchors", {}).has("carry_anchor"), "HAL-PERSON walker keeps the carry anchor in its data")
		var contacts: Dictionary = person.get("contacts", {})
		var worst: Dictionary = contacts.get("garment_crossing_worst_mm", {})
		t.ok(not worst.is_empty(), "HAL-PERSON has measured garment contacts")
		for variant in worst:
			for key in worst[variant]:
				if key.contains("_mm") or key.contains("t_s"):
					continue
				t.ok(float(worst[variant][key]) <= 0.0, "HAL-PERSON %s: %s has no garment crossing (%.3f mm)" % [variant, key, float(worst[variant][key])])
		break

	# SB-079: the burial landscape is a class-F memory layer, inside the terrain and within the South Bohemian limits.
	t.eq(str(village.get("memory_class", "")), "F", "the whole memory layer is class F")
	var barrows: Array = village.get("barrows", [])
	t.eq(barrows.size(), 2, "the Ha C village has two barrows (a memory layer)")
	for b in barrows:
		t.ok(str(b.note).contains("(F)"), "barrow note carries class (F)")
		t.ok(float(b.diameter_m) >= 4.0 and float(b.diameter_m) <= 20.0, "barrow diameter is within 4-20 m (%.1f m)" % float(b.diameter_m))
		t.ok(float(b.height_m) >= 0.5 and float(b.height_m) <= 2.0, "barrow height is within 0.5-2 m (%.2f m)" % float(b.height_m))
		t.ok(Vector2(b.pos[0], b.pos[1]).length() <= float(village.disc_radius_m), "barrow lies on the terrain disc")
		var radius := float(b.diameter_m) * 0.5
		var heights := []
		for ang in range(0, 360, 30):
			for rr in [0.0, radius * 0.5, radius]:
				heights.append(terrain.height_at(float(b.pos[0]) + cos(deg_to_rad(ang)) * rr, float(b.pos[1]) + sin(deg_to_rad(ang)) * rr))
		t.ok(float(heights.max()) - float(heights.min()) < 1.5, "barrow at %s sits on ground flat enough for a visible dome (spread %.2f m)" % [b.pos, float(heights.max()) - float(heights.min())])
		var path_gap := INF
		for path in village.paths:
			for i in range(path.size() - 1):
				var pa := Vector2(path[i][0], path[i][1])
				var pb := Vector2(path[i + 1][0], path[i + 1][1])
				path_gap = minf(path_gap, Geometry2D.get_closest_point_to_segment(Vector2(b.pos[0], b.pos[1]), pa, pb).distance_to(Vector2(b.pos[0], b.pos[1])))
		t.ok(path_gap > radius + 1.0, "barrow keeps clear of the paths (%.1f m for radius %.1f)" % [path_gap, radius])
		for h in houses:
			t.ok(Vector2(b.pos[0], b.pos[1]).distance_to(Vector2(h.pos[0], h.pos[1])) > 12.0, "barrow stays clear of house %d" % int(h.id))
		var bv := BarrowView.new()
		bv.build(terrain, b)
		t.ok(bv.mound != null and bv.stones.size() == int(b.get("stones", 12)), "barrow view builds its dome and %d stones" % int(b.get("stones", 12)))
		for stone in bv.stones:
			var rr := Vector2(stone.position.x, stone.position.z).length()
			t.ok(rr >= radius * 0.95 and rr <= radius * 1.10, "barrow stone sits at the foot of the dome")
			t.ok(stone.position.y <= float(b.height_m) * 0.3, "barrow stone is not stranded on top of the dome")
		t.eq(bv.stele != null, bool(b.get("stele", false)), "barrow stele follows the data")
		if bv.stele != null:
			var sr := Vector2(bv.stele.position.x, bv.stele.position.z).length()
			t.ok(bv.stele.position.y > bv.surface_y(sr), "barrow stele rises above the dome")
		bv.free()

	# SB-079: every abandoned platform carries a decayed/overgrown LBA house state from HAL-INTERVAL-001.
	var seen_states := {}
	for p_info in village.abandoned_platforms:
		var state := str(p_info.get("state", ""))
		t.ok(state in ["roof_in", "walls_down", "grassed"], "abandoned platform %d has a known state (%s)" % [int(p_info.orig_house_id), state])
		seen_states[state] = true
		t.ok(Catalogue.has_model(str(p_info.get("state_asset", ""))), "abandoned platform has its interval asset")
		var old_house := {}
		for eh in Fixture.load_all(self, "bronze_late").village.houses:
			if int(eh.id) == int(p_info.orig_house_id):
				old_house = eh
		t.ok(not old_house.is_empty() and absf(float(p_info.get("yaw_deg", 0.0)) - float(old_house.yaw_deg)) < 1e-6, "trace keeps the orientation of epoch-1 house %d" % int(p_info.orig_house_id))
	t.eq(seen_states.size() >= 3, true, "the platform states include roof_in, walls_down and grassed")
	var st_scene: Node = Catalogue.instantiate("HAL-INTERVAL-001/hal_interval_lbahouse_states")
	for node_name in ["State_Grassed", "State_RoofIn", "State_WallsDown", "State_LBAHouse"]:
		t.ok(st_scene.find_child(node_name, true, false) != null, "interval asset has %s" % node_name)
	st_scene.free()

	# SB-077: the woodworking craft holds the imported iron axe, by its grip anchor, in the chop clips.
	# Mesh contact is measured in the asset's own checks (asset.json hand_fit_contact / checks/contact_check.json):
	# axe_winged_iron closest 0.0002 m, max hand depth inside the tool 0.012 m, with the same BRONZE-001 grip convention.
	var wood: Dictionary = {}
	for hid in all.occupied:
		if str(all.occupied[hid].craft.id) == "woodworking":
			wood = all.occupied[hid].craft
	t.ok(not wood.is_empty(), "epoch 2 has a woodworking craft")
	if not wood.is_empty():
		var axe: Dictionary = {}
		for p in wood.props:
			if str(p.id) == "axe":
				axe = p
		t.eq(str(axe.get("asset", "")), "HAL-IRON-001/axe_winged_iron", "woodworking holds the imported iron axe")
		t.eq(str(axe.get("grip", "")), "grip", "the iron axe is attached via its GLB grip node")
		var assets: Dictionary = Schema.load_json("res://museum/data/assets.json")
		var m: Dictionary = (assets.get("HAL-IRON-001", {}) as Dictionary).get("models", {}).get("axe_winged_iron", {})
		t.ok(m.has("anchors") and (m.anchors as Dictionary).has("grip"), "assets.json has the iron axe grip anchor")
		for tool in ["axe_socketed_iron", "axe_winged_iron", "chisel_iron", "knife_iron_short", "sickle_knife"]:
			t.ok((assets.get("HAL-IRON-001", {}) as Dictionary).get("models", {}).has(tool), "HAL-IRON-001 has %s" % tool)
		var prov := FileAccess.get_file_as_string("res://assets/HAL-IRON-001/r001/PROVENANCE.md")
		t.ok(prov.contains("analogy (R)") and prov.contains("South Bohemian"), "the iron tools are relabelled as a South Bohemian analogy (R)")
		var clips := []
		for r in axe.get("held", []):
			clips.append(str(r.get("clip", "")))
		t.ok(clips.has("chop"), "the axe is held during the chop clip")
		t.eq(str((axe.get("held", [{}])[0]).get("node", "")), "axe_hold", "the axe is held at the axe_hold hand node")

	quit(t.finish("data_epoch2"))
