extends Node3D
## A low Ha C barrow (SB-079). Procedural: a grassed, slightly irregular dome blended into the terrain, a stone
## kerb at its foot and an optional stele. The barrow is a class-F memory layer; its size is data and must stay
## within the South Bohemian limits (<= 20 m diameter, usually <= 2 m high, no sunken chamber).
## The HAL-BURIAL-001 return was evaluated and rejected for this scene: its flat grassed disc read as a lawn,
## not a mound.

const SEGMENTS := 48
const RINGS := 14
const APRON := 1.08
const APRON_DROP := 0.3
const GRASS := Color("#626c3d")
const DRY := Color("#77734a")
const EARTH := Color("#6b5236")
const STONE := Color("#8b897d")

var mound: MeshInstance3D
var stones: Array[MeshInstance3D] = []
var stele: MeshInstance3D
var _radius := 1.0
var _height := 1.0

## Local height of the dome at radius r (0 at the base ring, height at the top).
func surface_y(r: float) -> float:
	var t := clampf(r / maxf(_radius, 0.001), 0.0, 1.0)
	return _height * (1.0 - t * t)

func build(terrain, b: Dictionary) -> void:
	var center := Vector2(float(b.pos[0]), float(b.pos[1]))
	_radius = float(b.diameter_m) * 0.5
	_height = float(b.height_m)
	var ground: float = terrain.height_at(center.x, center.y)
	position = Vector3(center.x, ground, center.y)
	rotation.y = deg_to_rad(float(b.yaw_deg))
	var seed := int(b.get("seed", 11))
	var mesh := _dome_mesh(terrain, center, ground, seed)
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.roughness = 1.0
	mat.metallic = 0.0
	mound = MeshInstance3D.new()
	mound.mesh = mesh
	mound.material_override = mat
	mound.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	add_child(mound)
	var stone_mat := StandardMaterial3D.new()
	stone_mat.albedo_color = STONE
	stone_mat.roughness = 1.0
	var rng := RandomNumberGenerator.new()
	rng.seed = seed
	var count := int(b.get("stones", 12))
	for i in count:
		var a := TAU * float(i) / float(count) + rng.randf_range(-0.1, 0.1)
		var r := _radius * rng.randf_range(0.98, 1.06)
		var sm := SphereMesh.new()
		sm.radius = rng.randf_range(0.18, 0.34)
		sm.height = sm.radius * rng.randf_range(1.0, 1.5)
		sm.radial_segments = 8
		sm.rings = 4
		var stone := MeshInstance3D.new()
		stone.mesh = sm
		stone.material_override = stone_mat
		var lx := cos(a) * r
		var lz := sin(a) * r
		var wx := center.x + cos(rotation.y) * lx + sin(rotation.y) * lz
		var wz := center.y - sin(rotation.y) * lx + cos(rotation.y) * lz
		var g: float = terrain.height_at(wx, wz) - ground
		stone.position = Vector3(lx, g + sm.height * 0.15, lz)
		stone.rotation.y = rng.randf_range(0.0, TAU)
		stone.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		add_child(stone)
		stones.append(stone)
	if bool(b.get("stele", false)):
		var box := BoxMesh.new()
		box.size = Vector3(0.4, 1.0, 0.22)
		stele = MeshInstance3D.new()
		stele.mesh = box
		stele.material_override = stone_mat
		var sr := _radius * 0.12
		stele.position = Vector3(cos(0.7) * sr, surface_y(sr) + box.size.y * 0.18, sin(0.7) * sr)
		stele.rotation = Vector3(deg_to_rad(rng.randf_range(-4.0, 4.0)), rng.randf_range(0.0, TAU), deg_to_rad(rng.randf_range(-4.0, 4.0)))
		stele.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		add_child(stele)

