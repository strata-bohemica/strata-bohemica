extends SceneTree

const T = preload("res://checks/museum_village/t.gd")
const Study = preload("res://museum/view/shared_landscape.tscn")

func _initialize() -> void:
	await process_frame
	var t := T.new()
	const Loader = preload("res://museum/app/village_loader.gd")
	if "--test-mini" in OS.get_cmdline_user_args():
		var app = preload("res://museum/app/museum_village.tscn").instantiate()
		root.add_child(app)
		await process_frame
		app.set_process(false)
		t.ok(app.world.mini and app.epoch_id == "bronze_late", "release opens the Late Bronze Mini")
		t.eq(app.epoch_dock.buttons.keys(), ["bronze_late"], "only Late Bronze is registered")
		var original = app.village
		t.ok(not app.switch_epoch("hallstatt_c") and app.village == original and app.transition.is_empty(), "disabled selection preserves the active village")
		app.toggle_landscape()
		await _check_mini(t, app)
		app.queue_free()
		await process_frame
		quit(t.finish("shared_landscape"))
		return
	var first := Loader.load_all("early_bronze")
	var second := Loader.load_all("eneolithic")
	var returned := Loader.load_all("early_bronze")
	for point in [Vector2(104,70), Vector2(-85,12), Vector2(-40,-140)]:
		var y: float = first.terrain.height_at(point.x,point.y)
		t.eq(second.terrain.height_at(point.x,point.y), y, "landmark height persists across pilots")
		t.eq(returned.terrain.height_at(point.x,point.y), y, "return visit preserves landmark height")
	var yard: Array = first.village.houses[0].pos
	var edge := Vector2(yard[0]+12, yard[1])
	t.ok(absf(first.terrain.height_at(edge.x,edge.y)-second.terrain.height_at(edge.x,edge.y)) > 0.02, "only Early Bronze grades its longhouse yard")
	t.eq(first.terrain.height_at(edge.x,edge.y), returned.terrain.height_at(edge.x,edge.y), "the longhouse yard is restored on return")
	var landscape = Study.instantiate()
	root.add_child(landscape)
	_check_cutaway(t,landscape)
	var base: float = landscape.terrain.height_at(0, 0)
	var ford: float = landscape.terrain.height_at(104, 70)
	t.ok(ford > 2.0 and ford < 2.3, "ford bed is just below the brook")
	landscape.set_cuts([{"x":0, "z":0, "radius_m":3, "depth_m":1.5}])
	t.ok(absf(landscape.terrain.height_at(0,0) - base + 1.5) < 0.001, "local excavation reaches its requested depth")
	t.eq(landscape.terrain.height_at(104,70), ford, "ford keeps its elevation across the excavation")
	await physics_frame
	await physics_frame
	var query := PhysicsRayQueryParameters3D.create(Vector3(0,40,0), Vector3(0,-5,0))
	var hit: Dictionary = root.world_3d.direct_space_state.intersect_ray(query)
	t.ok(not hit.is_empty(), "ray reaches the terrain from above")
	if not hit.is_empty():
		t.ok(absf(hit.position.y - base + 1.5) < 0.01, "collision follows excavation")
	landscape.set_cuts([])
	t.eq(landscape.terrain.height_at(0,0), base, "returning to the base restores the initial height")
	landscape.queue_free()
	await process_frame
	for id in ["eneolithic", "early_bronze", "high_medieval"]:
		var pilot = preload("res://museum/view/landscape_pilot.tscn").instantiate()
		pilot.epoch = id
		root.add_child(pilot)
		var minimum: int = {"eneolithic": 10, "early_bronze": 5, "high_medieval": 8}[id]
		t.ok(pilot.get_child_count() >= minimum + 3, "%s loads the survey models" % id)
		pilot.queue_free()
		await process_frame
	await _visit_all(t)
	quit(t.finish("shared_landscape"))

