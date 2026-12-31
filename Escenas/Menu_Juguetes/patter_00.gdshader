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

void vertex() {
	pos = VERTEX;
}

void fragment() {
	// Patron cuadrado redondo con movimiento
	
	// Divición de la pantalla en cada celda incluye el gap y la figura
	float period = shape_size + gap; 
	// Movieminto que tendran las figuras
	vec2 offset = direction * TIME * speed; 
	// Posción local para alojar la posición del Vertrex
	vec2 pixel_pos;
	
	// es para tener un efecto de pixel perfect
	if (snap){
		// Usamos floor para eliminar partes fraccionarias. 
		// Sumamos vec(0.5) para evaluar desde el centro de cada pixeles 
		// independinete del centro de la figura
		pixel_pos = floor(pos - offset) + vec2(0.5);
	}else{
		pixel_pos = pos - offset;
	}
	
	// el mod para divivr la pantalla
	vec2 div = mod(pixel_pos, vec2(period));
	
	// Tomar el centro de cada div porque queremos dibujar la figura desde el centro
	vec2 center = vec2(period / 2.0);
	// Queremos la distancia absoluta desde el centro para que tengamos simetria en al figura
	vec2 d = abs(div - center);
	// Distnacia desde el centro entre los lados del cuadrado excluyendo el gap.
	float half_size = shape_size / 2.0;
	
	// vadiable para alojar el radio para la curva de las esquinas
	float r;
	// Boleano para activar la animacion de cuadrado a circulo y viceversa
	if (morph){
		// usamon un ciclo de seno (-1 a 1) y quitamos negativos con abs (0 a 1) 
		// y multipilicamos por 0.5 para quitar el radio maximo de 0.0 a 0.5
		float cur_radius = abs(sin(TIME * morph_speed)) * 0.5;
		// el valor maximo es 0.5 porque es un radio a la mitad de la figura
		// porque es tomar la mitad de la figura por eso 0.5 es igual a un círculo
		cur_radius = clamp(cur_radius, 0.05, 0.5);
		// toma la porcion de la figura 
		r = shape_size * cur_radius;
	}else{
		r = shape_size * radius;
	}
	
	// limite del la mitad del cuadrado antes del radio de la circunfenrencia
	float inner_size = half_size - r;
	// Tener el punto mas cercano del cuadrado interior
	vec2 nearest = clamp(
		d, // RECUERDA esta es la distancia desde el centro -> d = abs(div - center)
		vec2(0.0), // Porque estamos desde el centro como valor absoluto no importa el lado 
		vec2(inner_size)
	);
	
	// Distancia euclaudiana desde un vector a otro vector la d del centro
	// y el límite del cuadro interno; osea la distancia del punto hasta el cuadrado 
	// esto genera la curvatura del cuadrado:
	// Si estamos dentro del cuadrado interior, dist = 0.
	// Si excedemos un eje, obtenemos una distancia recta.
	// Si excedemos ambos ejes, obtenemos una distancia diagonal
	// mediante Pitágoras, generando la curvatura.
	float dist = distance(d, nearest); 
	
	// Si no queremos suavisado
	//if (dist < r){
		//COLOR = vec4(1.0);
	//}else{
		//COLOR = vec4(0.0);
	//}
	
	// Trancicion suave del limite de la distanica usando como refrencia 
	// el radio que es una porcion de la figura.
	// Cuando dist == r, la máscara vale 0.5.
	// r - filter y r + filter, porque estamos apliando su umbral.
	// invertimos el valor restandolo con 1.0
	float mask = 1.0 - smoothstep(
		r - filter,
		r + filter,
		dist
	);
	
	// Mascara en alfa y usanmos un multiplicador para la trasparencia
	COLOR = vec4(vec3(1.0), mask * alpha);
	
	
}
