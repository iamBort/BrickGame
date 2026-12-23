extends Control

var is_pressed_left : bool = false
var is_pressed_right : bool = false

func _on_left_button_button_down() -> void:
	if !Globals.gameStart: return 
	is_pressed_left = true


func _on_left_button_button_up() -> void:
	if !Globals.gameStart: return 
	is_pressed_left = false


func _on_right_button_button_down() -> void: 
	if !Globals.gameStart: return 
	is_pressed_right = true


func _on_right_button_button_up() -> void:
	if !Globals.gameStart: return 
	is_pressed_right = false


func _on_pause_button_button_down() -> void:
	pass # Replace with function body.
