shader_type spatial;
render_mode cull_disabled;
uniform sampler2D atlas : source_color, filter_nearest, repeat_disable;
uniform vec3 center;
varying flat float show_plane;
void vertex() {
	vec3 eye = abs((inverse(MODEL_MATRIX) * vec4(CAMERA_POSITION_WORLD, 1.0)).xyz - center);
	int axis = eye.x >= max(eye.y, eye.z) ? 0 : (eye.y >= eye.z ? 1 : 2);
	show_plane = NORMAL[axis];
}
void fragment() {
	vec4 pixel = texture(atlas, UV);
	if (show_plane < 0.5 || pixel.a < 0.5) { discard; }
	ALBEDO = pixel.rgb;
	ROUGHNESS = 1.0;
}
