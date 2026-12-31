extends Node2D

var TOYS : Dictionary = {
	"Sprites:Solo sprites" : 
		"res://Escenas/Deconstruc/Act_1_Sprites/main.tscn",
	"Animación:Solo animaciones en cliclo" :
		"res://Escenas/Deconstruc/Act_2_AnimatedSprite/main.tscn",
	"Baile:Un baile sensillo" :
		"res://Escenas/Deconstruc/Act_3_Baile/main.tscn",
	"Salto Pulido:Un salto pulido" :
		"res://Escenas/Deconstruc/Act_4_Salto/main.tscn",
	"Caja de Arena:Para experimentar interacciones" :
		"res://Escenas/Colectaton/main_top.tscn"
}
var toys_labels : Array
var cur_toy : int = 0

@onready var title_lab = $Control/Title/Label
@onready var info_lab = $Control/Info/Label

func _ready() -> void:
	toys_labels = TOYS.keys()
	$Buttons.hover_toy.connect(hover_toy)
	$Buttons.accepted.connect(accepted)
	cur_toy = GlobalController.CURRENT_TOY
	hover_toy(cur_toy)
	GlobalController.on_menu = true

func hover_toy(toy : int) -> void:
	var title_info : PackedStringArray = toys_labels[toy].split(":")
	title_lab.text = title_info[0]
	info_lab.text = title_info[1]
	cur_toy = toy

func accepted() -> void:
	var to_toy = TOYS[toys_labels[cur_toy]]
	GlobalController.CURRENT_TOY = cur_toy
	GlobalController.on_menu = false
	get_tree().change_scene_to_file(to_toy)
