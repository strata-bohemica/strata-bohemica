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

## Local height of the dome at radius r (0 at the buried base ring, height at the top).
func surface_y(r: float) -> float:
	var radius := float(mound.get_meta("radius", 1.0)) if mound != null else 1.0
	var t := clampf(r / maxf(radius, 0.001), 0.0, 1.0)
	var h := float(mound.get_meta("height", 1.0)) if mound != null else 1.0
	return h * (1.0 + SINK) * sqrt(maxf(0.0, 1.0 - t * t))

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
	mound.set_meta("radius", radius)
	mound.set_meta("height", height)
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
		var r := radius * rng.randf_range(0.72, 0.92)
		var stone := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = rng.randf_range(0.18, 0.34)
		sm.height = sm.radius * rng.randf_range(1.1, 1.6)
		sm.radial_segments = 8
		sm.rings = 4
		stone.mesh = sm
		stone.material_override = stone_mat
		stone.position = Vector3(cos(a) * r, surface_y(r) + sm.height * 0.2, sin(a) * r)
		stone.rotation.y = rng.randf_range(0.0, TAU)
		stone.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		add_child(stone)
		stones.append(stone)
	if bool(b.get("stele", false)):
		var box := BoxMesh.new()
		box.size = Vector3(0.34, 0.75, 0.2)
		stele = MeshInstance3D.new()
		stele.mesh = box
		stele.material_override = stone_mat
		var sr := radius * 0.22
		stele.position = Vector3(cos(0.7) * sr, surface_y(sr) + 0.75 * 0.2, sin(0.7) * sr)
		stele.rotation = Vector3(deg_to_rad(rng.randf_range(-4.0, 4.0)), rng.randf_range(0.0, TAU), deg_to_rad(rng.randf_range(-4.0, 4.0)))
		stele.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		add_child(stele)
