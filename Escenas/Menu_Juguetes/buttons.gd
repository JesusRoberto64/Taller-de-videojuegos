extends Node2D

var is_select = false
var is_moving = false
var cur_toy : int = 0
@onready var icons : Array = $icons.get_children()

signal hover_toy(toy: int)
signal accepted

func _ready() -> void:
	cur_toy = GlobalController.CURRENT_TOY
	$selector.position = icons[cur_toy].position

func _input(event: InputEvent) -> void:
	if is_select: return
	if event.is_action_pressed('ui_accept'):
		is_select = true
		$selector.play("accept")
		accepted.emit()
	
	var move = Input.get_axis('ui_left', 'ui_right')
	if not is_moving and move != 0.0:
		is_moving = true
		cur_toy = (cur_toy + int(move)) % icons.size()
		$selector.position = icons[cur_toy].position
		hover_toy.emit(cur_toy)
	
	if event.is_action_released('ui_right') or event.is_action_released('ui_left'):
		is_moving = false
