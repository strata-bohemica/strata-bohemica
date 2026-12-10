shader_type spatial;
render_mode diffuse_burley;
uniform float stride = 0.0;

void vertex() {
	// Opposite fore and hind legs swing together; the upper body keeps its silhouette.
	float leg = 1.0 - smoothstep(0.0, 0.72, VERTEX.y);
	float swing = stride * sign(VERTEX.x) * sign(VERTEX.z);
	VERTEX.z += 0.22 * swing * leg;
	VERTEX.y += 0.06 * max(0.0, swing) * leg;
}
void fragment() {
	ALBEDO = COLOR.rgb;
	ROUGHNESS = 0.92;
}
