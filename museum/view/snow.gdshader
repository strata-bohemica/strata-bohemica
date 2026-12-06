shader_type spatial;
// Snow (SB-016): soft flakes in a box around the camera, moved by the museum clock (not TIME), so paused and scrubbed
// scenes show the same snow. The CPU passes `drift` from WeatherView.snow_drift; a flake is drawn at VERTEX + drift.
// One draw call, no particle simulation on the single-threaded web build.
render_mode unshaded, blend_mix, depth_draw_never, cull_disabled, skip_vertex_transform, shadows_disabled, fog_disabled;

uniform vec3 box = vec3(48.0, 28.0, 48.0);
uniform vec3 drift = vec3(0.0);
uniform vec3 anchor = vec3(0.0);
uniform float amount = 0.0;
uniform float flake_size = 0.045;
uniform vec4 tint : source_color = vec4(0.92, 0.95, 1.0, 0.85);

varying float fade;

void vertex() {
	vec3 rel = mod(VERTEX + drift - anchor + box * 0.5, box) - box * 0.5;
	vec3 world = anchor + rel;
	vec3 cam = INV_VIEW_MATRIX[3].xyz;
	vec3 to_cam = normalize(cam - world + vec3(1e-4));
	vec3 right = normalize(cross(vec3(0.0, 1.0, 0.0), to_cam));
	vec3 up = normalize(cross(to_cam, right));
	vec3 v = world + right * UV.x * flake_size + up * (UV.y * 2.0 - 1.0) * flake_size;
	if (COLOR.r >= amount) {
		v = world;
	}
	vec3 edge = abs(rel) / (box * 0.5);
	fade = smoothstep(2.0, 7.0, length(cam - world)) * (1.0 - smoothstep(0.72, 1.0, max(edge.x, max(edge.y, edge.z))));
	VERTEX = (VIEW_MATRIX * vec4(v, 1.0)).xyz;
	NORMAL = (VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz;
}

void fragment() {
	vec2 p = vec2(UV.x, UV.y * 2.0 - 1.0);
	float r = length(p);
	if (r > 1.0) {
		discard;
	}
	ALBEDO = tint.rgb;
	ALPHA = tint.a * fade * smoothstep(1.0, 0.2, r);
}
