extends Node

var CURRENT_TOY : int = 0
var on_menu = false

func _process(_delta: float) -> void:
	if on_menu: 
		if Input.is_action_just_released('ui_cancel'): get_tree().quit()
		return
	if Input.is_action_just_released('ui_cancel') or (Input.is_action_pressed('start') and Input.is_action_pressed("select")):
		get_tree().change_scene_to_file("res://Escenas/Menu_Juguetes/main.tscn")
