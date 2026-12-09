extends SceneTree
## SB-144: the SLAV village on its own (not in the registry yet). Three lived houses and one house under
## construction within ~40 m, three refuse pits of older houses, sunken rectangular cuts in the shared terrain,
## paths that miss the houses, a mixed oak/pine/birch/aspen/scrub wood and three fields with crop patches.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Terrain = preload("res://museum/core/terrain.gd")
const PERIOD := "res://museum/data/periods/early_slavic.json"
const VILLAGE := "res://museum/data/villages/early_slavic.json"
const TERRAIN := "res://museum/data/villages/early_slavic-terrain.json"
const BASE_TERRAIN := "res://museum/data/landscape/twin_crowns.json"
const HOMESTEADS := "res://museum/data/homesteads/early_slavic/"
const FULL_HOUSES := {1: "SLAV-HOUSE-001/house_297x288", 2: "SLAV-HOUSE-001/house_312x298", 3: "SLAV-HOUSE-001/house_394x366"}
const CONSTRUCTION := "SLAV-HOUSE-002/house_state_frame"
const PIT_HALF := {1: Vector2(1.485, 1.44), 2: Vector2(1.56, 1.49), 3: Vector2(1.97, 1.83), 4: Vector2(1.56, 1.49)}
const TREE_KINDS := ["oak_summer", "tree_pine_mature", "tree_birch_mature", "tree_aspen_young", "scrub_birch_hazel"]