func _dome_mesh(terrain, center: Vector2, ground: float, seed: int) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var verts: Array[Vector3] = []
	var cols: Array[Color] = []
	var rings: Array[PackedInt32Array] = []
	var idx: Array[int] = []
	var rng := RandomNumberGenerator.new()
	rng.seed = seed
	var phase := rng.randf_range(0.0, TAU)
	var phase2 := rng.randf_range(0.0, TAU)
	# centre
	_add_vert(st, verts, cols, Vector3(0.0, _height, 0.0), GRASS.lerp(DRY, 0.35), center, ground)
	for i in range(1, RINGS + 1):
		var t := float(i) / float(RINGS)
		var ring := PackedInt32Array()
		for j in SEGMENTS:
			var a := TAU * float(j) / float(SEGMENTS)
			var wob := 1.0 + 0.055 * sin(3.0 * a + phase) + 0.025 * sin(7.0 * a + phase2)
			var rr := _radius * t * wob
			var prof := _height * (1.0 - t * t) * (1.0 + 0.035 * sin(2.0 * a + phase))
			var lx := cos(a) * rr
			var lz := sin(a) * rr
			var wx := center.x + cos(rotation.y) * lx + sin(rotation.y) * lz
			var wz := center.y - sin(rotation.y) * lx + cos(rotation.y) * lz
			var g: float = terrain.height_at(wx, wz) - ground
			var c := GRASS.lerp(DRY, smoothstep(0.15, 0.9, 1.0 - t))
			var wobble := 0.03 * sin(wx * 0.7 + 1.3) * cos(wz * 0.6)
			c = c.lightened(wobble) if wobble > 0.0 else c.darkened(-wobble)
			ring.append(verts.size())
			_add_vert(st, verts, cols, Vector3(lx, g + prof, lz), c, center, ground)
		rings.append(ring)
	# apron ring, buried below the terrain so the seam is hidden
	var apron := PackedInt32Array()
	for j in SEGMENTS:
		var a := TAU * float(j) / float(SEGMENTS)
		var wob := 1.0 + 0.055 * sin(3.0 * a + phase) + 0.025 * sin(7.0 * a + phase2)
		var rr := _radius * APRON * wob
		var lx := cos(a) * rr
		var lz := sin(a) * rr
		var wx := center.x + cos(rotation.y) * lx + sin(rotation.y) * lz
		var wz := center.y - sin(rotation.y) * lx + cos(rotation.y) * lz
		var g: float = terrain.height_at(wx, wz) - ground
		apron.append(verts.size())
		_add_vert(st, verts, cols, Vector3(lx, g - APRON_DROP, lz), EARTH, center, ground)
	# centre fan
	for j in SEGMENTS:
		_tri(idx, verts, 0, rings[0][j], rings[0][(j + 1) % SEGMENTS])
	# dome rings
	for i in range(rings.size() - 1):
		var inner := rings[i]
		var outer := rings[i + 1]
		for j in SEGMENTS:
			var jn := (j + 1) % SEGMENTS
			_tri(idx, verts, inner[j], outer[j], inner[jn])
			_tri(idx, verts, inner[jn], outer[j], outer[jn])
	# skirt from the base ring to the buried apron
	var base := rings[rings.size() - 1]
	for j in SEGMENTS:
		var jn := (j + 1) % SEGMENTS
		_tri(idx, verts, base[j], apron[j], base[jn])
		_tri(idx, verts, base[jn], apron[j], apron[jn])
	for i in verts.size():
		st.set_color(cols[i])
		st.add_vertex(verts[i])
	for i in idx:
		st.add_index(i)
	st.generate_normals()
	return st.commit()

func _add_vert(st: SurfaceTool, verts: Array[Vector3], cols: Array[Color], v: Vector3, c: Color, _center: Vector2, _ground: float) -> void:
	verts.append(v)
	cols.append(c)

func _tri(idx: Array[int], verts: Array[Vector3], a: int, b: int, c: int) -> void:
	var va := verts[a]
	var vb := verts[b]
	var vc := verts[c]
	var n := (vb - va).cross(vc - va)
	var want := Vector3((va.x + vb.x + vc.x) / 3.0, 1.0, (va.z + vb.z + vc.z) / 3.0)
	if n.dot(want) > 0.0:
		idx.append_array([a, c, b])
	else:
		idx.append_array([a, b, c])
