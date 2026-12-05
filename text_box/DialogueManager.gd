extends Node

@onready var TextBox : PackedScene = preload("res://text_box/text_box.tscn")

#textures
var potrait_tex : Texture2D
var base_tex : Texture2D
var text : String = ""

var can_advance_line : bool = false # end of line
var dialogue_over : bool = false # end of dialogue array
var dialogue_active : bool = false

func create_dialogue(dialogue_array : Array):
	if dialogue_active: return
	
	var text_box = TextBox.instantiate()
	dialogue_active = true
	get_tree().root.add_child(text_box)

func _unhandled_input(event: InputEvent) -> void:
	if dialogue_over:
		pass #remove  box instance#
		
	if Input.is_action_just_pressed("interact") and dialogue_active and can_advance_line:
		text = ""
