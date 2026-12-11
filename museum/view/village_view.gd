extends Node3D
## The whole village: terrain, every house, and a HomesteadView for each occupied one.

const Catalogue = preload("res://museum/assets/catalogue.gd")
const HomesteadView = preload("res://museum/view/homestead_view.gd")
const BarrowView = preload("res://museum/view/barrow_view.gd")
const TerrainView = preload("res://museum/view/terrain_view.gd")
const PoseDriver = preload("res://museum/view/pose_driver.gd")
const Animals = preload("res://museum/core/animals.gd")
const ChildPlay = preload("res://museum/core/child_play.gd")
const Watcher = preload("res://museum/core/watcher.gd")
const Season = preload("res://museum/core/season.gd")
const PICK_WORK_RADIUS := 2.6
const PICK_HOUSE_MARGIN := 1.0      # a house is clickable a metre beyond its eaves, along its whole length

const LandscapeAnimal = preload("res://museum/view/landscape_animal.gd")
var hunt_day
var landscape_animals: Array[LandscapeAnimal] = []
var _landscape_visible := true
var terrain
var village: Dictionary
var assemblies := preload("res://museum/view/landscape_assemblies.gd").new()
var terrain_view
var seasonal_yards: Array[Dictionary] = []
var homesteads: Dictionary = {}      # house id -> {"view": HomesteadView, "schedule": Schedule, "data": Dictionary}
var empty_houses: Array[Node3D] = []
var trees: Array[Node3D] = []
var barrows: Array[Node3D] = []      # burial landscape, a memory layer (SB-079)
var traces: Array[Node3D] = []       # decayed/overgrown LBA house states on abandoned platforms (SB-079)
var people: Array = []              # optional villagers who are not a homestead worker (SB-099): child, elder, child at play
var structures: Array[Node3D] = []     # palisade, gate, ditch, rondel, fence... one node per `structures` entry, in data order (SB-380)
var crop_patches: Array[Node3D] = [] # SLAV/ENE field patches: a crop model standing in its field (SB-144)
var tree_entries: Array = []          # per tree: {"node", "kind", "surfaces": [{"mesh", "index", "base", "leaf"}]}
var _tree_season := ""
var house_roots: Dictionary = {}      # house id -> Node3D (every house, staffed or not)
var house_boxes: Dictionary = {}      # house id -> AABB of the house model in the house frame

