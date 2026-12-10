extends Node3D
## Static surveyed groups. Proof-scene offsets retain contact between fitted parts.
const Schema = preload("res://museum/core/schema.gd")
const CollectionModel = preload("res://museum/view/collection_model.gd")
const CUTOVER_M := 75.0
var groups: Array[Dictionary] = []

func build(epoch: String, terrain, homesteads: Dictionary, landscape: String = "twin_crowns") -> void:
	var definitions: Dictionary = Schema.load_json("res://museum/data/landscape/assemblies.json")
	for id in definitions:
		var record: Dictionary = definitions[id]
		if record.get("landscape", "twin_crowns") != landscape:
			continue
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
			var household: Dictionary = homesteads.get(int(station.house), {})
			var view: Node3D = household.get("view")
			if view != null and view.props.has(station.prop):
				var props: Array = view.props[station.prop].nodes
				if not props.is_empty():
					var prop: Node3D = props[0]
					var relative := prop.transform
					var parent := prop.get_parent_node_3d()
					while parent != null and parent != get_parent():
						relative = parent.transform * relative
						parent = parent.get_parent_node_3d()
					if parent != null:
						anchor.transform = relative.translated_local(Vector3.UP * float(station.height_offset))

		groups.append({"anchor": anchor, "record": record, "levels": {}, "active": ""})

func update_camera(eye: Vector3, allow_detail := true) -> void:
	var nearest: Node3D
	var distance := CUTOVER_M * CUTOVER_M
	for group in groups:
		var candidate: Node3D = group.anchor
		var candidate_distance := eye.distance_squared_to(candidate.global_position)
		if allow_detail and candidate_distance < distance:
			distance = candidate_distance
			nearest = candidate
	for group in groups:
		var anchor: Node3D = group.anchor
		var close := anchor == nearest
		var use_far := not (group.record.far as Array).is_empty() and not close
		var level := "far" if use_far else "near"
		if group.active == level and group.get("close", false) == close:
			continue
		group.close = close
		if group.levels.has("near"):
			var previous: Node = group.levels.near
			anchor.remove_child(previous)
			previous.queue_free()
			group.levels.erase("near")
		if not group.levels.has(level):
			var parts := Node3D.new()
			anchor.add_child(parts)
			for item in group.record[level]:
				var node := CollectionModel.new()
				node.setup(item.model)
				parts.add_child(node)
				node.position = Vector3(item.offset[0], item.offset[1], item.offset[2])
				node.rotation.y = deg_to_rad(item.yaw)
				if close:
					node.request_detail.call_deferred()
			group.levels[level] = parts
		if group.levels.has(group.active):
			group.levels[group.active].visible = false
		group.levels[level].visible = true
		group.active = level
