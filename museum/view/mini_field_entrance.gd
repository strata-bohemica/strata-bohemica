extends RefCounted
## East plot, Březnice Mini. See research/breznice-field-edges.md (class F).

const PATH_END := Vector2(59.02, -3.55)        # breznice-mini.json paths[16], last point
const PATH_PREV := Vector2(58.44, -3.87)       # the point before it: gives the path's arriving tangent
const FURROW_DIR := Vector2(0.3511, -0.9363)   # breznice-furrows.json fields[0].dir (furrows run along it; points north)
const PATH_WIDTH := 1.7                        # terrain_view._ribbon_mesh width for village paths
const PATH_LIFT := 0.075                        # the path ribbon's lift over the ground

# --- Shape (all F). -----------------------------------------------------------------------------------------------
const BACK_M := 4.0          # overlap back along the path, where the path's own fade-out meets this strip's fade-in
const AHEAD_CHORD_M := 3.9   # chord of the headland run from the path end (arc ~3.92 m)
const WIDTH_END := 2.3       # full width out on the headland (<= 2.4 m including the gentle bend)
const WIDEN_LEN := 1.6       # metres over which the path width opens to the headland width
const LIFT := 0.075          # over the furrow patch (0.05 + its 1 m triangulation error) and over the path (0.06)
const SEGMENTS := 20         # along
const COLUMNS := 6           # across (7 vertex columns)
const ALPHA_ACROSS := [0.0, 0.5, 0.82, 0.9, 0.82, 0.5, 0.0]
const LIP_ACROSS := [0.0, 0.012, 0.004, 0.0, 0.004, 0.012, 0.0]   # trodden soil pushed to the lips
const SEED := 105100
const MAX_TRIANGLES := 800

const PATH_DARK := Color(0.21, 0.19, 0.105)    # mini_path.gdshader, unworn
const PATH_WORN := Color(0.39, 0.30, 0.19)     # mini_path.gdshader, worn

## Per season: ground colours (centre, lip, edge), lip relief scale, and the scatter counts.
const LOOKS := {
	"spring": {"centre": Color(0.29, 0.21, 0.13), "lip": Color(0.24, 0.18, 0.11), "edge": Color(0.22, 0.19, 0.11),
		"lip_scale": 1.6, "weeds": 9, "weed_h": [0.06, 0.12], "weed": Color(0.42, 0.60, 0.24), "weed_tip": Color(0.55, 0.72, 0.30),
		"crop": 0, "clods": 14, "straw": 0, "ice": 0},
	"summer": {"centre": Color(0.46, 0.38, 0.25), "lip": Color(0.37, 0.31, 0.19), "edge": Color(0.30, 0.30, 0.16),
		"lip_scale": 1.0, "weeds": 22, "weed_h": [0.22, 0.45], "weed": Color(0.30, 0.42, 0.17), "weed_tip": Color(0.52, 0.56, 0.26),
		"crop": 10, "crop_h": [0.55, 0.80], "crop_col": Color(0.42, 0.50, 0.22), "crop_tip": Color(0.72, 0.64, 0.33),
		"clods": 0, "straw": 0, "ice": 0},
	"autumn": {"centre": Color(0.40, 0.31, 0.19), "lip": Color(0.35, 0.28, 0.17), "edge": Color(0.33, 0.28, 0.15),
		"lip_scale": 1.2, "weeds": 16, "weed_h": [0.18, 0.38], "weed": Color(0.40, 0.33, 0.18), "weed_tip": Color(0.55, 0.43, 0.24),
		"crop": 14, "crop_h": [0.08, 0.14], "crop_col": Color(0.62, 0.54, 0.33), "crop_tip": Color(0.78, 0.69, 0.44),
		"clods": 0, "straw": 10, "ice": 0},
	"winter": {"centre": Color(0.45, 0.41, 0.36), "lip": Color(0.68, 0.70, 0.72), "edge": Color(0.52, 0.50, 0.46),
		"lip_scale": 0.8, "weeds": 12, "weed_h": [0.14, 0.28], "weed": Color(0.36, 0.30, 0.22), "weed_tip": Color(0.48, 0.41, 0.31),
		"crop": 0, "clods": 0, "straw": 0, "ice": 2},
}