func _visit_all(t) -> void:
	var app = preload("res://museum/app/museum_village.tscn").instantiate()
	root.add_child(app)
	await process_frame
	app.set_process(false)
	t.ok(app.world.mini, "fresh museum opens in Mini")
	app._refresh(0)
	var pointer := app.get_viewport().get_visible_rect().size * Vector2(0.62, 0.5)
	app.zoom_by(0.8, pointer)
	t.ok(app.pan.dot(app.camera.global_transform.basis.x) > 0.1, "zooming right of centre pans toward the inspected spot")
	app.zoom_by(0.001)
	app._refresh(0)
	t.eq(app.cam_dist, 2.0, "Mini spectator reaches two metres")
	t.ok(absf(app.cam_target.y - app.world.terrain.height_at(app.cam_target.x, app.cam_target.z) - 0.9) < 0.001, "close zoom targets working height")
	app.toggle_landscape()
	var woodland = app.village.terrain_view._shared_ground
	t.eq(woodland.crowns.size(), 3, "the three imported leaf surfaces receive seasonal materials")
	if woodland.crowns.size() == 3:
		woodland.set_canopy_season("autumn", 0.0)
		var autumn: Color = woodland.crowns[0].get_shader_parameter("leaf_color")
		woodland.set_canopy_season("winter", 0.75)
		t.ok(autumn != woodland.crowns[0].get_shader_parameter("leaf_color"), "winter changes the canopy palette")
		t.eq(woodland.crowns[0].get_shader_parameter("snow_cover"), 0.75, "seasonal snow reaches the crowns")
		app.weather.enabled = false
		app._refresh(0)
		t.eq(woodland.crowns[0].get_shader_parameter("wind"), 0.0, "disabling weather stills the canopy")
	var start: String = app.epoch_id
	var ids: Array = preload("res://museum/app/village_loader.gd").registry().epochs.duplicate()
	ids.erase(start)
	ids.append(start)
	for id in ids:
		var old = app.village
		t.ok(app.switch_epoch(id, 0), "%s opens from the current epoch" % id)
		app._apply_transition(1)
		await process_frame
		t.ok(not is_instance_valid(old), "%s releases the previous scene" % id)
		t.eq(app.epoch_id,id,"%s is active" % id)
		t.eq(app.world.period.village.terrain,"landscape/twin_crowns.json","%s shares the terrain grid" % id)
		t.eq(app.village.terrain_view._shared_ground.terrain, app.world.terrain, "%s renders and collides with its queried surface" % id)
		var sampled: float = app.world.terrain.height_at(345,-124)
		t.ok(absf(sampled - (-0.145)) < 0.06,"%s preserves the ford bed" % id)
		for h in app.world.village.houses:
			var root_pos: Vector3 = app.village.house_world(h.id)
			t.ok(absf(root_pos.y - float(h.get("root_y",h.y))) < 0.05, "%s house %s stands at its designed elevation" % [id,h.id])
		app.select(app.world.village.houses[0].id)
		app._refresh(0)
		t.ok(not app.card_panel.plain_text().is_empty(), "%s opens its household or archaeological record" % id)
		app.select(0)
	await _check_mini(t, app)
	app.queue_free()
	await process_frame

func _check_cutaway(t, landscape) -> void:
	var meshes := []
	for child in landscape.surface.get_children():
		if child is MeshInstance3D:
			meshes.append(child.mesh)
	var top: Array = meshes[0].surface_get_arrays(0)
	var max_radius := 0.0
	for p in top[Mesh.ARRAY_VERTEX]:
		max_radius = maxf(max_radius, Vector2(p.x,p.z).length())
	t.ok(absf(max_radius - 192) < 0.001, "the surveyed top ends at the circular rim")
	t.ok(top[Mesh.ARRAY_COLOR] != null, "land-cover colours are present on the terrain mesh")
	for band in range(1,7):
		var arrays: Array = meshes[band].surface_get_arrays(0)
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		var a := vertices[indices[0]]
		var b := vertices[indices[1]]
		var c := vertices[indices[2]]
		t.ok((b-a).cross(c-a).dot(Vector3(a.x,0,a.z)) < 0, "stratum %d faces outward" % band)