## occupied: house id -> {"homestead": Dictionary, "craft": Dictionary, "schedule": Schedule}
## pending: house id -> homestead not staffed yet (its house still stands, model from its house.model)
func build(p_village: Dictionary, p_terrain, occupied: Dictionary, pending: Dictionary = {}) -> void:
	village = p_village
	terrain = p_terrain
	terrain_view = TerrainView.new()
	add_child(terrain_view)
	terrain_view.build(terrain, village)
	for tr in village.trees:
		var tree_ref := str(tr.get("asset", "VEG-001/%s" % tr.kind))
		var tree := Catalogue.instantiate(tree_ref)
		tree.position = Vector3(tr.pos[0], terrain.height_at(tr.pos[0], tr.pos[1]), tr.pos[1])
		tree.rotation.y = deg_to_rad(float(tr.yaw_deg))
		tree.scale = Vector3(tr.scale, tr.get("height_scale", tr.scale), tr.scale)
		add_child(tree)
		trees.append(tree)
		tree_entries.append({"node": tree, "kind": str(tr.kind), "summer_tint": tr.get("summer_tint", ""), "surfaces": _leaf_surfaces(tree)})
	for animal in village.get("landscape_animals", []):
		var root := Node3D.new()
		var model := Catalogue.instantiate(str(animal.asset))
		root.add_child(model)
		root.name = str(animal.id)
		var x := float(animal.pos[0])
		var z := float(animal.pos[1])
		root.position = Vector3(x, terrain.height_at(x, z), z)
		root.rotation.y = deg_to_rad(float(animal.yaw_deg))
		if animal.get("align_to_ground", false):
			root.basis = Basis(Quaternion(Vector3.UP, terrain.normal_at(x, z))) * root.basis
		add_child(root)
		landscape_animals.append(LandscapeAnimal.new(root, model, animal))
	for s in village.get("structures", []):
		var node := Catalogue.instantiate(str(s.model))
		node.position = Vector3(float(s.pos[0]), terrain.height_at(float(s.pos[0]), float(s.pos[1])), float(s.pos[1]))
		node.rotation.y = deg_to_rad(float(s.yaw_deg))
		node.scale = Vector3.ONE * float(s.get("scale", 1.0))
		if s.get("open_gate", false):
			# The corridor leaf is authored with its origin at the hinge.
			var leaf := node.find_child("GateLeaf", true, false) as Node3D
			leaf.rotate_y(PI / 2.0)
		add_child(node)
		structures.append(node)
	for crop in village.get("crop_patches", []):
		var patch := Catalogue.instantiate(str(crop.asset))
		patch.position = Vector3(float(crop.pos[0]), terrain.height_at(float(crop.pos[0]), float(crop.pos[1])), float(crop.pos[1]))
		patch.rotation.y = deg_to_rad(float(crop.get("yaw_deg", 0.0)))
		patch.scale = Vector3.ONE * float(crop.get("scale", 1.0))
		add_child(patch)
		crop_patches.append(patch)
	for p in village.get("people", []):
		if p.has("watch") and not occupied.has(int(p.watch.house)):
			continue
		var person := Catalogue.instantiate(str(p.asset))
		var entry := {"root": person, "def": p, "lengths": Catalogue.clip_lengths(str(p.asset))}
		var xz := Vector2(float(p.pos[0]), float(p.pos[1])) if p.has("pos") else Vector2.ZERO
		person.rotation.y = deg_to_rad(float(p.get("yaw_deg", 0.0)))
		if p.has("watch"):
			# a watcher stands in the frame of the house it watches and faces that house's worker (core/watcher.gd)
			var house := _house_record(int(p.watch.house))
			var house_yaw := deg_to_rad(float(house.yaw_deg))
			xz = Vector2(float(house.pos[0]), float(house.pos[1])) + Vector2(float(p.watch.at[0]), float(p.watch.at[1])).rotated(-house_yaw)
			entry["house_yaw"] = house_yaw
			entry["watch_origin"] = xz
		if p.has("animation_library"):
			var library: AnimationLibrary = load(str(p.animation_library))
			var player := person.find_children("*", "AnimationPlayer", true, false)[0] as AnimationPlayer
			var lib_name := str(p.animation_library).get_file().get_basename()
			player.add_animation_library(lib_name, library)
			for clip in library.get_animation_list():
				entry.lengths["%s/%s" % [lib_name, clip]] = library.get_animation(clip).length
		person.position = Vector3(xz.x, terrain.height_at(xz.x, xz.y), xz.y)
		person.scale = Vector3.ONE * float(p.get("scale", 1.0))
		add_child(person)
		entry["driver"] = PoseDriver.new(person)
		if p.has("grain_delivery"):
			var delivery := preload("res://museum/view/mini_grain_delivery.gd").new()
			add_child(delivery)
			delivery.build(p.grain_delivery)
			entry["delivery"] = delivery
		people.append(entry)
	for b in village.get("barrows", []):
		var barrow := BarrowView.new()
		barrow.build(terrain, b)
		add_child(barrow)
		barrows.append(barrow)
	for p in village.get("abandoned_platforms", []):
		if not p.has("state_asset"):
			continue
		var trace := Catalogue.instantiate(str(p.state_asset))
		var state := str(p.get("state", "grassed"))
		var names := {"roof_in": "State_RoofIn", "walls_down": "State_WallsDown", "grassed": "State_Grassed"}
		for key in names:
			var node := trace.find_child(str(names[key]), true, false)
			if node is Node3D:
				node.visible = key == state
		var lba := trace.find_child("State_LBAHouse", true, false)
		if lba is Node3D:
			lba.visible = false
		var trace_y := float(p.get("root_y", terrain.height_at(float(p.pos[0]), float(p.pos[1]))))
		trace.position = Vector3(float(p.pos[0]), trace_y, float(p.pos[1]))
		trace.rotation.y = deg_to_rad(float(p.get("yaw_deg", 0.0)))
		trace.scale = Vector3.ONE
		trace.visible = true
		add_child(trace)
		traces.append(trace)
	for h in village.houses:
		var root := Node3D.new()
		var root_y := float(h.get("root_y", terrain.height_at(h.pos[0], h.pos[1])))
		root.position = Vector3(h.pos[0], root_y, h.pos[1])
		root.rotation.y = deg_to_rad(float(h.yaw_deg))
		add_child(root)
		house_roots[int(h.id)] = root
		if occupied.has(int(h.id)):
			var info: Dictionary = occupied[int(h.id)]
			var view := HomesteadView.new()
			root.add_child(view)
			view.build(info.homestead, info.craft, info.schedule.ground)
			if h.has("yard_mesh"):
				var yard := MeshInstance3D.new()
				yard.name = "WorkingYard"
				yard.mesh = load(str(h.yard_mesh))
				root.add_child(yard)
				var offset: Array = h.get("yard_offset", [0, 0])
				yard.position = view.workplace.origin + Vector3(offset[0], 0, offset[1])
				var at := root.transform * yard.position
				yard.position.y = terrain.height_at(at.x, at.z) - root_y
				if h.has("yard_seasons"):
					seasonal_yards.append({"yard": yard, "seasons": h.yard_seasons})
			homesteads[int(h.id)] = {"view": view, "schedule": info.schedule, "data": info.homestead, "root": root}
			house_boxes[int(h.id)] = _model_box(view.house, root)
			if h.has("maintenance"):
				_apply_house_finish(view.house, h.maintenance)
		elif pending.has(int(h.id)):
			var house := Catalogue.instantiate(str(pending[int(h.id)].house.model))
			root.add_child(house)
			empty_houses.append(house)
			house_boxes[int(h.id)] = _model_box(house, root)

	if village.has("hunt_day"):
		hunt_day = preload("res://museum/view/mini_hunt_day.gd").new()
		add_child(hunt_day)
		hunt_day.build(village.hunt_day, terrain, people.filter(func(p): return p.has("delivery"))[0])
	add_child(assemblies)
	if village.get("landscape") in ["mini", "twin_crowns"]:
		var epoch := str(village.id)
		assemblies.build("bronze_late" if epoch == "breznice" else epoch, terrain, homesteads, village.landscape)