## Builds the entrance under `parent`. `terrain` needs height_at(x, z) and normal_at(x, z) (core/terrain.gd).
static func build(parent: Node3D, terrain, season_id: String) -> void:
	var key: String = season_id if LOOKS.has(season_id) else "summer"
	var look: Dictionary = LOOKS[key]
	var rng := RandomNumberGenerator.new()
	rng.seed = SEED + LOOKS.keys().find(key)
	var origin := Vector3(PATH_END.x, _height(terrain, PATH_END.x, PATH_END.y), PATH_END.y)
	var m := Builder.new(origin)
	_ground(m, terrain, look)
	_scatter(m, terrain, look, rng)
	assert(m.triangles() <= MAX_TRIANGLES, "field entrance over its triangle budget")
	var mesh := m.commit()
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.render_priority = 2
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.roughness = 1.0
	var inst := MeshInstance3D.new()
	inst.name = "FieldEntrance0"
	inst.mesh = mesh
	inst.material_override = mat
	inst.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	inst.position = origin
	inst.set_meta("evidence_class", "F")
	inst.set_meta("season", key)
	inst.set_meta("source", "Šálková et al. 2022, doi:10.1038/s41598-022-24753-x (crop and weed presence only)")
	parent.add_child(inst)

# --- Centreline: straight back along the path, a Hermite bend from the path's tangent onto the headland. -----------

## The path's arriving direction (unit).
static func path_tangent() -> Vector2:
	return (PATH_END - PATH_PREV).normalized()

## The headland's direction: across the furrows, on the side the path is heading (unit).
static func headland_dir() -> Vector2:
	var across := Vector2(-FURROW_DIR.y, FURROW_DIR.x).normalized()
	return across if across.dot(path_tangent()) > 0.0 else -across

## Centre point at s metres from the path end (negative s runs back along the path).
static func center(s: float) -> Vector2:
	var t0 := path_tangent()
	if s <= 0.0:
		return PATH_END + t0 * s
	var u := clampf(s / AHEAD_CHORD_M, 0.0, 1.0)
	var p1 := PATH_END + headland_dir() * AHEAD_CHORD_M
	var u2 := u * u
	var u3 := u2 * u
	return PATH_END * (2.0 * u3 - 3.0 * u2 + 1.0) + t0 * AHEAD_CHORD_M * (u3 - 2.0 * u2 + u) \
		+ p1 * (-2.0 * u3 + 3.0 * u2) + headland_dir() * AHEAD_CHORD_M * (u3 - u2)

## Unit tangent at s.
static func tangent(s: float) -> Vector2:
	var t0 := path_tangent()
	if s <= 0.0:
		return t0
	var u := clampf(s / AHEAD_CHORD_M, 0.0, 1.0)
	var p1 := PATH_END + headland_dir() * AHEAD_CHORD_M
	var d := PATH_END * (6.0 * u * u - 6.0 * u) + t0 * AHEAD_CHORD_M * (3.0 * u * u - 4.0 * u + 1.0) \
		+ p1 * (-6.0 * u * u + 6.0 * u) + headland_dir() * AHEAD_CHORD_M * (3.0 * u * u - 2.0 * u)
	return d.normalized()

## Unit side vector at s, pointing to the north (field-edge) side; minus it is the crop (furrow) side.
static func north_side(s: float) -> Vector2:
	var t := tangent(s)
	var side := Vector2(-t.y, t.x)
	return side if side.dot(FURROW_DIR) > 0.0 else -side

## Full width at s: the path's width at the join, opening to the headland width.
static func width(s: float) -> float:
	return lerpf(PATH_WIDTH, WIDTH_END, smoothstep(0.0, WIDEN_LEN, s))

## Alpha along the strip: fades in over the path's own fade-out, frays out at the far end.
static func along_alpha(s: float) -> float:
	return smoothstep(-BACK_M, -0.45, s) * (1.0 - smoothstep(AHEAD_CHORD_M - 1.0, AHEAD_CHORD_M, s))

# --- Ground strip ------------------------------------------------------------------------------------------------

