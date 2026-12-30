shader_type canvas_item;

varying vec2 pos;

uniform float filter = 1.0;
uniform float radius : hint_range(0.05, 0.5) = 0.15;
uniform float speed = 5.0;
uniform vec2 direction = vec2(1.0);
uniform float shape_size = 32.0;
uniform float gap = 8.0;
uniform float alpha : hint_range(0.0, 1.0, 0.1) = 0.8;
uniform bool snap = true;
uniform bool morph = true;
uniform float morph_speed : hint_range(0.01, 5.0, 0.01) = 0.2;

varying float cur_radius;

void vertex() {
	pos = VERTEX;
}

void fragment() {
	// Patron cuadrado esquinado con movimiento
	float period = shape_size + gap;
	
	vec2 offset = direction * TIME * speed;
	
	vec2 pixel_pos;
	if (snap){
		pixel_pos = floor(pos - offset) + vec2(0.5);
	}else{
		pixel_pos = pos - offset + vec2(0.5);
	}
	
	vec2 div = mod(pixel_pos, vec2(period));
	
	vec2 center = vec2(period / 2.0);
	vec2 d = abs(div - center);
	
	float half_size = shape_size / 2.0;
	
	float r;
	if (morph){
		cur_radius = abs(sin(TIME * morph_speed)) * 0.5;
		cur_radius = clamp(cur_radius, 0.05, 0.5);
		r = shape_size * cur_radius;
	}else{
		r = shape_size * radius;
	}
	
	float inner_size = half_size - r;
	
	vec2 nearest = clamp(
		d,
		vec2(0.0),
		vec2(inner_size)
	);
	
	float dist = distance(d, nearest);
	
	float mask = 1.0 - smoothstep(
		r - filter,
		r + filter,
		dist
	);
	
	COLOR = vec4(vec3(1.0), mask * alpha);
	
	
}
