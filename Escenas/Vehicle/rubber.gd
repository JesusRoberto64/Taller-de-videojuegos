extends RigidBody2D

var speed = 1000.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#add_constant_torque(500.0)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	#var move = Input.get_axis('ui_left', 'ui_right')
	#if move != 0.0 and linear_velocity.length() < 200.0:
		#add_constant_torque(move * speed * delta)
	#else:
		#constant_torque = 0.0
	#
	#print(linear_velocity.length())
	pass
