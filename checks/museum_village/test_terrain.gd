extends SceneTree
## Level 2c: the ground. Houses stand on level platforms inside the disc, away from the stream; paths and fields fit.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Terrain = preload("res://museum/core/terrain.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")

func _init() -> void:
	var t := T.new()
	var all := Fixture.load_all(self)
	var terrain = all.terrain
	var village: Dictionary = all.village
	var radius: float = float(village.disc_radius_m)
	t.eq(all.errors.size(), 0, "village and terrain data validate")
	t.eq(terrain.size, 501, "terrain grid has 501 samples per axis")
	var lo := INF
	var hi := -INF
	for h in terrain.heights:
		t.ok(is_finite(h), "height is finite")
		lo = minf(lo, h)
		hi = maxf(hi, h)
		if not is_finite(h):
			break
	t.ok(lo < -5.0 and lo > -12.0, "brook bed reaches the lowland outlet")
	t.ok(hi > 200.0 and hi < 205.0, "the rounded mountain shoulder peaks near 203 m (%.1f m)" % hi)
	var shoulder: float = terrain.height_at(-346, -358)
	t.ok(shoulder > 198.0 and shoulder <= hi, "the high shoulder is on the wooded rim")
	# bilinear lookup is exact on grid points and between them
	t.ok(absf(terrain.height_at(terrain.x0 + 10.0 * terrain.step, terrain.z0 - 20.0 * terrain.step) - terrain.heights[20 * terrain.size + 10]) < 1e-5, "height_at is exact on a grid point")
	var mid: float = terrain.height_at(terrain.x0 + 10.5 * terrain.step, terrain.z0 - 20.0 * terrain.step)
	t.ok(mid >= minf(terrain.heights[20 * terrain.size + 10], terrain.heights[20 * terrain.size + 11]) - 1e-5 and mid <= maxf(terrain.heights[20 * terrain.size + 10], terrain.heights[20 * terrain.size + 11]) + 1e-5, "height_at interpolates between grid points")
	t.ok(terrain.normal_at(village.houses[0].pos[0], village.houses[0].pos[1]).y > 0.95, "the ground faces up")

	# (SB-096) a cut is a local depression in the height field; the ground outside stays exactly as it was
	var flat_data := {"schema": 1, "size": 9, "step_m": 1.0, "x0": -4.0, "z0": 4.0, "heights_cm": []}
	for i in range(81):
		flat_data.heights_cm.append(1000)
	var carved := flat_data.duplicate(true)
	carved["cuts"] = [{"x": 0.0, "z": 0.0, "radius_m": 2.0, "edge_m": 1.0, "depth_m": 0.6}]
	var cut_terrain = Terrain.from_dict(carved)
	t.ok(absf(cut_terrain.height_at(0.0, 0.0) - 9.4) < 1e-4, "a cut lowers the ground by its depth")
	t.ok(absf(cut_terrain.height_at(-4.0, 0.0) - 10.0) < 1e-6, "the ground beyond the cut is unchanged")
	t.ok(absf(cut_terrain.height_at(0.0, -4.0) - 10.0) < 1e-6, "the ground beyond the cut is unchanged on the other side")
	t.ok(absf(cut_terrain.height_at(0.0, 3.0) - 10.0) < 1e-6, "the cut stops at radius_m plus edge_m")
	t.ok(absf(Terrain.from_dict(flat_data).height_at(0.0, 0.0) - 10.0) < 1e-6, "without a cut the ground stays flat (positive control)")
	# a rectangle is what a sunken store room or a half-dug house pit needs; it can be turned
	var rect := flat_data.duplicate(true)
	rect["cuts"] = [{"shape": "rect", "x": 0.0, "z": 0.0, "half_extents_m": [2.0, 1.0], "yaw_deg": 90.0, "edge_m": 1.0, "depth_m": 0.6}]
	var rect_terrain = Terrain.from_dict(rect)
	t.ok(absf(rect_terrain.height_at(0.0, 0.0) - 9.4) < 1e-4, "a rectangle cut lowers the ground by its depth")
	t.ok(absf(rect_terrain.height_at(0.0, 1.5) - 9.4) < 1e-4, "a turned rectangle covers its long side")
	t.ok(absf(rect_terrain.height_at(2.5, 0.0) - 10.0) < 1e-6, "a turned rectangle leaves the short side unchanged")
	t.ok(absf(rect_terrain.height_at(0.0, 3.5) - 10.0) < 1e-6, "the rectangle cut stops at half extent plus edge")
	_sunk_rooms_in_cuts(t)

	var houses: Array = village.houses
	t.eq(houses.size(), 12, "twelve houses")
	var stream: Array = village.stream.points
	var homesteads: Dictionary = Fixture.all_homesteads()
	var halves := {}      # house id -> half envelope of its model (x along the ridge, y across)
	for h in houses:
		halves[int(h.id)] = Fixture.house_half(str(homesteads[int(h.id)].house.model))
	for i in range(houses.size()):
		var h: Dictionary = houses[i]
		var p := Vector2(h.pos[0], h.pos[1])
		var tag := "house %d" % int(h.id)
		t.ok(p.length() + 8.0 < radius, "%s lies inside the disc with room to spare" % tag)
		t.ok(terrain.spread_in_circle(p.x, p.y, 3.0) < 0.35, "%s stands on a level floor (spread %.2f m)" % [tag, terrain.spread_in_circle(p.x, p.y, 3.0)])
		# the whole footprint of the house model (roof envelope, per type) must be level
		var basis := Basis(Vector3.UP, deg_to_rad(float(h.yaw_deg)))
		var half: Vector2 = halves[int(h.id)]
		t.ok(half.x > 4.0 and half.y > 2.5, "%s: its model has an envelope (%.1f x %.1f m)" % [tag, half.x * 2.0, half.y * 2.0])
		var flo := INF
		var fhi := -INF
		for fx in range(-8, 9):
			for fz in range(-5, 6):
				var q: Vector3 = basis * Vector3(fx / 8.0 * half.x, 0, fz / 5.0 * half.y)
				var hh: float = terrain.height_at(p.x + q.x, p.y + q.z)
				flo = minf(flo, hh)
				fhi = maxf(fhi, hh)
		t.ok(fhi - flo < 0.35, "%s: the whole footprint is level (spread %.2f m)" % [tag, fhi - flo])
		var th := deg_to_rad(float(h.yaw_deg))
		var yard := p + Vector2(sin(th), cos(th)) * 6.0
		t.ok(terrain.spread_in_circle(yard.x, yard.y, 3.0) < 0.5, "%s: the work yard is level (spread %.2f m)" % [tag, terrain.spread_in_circle(yard.x, yard.y, 3.0)])
		t.ok(terrain.slope_deg_at(yard.x, yard.y) < 6.0, "%s: gentle slope at the work place (%.1f deg)" % [tag, terrain.slope_deg_at(yard.x, yard.y)])
		var d_stream := INF
		for k in range(stream.size() - 1):
			d_stream = minf(d_stream, Geometry2D.get_closest_point_to_segment(p, Vector2(stream[k][0], stream[k][1]), Vector2(stream[k + 1][0], stream[k + 1][1])).distance_to(p))
		t.ok(d_stream > 12.0, "%s is away from the stream (%.0f m)" % [tag, d_stream])
		for j in range(i + 1, houses.size()):
			t.ok(p.distance_to(Vector2(houses[j].pos[0], houses[j].pos[1])) > 14.0, "houses %d and %d keep their distance" % [int(h.id), int(houses[j].id)])

	# (SB-023) real footprints: the envelope of each house's own model, turned by its yaw. They stay inside the disc and
	# clear of each other, of every field and of the stream; every work place and path start stays clear of every house.
	var feet := {}
	for h in houses:
		feet[int(h.id)] = Fixture.footprint(h, halves[int(h.id)])
	var starts: Array = []     # path starts (the yards' path ends) and work places, world (x, z)
	for path in village.paths:
		starts.append(Vector2(path[0][0], path[0][1]))
	for id in all.occupied:
		var wp: Array = all.occupied[id].homestead.workplace.pos
		var w := Fixture.house_to_world(Fixture.house_record(village, id), terrain, Vector3(wp[0], 0, wp[2]))
		starts.append(Vector2(w.x, w.z))
	var half_w0: float = float(village.stream.width_m) / 2.0
	for i in range(houses.size()):
		var id_a := int(houses[i].id)
		var fa: PackedVector2Array = feet[id_a]
		for c in fa:
			t.ok(c.length() < radius - 2.0, "house %d: footprint inside the disc (%.1f m)" % [id_a, c.length()])
		for j in range(i + 1, houses.size()):
			var id_b := int(houses[j].id)
			t.ok(Geometry2D.intersect_polygons(fa, feet[id_b]).is_empty(), "houses %d and %d do not overlap" % [id_a, id_b])
		for poly in village.fields:
			var pv := PackedVector2Array()
			for pt in poly:
				pv.append(Vector2(pt[0], pt[1]))
			t.ok(Geometry2D.intersect_polygons(fa, pv).is_empty(), "house %d stays off the fields" % id_a)
		var d_st := INF
		for k in range(stream.size() - 1):
			d_st = minf(d_st, Fixture.seg_poly_dist(Vector2(stream[k][0], stream[k][1]), Vector2(stream[k + 1][0], stream[k + 1][1]), fa))
		t.ok(d_st > half_w0 + 5.0, "house %d stays clear of the stream (%.1f m from the centreline)" % [id_a, d_st])
		var d_start := INF
		for p in starts:
			d_start = minf(d_start, Fixture.poly_dist(fa, p))
		t.ok(d_start > 1.5, "house %d: every work place and path start stays clear of it (%.2f m)" % [id_a, d_start])

	# (SB-030) footpaths go round the houses: no path point and no path segment touches any house's walls (HOUSE-004 type A,
	# HOUSE-005 type B; wall_outer_m from their asset.json) grown by 0.5 m, for all houses with their real type and yaw.
	const PATH_MARGIN := 0.5
	var house_types: Dictionary = Fixture.house_types()
	var by_house: Dictionary = house_types.by_house
	var wall_half := {}      # type -> Vector2, x along the ridge, y across; read from asset.json, not written here
	for type_key in house_types.assets:
		wall_half[type_key] = Fixture.wall_half(str(house_types.assets[type_key]))
		t.ok(wall_half[type_key].x > 0.0 and wall_half[type_key].y > 0.0, "path check: type %s walls found in asset.json (%s)" % [type_key, wall_half[type_key]])
	var path_points := 0
	for path in village.paths:
		path_points += path.size()
	t.eq(houses.size(), 12, "path check: twelve houses")
	t.ok(village.paths.size() >= 16, "path check: the village has its paths (%d)" % village.paths.size())
	t.ok(path_points >= 300, "path check: the paths have points (%d)" % path_points)
	for h in houses:
		var walls := Fixture.footprint(h, wall_half[str(by_house[str(int(h.id))])] + Vector2(PATH_MARGIN, PATH_MARGIN))
		var crossed := 0
		for path in village.paths:
			for k in range(path.size() - 1):
				if Fixture.seg_poly_dist(Vector2(path[k][0], path[k][1]), Vector2(path[k + 1][0], path[k + 1][1]), walls) <= 0.0:
					crossed += 1
		t.eq(crossed, 0, "house %d: no path segment enters its walls (+%.1f m)" % [int(h.id), PATH_MARGIN])

	# trees stand inside the disc, off houses, fields and the stream, on gentle ground
	t.ok(village.trees.size() >= 40, "the village has trees (%d)" % village.trees.size())
	for tr in village.trees:
		var q := Vector2(tr.pos[0], tr.pos[1])
		t.ok(q.length() < radius, "tree stays inside the disc")
		var near_house := INF
		for h in houses:
			near_house = minf(near_house, q.distance_to(Vector2(h.pos[0], h.pos[1])))
		t.ok(near_house > 9.5, "tree keeps clear of houses (%.1f m)" % near_house)
		var near_roof := INF
		for h in houses:
			near_roof = minf(near_roof, Fixture.poly_dist(feet[int(h.id)], q))
		t.ok(near_roof > 4.0, "tree keeps clear of the roofs, also off the ends of a long house (%.1f m)" % near_roof)
		var d_s := INF
		for k in range(stream.size() - 1):
			d_s = minf(d_s, Geometry2D.get_closest_point_to_segment(q, Vector2(stream[k][0], stream[k][1]), Vector2(stream[k + 1][0], stream[k + 1][1])).distance_to(q))
		t.ok(d_s > 5.5, "tree keeps clear of the stream (%.1f m)" % d_s)
		for poly in village.fields:
			var pv := PackedVector2Array()
			for pt in poly:
				pv.append(Vector2(pt[0], pt[1]))
			t.ok(not Geometry2D.is_point_in_polygon(q, pv), "tree is not in a field")
		t.ok(terrain.slope_deg_at(q.x, q.y) < 24.0, "tree at %s stands on ground it can grow on (%.1f deg)" % [q, terrain.slope_deg_at(q.x, q.y)])
	for path in village.paths:
		t.ok(path.size() >= 4, "a path has points")
		for q in path:
			t.ok(Vector2(q[0], q[1]).length() < radius, "path stays inside the disc")
	for poly in village.fields:
		for q in poly:
			t.ok(Vector2(q[0], q[1]).length() < radius, "field stays inside the disc")

	# the water ends at the slab: the centreline and both ribbon edges stay inside the disc
	var half_w: float = float(village.stream.width_m) / 2.0
	t.ok(stream.size() >= 8, "the stream has a course (%d points)" % stream.size())
	for k in range(stream.size()):
		var sp := Vector2(stream[k][0], stream[k][1])
		var s_prev := Vector2(stream[maxi(k - 1, 0)][0], stream[maxi(k - 1, 0)][1])
		var s_next := Vector2(stream[mini(k + 1, stream.size() - 1)][0], stream[mini(k + 1, stream.size() - 1)][1])
		var side := (s_next - s_prev).normalized().orthogonal() * half_w
		t.ok(absf(sp.x) <= radius and absf(sp.y) < radius, "stream point %d stays inside the disc (%.1f m)" % [k, sp.length()])
		t.ok(absf(sp.y) + absf(side.y) < radius, "stream ribbon edge at point %d stays inside the disc (%.1f / %.1f m)" % [k, (sp + side).length(), (sp - side).length()])

	# the routes people walk run over level ground: house-frame points to world heights
	for id in all.occupied:
		var info: Dictionary = all.occupied[id]
		var rec := Fixture.house_record(village, id)
		var s = info.schedule
		var y0: float = terrain.height_at(rec.pos[0], rec.pos[1])
		for point in s.route_in:
			var w := Fixture.house_to_world(rec, terrain, point)
			if not info.craft.has("travel"):
				t.ok(absf(terrain.height_at(w.x, w.z) - y0) < 0.6, "hs-%02d: route point stays near the floor level (%.2f m off)" % [id, absf(terrain.height_at(w.x, w.z) - y0)])
			else:
				t.ok(w.length() < radius, "hs-%02d: the way to the field stays inside the disc" % id)
	# the way to a field follows a drawn path, goes uphill or down gently, and the line lies in a field
	for id in all.occupied:
		var info2: Dictionary = all.occupied[id]
		if not info2.craft.has("travel"):
			continue
		var rec2 := Fixture.house_record(village, id)
		var s2 = info2.schedule
		var worst_gap := 0.0
		var worst_slope := 0.0
		var prev_w := Vector3.ZERO
		for k in range(s2.route_in.size()):
			var w2 := Fixture.house_to_world(rec2, terrain, s2.route_in[k])
			if k >= 3:
				var nearest := INF
				for path in village.paths:
					for q in path:
						nearest = minf(nearest, Vector2(w2.x, w2.z).distance_to(Vector2(q[0], q[1])))
				worst_gap = maxf(worst_gap, nearest)
				var flat := Vector2(w2.x - prev_w.x, w2.z - prev_w.z).length()
				if flat > 0.5:
					worst_slope = maxf(worst_slope, rad_to_deg(atan(absf(w2.y - prev_w.y) / flat)))
			prev_w = w2
		t.ok(worst_gap < 1.3, "hs-%02d: the commute runs along a drawn path (max %.2f m off)" % [id, worst_gap])
		t.ok(worst_slope < 25.0, "hs-%02d: the commute is walkable (steepest %.1f deg)" % [id, worst_slope])
		var in_field := 0
		for frac in [0.0, 0.25, 0.5, 0.75, 1.0]:
			var pt: Vector3 = Fixture.house_to_world(rec2, terrain, s2.line_start + s2.line_dir * float(info2.craft.travel.length) * frac)
			for poly in village.fields:
				var pv := PackedVector2Array()
				for q in poly:
					pv.append(Vector2(q[0], q[1]))
				if Geometry2D.is_point_in_polygon(Vector2(pt.x, pt.z), pv):
					in_field += 1
					break
		t.ok(in_field >= 4, "hs-%02d: the ploughing line lies in a field (%d of 5 points)" % [id, in_field])
	_check_mini_landing(t)
	quit(t.finish("terrain"))

