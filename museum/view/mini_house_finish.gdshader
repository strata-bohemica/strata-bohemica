shader_type spatial;
uniform sampler2D host_texture : source_color, filter_linear_mipmap, repeat_enable;
uniform int repair_kind;
uniform float side = 1.0;
uniform float centre = 0.0;
uniform float half_length = 2.0;
uniform float edge = 3.17;
uniform float strength = 1.0;
varying vec3 local_pos;

float section(vec3 p) {
	float jitter = 0.12 * sin(p.z * 14.0 + p.y * 5.0) + 0.06 * sin(p.x * 17.0);
	return 1.0 - smoothstep(half_length - 0.18, half_length + 0.18, abs(p.x - centre) + jitter);
}

void vertex() {
	local_pos = VERTEX;
	if (repair_kind == 0) {
		float tips = smoothstep(edge - 0.75, edge, side * VERTEX.z) * section(VERTEX);
		VERTEX.z += side * 0.25 * tips;
		VERTEX.y -= 0.15 * tips;
	}
}

void fragment() {
	vec3 base = texture(host_texture, UV).rgb * COLOR.rgb;
	float run = section(local_pos);
	if (repair_kind == 0) {
		float lower_course = smoothstep(edge - 1.20, edge - 0.94, side * local_pos.z);
		base = mix(base, base * vec3(1.27, 1.18, 1.08), strength * run * lower_course);
	} else if (repair_kind == 1) {
		float height = local_pos.y + 0.09 * sin(local_pos.x * 6.1);
		float panel = run * smoothstep(0.18, 0.32, height) * (1.0 - smoothstep(1.55, 1.68, height));
		panel *= step(edge - 0.07, local_pos.z * side);
		base = mix(base, base * vec3(0.85, 0.67, 0.52), panel * strength);
	} else if (repair_kind == 2) {
		float face = smoothstep(-0.15, 0.7, side * local_pos.z);
		base *= mix(vec3(1.0), vec3(0.71, 0.75, 0.80), face * strength);
	} else {
		base *= mix(vec3(1.0), vec3(1.25, 1.17, 1.05), strength);
	}
	ALBEDO = base;
	ROUGHNESS = 0.94;
}
