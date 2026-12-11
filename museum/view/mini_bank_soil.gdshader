shader_type spatial;
uniform vec2 bend;
uniform float snow;
varying vec3 ground;
void vertex() {
	ground = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}
float hash(vec2 p) {
	return fract(sin(dot(mod(p, 127.0), vec2(37.1, 83.3))) * 4375.13);
}
float noise2(vec2 p) {
	vec2 cell = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(cell), hash(cell + vec2(1.0, 0.0)), f.x),
		mix(hash(cell + vec2(0.0, 1.0)), hash(cell + 1.0), f.x), f.y);
}
void fragment() {
	vec2 p = ground.xz - bend;
	float reach = (1.0 - smoothstep(4.0, 11.0, length(p * vec2(1.1, 0.8)))) * (1.0 - snow);
	float soil = noise2(ground.xz * 1.6) * 0.65 + noise2(ground.xz * 11.0) * 0.35;
	float lamina = noise2(vec2(p.y * 1.1, ground.y * 14.0 + soil * 1.8));
	float east = smoothstep(0.2, 1.9, p.x) * (1.0 - smoothstep(2.6, 4.0, p.x));
	vec3 silt = mix(vec3(0.115, 0.078, 0.047), vec3(0.29, 0.22, 0.14), lamina);
	float west = (1.0 - smoothstep(0.2, 1.5, abs(p.x + 1.85 + 0.035*p.y*p.y))) * (1.0 - smoothstep(2.0, 5.5, abs(p.y)));
	vec3 base = mix(COLOR.rgb, silt, reach * east * 0.76);
	base = mix(base, vec3(0.30, 0.26, 0.18), west * reach * 0.62);
	ALBEDO = base * (1.0 + reach * (soil - 0.5) * 0.68);
	ROUGHNESS = 0.94;
}