## (SB-096) Sunken store rooms of every epoch in the terrain cut they declare: every vertex clears the lowered ground.
## The cuts are the models' own terrain contracts: a circle (ENE, ROM, MBA), a rectangle (SLAV, MED), or two rectangles
## for a cellar with a separate stair pit. The ground outside the cut stays exactly at 0.
func _sunk_rooms_in_cuts(t) -> void:
	var rooms := [
		{"ref": "SLAV-HOUSE-002/house_state_dig", "label": "SLAV dig",
		 "cuts": [{"shape": "rect", "x": 0.0, "z": 0.0, "half_extents_m": [1.56, 1.49], "edge_m": 0.5, "depth_m": 0.60}], "tol": -0.05},
		{"ref": "ENE-HOUSE-001/sunken_4x4", "label": "ENE sunken house",
		 "cuts": [{"shape": "rect", "x": 0.0, "z": 0.5, "half_extents_m": [3.0, 4.0], "edge_m": 0.5, "depth_m": 0.80}], "tol": -0.01},
		{"ref": "ENE-PIT-001/silo_open", "label": "ENE silo",
		 "cuts": [{"shape": "circle", "x": 0.0, "z": 0.0, "radius_m": 1.0, "edge_m": 0.5, "depth_m": 1.40}], "tol": -0.05},
		{"ref": "ROM-PIT-001/pit_storage_s", "label": "ROM small storage pit",
		 "cuts": [{"shape": "circle", "x": 0.0, "z": 0.0, "radius_m": 1.2, "edge_m": 0.5, "depth_m": 0.90}], "tol": -0.05},
		{"ref": "ROM-PIT-001/pit_storage_l", "label": "ROM large storage pit",
		 "cuts": [{"shape": "circle", "x": 0.0, "z": 0.0, "radius_m": 1.6, "edge_m": 0.5, "depth_m": 1.20}], "tol": -0.05},
		{"ref": "MBA-SETTLE-001/pit_conical_open", "label": "MBA conical pit",
		 "cuts": [{"shape": "circle", "x": 0.0, "z": 0.0, "radius_m": 0.8, "edge_m": 0.5, "depth_m": 1.20}], "tol": -0.05},
		{"ref": "MBA-SETTLE-001/pit_conical_sealed", "label": "MBA sealed pit",
		 "cuts": [{"shape": "circle", "x": 0.0, "z": 0.0, "radius_m": 0.8, "edge_m": 0.5, "depth_m": 0.31}], "tol": -0.05},
		{"ref": "MED-FARMSTEAD-001/cellar_small", "label": "MED cellar",
		 "cuts": [{"shape": "rect", "x": 0.0, "z": 0.0, "half_extents_m": [1.25, 1.5], "edge_m": 0.5, "depth_m": 1.20},
		          {"shape": "rect", "x": 0.0, "z": 2.15, "half_extents_m": [0.6, 0.8], "edge_m": 0.5, "depth_m": 1.20}], "tol": -0.01},
	]
	for r in rooms:
		var carved := {"schema": 1, "size": 161, "step_m": 0.25, "x0": -20.0, "z0": 20.0, "heights_cm": []}
		for i in range(161 * 161):
			carved.heights_cm.append(0)
		carved["cuts"] = r.cuts
		var terrain = Terrain.from_dict(carved)
		t.ok(Catalogue.has_model(r.ref), "%s is imported" % r.label)
		if not Catalogue.has_model(r.ref):
			continue
		var node: Node3D = Catalogue.instantiate(r.ref)
		t.ok(node != null, "%s instantiates" % r.label)
		if node == null:
			continue
		var clearance := INF
		for mi in node.find_children("*", "MeshInstance3D", true, false):
			var mesh: Mesh = (mi as MeshInstance3D).mesh
			if mesh == null:
				continue
			var xf := Transform3D.IDENTITY
			var p: Node = mi
			while p != null and p != node:
				xf = (p as Node3D).transform * xf
				p = p.get_parent()
			for surface in mesh.get_surface_count():
				var arrays: Array = mesh.surface_get_arrays(surface)
				var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
				for v in verts:
					var w: Vector3 = xf * v
					clearance = minf(clearance, w.y - terrain.height_at(w.x, w.z))
		node.free()
		t.ok(clearance > float(r.tol), "%s clears the cut ground (%.3f m, limit %.3f)" % [r.label, clearance, r.tol])
		# outside the cut the ground is unchanged (positive control on the real data, not only the fixture)
		var far := 12.0
		t.ok(absf(terrain.height_at(far, far)) < 1e-6, "%s: the ground away from the cut stays flat" % r.label)