func _init() -> void:
	var t := T.new()
	var period = Schema.load_json(PERIOD)
	var v = preload("res://museum/app/village_loader.gd").load_all("early_slavic").village
	var td = Schema.load_json(BASE_TERRAIN)
	td["cuts"] = v.cuts
	var base_td = Schema.load_json(BASE_TERRAIN)
	t.ok(period is Dictionary and period.id == "early_slavic", "the SLAV period manifest reads")
	t.ok(v is Dictionary and not (v as Dictionary).is_empty(), "the SLAV village reads")
	t.ok(td is Dictionary and not (td as Dictionary).is_empty(), "the SLAV terrain reads")
	if not (period is Dictionary) or not (v is Dictionary) or not (td is Dictionary):
		quit(t.finish("slav_village"))
		return
	period = period as Dictionary
	v = v as Dictionary
	td = td as Dictionary
	t.eq(Schema.validate_village(v, float(period.day_length_s)).size(), 0, "the SLAV village validates %s" % [Schema.validate_village(v, float(period.day_length_s))])
	t.eq(Schema.validate_terrain(td).size(), 0, "the SLAV terrain validates %s" % [Schema.validate_terrain(td)])
	t.eq(str(period.village.terrain), "landscape/twin_crowns.json", "the manifest points at the shared terrain")
	t.eq((period.homesteads as Array).size(), 4, "the manifest lists four homesteads")
	t.ok(str(v.note).contains("F"), "the village note carries class F")
	t.eq(str(v.memory_class), "F", "the refuse pits are a class-F memory layer")

	# Three lived houses and one under construction, inside about 40 m of each other.
	var houses: Array = v.houses
	t.eq(houses.size(), 4, "four houses")
	var construction := 0
	var centre := Vector2.ZERO
	for h in houses:
		centre += Vector2(float(h.pos[0]), float(h.pos[1]))
		t.ok(str(h.get("class", "")) == "F", "house %d is marked F" % int(h.id))
		if bool(h.get("construction", false)):
			construction += 1
	centre /= 4.0
	var far := 0.0
	for h in houses:
		far = maxf(far, centre.distance_to(Vector2(float(h.pos[0]), float(h.pos[1]))))
	t.ok(far <= 40.0, "all four houses lie within %.1f m of their centre (<= 40 m)" % far)
	t.eq(construction, 1, "one house is under construction")
	t.eq((v.abandoned_platforms as Array).size(), 3, "three refuse pits of older houses")
	for p in v.abandoned_platforms:
		t.eq(str(p.state), "refuse", "the old-house trace is a refuse pit")
		t.eq(str(p.state_asset), "SLAV-HOUSE-002/house_state_refuse", "the refuse pit uses the SLAV refuse state")
		t.ok(str(p.note).contains("F"), "the refuse pit is marked F")
		t.ok(Catalogue.has_model(str(p.state_asset)), "the refuse model is imported")

	# The sunken cuts are the models' own terrain contracts.
	var terrain = Terrain.from_dict(td)
	var base = Terrain.from_dict(base_td)
	var cuts: Array = td.get("cuts", [])
	t.eq(cuts.size(), 7, "seven terrain cuts: four houses and three pits")
	for h in houses:
		var id := int(h.id)
		var p := Vector2(float(h.pos[0]), float(h.pos[1]))
		var depth := 0.60
		var cut := _cut_at(cuts, p, float(h.yaw_deg), depth)
		t.ok(not cut.is_empty(), "house %d has a 0.60 m rectangular cut at its place and turning" % id)
		if cut.is_empty():
			continue
		var half := Vector2(float(cut.half_extents_m[0]), float(cut.half_extents_m[1]))
		t.ok((half - (PIT_HALF[id] as Vector2)).length() < 0.02, "house %d cut is the model's pit %.2f x %.2f m" % [id, half.x * 2.0, half.y * 2.0])
		t.eq(str(cut.shape), "rect", "house %d cut is a rectangle" % id)
		t.ok(absf(terrain.height_at(p.x, p.y) - (base.height_at(p.x, p.y) - depth)) < 1e-4, "house %d ground is lowered by the full depth" % id)
		t.ok(absf(float(h.y) - terrain.height_at(p.x, p.y)) < 0.03, "house %d y is the cut floor" % id)
		t.ok(absf(float(h.root_y) - base.height_at(p.x, p.y)) < 0.03, "house %d model root stays on the pre-cut ground" % id)
	for p in v.abandoned_platforms:
		var q := Vector2(float(p.pos[0]), float(p.pos[1]))
		var cut := _cut_at(cuts, q, float(p.yaw_deg), 0.15)
		t.ok(not cut.is_empty(), "refuse pit at (%.1f, %.1f) has a 0.15 m cut" % [q.x, q.y])
		if cut.is_empty():
			continue
		t.ok(absf(terrain.height_at(q.x, q.y) - (base.height_at(q.x, q.y) - 0.15)) < 1e-4, "refuse pit ground is lowered by 0.15 m")
		t.ok(absf(float(p.root_y) - base.height_at(q.x, q.y)) < 0.03, "refuse model root stays on the pre-cut ground")
	# Outside every cut the shared terrain is untouched.
	for c in cuts:
		var q := Vector2(float(c.x), float(c.z))
		var far_p := q + Vector2(12.0, 12.0)
		t.ok(absf(terrain.height_at(far_p.x, far_p.y) - base.height_at(far_p.x, far_p.y)) < 1e-6, "the ground 12 m off cut (%.1f, %.1f) is unchanged" % [q.x, q.y])
	# A synthetic cut must change the field: the guard is not vacuous.
	var carved: Dictionary = base_td.duplicate(true)
	carved["cuts"] = [{"shape": "rect", "x": 0.0, "z": 0.0, "half_extents_m": [1.0, 1.0], "yaw_deg": 0.0, "edge_m": 0.5, "depth_m": 0.6}]
	t.ok(absf(Terrain.from_dict(carved).height_at(0.0, 0.0) - (base.height_at(0.0, 0.0) - 0.6)) < 1e-4, "control: a rectangle cut lowers the ground")

	# Paths miss the real house envelopes grown by 0.5 m.
	var half_of := {}
	for h in houses:
		var id := int(h.id)
		var hs = Schema.load_json(HOMESTEADS + "hs-%02d.json" % id)
		if not (hs is Dictionary):
			continue
		half_of[id] = Fixture.house_half(str(hs.house.model))
		t.ok((half_of[id] as Vector2).x > 2.0 and (half_of[id] as Vector2).y > 3.0, "house %d model has an envelope" % id)
	t.ok(not _paths_cross_houses(v.paths, houses, half_of), "no path segment enters a house envelope grown by 0.5 m")
	var broken := [{"points": [[houses[0].pos[0] - 10, houses[0].pos[1]], [houses[0].pos[0] + 10, houses[0].pos[1]]]}]
	t.ok(_paths_cross_houses(broken, houses, half_of), "control: a path through the terrace is caught")
	t.ok((v.paths as Array).size() >= 4, "the village has paths")
	t.eq(str(v.get("path_kit", "")), "SLAV-HAMLET-001/path_segments", "the path kit is named (drawn as a ribbon in v1)")
	t.ok(Catalogue.has_model(str(v.path_kit)), "the path kit is imported")

	# Trees: the SLAV mix, clear of houses, stream and fields.
	var kinds := {}
	for tr in v.trees:
		kinds[str(tr.kind)] = true
	for kind in TREE_KINDS:
		t.ok(kinds.has(kind), "the wood has %s" % kind)
		t.ok(Catalogue.has_model("VEG-001/%s" % kind) or Catalogue.has_model(str(_tree_asset(v.trees, kind))), "the catalogue knows %s" % kind)
	# A forest of only oaks is rejected by the same check.
	t.ok(not _has_all_kinds([{"kind": "oak_summer"}]), "control: a wood without the SLAV kinds is caught")
	for tr in v.trees:
		var q := Vector2(float(tr.pos[0]), float(tr.pos[1]))
		var ref := str(tr.get("asset", "VEG-001/%s" % tr.kind))
		t.ok(Catalogue.has_model(ref) and ResourceLoader.exists(Catalogue.path(ref)), "tree %s imports" % ref)
		t.ok(q.length() < float(v.disc_radius_m), "tree stays inside the disc")
		var near_house := INF
		for h in houses:
			near_house = minf(near_house, q.distance_to(Vector2(float(h.pos[0]), float(h.pos[1]))))
		t.ok(near_house > 9.5, "tree keeps 9.5 m from houses (%.1f m)" % near_house)
		var near_roof := INF
		for h in houses:
			var id := int(h.id)
			near_roof = minf(near_roof, Fixture.poly_dist(Fixture.footprint(h, half_of[id]), q))
		t.ok(near_roof > 4.0, "tree keeps clear of the roofs (%.1f m)" % near_roof)
		var d_stream := INF
		for k in range((v.stream.points as Array).size() - 1):
			var a := Vector2(float(v.stream.points[k][0]), float(v.stream.points[k][1]))
			var b := Vector2(float(v.stream.points[k + 1][0]), float(v.stream.points[k + 1][1]))
			d_stream = minf(d_stream, Geometry2D.get_closest_point_to_segment(q, a, b).distance_to(q))
		t.ok(d_stream > 5.5, "tree keeps clear of the stream (%.1f m)" % d_stream)
		for poly in v.fields:
			var pv := PackedVector2Array()
			for pt in poly:
				pv.append(Vector2(float(pt[0]), float(pt[1])))
			t.ok(not Geometry2D.is_point_in_polygon(q, pv), "tree is not in a field")
		t.ok(terrain.slope_deg_at(q.x, q.y) < 24.0, "tree stands on ground it can grow on (%.1f deg)" % terrain.slope_deg_at(q.x, q.y))

	# Three fields with small crop patches, no plough.
	t.eq((v.fields as Array).size(), 3, "three fields keep the museum outlines")
	t.eq((v.crop_patches as Array).size(), 5, "five crop patches")
	for patch in v.crop_patches:
		var ref := str(patch.asset)
		t.ok(Catalogue.has_model(ref) and ResourceLoader.exists(Catalogue.path(ref)), "crop patch %s imports" % ref)
		var q := Vector2(float(patch.pos[0]), float(patch.pos[1]))
		var in_field := false
		for poly in v.fields:
			var pv := PackedVector2Array()
			for pt in poly:
				pv.append(Vector2(float(pt[0]), float(pt[1])))
			in_field = in_field or Geometry2D.is_point_in_polygon(q, pv)
		t.ok(in_field, "crop patch %s stands in a field" % ref)
		t.ok(str(patch.get("class", "")) in ["E", "R", "F"], "crop patch %s carries a class" % ref)
	t.ok(not JSON.stringify(v).contains("ARD-001"), "the ard is not used by the SLAV village")

	# Optional people: child, elder, child at play, each cycle dividing the day.
	var kinds_people := {}
	for p in v.people:
		var ref := str(p.asset)
		kinds_people[ref.split("/")[1]] = true
		t.ok(Catalogue.has_model(ref), "person %s imports" % ref)
	t.ok(kinds_people.has("person_child"), "a child is present")
	t.ok(kinds_people.has("person_elder"), "an elder is present")
	t.ok(kinds_people.has("person_childplay"), "a child at play is present")
	t.eq(Schema.validate_people(v.people, float(period.day_length_s), "SLAV").size(), 0, "the people cycles divide the day")
	quit(t.finish("slav_village"))

