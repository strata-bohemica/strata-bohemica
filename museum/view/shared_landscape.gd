extends Node3D
## Survey surface. Both rendering and collision use the same metre grid.
const Terrain = preload("res://museum/core/terrain.gd")
const Schema = preload("res://museum/core/schema.gd")
const BASE := "res://museum/data/landscape/terrace.json"
const BROOK := "res://museum/data/landscape/brook.json"

const SEGMENTS := 320

var terrain
var brook_banks: Array = []
var ground_material: StandardMaterial3D
var surface: StaticBody3D

func _ready() -> void:
	if terrain == null:
		set_cuts([])
	else:
		_build_surface()

func set_cuts(cuts: Array) -> void:
	var grid: Dictionary = Schema.load_json(BASE)
	grid["cuts"] = cuts
	terrain = Terrain.from_dict(grid)
	_build_surface()

func _build_surface() -> void:
	if surface:
		remove_child(surface)
		surface.queue_free()
	surface = StaticBody3D.new()
	add_child(surface)
	if brook_banks.is_empty():
		brook_banks = Schema.load_json(BROOK)
	var radius: float = terrain.step * (terrain.size - 1) * 0.5
	var points := PackedVector3Array()
	var colors := PackedColorArray()
	var indices := PackedInt32Array()
	var rings := ceili(radius / terrain.step)
	for ring in range(rings + 1):
		var r := radius * ring / rings
		for j in SEGMENTS:
			var angle := TAU * j / SEGMENTS
			var x := r * cos(angle)
			var z := r * sin(angle)
			var h: float = terrain.height_at(x,z)
			points.append(Vector3(x,h,z))
			colors.append(_land_color(x,z,h))
			if ring > 0:
				var a := (ring-1)*SEGMENTS+j
				var b := (ring-1)*SEGMENTS+(j+1)%SEGMENTS
				indices.append_array(PackedInt32Array([a,a+SEGMENTS,b+SEGMENTS]))
				if ring > 1:
					indices.append_array(PackedInt32Array([a,b+SEGMENTS,b]))
	var ground := _mesh(points, indices, Color.WHITE, colors)
	ground_material = ground.surface_get_material(0)
	var collision := CollisionShape3D.new()
	collision.shape = ground.create_trimesh_shape()
	surface.add_child(collision)
	_build_strata(points.slice(rings * SEGMENTS))
	_build_brook(points.slice(rings * SEGMENTS))
	_add_bank_stones()

func _build_brook(rim: PackedVector3Array) -> void:
	var boundary := PackedVector2Array()
	for p in rim:
		boundary.append(Vector2(p.x,p.z))
	var banks := PackedVector2Array()
	for i in range(0,brook_banks.size(),2):
		banks.append(Vector2(brook_banks[i][0],brook_banks[i][2]))
	for i in range(brook_banks.size()-1,0,-2):
		banks.append(Vector2(brook_banks[i][0],brook_banks[i][2]))
	for strip in Geometry2D.intersect_polygons(boundary,banks):
		var points := PackedVector3Array()
		for q in strip:
			var col := clampf((q.x-terrain.x0)/terrain.step,0,brook_banks.size()/2-1)
			var i := floori(col)*2
			var h := lerpf(brook_banks[i][1],brook_banks[mini(i+2,brook_banks.size()-2)][1],fmod(col,1))
			points.append(Vector3(q.x,h,q.y))
		_mesh(points,Geometry2D.triangulate_polygon(strip),Color("#4f8582"))


func _land_color(x: float,z: float,h: float) -> Color:
	var column := clampi(roundi((x-terrain.x0)/terrain.step),0,brook_banks.size()/2-1)
	var north: Array = brook_banks[column*2]
	var south: Array = brook_banks[column*2+1]
	var distance := maxf(float(north[2])-z,z-float(south[2]))
	var mottling := sin(0.13*x+0.07*z)*cos(0.12*z) + 0.35*sin(0.54*x-0.27*z)
	var grass := Color("#bca66c").lerp(Color("#798454"),smoothstep(8,19,h))
	if z > float(south[2]):
		grass = Color("#99a569").lerp(Color("#677f58"),1-smoothstep(1,28,distance))
	grass = grass.lerp(Color("#596e4d"),smoothstep(16,25,h))
	var slope := 1.0-float(terrain.normal_at(x,z).y)
	grass = grass.lerp(Color("#a48765"),smoothstep(0.015,0.12,slope))
	var gravel := Color("#a49b85").lerp(Color("#d1bc91"),smoothstep(70,102,x)*(1-smoothstep(105,133,x)))
	return gravel.lerp(grass,smoothstep(1,7,distance+mottling)).lightened(0.035*mottling+0.04)