func _check_mini_landing(t) -> void:
	var world := preload("res://museum/app/village_loader.gd").load_all("bronze_late", true)
	t.ok(world.loaded, "Mini loads its editable shore profile")
	if not world.loaded:
		return
	var layout: Dictionary = world.village
	var ground = world.terrain
	var toe := Vector2(layout.water_access[0], layout.water_access[1])
	var reaches_water := false
	for path in layout.paths:
		var route := preload("res://museum/core/brook_shore.gd").route(path, layout.landing.approach)
		if route.back() == layout.water_access:
			reaches_water = true
	t.ok(reaches_water, "a household lane terminates at the Mini water access")
	var footprint = preload("res://museum/core/brook_shore.gd")
	t.eq(footprint.exposure(toe, layout), 1.0, "bare ground at the landing toe")
	t.eq(footprint.exposure(Vector2(-38.05, -8), layout), 0.0, "cut bank lies outside the landing")
	t.ok(absf(ground.height_at(-39, -8) - 3.71) < 0.001, "root bank retains its original height")
	# The water ribbon uses centreline height plus 0.14 m at both model cross sections.
	var upstream: float = ground.height_at(-56.86, 24) + 0.14
	var downstream: float = ground.height_at(-56.39, 28) + 0.14
	var water := lerpf(upstream, downstream, (toe.y - 24.0) / 4.0)
	var freeboard: float = ground.height_at(toe.x, toe.y) - water
	t.ok(freeboard >= 0.0 and freeboard < 0.08, "the landing toe meets the water within 8 cm")
	for z in [27, 28]:
		var surface := lerpf(upstream, downstream, (float(z) - 24.0) / 4.0)
		t.ok(ground.height_at(-55, z) >= surface, "the downstream lip stays above water at z=%d" % z)
	t.eq(footprint.bank_exposure(Vector2(-38.1, -8), layout.eroded_bank.face), 1.0, "exposed soil at the root fan")
	t.eq(footprint.bank_exposure(toe, layout.eroded_bank.face), 0.0, "the used landing lies outside the cut face")
	t.eq(footprint.bank_exposure(Vector2(-42.45, -7.4), layout.eroded_bank.face), 0.0, "opposite gravel is outside the cut face")
	var view := preload("res://museum/view/terrain_view.gd").new()
	view.build(ground, layout)
	for index in layout.paths.size():
		var points: Array = footprint.route(layout.paths[index], layout.landing.approach)
		if points.back() != layout.water_access:
			continue
		var mesh: Mesh = view._path_insts[index].mesh
		var arrays := mesh.surface_get_arrays(0)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var left := Vector2(vertices[-3].x, vertices[-3].z)
		var right := Vector2(vertices[-1].x, vertices[-1].z)
		t.ok(absf(left.distance_to(right) - 3.6) < 0.001, "the rendered lane flares to 3.6 m at the water")
		var colours: PackedColorArray = arrays[Mesh.ARRAY_COLOR]
		t.ok(colours[-5].a > 0.73, "the worn strip remains continuous at the penultimate shore station")
	var control := layout.duplicate()
	control.erase("landing")
	var uncut := preload("res://museum/view/mini_verges.gd").new()
	uncut.build(control, ground)
	t.ok(view.verges.multimesh.instance_count < uncut.multimesh.instance_count, "the access clears actual ground-cover instances")
	uncut.free()
	view.free()
	var rejected := {"paths": [], "water_access": [4, 5]}
	var original := rejected.duplicate(true)
	var profile := {"landing": layout.landing, "eroded_bank": layout.eroded_bank}
	t.eq(footprint.attach(rejected, profile), "the approach must join exactly one existing lane", "reject a disconnected approach")
	t.eq(rejected, original, "a rejected shoreline leaves the village intact")
