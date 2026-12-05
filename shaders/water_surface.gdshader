shader_type spatial;
render_mode blend_mix, cull_disabled;

uniform vec4 water_tint : source_color = vec4(0.10, 0.43, 0.57, 0.82);
uniform float wave_height = 0.045;
uniform float wave_speed = 0.85;

void vertex() {
	float t = TIME * wave_speed;
	float broad_wave = sin(VERTEX.x * 1.35 + t) * 0.55;
	broad_wave += cos(VERTEX.z * 1.75 - t * 0.82) * 0.45;
	float small_wave = sin((VERTEX.x + VERTEX.z) * 3.1 + t * 1.35) * 0.22;
	VERTEX.y += (broad_wave + small_wave) * wave_height;
}

void fragment() {
	float t = TIME * wave_speed;
	float wave_a = sin(UV.x * 34.0 + UV.y * 17.0 + t * 1.8) * 0.5 + 0.5;
	float wave_b = sin(UV.y * 28.0 - UV.x * 21.0 - t * 1.35) * 0.5 + 0.5;
	float shimmer = smoothstep(0.68, 0.96, wave_a * 0.55 + wave_b * 0.45);
	vec3 color = water_tint.rgb + vec3(0.035, 0.075, 0.085) * shimmer;
	ALBEDO = color;
	ROUGHNESS = 0.22;
	METALLIC = 0.035;
	SPECULAR = 0.72;
	ALPHA = water_tint.a;
}