static func _ground(m: Builder, terrain, look: Dictionary) -> void:
	var cols := COLUMNS + 1
	for i in range(SEGMENTS + 1):
		var s := -BACK_M + (BACK_M + AHEAD_CHORD_M) * float(i) / SEGMENTS
		var c := center(s)
		var side := north_side(s)
		var half := width(s) * 0.5
		var ahead := smoothstep(0.0, 1.5, s)       # 0 on the path (flat ribbon, path colours), 1 on the headland
		var a_s := along_alpha(s)
		for j in range(cols):
			var v := -1.0 + 2.0 * float(j) / COLUMNS
			var q := c + side * v * half
			var lift := lerpf(PATH_LIFT, LIFT, ahead) + float(LIP_ACROSS[j]) * float(look.lip_scale) * ahead
			_vert(m, terrain, q, lift, _normal(terrain, q), _ground_color(look, q, absf(v), ahead, float(ALPHA_ACROSS[j]) * a_s))
	for i in range(SEGMENTS):
		for j in range(COLUMNS):
			var a := i * cols + j
			m.quad(a, a + 1, a + cols, a + cols + 1)

static func _ground_color(look: Dictionary, q: Vector2, across: float, ahead: float, alpha: float) -> Color:
	var grain := sin(q.x * 4.1 + sin(q.y * 2.7)) * cos(q.y * 3.3)         # the path shader's grain, for a seamless join
	var wear := smoothstep(0.32, 0.78, alpha + 0.10 * grain)
	var on_path := PATH_DARK.lerp(PATH_WORN, wear)
	var c: Color = look.centre
	if across > 0.5:
		c = c.lerp(look.lip, smoothstep(0.5, 0.67, across)).lerp(look.edge, smoothstep(0.67, 1.0, across))
	c = on_path.lerp(c, ahead) * (1.0 + 0.075 * grain)
	c.a = alpha
	return c

# --- Scatter: weeds, crop strays or stubble, clods, straw, ice (counts per season in LOOKS). --------------------------

static func _scatter(m: Builder, terrain, look: Dictionary, rng: RandomNumberGenerator) -> void:
	var weed_h: Array = look.weed_h
	for k in int(look.weeds):
		var side := 1.0 if k % 3 != 0 else -1.0                  # weeds mostly on the unploughed north margin
		var p := _margin_point(rng, side, 0.62, 0.9)
		_tuft(m, terrain, p, rng, 3, rng.randf_range(weed_h[0], weed_h[1]), 0.07, look.weed, look.weed_tip)
	if int(look.crop) > 0:
		var crop_h: Array = look.crop_h
		for k in int(look.crop):                                 # strays or stubble only on the crop (furrow) side
			var p := _margin_point(rng, -1.0, 0.7, 0.92)
			_tuft(m, terrain, p, rng, 4, rng.randf_range(crop_h[0], crop_h[1]), 0.03, look.crop_col, look.crop_tip)
	for k in int(look.clods):
		var side := -1.0 if k % 2 == 0 else 1.0
		_clod(m, terrain, _margin_point(rng, side, 0.45, 0.72), rng, look.lip)
	for k in int(look.straw):
		_flat(m, terrain, _margin_point(rng, -1.0 if k % 2 == 0 else 1.0, 0.0, 0.7), rng.randf_range(0.0, TAU),
			Vector2(0.14, 0.012), Color(0.80, 0.70, 0.45, 1.0))
	for k in int(look.ice):
		var s := 1.2 + 1.3 * float(k)
		_flat(m, terrain, center(s) + north_side(s) * 0.25 * (1.0 if k == 0 else -1.0), tangent(s).angle(),
			Vector2(0.28, 0.09), Color(0.74, 0.80, 0.84, 0.85))

## A point on the headland part, at |v| in [lo, hi] of the half width, on `side` (+1 north, -1 crop side).
static func _margin_point(rng: RandomNumberGenerator, side: float, lo: float, hi: float) -> Vector2:
	var s := rng.randf_range(0.3, AHEAD_CHORD_M - 0.35)
	return center(s) + north_side(s) * side * rng.randf_range(lo, hi) * width(s) * 0.5

## A tuft of `blades` triangles leaning out from p; horizontal reach <= 0.4 * spread + 0.12 m + 0.028 m.
static func _tuft(m: Builder, terrain, p: Vector2, rng: RandomNumberGenerator, blades: int, h: float, spread: float, foot: Color, tip: Color) -> void:
	var y := _height(terrain, p.x, p.y) + LIFT
	var turn := rng.randf_range(0.0, TAU)
	for b in blades:
		var ang := turn + TAU * float(b) / blades
		var out := Vector3(cos(ang), 0.0, sin(ang))
		var across := out.cross(Vector3.UP) * 0.028
		var base := Vector3(p.x, y, p.y) + out * spread * 0.4
		var top := base + out * (0.04 + 0.08 * rng.randf()) + Vector3.UP * h * rng.randf_range(0.8, 1.0)
		var first: int = m.verts.size()
		for q in [base - across, base + across]:
			m.raw(q, Vector3.UP, foot)
		m.raw(top, Vector3.UP, tip)
		m.tri(first, first + 1, first + 2)

