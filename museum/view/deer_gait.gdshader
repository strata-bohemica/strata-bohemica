shader_type spatial;
render_mode diffuse_burley;
uniform float stride = 0.0;

uniform bool fawn = false;
varying vec3 local_body;
void vertex() {
	local_body = VERTEX;
	if (fawn) {
		float head = smoothstep(1.05, 1.45, VERTEX.y);
		VERTEX.z *= mix(0.82, 0.94, head);
		VERTEX.x *= mix(0.80, 1.08, head);
		VERTEX.y += 0.08 * smoothstep(0.2, 0.8, VERTEX.y);
	}
	// Opposite fore and hind legs swing together; the upper body keeps its silhouette.
	float leg = 1.0 - smoothstep(0.0, 0.72, VERTEX.y);
	float swing = stride * sign(VERTEX.x) * sign(VERTEX.z);
	VERTEX.z += 0.22 * swing * leg;
	VERTEX.y += 0.06 * max(0.0, swing) * leg;
}
void fragment() {
	ALBEDO = COLOR.rgb;
	if (fawn) {
		vec2 grid = vec2(local_body.z * 9.0, local_body.y * 13.0);
		grid.x += 0.5 * mod(floor(grid.y), 2.0);
		float flank = smoothstep(0.65, 0.82, local_body.y) * (1.0-smoothstep(1.02, 1.12, local_body.y)) * (1.0-smoothstep(0.23, 0.37,local_body.z));
		float fleck = 1.0-smoothstep(0.10, 0.29, length(fract(grid)-0.5));
		ALBEDO = mix(COLOR.rgb * vec3(1.16, 1.08, 0.98), vec3(0.75, 0.57, 0.36), flank * fleck);
	}
	ROUGHNESS = 0.92;
}
