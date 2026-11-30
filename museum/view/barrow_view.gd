extends Node3D
## A low Ha C barrow (SB-079). Procedural: a grassed dome sunk into the terrain, a ring of stones and an optional
## stele. The barrow is a class-F memory layer; its size is data and must stay within the South Bohemian limits
## (<= 20 m diameter, usually <= 2 m high, no sunken chamber).
## The HAL-BURIAL-001 return was evaluated and rejected for this scene: its flat grassed disc read as a lawn,
## not a mound.

const GRASS := Color("#66703f")
const STONE := Color("#8b897d")
const SINK := 0.25                 # share of the height buried into the terrain, hiding the seam on uneven ground

var mound: MeshInstance3D
var stones: Array[MeshInstance3D] = []
var stele: MeshInstance3D

func build(terrain, b: Dictionary) -> void:
	var center := Vector2(float(b.pos[0]), float(b.pos[1]))
	var radius := float(b.diameter_m) * 0.5
	var height := float(b.height_m)
	var ground: float = terrain.height_at(center.x, center.y)
	position = Vector3(center.x, ground - height * SINK, center.y)
	rotation.y = deg_to_rad(float(b.yaw_deg))
	var grass := StandardMaterial3D.new()
	grass.albedo_color = GRASS
	grass.roughness = 1.0
	grass.metallic = 0.0
	var sphere := SphereMesh.new()
	sphere.radius = radius
	sphere.height = 2.0 * radius
	sphere.radial_segments = 40
	sphere.rings = 20
	mound = MeshInstance3D.new()
	mound.mesh = sphere
	mound.material_override = grass
	mound.scale = Vector3(1.0, (height * (1.0 + SINK)) / radius, 1.0)
	mound.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	add_child(mound)
	var stone_mat := StandardMaterial3D.new()
	stone_mat.albedo_color = STONE
	stone_mat.roughness = 1.0
	var rng := RandomNumberGenerator.new()
	rng.seed = int(b.get("seed", 11))
	var count := int(b.get("stones", 12))
	for i in count:
		var a := TAU * float(i) / float(count) + rng.randf_range(-0.12, 0.12)
		var r := radius * rng.randf_range(0.82, 0.98)
		var stone := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = rng.randf_range(0.18, 0.38)
		sm.height = sm.radius * rng.randf_range(1.1, 1.7)
		sm.radial_segments = 8
		sm.rings = 4
		stone.mesh = sm
		stone.material_override = stone_mat
		stone.position = Vector3(cos(a) * r, height * SINK * 0.6 + sm.height * 0.25, sin(a) * r)
		stone.rotation.y = rng.randf_range(0.0, TAU)
		stone.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		add_child(stone)
		stones.append(stone)
	if bool(b.get("stele", false)):
		var box := BoxMesh.new()
		box.size = Vector3(0.34, 0.95, 0.2)
		stele = MeshInstance3D.new()
		stele.mesh = box
		stele.material_override = stone_mat
		stele.position = Vector3(rng.randf_range(-0.25, 0.25), height * 0.78, rng.randf_range(-0.25, 0.25))
		stele.rotation = Vector3(deg_to_rad(rng.randf_range(-4.0, 4.0)), rng.randf_range(0.0, TAU), deg_to_rad(rng.randf_range(-4.0, 4.0)))
		stele.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		add_child(stele)
