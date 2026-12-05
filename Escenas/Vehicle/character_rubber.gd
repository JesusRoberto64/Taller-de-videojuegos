extends CharacterBody2D

const speed = 500.0
const jump_force = 400.0
const gravity = 800.0

@onready var anim = $AnimatedSprite2D
var move_anim = 0.0

func _ready() -> void:
	floor_snap_length = 10.0

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	
	if is_on_floor():
		velocity.y = 0.0
		if Input.is_action_just_pressed('ui_accept'):
			velocity.y = -jump_force 
		
		var move = Input.get_axis('ui_left', 'ui_right')
		move_anim = move
		velocity.x = speed * move
		
		#var motion = get_last_motion()
		#if motion.dot(Vector2.UP) > 0.3 and velocity.length() > 3.0:
			#print("Test ", get_last_motion())
		
		var n = get_floor_normal()
		var rad = atan2(n.y, n.x) + PI / 2.0 # adelantamos el radian a medio pi para dar la direccion correcta
		rotation = lerpf(rotation, rad, delta * 10.0)
	
	move_and_slide()

func _process(delta: float) -> void:
	if is_on_floor():
		if move_anim != 0.0:
			$rueda.rotate(delta * move_anim * 10.0)
			$rueda2.rotate(delta * move_anim * 10.0)
			anim.play("march")
		else :
			anim.play("idle")
			$rueda.rotation = 0.0
			$rueda2.rotation = 0.0
	else:
		if velocity.y > 0.0:
			anim.play("idle")
		else:
			anim.play("fall")
	
