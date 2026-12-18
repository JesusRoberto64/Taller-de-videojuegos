shader_type canvas_item;

varying vec2 pos;

void vertex(){
	pos = VERTEX;
}

void fragment() {
	
	float value = pos.y / 64.0;
	COLOR = vec4(vec3(value), 1.0);
	
	//float height = pos.y / max(UV.y, 0.000001);
	//float cell_size = height / 5.0;
	//
	//float radius = cell_size * 0.05;
	//
	//vec2 nearest = clamp(
		//pos,
		//vec2(radius),
		//vec2(cell_size - radius)
	//);
	//
	//float dist = distance(pos, nearest);
	//
	//
	//
	//float mask = 1.0 - smoothstep(
			//radius - 0.25,
			//radius + 0.25,
			//dist
		//);
	//COLOR = vec4(vec3(mask), 1.0);
	
	//if (dist < radius){
		//COLOR = vec4(1.0);
	//}else{
		//COLOR = vec4( 0.0, 0.0, 0.0, 1.0 );
	//}
	
}
