extends SceneTree

const T = preload("res://checks/museum_village/t.gd")
const Scene = preload("res://museum/app/museum_village.tscn")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const EXPECTED := ["eave", "daub", "weather", "ridge", "weather", "eave",
	"daub", "weather", "ridge", "fresh", "eave", "daub"]

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var app := Scene.instantiate()
	root.add_child(app)
	await process_frame
	app.set_process(false)
	t.ok(FileAccess.file_exists("res://" + str(app.period.mini_village.maintenance_evidence.source)), "house history cites a shipped research note")
	for visit in 2:
		if visit > 0:
			app.toggle_landscape()
		var dwellings: Array = app.village.structures.filter(func(n): return n.scene_file_path == Catalogue.path("BREZ-DWELLING-001/dwelling"))
		t.eq(dwellings.size(), 1, "one carved dwelling stands in the Mini")
		if dwellings.size() == 1:
			var dwelling: Node3D = dwellings[0]
			t.ok(dwelling.find_child("Dwelling_Thatch", true, false) != null, "carved roof loaded")
			t.ok(dwelling.position.is_equal_approx(Vector3(17, 15.49, -31)), "dwelling stands on its level floor")
		var figure := app.village.assemblies.get_node_or_null("BREZ-WOMAN-001") as Node3D
		t.ok(figure != null, "the carved woman stands by the Mini dwelling")
		if figure != null and dwellings.size() == 1:
			t.ok(figure.position.is_equal_approx(dwellings[0].position + Vector3(1.4, 0, 3.65)), "the woman stands outside the doorway on the same level pad")
			app.village.assemblies.update_camera(figure.global_position, false)
			var preview := figure.find_children("*", "MeshInstance3D", true, false)[0] as MeshInstance3D
			var bounds := preview.get_aabb()
			t.ok(absf(bounds.position.y) < 0.005 and absf(bounds.end.y - 1.58) < 0.01,
				"the overview silhouette extends from soles to crown")
			t.ok(bounds.size.x > 0.4 and bounds.size.x < 0.8 and bounds.size.z < 0.55,
				"the doorway preview fits the woman's silhouette")
			app.village.assemblies.update_camera(figure.global_position + Vector3(0, 1, 4))
			await process_frame
			var rigs := figure.find_children("*", "Skeleton3D", true, false)
			t.ok(rigs.size() == 1 and rigs[0].get_bone_count() == 22, "approaching the doorway loads the woman's rigged model")
		for h in app.world.village.houses:
			var id := int(h.id)
			var kind: String = EXPECTED[id - 1]
			var house: Node3D = app.village.homesteads[id].view.house
			t.eq(h.get("maintenance", {}).get("kind"), kind, "Mini house %d condition" % id)
			if kind == "ridge":
				var path := Catalogue.path("HOUSE-REPAIR-001/ridge_%02d" % id)
				var found := false
				for child in house.get_children():
					found = found or child.scene_file_path == path
				t.ok(found, "house %d carries its fitted ridge" % id)
			else:
				var surface := "Wall" if kind == "daub" else "Roof"
				var mi := house.find_child(surface, true, false) as MeshInstance3D
				var finish := mi.get_surface_override_material(0) as ShaderMaterial
				t.ok(finish != null, "house %d carries a surface variant" % id)
				if finish != null:
					t.eq(finish.get_shader_parameter("repair_kind"), ["eave", "daub", "weather", "fresh"].find(kind), "house %d material treatment" % id)
					t.ok(finish.get_shader_parameter("host_texture") != null, "host texture retained")
			app.select(id)
			t.eq(app.selected, id, "selection retained")
			app.cutaway = true
			app._refresh(0)
			t.ok(not house.is_visible_in_tree(), "shell and repairs cut away together")
			app.cutaway = false
			app._refresh(0)
			t.ok(house.is_visible_in_tree(), "shell restored")
		app.toggle_landscape()
		t.ok(app.village.structures.all(func(n): return n.scene_file_path != Catalogue.path("BREZ-DWELLING-001/dwelling")), "full settlement keeps its own structures")
		for h in app.world.village.houses:
			t.ok(not h.has("maintenance"), "full settlement keeps its existing house")
			var house: Node3D = app.village.homesteads[int(h.id)].view.house
			var roof := house.find_child("Roof", true, false) as MeshInstance3D
			t.ok(roof.get_surface_override_material(0) == null, "full settlement roof retains its imported material")
	quit(t.finish("mini_house_repairs"))
