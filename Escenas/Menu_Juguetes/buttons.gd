extends Node2D

var is_select = false
var is_moving = false
var cur_icon = 0
@onready var icons : Array = $icons.get_children()

signal to_level(lvl: int)

func _ready() -> void:
	$selector.position = icons[cur_icon].position

func _input(event: InputEvent) -> void:
	if is_select: return
	if event.is_action_pressed('ui_accept'):
		is_select = true
		$selector.play("accept")
		to_level.emit(cur_icon)
	
	var move = Input.get_axis('ui_left', 'ui_right')
	if not is_moving and move != 0.0:
		is_moving = true
		cur_icon = (cur_icon + int(move)) % icons.size()
		$selector.position = icons[cur_icon].position
	
	if event.is_action_released('ui_right') or event.is_action_released('ui_left'):
		is_moving = false
	
	