func _house_record(id: int) -> Dictionary:
	for h in village.houses:
		if int(h.id) == id:
			return h
	return {}

## Mini's repair follows the host surface and inherits the house cutaway.
static func _apply_house_finish(house: Node3D, spec: Dictionary) -> void:
	if spec.kind == "ridge":
		var cap := Catalogue.instantiate(str(spec.model))
		house.add_child(cap)
		var roof := house.find_child("Roof", true, false) as MeshInstance3D
		var reed := cap.find_children("*", "MeshInstance3D", true, false)[0] as MeshInstance3D
		reed.material_override = roof.get_active_material(0)
		return
	var surface := "Wall" if spec.kind == "daub" else "Roof"
	var mesh := house.find_child(surface, true, false) as MeshInstance3D
	var host := mesh.get_active_material(0) as BaseMaterial3D
	var finish := ShaderMaterial.new()
	finish.shader = preload("res://museum/view/mini_house_finish.gdshader")
	finish.set_shader_parameter("host_texture", host.albedo_texture)
	finish.set_shader_parameter("repair_kind", ["eave", "daub", "weather", "fresh"].find(spec.kind))
	for key in ["side", "centre", "half_length", "edge", "strength"]:
		finish.set_shader_parameter(key, float(spec[key]))
	mesh.set_surface_override_material(0, finish)

## Bounds of every mesh under node, in the frame of root (an ancestor).
static func _model_box(node: Node3D, root: Node3D) -> AABB:
	var box := AABB()
	var first := true
	for mi in node.find_children("*", "MeshInstance3D", true, false):
		var xf := Transform3D.IDENTITY
		var n: Node = mi
		while n != root:
			xf = (n as Node3D).transform * xf
			n = n.get_parent()
		var b: AABB = xf * (mi as MeshInstance3D).get_aabb()
		box = b if first else box.merge(b)
		first = false
	return box

