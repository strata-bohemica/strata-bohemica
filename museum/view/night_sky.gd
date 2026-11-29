extends Node3D
## The night sky: a fixed field of stars and a moon, shown when the day is dark. It follows the camera's position
## (so it never clips into the terrain) but not its rotation: the stars keep their world directions, like a sky.
## Deterministic: the same seed gives the same stars; nothing here is a function of time beyond the night factor.

const STAR_COUNT := 700
const RADIUS := 450.0
const MOON_DIR := Vector3(-0.30, -0.42, -0.86)   # low, in the band the downward default camera sees above the terrain disc
const SEED := 880

var stars: MultiMeshInstance3D
var moon: Sprite3D
var star_mat: StandardMaterial3D
var _moon_tex: ImageTexture

func build() -> void:
	var quad := QuadMesh.new()
	quad.size = Vector2(1.0, 1.0)
	star_mat = StandardMaterial3D.new()
	star_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	star_mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	star_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	star_mat.vertex_color_use_as_albedo = true
	star_mat.albedo_color = Color(1, 1, 1, 0)
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	mm.mesh = quad
	mm.instance_count = STAR_COUNT
	var rng := RandomNumberGenerator.new()
	rng.seed = SEED
	for i in STAR_COUNT:
		# the whole sphere: the terrain disc hides the lower stars, the background band above it shows the rest
		var u := rng.randf()
		var y := rng.randf_range(-1.0, 1.0)
		var r := sqrt(maxf(1.0 - y * y, 0.0))
		var theta := TAU * u
		var dir := Vector3(r * cos(theta), y, r * sin(theta))
		var s := rng.randf_range(0.5, 1.7)
		mm.set_instance_transform(i, Transform3D(Basis.IDENTITY.scaled(Vector3(s, s, s)), dir * RADIUS))
		var b := rng.randf_range(0.55, 1.0)
		mm.set_instance_color(i, Color(b, b, b, 1.0))
	stars = MultiMeshInstance3D.new()
	stars.multimesh = mm
	stars.material_override = star_mat
	stars.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(stars)
	moon = Sprite3D.new()
	_moon_tex = _moon_texture()
	moon.texture = _moon_tex
	moon.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	moon.pixel_size = 0.01
	moon.scale = Vector3(16, 16, 16)          # about 10 m across at 450 m: a stylised, small disc
	moon.position = MOON_DIR.normalized() * RADIUS
	moon.modulate = Color(1, 1, 1, 0)
	add_child(moon)
	visible = false

## `night` 0 (day) .. 1 (full night): the stars and the moon fade in with the dark.
func apply(night: float) -> void:
	var n := clampf(night, 0.0, 1.0)
	visible = n > 0.03
	if not visible:
		return
	star_mat.albedo_color = Color(1, 1, 1, n)
	moon.modulate = Color(1, 1, 1, smoothstep(0.05, 0.55, n))

func _moon_texture() -> ImageTexture:
	var size := 64
	var img := Image.create(size, size, false, Image.FORMAT_RGBA8)
	var c := (size - 1) * 0.5
	for y in size:
		for x in size:
			var d := Vector2(x - c, y - c).length() / c
			var a := clampf(1.0 - smoothstep(0.82, 1.0, d), 0.0, 1.0)
			var shade := 0.92 + 0.08 * cos(d * 2.2)          # a slightly uneven disc, not a flat circle
			img.set_pixel(x, y, Color(shade, shade, shade * 0.98, a))
	# a few darker maria
	for m in [Vector2(-0.22, -0.18), Vector2(0.18, 0.12), Vector2(0.05, 0.32), Vector2(-0.12, 0.28)]:
		var mc := Vector2(c, c) + (m as Vector2) * c
		for y in size:
			for x in size:
				var d := Vector2(x - mc.x, y - mc.y).length()
				if d < c * 0.16:
					var px := img.get_pixel(x, y)
					var k := 0.86
					img.set_pixel(x, y, Color(px.r * k, px.g * k, px.b * k, px.a))
	return ImageTexture.create_from_image(img)
