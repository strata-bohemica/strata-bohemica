shader_type spatial;

// Positions are in Blender units (five museum metres per unit).
uniform vec4 leaf_color : source_color;
uniform float wind = 0.0;
uniform float museum_time = 0.0;
uniform vec2 wind_direction;
uniform float snow_cover = 0.0;
varying vec3 crown_position;

void vertex() {
	crown_position = VERTEX;
	float gust = sin(museum_time * 1.4 + dot(VERTEX.xz, vec2(0.13, 0.21)));
	VERTEX.xz += wind_direction * (0.055 * wind * gust);
}

void fragment() {
	float patch = sin(crown_position.x * 0.74 + crown_position.z * 0.28)
		* cos(crown_position.z * 0.81 - crown_position.y * 0.56);
	float shelter = smoothstep(-0.65, 0.75, dot(normalize(NORMAL), normalize((VIEW_MATRIX * vec4(0., 1., 0., 0.)).xyz)));
	vec3 leaves = leaf_color.rgb * (0.79 + 0.26 * shelter + 0.10 * patch);
	ALBEDO = mix(leaves, vec3(0.78, 0.82, 0.80), snow_cover * shelter * shelter * 0.8);
	ROUGHNESS = 0.94;
}
