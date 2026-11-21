extends Area2D

var direction := Vector2.RIGHT
var speed = 180.0

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

func set_direction(rad : float):
	direction = Vector2(cos(rad), sin(rad))
	rotation = rad

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("hurt"):
		body.hurt()
	queue_free()
