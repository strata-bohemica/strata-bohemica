extends Node3D
## Static surveyed groups. Proof-scene offsets retain contact between fitted parts.
const Schema = preload("res://museum/core/schema.gd")
const Catalogue = preload("res://museum/assets/catalogue.gd")
const CUTOVER_M := 75.0
var groups: Array[Dictionary] = []

func build(epoch: String, terrain, homesteads: Dictionary) -> void:
	var definitions: Dictionary = Schema.load_json("res://museum/data/landscape/assemblies.json")
	for id in definitions:
		var record: Dictionary = definitions[id]
		if not record.epochs.is_empty() and epoch not in record.epochs:
			continue
		var anchor := Node3D.new()
		anchor.name = id
		add_child(anchor)
		var x := float(record.xz[0])
		var z := float(record.xz[1])
		anchor.position = Vector3(x, terrain.height_at(x, z), z)
		anchor.rotation.y = deg_to_rad(record.yaw)
		if record.has("workplace"):
			var station: Dictionary = record.workplace
			var prop: Node3D = homesteads[int(station.house)].view.props[station.prop].nodes[0]
			# The incoming epoch can still be outside the scene tree during a switch.
			var relative := prop.transform
			var parent := prop.get_parent()
			while parent != get_parent():
				relative = (parent as Node3D).transform * relative
				parent = parent.get_parent()
			anchor.transform = relative.translated_local(Vector3.UP * float(station.height_offset))
		groups.append({"anchor": anchor, "record": record, "levels": {}, "active": ""})

func update_camera(eye: Vector3) -> void:
	for group in groups:
		var anchor: Node3D = group.anchor
		var use_far := not (group.record.far as Array).is_empty() and eye.distance_squared_to(anchor.global_position) > CUTOVER_M * CUTOVER_M
		var level := "far" if use_far else "near"
		if group.active == level:
			continue
		if not group.levels.has(level):
			var parts := Node3D.new()
			anchor.add_child(parts)
			for item in group.record[level]:
				var node := Catalogue.instantiate(item.model)
				parts.add_child(node)
				node.position = Vector3(item.offset[0], item.offset[1], item.offset[2])
				node.rotation.y = deg_to_rad(item.yaw)
			group.levels[level] = parts
		if group.active != "":
			group.levels[group.active].visible = false
		group.levels[level].visible = true
		group.active = level