static func _tree_asset(trees: Array, kind: String) -> String:
	for tr in trees:
		if str(tr.kind) == kind:
			return str(tr.get("asset", ""))
	return ""

static func _has_all_kinds(trees: Array) -> bool:
	var kinds := {}
	for tr in trees:
		kinds[str(tr.kind)] = true
	for kind in TREE_KINDS:
		if not kinds.has(kind):
			return false
	return true

static func _cut_at(cuts: Array, p: Vector2, yaw_deg: float, depth: float) -> Dictionary:
	for c in cuts:
		if str(c.get("shape", "circle")) != "rect":
			continue
		if absf(float(c.x) - p.x) < 0.01 and absf(float(c.z) - p.y) < 0.01 and absf(float(c.depth_m) - depth) < 0.01 and absf(float(c.get("yaw_deg", 0.0)) - yaw_deg) < 1.0:
			return c
	return {}

## True if any path segment enters a house envelope grown by margin; used with a broken path as the control.
static func _paths_cross_houses(paths: Array, houses: Array, half_of: Dictionary) -> bool:
	const MARGIN := 0.5
	for h in houses:
		var id := int(h.id)
		if not half_of.has(id):
			continue
		var grown: Vector2 = (half_of[id] as Vector2) + Vector2(MARGIN, MARGIN)
		var poly: PackedVector2Array = Fixture.footprint(h, grown)
		for path in paths:
			var pts: Array = path.get("points", path)
			for k in range(pts.size() - 1):
				var a := Vector2(float(pts[k][0]), float(pts[k][1]))
				var b := Vector2(float(pts[k + 1][0]), float(pts[k + 1][1]))
				if Fixture.seg_poly_dist(a, b, poly) <= 0.0:
					return true
	return false
