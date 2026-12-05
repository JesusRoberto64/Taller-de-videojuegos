extends Node2D

var lasser = preload("res://Escenas/Pollito/lasser.tscn")
var player = null

var timer = 0.5

func _process(delta: float) -> void:
	if player == null: return
	timer -= delta
	if timer <= 0.0:
		timer = 0.8
		var inst = lasser.instantiate()
		get_parent().add_child(inst)
		inst.global_position = global_position
		var angle = global_position.angle_to_point(player.global_position)
		inst.set_direction(angle)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player = body

func _on_area_2d_body_exited(body: Node2D) -> void:
	if player == body:
		player = null
