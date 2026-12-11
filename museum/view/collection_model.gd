extends MeshInstance3D
## Six triangles show the model from its dominant viewing axis until a close view requests the GLB.
const Catalogue = preload("res://museum/assets/catalogue.gd")
const Schema = preload("res://museum/core/schema.gd")
const PreviewShader = preload("res://museum/view/collection_preview.gdshader")
const TRIANGLES := 6
var ref: String
var digest: String
var detailed := false
var requested := false
var geometry_preview: Node3D

static func preview_path(model: String) -> String:
	return "res://museum/data/previews/" + model.replace("/", "_") + ".json"

func setup(model_ref: String) -> void:
	ref = model_ref
	var record: Dictionary = Schema.load_json(preview_path(ref))
	digest = record.sha256
	var geometry_path := preview_path(ref).get_basename() + ".glb"
	if ResourceLoader.exists(geometry_path):
		var scene := load(geometry_path) as PackedScene
		if scene != null:
			geometry_preview = scene.instantiate()
			add_child(geometry_preview)
			return
	var image := Image.new()
	if image.load_png_from_buffer(Marshalls.base64_to_raw(record.png)) != OK:
		push_error("Invalid collection preview: " + ref)
		return
	var lo := Vector3(record.min[0], record.min[1], record.min[2])
	var hi := Vector3(record.max[0], record.max[1], record.max[2])
	var mid := (lo + hi) / 2.0
	var mat := ShaderMaterial.new()
	mat.shader = PreviewShader
	mat.set_shader_parameter("atlas", ImageTexture.create_from_image(image))
	mat.set_shader_parameter("center", mid)
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for axis in 3:
		var horizontal: int = [2, 0, 0][axis]
		var vertical: int = [1, 2, 1][axis]
		for uv in [Vector2.ZERO, Vector2.RIGHT, Vector2.ONE, Vector2.ZERO, Vector2.ONE, Vector2.DOWN]:
			var p := mid
			p[horizontal] = lerpf(lo[horizontal], hi[horizontal], uv.x)
			p[vertical] = lerpf(lo[vertical], hi[vertical], uv.y if axis == 1 else 1.0 - uv.y)
			var n := Vector3.ZERO
			n[axis] = 1.0
			surface.set_normal(n)
			surface.set_uv(Vector2((axis + uv.x) / 3.0, uv.y))
			surface.add_vertex(p)
	mesh = surface.commit()
	material_override = mat

func request_detail() -> void:
	if requested or not is_inside_tree():
		return
	requested = true
	if OS.has_feature("web"):
		var http := HTTPRequest.new()
		http.timeout = 20
		add_child(http)
		http.request_completed.connect(func(result: int, code: int, _headers: PackedStringArray, body: PackedByteArray):
			if result == HTTPRequest.RESULT_SUCCESS and code == 200:
				_install(body)
			http.queue_free())
		var base := str(JavaScriptBridge.eval("new URL('detail/', document.baseURI).href"))
		if http.request(base + digest + ".glb") != OK:
			http.queue_free()
	else:
		var directory := OS.get_environment("MUSEUM_DETAIL_ROOT")
		var path := Catalogue.path(ref) if directory.is_empty() else directory.path_join(digest + ".glb")
		if FileAccess.file_exists(path):
			_install(FileAccess.get_file_as_bytes(path))

func _install(bytes: PackedByteArray) -> void:
	var hash := HashingContext.new()
	hash.start(HashingContext.HASH_SHA256)
	hash.update(bytes)
	if hash.finish().hex_encode() != digest:
		push_warning("Collection download did not match its published digest: " + ref)
		return
	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	if doc.append_from_buffer(bytes, "", state) != OK:
		return
	var node := doc.generate_scene(state)
	if node != null:
		if geometry_preview != null:
			geometry_preview.hide()
			geometry_preview.queue_free()
			geometry_preview = null
		Catalogue.hide_helpers(node)
		add_child(node)
		mesh = null
		material_override = null
		detailed = true