func _check_mini(t, app) -> void:
	app.open_settings()
	var button := app.observer.settings_popover.find_child("LandscapeButton", true, false) as Button
	t.ok(button != null, "Late Bronze Settings offers the original village")
	if button == null:
		return
	var before: float = app.t
	var maxi = app.village
	button.pressed.emit()
	app._refresh(0)
	await process_frame
	t.ok(not is_instance_valid(maxi), "switching to Mini releases the Maxi scene")
	t.eq(app.epoch_id, "bronze_late", "Mini is the same epoch")
	t.eq(app.world.village.disc_radius_m, 70.0, "Mini restores the historical disc")
	t.eq(app.world.village.houses[0].pos, [42.3, -13.4], "Mini uses the original plougher's yard")
	var ground = app.village.terrain_view
	t.eq(ground._yards.size(), 0, "Mini replaces the repeated doorway circles")
	t.eq(ground._wear_frames.size(), 9, "nine yards have localized wear")
	var thresher: Node3D = app.village.house_roots[10]
	var center := thresher.transform * Vector3(1, 0, 7)
	var spinner: Node3D = app.village.house_roots[2]
	var quiet := spinner.transform * Vector3(0, 0, 6)
	var at_center := false
	for frame: Transform2D in ground._wear_frames:
		at_center = at_center or (frame * Vector2(center.x, center.z)).length() < 0.001
		t.ok((frame * Vector2(quiet.x, quiet.z)).length() > 1, "spinner keeps unworn ground")
	t.ok(at_center, "threshing floor follows the rotated house frame")
	for id in [6, 10, 11]:
		var yard: MeshInstance3D = app.village.house_roots[id].get_node("WorkingYard")
		t.eq(yard.mesh.get_surface_count(), 1, "yard %d batches its props" % id)
	var boards: MeshInstance3D = app.village.house_roots[11].get_node("WorkingYard")
	var reserve: MeshInstance3D = thresher.get_node("WorkingYard")
	for season in ["spring", "summer", "autumn", "winter"]:
		app.village.apply_season(season, 0.5, 0.0)
		t.eq(boards.visible, season in ["spring", "autumn"], "unfired pottery boards in " + season)
		t.eq(reserve.visible, season in ["summer", "autumn"], "sheaf reserve in " + season)
	t.eq(app.world.occupied.size(), 12, "Mini retains the twelve staffed houses")
	var bank = ground.get_node("BrookBend")
	t.ok(bank.get_node("Roots").mesh != null and bank.get_node("Gravel").multimesh.instance_count == 180, "solid roots and individual stones built on the Mini terrain")
	t.ok(ground.verges.get_node("WoodlandFloor").mesh != null and ground._water_inst.material_override is ShaderMaterial, "woodland litter and shallow water are present")
	var carrier: Dictionary = app.village.people.filter(func(p): return p.has("delivery"))[0]
	var trip = carrier.delivery
	var workstation: Vector3 = app.village.workplace_world(3)
	var grinder := Vector2(workstation.x, workstation.z)
	t.ok(grinder.distance_to(trip.route.get_closest_point(grinder)) > 2.0, "carrier clears the grinder and quern")
	var pig := Vector2(4.82, -16.31)
	t.ok(pig.distance_to(trip.route.get_closest_point(pig)) > 1.3, "carrier clears the grinder’s pig")
	var length: float = trip.route.get_baked_length()
	var start: float = trip.start_fraction * 360.0
	var arrive: float = start + length / trip.WALK_SPEED + trip.HANDLE + (length-trip.drop_distance) / trip.CARRY_SPEED
	app.village.apply(arrive - 5.0, 0.0, false)
	t.eq(carrier.driver.player.current_animation, "carry_walk", "elder approaches grinder with the grain")
	var load_position: Vector3 = trip.tray.position
	app.village.apply(start + length / trip.WALK_SPEED + trip.HANDLE * 0.45, 0.0, false)
	var grip: Vector3 = trip.tray.position - carrier.root.position
	t.ok(grip.dot(carrier.root.transform.basis.z) > 0.5, "elder faces the tray as it is lifted")
	app.village.apply(arrive + trip.HANDLE + trip.PAUSE + 1.0, 0.0, false)
	t.eq(carrier.driver.player.current_animation, "walk", "elder departs empty-handed")
	var deposited: Vector3 = trip.tray.position
	var spot := Vector2(deposited.x, deposited.z)
	t.ok(spot.distance_to(trip.route.get_closest_point(spot)) > 0.42, "set-down leaves the footpath clear")
	app.village.apply(arrive + 20.0, 0.0, false)
	t.eq(trip.tray.position, deposited, "grain stays at the grinder")
	app.village.apply(arrive - 5.0, 0.0, false)
	t.eq(trip.tray.position, load_position, "seeking back restores the carried load")

	for id in ["hind", "hare", "ewe", "lamb"]:
		var animal := app.village.get_node_or_null(NodePath(id)) as Node3D
		t.ok(animal != null, "Mini places the %s" % id)
		if animal != null:
			t.ok(is_equal_approx(animal.position.y, app.village.terrain.height_at(animal.position.x, animal.position.z)), "%s stands on Mini terrain" % id)
	var village = app.village
	village.apply(0.0, 1.0, false)
	t.ok(not village.get_node("hind").visible and not village.get_node("hare").visible, "wildlife stays in cover at midnight")
	t.ok(village.get_node("ewe").visible and village.get_node("lamb").visible, "livestock stays with the settlement")
	village.apply(96.0, 0.0, false)
	var hind: Node3D = village.get_node("hind")
	var dawn := hind.transform
	t.ok(hind.visible and Vector2(hind.position.x, hind.position.z).is_equal_approx(Vector2(-48.5, -7)), "hind emerges halfway from cover at dawn")
	village.apply(106.0, 0.0, false)
	var hare: Node3D = village.get_node("hare")
	t.ok(hare.visible and hare.get_child(0).position.y > 0.0, "hare bounds above the field margin")
	var ewe: Node3D = village.get_node("ewe")
	var lamb: Node3D = village.get_node("lamb")
	village.apply(109.0, 0.0, false)
	t.ok(ewe.position.x > 30.0 and lamb.position.x > 31.2, "ewe moves out and lamb follows")
	t.eq(ewe.find_children("*", "AnimationPlayer", true, false)[0].current_animation, "walk", "ewe walks while moving")
	t.eq(lamb.find_children("*", "AnimationPlayer", true, false)[0].current_animation, "skip", "lamb skips after ewe")
	village.apply(117.0, 0.0, false)
	t.eq(ewe.find_children("*", "AnimationPlayer", true, false)[0].current_animation, "graze", "ewe grazes at destination")
	village.apply(150.0, 0.0, false)
	t.ok(hind.visible and not hare.visible, "hind remains in the brook clearing between visits")
	for hour in [5.9, 6.0, 7.2, 12.0, 15.0, 18.99, 19.0]:
		village.apply(hour * 15.0, 0.0, false)
		t.eq(hind.is_visible_in_tree(), hour >= 6.0 and hour < 19.0, "hind visible in Mini at hour %.2f" % hour)
	village.apply(267.0, 0.0, false)
	t.ok(hind.visible and hare.visible, "both wildlife routes offer an evening encounter")
	village.set_landscape_visible(false)
	village.apply(268.0, 0.0, false)
	t.ok(not hind.visible and not ewe.visible, "incoming landscape keeps its animals hidden during transition")
	village.set_landscape_visible(true)
	t.ok(hind.visible and ewe.visible, "revealing landscape restores the sampled animals")
	for moment in [96.0, 456.0, -264.0]:
		village.apply(moment, 0.0, false)
		t.eq(hind.transform, dawn, "seeking reproduces the same dawn encounter")
	var margin: MeshInstance3D = village.find_child("RoughMargin", true, false)
	t.ok(margin != null and margin.mesh.surface_get_material(0).shading_mode == BaseMaterial3D.SHADING_MODE_PER_PIXEL, "field grass receives daylight and night lighting")
	t.ok(village.assemblies.get_node_or_null("mini-windthrow") == null, "Mini woodland bank is clear of the Twin Crowns windthrow assembly")
	var hunt = village.hunt_day
	village.apply(0.345 * 360, 0.0, false)
	t.ok(hunt.quarry.is_visible_in_tree() and hunt.hunter.is_visible_in_tree() and hunt.hunter.position.x < -57, "hunter encounters a living deer on the far bank")
	t.eq(hunt.quarry_pose.player.current_animation, "idle", "quarry waits on the far bank")
	village.apply(0.36 * 360, 0.0, false)
	t.eq(hunt.quarry_pose.player.current_animation, "walk", "the quarry strides along its route")
	village.apply(0.345 * 360, 0.0, false)
	var encounter: Transform3D = hunt.quarry.transform
	village.apply(0.38 * 360, 0.0, false)
	t.ok(not hunt.quarry.visible and hunt.deer.visible and hunt.deer.position.distance_to(hunt.hunter.position) < 6, "hunter approaches the fallen animal")
	var grounded: Transform3D = hunt.deer.transform
	village.apply(0.382 * 360, 0.0, false)
	t.eq(hunt.deer.transform, grounded, "fallen deer stays still before pickup")
	village.apply(0.345 * 360, 0.0, false)
	t.eq(hunt.quarry.transform, encounter, "rewinding restores the live encounter")
	village.apply(0.44 * 360, 0.0, false)
	t.ok(hunt.deer.visible and hunt.deer.position.distance_to(hunt.hunter.position) < 1.6, "hunter returns with the animal on his back")
	var carried: Transform3D = hunt.deer.transform
	village.apply(0.55 * 360, 0.0, false)
	t.ok(hunt.butcher.visible and hunt.butcher_pose.player.current_animation == "butcher_cut" and hunt.deer.visible, "a second adult works on the delivered deer")
	var house: Dictionary = app.world.village.houses.filter(func(h): return int(h.id) == 6)[0]
	var wear: Dictionary = app.world.village.yard_wear["6"]
	var frame := Transform2D(-deg_to_rad(float(house.yaw_deg)), Vector2(house.pos[0], house.pos[1]))
	for actor in [hunt.butcher, hunt.deer]:
		var at := frame.affine_inverse() * Vector2(actor.position.x, actor.position.z)
		var offset := at - Vector2(wear.center[0], wear.center[1])
		t.ok((offset / Vector2(wear.radii[0], wear.radii[1])).length() < 1.0, "preparation stays inside the worn front yard of house 6")
	for second in range(175, 231):
		village.apply(float(second), 0.0, false)
		var worker: Vector3 = village.character_world(6)
		for actor in [hunt.hunter, hunt.butcher, hunt.deer]:
			if actor.visible:
				var delta: Vector3 = actor.position - worker
				t.ok(Vector2(delta.x, delta.z).length() >= 3.0, "preparation leaves three metres around the woodworker")
	village.apply(0.70 * 360, 0.0, false)
	t.ok(hunt.meat.visible and hunt.meat.position.distance_to(hunt.hunter.position) < 1.2, "hunter carries the meat tray to the cook")
	village.apply(0.80 * 360, 0.0, false)
	t.ok(hunt.hide_roll.visible and hunt.hide_roll.position.distance_to(hunt.elder.root.position) < 1.1, "elder carries the hide to the hide worker")
	var meal: Vector3 = hunt.meat.position
	village.apply(0.85 * 360, 0.0, false)
	t.eq(hunt.meat.position, meal, "tray stays at the cook while the hunter leaves")
	t.ok(hunt.hide_roll.position.distance_to(village.workplace_world(4)) < 4.0, "delivered hide stays at the hide workplace")
	t.ok(meal.distance_to(village.workplace_world(7)) < 4.0, "meat delivered within reach of the cook")
	village.apply(0.44 * 360, 0.0, false)
	t.eq(hunt.deer.transform, carried, "seeking back restores the return from the woods")
	var boar := village.get_node_or_null("bank_wild_boar") as Node3D
	t.ok(boar != null and boar.is_visible_in_tree(), "whittled boar is visible on the Mini woodland bank")
	if boar != null:
		t.eq(boar.position, Vector3(-48, app.world.terrain.height_at(-48, -13), -13), "boar stands on the woodland bank terrain")
		t.ok(boar.basis.y.is_equal_approx(app.world.terrain.normal_at(-48, -13)), "boar hooves follow the bank slope")
		var meshes := boar.find_children("*", "MeshInstance3D", true, false)
		t.eq(meshes.size(), 1, "boar has its carved body")
		if meshes.size() == 1:
			var carved := meshes[0] as MeshInstance3D
			var wood := carved.get_active_material(0) as ShaderMaterial
			t.eq(wood, load("res://assets/WOODLAND-FAUNA-001/r001/models/wild_boar_walnut.tres"), "boar uses the walnut material")
			var surface := carved.mesh.surface_get_arrays(0)
			var flank := Color("#664E3A").srgb_to_linear()
			var flank_vertices := 0
			var has_ivory := false
			if surface[Mesh.ARRAY_COLOR] != null:
				for color: Color in surface[Mesh.ARRAY_COLOR]:
					if absf(color.r - flank.r) < 0.008 and absf(color.g - flank.g) < 0.006 and absf(color.b - flank.b) < 0.005:
						flank_vertices += 1
					has_ivory = has_ivory or color.get_luminance() > 0.5
			t.ok(flank_vertices > 100 and has_ivory, "boar imports umber flank and pale tusk vertex colors")
			var normals: PackedVector3Array = surface[Mesh.ARRAY_NORMAL]
			var indices: PackedInt32Array = surface[Mesh.ARRAY_INDEX]
			var flat_faces := 0
			if normals.size() == carved.mesh.surface_get_array_len(0):
				for i in range(0, indices.size(), 3):
					var normal := normals[indices[i]]
					if normal.dot(normals[indices[i + 1]]) > 0.99999 and normal.dot(normals[indices[i + 2]]) > 0.99999:
						flat_faces += 1
			t.eq(indices.size(), 7246 * 3, "boar retains its exported triangle count")
			t.eq(flat_faces, 7246, "all exported chisel facets keep flat normals")
			t.ok(wood != null and wood.shader != null, "boar imports the walnut lighting shader")
	var roe := village.get_node_or_null("bank_roe_deer") as Node3D
	t.ok(roe != null and roe.is_visible_in_tree(), "painted roe deer is visible on the Mini brook bank")
	if roe != null:
		t.ok(roe.position.is_equal_approx(Vector3(-44.8, app.world.terrain.height_at(-44.8, -8), -8)), "roe deer stands on the surveyed bank")
		var coat: StandardMaterial3D
		for body: MeshInstance3D in roe.find_children("*", "MeshInstance3D", true, false):
			for surface in body.mesh.get_surface_count():
				var material := body.mesh.surface_get_material(surface) as StandardMaterial3D
				if material != null and material.albedo_texture != null:
					coat = material
		t.ok(coat != null and coat.normal_enabled and is_equal_approx(coat.roughness, 0.72), "whittled walnut coat imports with its grain and matte finish")
		var bank_normal: Vector3 = app.world.terrain.normal_at(-44.8, -8)
		t.ok(bank_normal.y < 0.999, "the brook-bank placement has a measurable slope")
		t.ok(roe.basis.y.dot(bank_normal) > 0.9999, "level-ground figurine follows the local bank slope")
		var expected_forward := Quaternion(Vector3.UP, bank_normal) * Vector3.BACK
		t.ok(roe.basis.z.dot(expected_forward) > 0.9999, "tilt preserves the roe deer's authored heading")
		var skeletons := roe.find_children("*", "Skeleton3D", true, false)
		t.ok(skeletons.size() == 1 and skeletons[0].get_bone_count() == 22, "the library figurine retains its 22-bone rig")
	var expected := ["bank_roe_deer", "bank_wild_boar", "ewe", "fawn_one", "fawn_two", "hare",
		"hind", "lamb", "woodland_boar", "woodland_hind", "young_boar"]
	var present := []
	for animal in village.landscape_animals:
		present.append(str(animal.root.name))
	present.sort()
	t.eq(present, expected, "Mini landscape animal roster, including both fawns and all three boars")
	for animal in village.landscape_animals:
		if animal.root.name not in ["hind", "woodland_hind", "fawn_one", "fawn_two", "bank_roe_deer", "bank_wild_boar", "woodland_boar", "young_boar"]:
			continue
		var driver = animal.driver
		t.ok(driver != null and driver.has_clip("walk"), "%s has an articulated walk" % animal.root.name)
		if driver == null or not driver.has_clip("walk"):
			continue
		var outing_start := float(animal.routine.starts[0]) * 360.0
		animal.sample(outing_start, 360.0, app.world.terrain, true)
		var upper_leg := -1
		for bone in driver.skeleton.get_bone_count():
			if str(driver.skeleton.get_bone_name(bone)).begins_with("Fore upper") or "Shoulder" in str(driver.skeleton.get_bone_name(bone)):
				upper_leg = bone
				break
		t.ok(upper_leg >= 0, "walk uses the carved foreleg rig")
		if upper_leg >= 0:
			var first: Quaternion = driver.skeleton.get_bone_pose_rotation(upper_leg)
			animal.sample(outing_start + 0.25, 360.0, app.world.terrain, true)
			t.ok(first.angle_to(driver.skeleton.get_bone_pose_rotation(upper_leg)) > 0.1, "foreleg swings during travel")
		animal.sample(0.44 * 360.0, 360.0, app.world.terrain, true)
	for name_ in ["woodland_hind", "fawn_one", "fawn_two"]:
		t.ok(village.get_node(name_).is_visible_in_tree(), "woodland group includes " + name_)
	t.ok(village.get_node("fawn_one").get_child(0).scale.x < 0.7, "the fawn is visibly smaller than the hind")
	village.apply(before, 0.0, false)
	t.eq(app.t, before, "changing landscape preserves season and hour")
	app.zoom_by(100.0)
	t.eq(app.dist_goal, 300.0, "Mini retains the compact zoom range")
	button.pressed.emit()
	app._refresh(0)
	t.eq(app.world.village.disc_radius_m, 500.0, "Maxi restores the full valley")
	t.ok(app.village.terrain_view._shared_ground != null, "Maxi has the sculpted valley again")
	button.pressed.emit()
	if "--test-mini" in OS.get_cmdline_user_args():
		return
	t.ok(app.switch_epoch("hallstatt_c", 0), "can leave Mini for another epoch")
	app._apply_transition(1)
	app._refresh(0)
	t.ok(not button.visible, "Mini is only offered for Late Bronze")
	t.eq(app.world.period.village.terrain, "landscape/twin_crowns.json", "other epochs use Maxi")