func _build_strata(rim: PackedVector3Array) -> void:
	var bands := [Color("#53443d"),Color("#bd985c"),Color("#63877b"),Color("#b96c4b"),Color("#957453"),Color("#554736")]
	var levels := [0.0,0.22,0.39,0.48,0.67,0.92,1.0]
	for k in bands.size():
		var points := PackedVector3Array()
		var indices := PackedInt32Array()
		for j in SEGMENTS:
			var p := rim[j]
			var angle := TAU*j/SEGMENTS
			for level in [levels[k],levels[k+1]]:
				var y := lerpf(-22,p.y,level) + sin(PI*float(level))*(1.4*sin(3*angle)+0.8*cos(5*angle))
				points.append(Vector3(p.x,y,p.z))
			var a := 2*j
			var b := 2*((j+1)%SEGMENTS)
			indices.append_array(PackedInt32Array([a,b,a+1,b,b+1,a+1]))
		_mesh(points,indices,bands[k])

func _mesh(points: PackedVector3Array, indices: PackedInt32Array, color: Color, colors := PackedColorArray()) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in points.size():
		if not colors.is_empty():
			st.set_color(colors[i])
		st.add_vertex(points[i])
	for i in indices:
		st.add_index(i)
	st.generate_normals()
	var mesh := st.commit()
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.vertex_color_use_as_albedo = not colors.is_empty()
	mesh.surface_set_material(0, material)
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	surface.add_child(instance)
	return mesh

func set_ground_color(color: Color) -> void:
	ground_material.albedo_color = Color.WHITE.lerp(color,0.32)

func add_millrace(course: Dictionary) -> void:
	var points := PackedVector3Array()
	var indices := PackedInt32Array()
	var route: Array = course.points
	for i in route.size():
		var p := Vector3(route[i][0],route[i][1],route[i][2])
		var prev: Array = route[maxi(0,i-1)]
		var next: Array = route[mini(route.size()-1,i+1)]
		var side := Vector3(next[2]-prev[2],0,prev[0]-next[0]).normalized() * float(course.width_m) * 0.5
		points.append(p+side)
		points.append(p-side)
		if i > 0:
			var a := 2*i-2
			indices.append_array(PackedInt32Array([a,a+3,a+1,a,a+2,a+3]))
	_mesh(points,indices,Color("#668e9a"))

## Gravel emerges at the ford. Larger weathered blocks sit below the outer bank.
func _add_bank_stones() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 12973
	var points := PackedVector3Array()
	var colors := PackedColorArray()
	var indices := PackedInt32Array()
	for i in 90:
		var at_ford := i < 63
		var x := rng.randfn(103,7) if at_ford else rng.randfn(-86,8)
		var col := clampi(roundi((x-terrain.x0)/terrain.step),0,brook_banks.size()/2-1)
		var bank: Array = brook_banks[col*2 + (i%2 if at_ford else 0)]
		var z := float(bank[2])+rng.randf_range(-2.2,2.2)
		var ground: float = terrain.height_at(x,z)
		var width := rng.randf_range(0.35,1.1) if at_ford else rng.randf_range(0.65,1.8)
		var tone := Color("#827564").lerp(Color("#b8aa91"),rng.randf())
		var base := points.size()
		points.append(Vector3(x,ground+width*rng.randf_range(0.27,0.54),z))
		colors.append(tone.lightened(0.1))
		for j in 7:
			var angle := TAU*(j+rng.randf_range(-0.15,0.15))/7
			points.append(Vector3(x+width*cos(angle),ground-width*0.18,z+width*0.7*sin(angle)))
			colors.append(tone)
			indices.append_array(PackedInt32Array([base,base+1+j,base+1+(j+1)%7]))
	_mesh(points,indices,Color.WHITE,colors)
