shader_type spatial;
render_mode cull_disabled;
uniform vec2 bank_toe = vec2(10000.0);
varying vec2 ground;
varying float damp;

void vertex() {
	ground = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz;
	damp = 1.0 - smoothstep(0.7, 4.5, distance(ground, bank_toe));
}

void fragment() {
	float grain = sin(ground.x * 4.1 + sin(ground.y * 2.7)) * cos(ground.y * 3.3);
	float wear = smoothstep(0.32, 0.78, COLOR.a + 0.10 * grain);
	ALBEDO = mix(vec3(0.21, 0.19, 0.105), vec3(0.39, 0.30, 0.19), wear) * (1.0 + 0.075 * grain);
	// The same compacted track darkens into damp mineral ground at its shore end.
	ALBEDO = mix(ALBEDO, vec3(0.20, 0.18, 0.14) * (1.0 + 0.12 * grain), damp);
	ALPHA = smoothstep(0.05, 0.84, COLOR.a + 0.09 * grain);
	ROUGHNESS = 1.0;
}
