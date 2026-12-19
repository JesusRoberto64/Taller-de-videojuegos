shader_type canvas_item;

varying vec2 pos;

void vertex(){
	pos = VERTEX;
}

void fragment() {
	float height = pos.y / max(UV.y, 0.000001);
	
	float cell_size = height / 5.0;
	
	float radius = cell_size * 0.05; // 0.05 redondes 0.5 es circulo
	
	vec2 offset = vec2(30.0, 15.0);
	float x = mod(pos.x, 100.0);
	vec2 nearest = clamp(
		pos,
		vec2(x, radius),
		vec2(cell_size - radius)
	);
	
	//vec2 nearest = clamp(
		//pos,
		//vec2(radius) + vec2(30.0, 15.0),
		//vec2(cell_size - radius) + vec2(30.0,15.0)
	//);
	
	float dist = distance(pos, nearest);
	
	float mask = 1.0 - smoothstep(
			radius - 0.25,
			radius + 0.25,
			dist
		);
	
	COLOR = vec4(vec3(mask), 1.0);
	
	
	
	
	
	
}
