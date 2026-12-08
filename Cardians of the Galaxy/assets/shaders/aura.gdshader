shader_type canvas_item;
render_mode blend_add;

uniform float hue_speed = 0.15;
uniform float pulse_speed = 2.4;
uniform float intensity = 1.2;

vec3 rainbow(float t) {
	return 0.5 + 0.5 * cos(6.28318 * (vec3(0.0, 0.33, 0.67) + t));
}

void fragment() {
	float a = texture(TEXTURE, UV).a;
	float t = TIME * hue_speed + UV.y * 0.6 + UV.x * 0.3;
	float pulse = 0.75 + 0.25 * sin(TIME * pulse_speed);
	COLOR = vec4(rainbow(t) * pulse * intensity, a);
}