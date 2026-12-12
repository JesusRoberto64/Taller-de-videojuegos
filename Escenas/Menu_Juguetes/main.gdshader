shader_type canvas_item;

void fragment() {
	
	vec2 pos = SCREEN_UV;
	float aspect = SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x;
	pos.y *= aspect;
	
	float size = 0.1;
	
	if (pos.x > size && pos.y < size){
		COLOR = vec4(1.0);
	}else{
		COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	}
	
}