## A soil clod: three faces up to an apex.
static func _clod(m: Builder, terrain, p: Vector2, rng: RandomNumberGenerator, col: Color) -> void:
	var y := _height(terrain, p.x, p.y) + LIFT
	var r := rng.randf_range(0.05, 0.09)
	var turn := rng.randf_range(0.0, TAU)
	var first: int = m.verts.size()
	for k in 3:
		var a := turn + TAU * float(k) / 3.0
		m.raw(Vector3(p.x + cos(a) * r, y, p.y + sin(a) * r), Vector3.UP, col.darkened(0.12))
	m.raw(Vector3(p.x, y + r * 0.7, p.y), Vector3.UP, col.lightened(0.08))
	for k in 3:
		m.tri(first + k, first + (k + 1) % 3, first + 3)

## A flat quad lying on the ground (straw, ice), half extents `half`, rotated by `yaw` in the xz plane.
static func _flat(m: Builder, terrain, p: Vector2, yaw: float, half: Vector2, col: Color) -> void:
	var along := Vector2(cos(yaw), sin(yaw))
	var across := Vector2(-along.y, along.x)
	var first: int = m.verts.size()
	for c in [Vector2(-1, -1), Vector2(1, -1), Vector2(-1, 1), Vector2(1, 1)]:
		var q: Vector2 = p + along * c.x * half.x + across * c.y * half.y
		m.raw(Vector3(q.x, _height(terrain, q.x, q.y) + LIFT + 0.008, q.y), _normal(terrain, q), col)
	m.quad(first, first + 1, first + 2, first + 3)

# --- Mesh helpers --------------------------------------------------------------------------------------------------

static func _vert(m: Builder, terrain, q: Vector2, lift: float, n: Vector3, col: Color) -> void:
	m.raw(Vector3(q.x, _height(terrain, q.x, q.y) + lift, q.y), n, col)

## Accumulates one surface. Vertices are given in world space and stored local to the node (placed at `origin`).
class Builder:
	var origin: Vector3
	var verts := PackedVector3Array()
	var norms := PackedVector3Array()
	var cols := PackedColorArray()
	var idx := PackedInt32Array()

	func _init(p_origin: Vector3) -> void:
		origin = p_origin

	func count() -> int:
		return verts.size()

	func triangles() -> int:
		return idx.size() / 3

	func raw(world: Vector3, n: Vector3, col: Color) -> void:
		verts.append(world - origin)
		norms.append(n)
		cols.append(col)

	## Quad a-b / c-d (a, b one row; c, d the next) as two upward-facing triangles.
	func quad(a: int, b: int, c: int, d: int) -> void:
		tri(a, c, b)
		tri(b, c, d)

	## Triangle wound so Godot treats it as front-facing from above (terrain_view._tri).
	func tri(a: int, b: int, c: int) -> void:
		var n := (verts[b] - verts[a]).cross(verts[c] - verts[a])
		if n.dot(Vector3.UP) > 0.0:
			idx.append_array([a, c, b])
		else:
			idx.append_array([a, b, c])

	func commit() -> ArrayMesh:
		var arrays := []
		arrays.resize(Mesh.ARRAY_MAX)
		arrays[Mesh.ARRAY_VERTEX] = verts
		arrays[Mesh.ARRAY_NORMAL] = norms
		arrays[Mesh.ARRAY_COLOR] = cols
		arrays[Mesh.ARRAY_INDEX] = idx
		var mesh := ArrayMesh.new()
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		return mesh

static func _height(terrain, x: float, z: float) -> float:
	return float(terrain.height_at(x, z)) if terrain != null else 0.0

static func _normal(terrain, q: Vector2) -> Vector3:
	return terrain.normal_at(q.x, q.y) if terrain != null and terrain.has_method("normal_at") else Vector3.UP
