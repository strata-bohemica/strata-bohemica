shader_type spatial;
render_mode cull_disabled;
uniform float phase;
uniform vec2 root_tip;
uniform vec2 gravel;
varying vec2 ground;
void vertex() {
	ground = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz;
}
void fragment() {
	float depth = smoothstep(0.70, 0.85, COLOR.a);
	float bar = 1.0 - smoothstep(0.35, 3.1, distance(ground, gravel));
	float shallows = max(1.0 - depth, bar * 0.9);
	vec2 d = ground - root_tip;
	float wake = sin(length(d * vec2(1.0, 0.68)) * 20.0 - phase * 3.0);
	wake = smoothstep(0.65, 1.0, wake) * exp(-2.2 * length(d));
	float current = sin(ground.y * 6.0 + sin(ground.x * 2.7) - phase * 1.4);
	ALBEDO = mix(vec3(0.075, 0.21, 0.18), vec3(0.27, 0.32, 0.22), shallows)
		+ vec3(0.016 * current + 0.16 * wake);
	ROUGHNESS = 0.37;
	ALPHA = mix(0.86, 0.22, shallows);
}
