extends Control

#node references
@onready var text : Label = %text
@onready var potrait : TextureRect = %potrait
@onready var base_rect : TextureRect = %base_rect
@onready var letter_timer : Timer = %letter_timer


#text
var current_text : String = ""

var letter_time := 0.01
var punctuation_time := 0.03
var space_time := 0.03

func _ready() -> void:
	potrait.texture = DialogueManager.potrait_tex
	if DialogueManager.base_tex:
		base_rect.texture = DialogueManager.base_tex
		$base_rect/default.visible = false

func _display_letter():
	#... 
	match("<current_letter>"):
		".",",":
			letter_timer.wait_time = punctuation_time
		" ":
			letter_timer.wait_time = space_time
		_:
			letter_timer.wait_time = letter_time

func _on_letter_timer_timeout() -> void:
	_display_letter()