func apply(t: float, night: float, cutaway: bool, season: float = 1.0, day_length: float = 360.0) -> void:
	for animal in landscape_animals:
		animal.sample(t, day_length, terrain, _landscape_visible)
	for id in homesteads:
		var info: Dictionary = homesteads[id]
		info.view.season = season
		info.view.apply(info.schedule.state_at(t), night, cutaway, t)
	for p in people:
		if p.has("delivery"):
			p.delivery.sample(p, terrain, t, day_length)
			continue
		if p.def.has("play_start"):
			var play := ChildPlay.at(t, day_length, float(p.def.play_start), p.lengths)
			p["performing"] = play.visible
			p.root.visible = play.visible or _children_outdoors(t, day_length)
			if play.visible:
				var x := float(p.def.pos[0]) + float(play.x)
				var z := float(p.def.pos[1])
				p.root.position = Vector3(x, terrain.height_at(x, z) + float(play.lift), z)
				p.root.rotation.y = play.yaw
				p.driver.apply(play.clip, play.time)
			elif p.root.visible:
				var pos := Vector2(float(p.def.pos[0]), float(p.def.pos[1]))
				if fposmod(t, day_length) > float(p.def.play_start) * day_length:
					pos.x -= ChildPlay.HALF_M
				_rest_child(p, pos, float(p.def.get("yaw_deg", 0.0)) * PI / 180.0, t)
			continue
		var watched: int = int(p.def.watch.house) if p.def.has("watch") else -1
		if homesteads.has(watched):
			var state: Dictionary = Watcher.state_at(p.def, homesteads[watched].schedule, t, p.lengths)
			p["performing"] = state.visible
			p.root.visible = state.visible or _children_outdoors(t, day_length)
			if not state.visible:
				if p.root.visible:
					var rest: Vector2 = p.watch_origin + Vector2(Watcher.APPROACH_M, 0).rotated(-float(p.house_yaw))
					_rest_child(p, rest, float(p.house_yaw), t)
				continue
			var xz: Vector2 = p.watch_origin + Vector2(float(state.offset_x), 0).rotated(-float(p.house_yaw))
			p.root.position = Vector3(xz.x, terrain.height_at(xz.x, xz.y), xz.y)
			p.driver.apply(state.clip, float(state.clip_time))
			p.root.rotation.y = float(p.house_yaw) + float(state.yaw)
			continue
		var pose: Dictionary = Animals.pose_at(p.def, t, p.lengths)
		p.driver.apply(pose.clip, float(pose.clip_time))
	if hunt_day != null:
		hunt_day.sample(t, day_length)
	for house in empty_houses:
		house.visible = not cutaway

func _children_outdoors(t: float, day_length: float) -> bool:
	var hour := fposmod(t, day_length) / day_length * 24.0
	return hour >= 6.0 and hour < 18.0

func _rest_child(person: Dictionary, pos: Vector2, yaw: float, t: float) -> void:
	person.root.position = Vector3(pos.x, terrain.height_at(pos.x, pos.y), pos.y)
	person.root.rotation.y = yaw
	var pose := Animals.pose_at(person.def, t, person.lengths)
	person.driver.apply(pose.clip, pose.clip_time)

## The surfaces of a tree that carry leaves (the material names come from the VEG-001 asset).
func _leaf_surfaces(node: Node3D) -> Array:
	var out: Array = []
	for mi in node.find_children("*", "MeshInstance3D", true, false):
		var mesh: Mesh = (mi as MeshInstance3D).mesh
		if mesh == null:
			continue
		for i in mesh.get_surface_count():
			var mat: Material = (mi as MeshInstance3D).get_active_material(i)
			var name_ := str(mat.resource_name).to_lower() if mat != null else ""
			out.append({"mesh": mi, "index": i, "base": mat, "leaf": name_.contains("leaf") or name_.contains("foliage")})
	return out

## The season on screen: leaves change colour and density, winter is bare. Only surface overrides are set, so the
## weather's sway (the node transform) and the day's cycles are untouched.
func apply_season(season_id: String, year_phase: float, snow: float) -> void:
	if terrain_view != null:
		terrain_view.apply_season(season_id, year_phase, snow)
	if season_id == _tree_season:
		return
	_tree_season = season_id
	for entry in seasonal_yards:
		entry.yard.visible = season_id in entry.seasons
	for entry in tree_entries:
		var tint := Season.foliage_tint(season_id, str(entry.kind))
		# Carved foliage already carries its summer green in vertex colours.
		# Express seasonal changes relative to summer so the baked grain remains visible.
		if not str(entry.summer_tint).is_empty():
			var summer := Season.foliage_tint("summer", str(entry.kind))
			tint = tint / summer * Color(str(entry.summer_tint)) / Color("#56663b")
		var density := Season.foliage_density(season_id, str(entry.kind))
		for s in entry.surfaces:
			if not bool(s.leaf):
				continue
			var mi: MeshInstance3D = s.mesh
			var base: Material = s.base
			if base == null:
				continue
			var mat: StandardMaterial3D = base.duplicate()
			var c: Color = mat.albedo_color
			mat.albedo_color = Color(c.r * tint.r, c.g * tint.g, c.b * tint.b, c.a * density)
			if density < 0.999 or c.a < 0.999:
				mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			# at full density keep the asset's own mode (the leaf cards use alpha cut-out, not plain alpha)
			mi.set_surface_override_material(int(s.index), mat)

