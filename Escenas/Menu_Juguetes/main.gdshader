shader_type canvas_item;

varying vec2 pos;

void vertex(){
	pos = VERTEX;
}

void fragment() {
	// Simple cuadro con esquinas redondas
	//float height = pos.y / max(UV.y, 0.000001);
	//
	//float cell_size = height / 5.0;
	//
	//float radius = cell_size * 0.05; // 0.05 redondes 0.5 es circulo
	//
	//vec2 offset = vec2(30.0, 15.0);
	//float x = mod(pos.x, 100.0);
	//vec2 nearest = clamp(
		//pos,
		//vec2(radius),
		//vec2(cell_size - radius)
	//);
	//
	//float dist = distance(pos, nearest);
	//
	//float mask = 1.0 - smoothstep(
			//radius - 0.25,
			//radius + 0.25,
			//dist
		//);
	//
	//COLOR = vec4(vec3(mask), 1.0);
	// ===================================================
	
	// Periodo simple en el eje X degradado
	//float period = 50.0;
	//float x = mod(pos.x, period);
	//COLOR = vec4(vec3(x / period), 1.0);
	// ==================================================
	
	// Perido simple con el eje X con un gap entre cada uno
	//float size = 25.0;
	//float gap = 5.0;
	//float period = size + gap;
	//
	//float x = mod(pos.x, period);
	//if (x < size){
		//COLOR = vec4(1.0);
	//}else{
		//COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	//}
	// =================================================
	
	// Dibujar cuadrados normales 
	//float height = pos.y / max(UV.y, 0.000001);
	//float cell_size = 24.5;
	//float gap = 8.5;
	//float period = cell_size + gap;
	//vec2 div = mod(pos, vec2(period));
	//float dist = max(div.x, div.y);
	//
	//if (dist < cell_size){
		//COLOR = vec4(1.0);
	//}else{
		//COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	//}
	//============================
	
	// Dibujar cuadros desde el centro
	//float height = pos.y / max(UV.y, 0.000001);
	//float cell_size = 24.5;
	//float gap = 8.5;
	//float period = cell_size + gap;
	//
	//vec2 div = mod(pos, vec2(period));
	//float center = period / 2.0;
	//
	//vec2 d = abs(div - center);
	//float dist = max(d.x, d.y);
	//
	//if (dist < cell_size / 2.0){
		//COLOR = vec4(1.0);
	//}else{
		//COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	//}
	// =====================================================
	
	// Dobujar un circulo, rombo y cuadrado desde el centro
	//float period = 20.0;
	//vec2 div = mod(pos, vec2(period));
	//vec2 center = vec2(period / 2.0);
	//vec2 d = abs(div - center);
	//float radius = 8.0;
	//
	//float dist = length(d); // círculo // max(d.x, d.y); // cuadro //d.x + d.y;// Rombo
	//
	//if (dist < radius){
		//COLOR = vec4(1.0);
	//}else{
		//COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	//}
	
	// Dibujar cuadrado con esquinas
	//float cell_size = 16.0;
	//float gap = 12.0;
	//float period = cell_size + gap;
	//
	//vec2 div = mod(pos, vec2(period));
	//
	//vec2 center = vec2(period / 2.0);
	//vec2 d = abs(div - center);
	//
	//float half_size = cell_size / 2.0;
	//float radius = cell_size * 0.25;
	//
	//float inner_size = half_size - radius;
	//
	//vec2 nearest = clamp(
		//d,
		//vec2(0.0),
		//vec2(inner_size)
	//);
	//
	//float dist = distance(d, nearest);
	//
	//if (dist < radius) {
		//COLOR = vec4(1.0);
	//}else {
		//COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	//}
	
	// Dibujar cuadrados reodndeados con movieminto
	float cell_size = 32.0;
	float gap = 10.0;
	float period = cell_size + gap;
	
	vec2 offset = vec2(0.0) * TIME * 2.0;
	vec2 pixel_pos = floor(pos - offset) + vec2(0.5);
	
	vec2 div = mod(pixel_pos, vec2(period));
	
	vec2 center = vec2(period / 2.0);
	vec2 d = abs(div - center);
	
	float half_size = cell_size / 2.0;
	float radius = cell_size * 0.15;
	
	float inner_size = half_size - radius;
	
	vec2 nearest = clamp(
		d,
		vec2(0.0),
		vec2(inner_size)
	);
	
	float dist = distance(d, nearest);
	
	float mask = 1.0 - smoothstep(
		radius - 1.5, 
		radius + 1.5,
		dist
	);
	
	COLOR = vec4(vec3(mask), 1.0);
	
	//if (dist < radius) {
		////COLOR = vec4(1.0);
		////COLOR = vec4(vec3(mask), 1.0);
	//}else {
		//COLOR = vec4(0.0, 0.0, 0.0, 0.0);
	//}
	
	// Dibujar cuadrados con esquinas redondas y suavizado(antiailansig)
	
	//float height = pos.y / max(UV.y, 0.000001); // tomar referencia de el vertice para que la medida de los cuadros
	////sea abasoluta
	//float cell_size = 24.5;
	//float radius = cell_size * 0.01; // 0.05 redondes 0.5 es circulo
	//
	//float gap = 5.0; 
	//float period = cell_size + gap;
	//
	//vec2 div = mod(pos, vec2(period)); // Dision de cada cuadro incluyendo la gap
	//vec2 local_pos = vec2(div); // vector que se guarda por cada ciclo de mod o reciduo
	//
	//vec2 nearest = clamp(
		//local_pos, // iteracion de cada ciclo
		//vec2(radius),
		//vec2(cell_size - radius)
	//);
	//
	//float dist = distance(local_pos, nearest); // distancia absoluta o eucaldiana para ingnorar numeros negativos
	//
	//float mask = 1.0 - smoothstep( // mascara invertida pra poder hacer antisling o suavisado de pixeles
			//radius,// - 0.8, // 
			//radius ,
			//dist
		//);
	//
	//COLOR = vec4(vec3(mask), 0.1);
	
	
	
}
