extends RefCounted
## Low rough grass along the southern lip of the east field. Centreline follows
## the actual field outline, in world (east, south) metres. See breznice-field-edges.md.
const LIP := [Vector2(48.66, 15.36), Vector2(50.89, 15.76), Vector2(53.18, 15.74),
	Vector2(55.47, 15.48), Vector2(57.4, 14.68)]
const COLOURS := {"spring": Color("#849042"), "summer": Color("#828148"),
	"autumn": Color("#a38956"), "winter": Color("#9c957d")}
const HEIGHT := {"spring": 0.44, "summer": 0.78, "autumn": 0.62, "winter": 0.27}

static func build(parent: Node3D, terrain, season_id: String) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 110053
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	var grass: Color = COLOURS[season_id]
	# A broken sward under the blades keeps the growth readable when a blade is subpixel.
	var previous_inner := Vector2.ZERO
	var previous_outer := Vector2.ZERO
	for step in 33:
		var progress := step / 32.0
		var along := progress * (LIP.size() - 1)
		var segment := mini(floori(along), LIP.size() - 2)
		var lip: Vector2 = LIP[segment].lerp(LIP[segment + 1], along - segment)
		var taper := sin(PI * progress)
		var inner := lip + Vector2(0, -taper * rng.randf_range(0.05, 0.35))
		var outer := lip + Vector2(0, taper * rng.randf_range(1.0, 1.95))
		if step > 0:
			surface.set_color(grass.darkened(0.35 + rng.randf_range(0.0, 0.12)))
			for point: Vector2 in [previous_inner, previous_outer, inner, inner, previous_outer, outer]:
				surface.set_normal(Vector3.UP)
				surface.add_vertex(Vector3(point.x, terrain.height_at(point.x, point.y) + 0.065, point.y))
		previous_inner = inner
		previous_outer = outer
	for tuft in 112:
		var progress := (tuft + rng.randf()) / 112.0
		var along := progress * (LIP.size() - 1)
		var segment := floori(along)
		var centre: Vector2 = LIP[segment].lerp(LIP[segment + 1], along - segment)
		var taper := sin(PI * progress)
		centre.y += rng.randf_range(0.15, 0.4 + 1.65 * taper)
		var base := Vector3(centre.x, terrain.height_at(centre.x, centre.y) - 0.035, centre.y)
		var height := float(HEIGHT[season_id]) * rng.randf_range(0.60, 1.14)
		var shade := grass.darkened(rng.randf_range(0.0, 0.22))
		for blade in 5:
			var angle := rng.randf_range(0, TAU)
			var direction := Vector3(cos(angle), 0, sin(angle))
			var width := direction.cross(Vector3.UP) * rng.randf_range(0.065, 0.115)
			var foot := base + direction * 0.09
			surface.set_normal(Vector3.UP)
			surface.set_color(shade.darkened(0.17))
			surface.add_vertex(foot - width)
			surface.add_vertex(foot + width)
			surface.set_color(shade.lightened(0.12))
			surface.add_vertex(foot + direction * height * 0.45 + Vector3.UP * height)
	var material := StandardMaterial3D.new()
	material.vertex_color_use_as_albedo = true
	material.vertex_color_is_srgb = false
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	surface.set_material(material)
	var patch := MeshInstance3D.new()
	patch.name = "RoughMargin"
	patch.mesh = surface.commit()
	patch.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(patch)
