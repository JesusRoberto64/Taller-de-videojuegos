shader_type canvas_item;

uniform sampler2D sprite : source_color, filter_nearest, repeat_enable;

varying vec2 pos;

void vertex() {
	pos = VERTEX;
}

void fragment() {
	
	// tomar el aspect ration
	// duplicar la textura - vec2(0.01 * TIME)
	//vec4 pixel_color = texture(sprite, UV );
	//COLOR = pixel_color;
	
	//COLOR = texture(sprite, UV - vec2(0.01 * TIME));
	
	//COLOR = texture(sprite, UV * 2.0);
	
	vec2 sprite_size = vec2(textureSize(sprite, 0));
	vec2 offset = vec2(1.0, 1.0) * 10.0 * TIME;
	vec2 coordinates = (pos - offset) / sprite_size;
	COLOR = texture(sprite, coordinates);
	COLOR.a *= 0.1;
}