## Show or hide this epoch's terrain and trees. During a transition the incoming epoch keeps them hidden so the two
## landscapes do not overlap (the ground they share is already on screen); the returning/cleared cover itself is SB-079.
func set_landscape_visible(on: bool) -> void:
	_landscape_visible = on
	if hunt_day != null:
		hunt_day.visible = on
	for animal in landscape_animals:
		animal.root.visible = on and animal.present
	assemblies.visible = on
	if terrain_view != null:
		terrain_view.visible = on
		terrain_view.set_collision_active(on)
	for tree in trees:
		tree.visible = on
	for patch in crop_patches:
		patch.visible = on
	for barrow in barrows:
		barrow.visible = on
	for trace in traces:
		trace.visible = on
	for s in structures:
		s.visible = on

## How much of a house stands, 0..1 (SB-073 transition): 1 whole, less sinks it into the ground, 0 gone. Not part of the day's function of time.
func show_house(id: int, amount: float) -> void:
	var root: Node3D = house_roots.get(id)
	if root == null:
		return
	var a := clampf(amount, 0.0, 1.0)
	root.visible = a > 0.0
	root.scale = Vector3(1.0, maxf(a, 0.02), 1.0)

## Stable framing leaves the run visible across the clearing and keeps both partners in the yard shot.
## A null target lets the spectator return to their own overview between appearances.
func child_camera_target() -> Variant:
	for p in people:
		if not p.get("performing", false):
			continue
		var point: Vector2
		if p.def.has("watch"):
			var worker := workplace_world(int(p.def.watch.house))
			point = (p.watch_origin as Vector2).lerp(Vector2(worker.x, worker.z), 0.5)
		elif p.def.has("play_start"):
			point = Vector2(float(p.def.pos[0]), float(p.def.pos[1]))
		else:
			continue
		return Vector3(point.x, terrain.height_at(point.x, point.y) + 0.65, point.y)
	return null

## World position of a homestead's work place (for the camera).
func workplace_world(id: int) -> Vector3:
	var info: Dictionary = homesteads[id]
	var local: Transform3D = info.view.workplace
	return (info.root as Node3D).global_transform * local.origin

## World position of a house (its floor centre).
func house_world(id: int) -> Vector3:
	return (house_roots[id] as Node3D).global_position

## Where the person of a homestead is right now (whichever skin is on show), or the house if nobody lives there.
func character_world(id: int) -> Vector3:
	if not homesteads.has(id):
		return house_world(id)
	for name_ in homesteads[id].view.skins:
		var root: Node3D = homesteads[id].view.skins[name_].root
		if root.visible:
			return root.global_position
	return workplace_world(id)

## Click targets: the work place of every occupied homestead, and every house (the nearest hit wins).
## A house is a row of spheres along its ridge, sized from its model, so a long house is clickable end to end.
func pick_targets() -> Array:
	var targets: Array = []
	for id in house_boxes:
		var box: AABB = house_boxes[id]
		var r := box.size.z / 2.0 + PICK_HOUSE_MARGIN
		var span := maxf(box.size.x - 2.0 * r, 0.0)
		var n := 1 if span <= 0.0 else int(ceil(span / r)) + 1
		var z := box.get_center().z
		for i in range(n):
			var x := box.get_center().x if n == 1 else box.position.x + r + span * i / (n - 1)
			targets.append({"id": id, "center": (house_roots[id] as Node3D).global_transform * Vector3(x, 2.0, z), "radius": r})
	for id in homesteads:
		targets.append({"id": id, "center": workplace_world(id) + Vector3(0, 1.0, 0), "radius": PICK_WORK_RADIUS})
	return targets
