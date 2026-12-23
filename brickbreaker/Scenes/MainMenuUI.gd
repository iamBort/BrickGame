extends CanvasLayer

@onready var main_menu : Control = ($MainMenu)
@onready var level_select : Control = ($LevelSelect)
@onready var how_to_play_panel : Control = ($HowToPlayPanel)

func _ready() -> void:
	Engine.time_scale = 1

#
# Main Menu buttons
#

func _on_select_level_button_button_down() -> void:
	main_menu.visible = false
	level_select.visible = true


func _on_how_to_play_button_button_down() -> void:
	main_menu.visible = false
	how_to_play_panel.visible = true


func _on_quit_button_button_up() -> void:
	get_tree().quit()



#
# Level Select buttons
#

func _on_play_classic_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/scene_1.tscn")


func _on_play_techno_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/Techno.tscn")


func _on_level_back_button_button_down() -> void:
	level_select.visible = false
	main_menu.visible = true


#
# How to play panel buttons
#

func _on_how_to_back_button_button_down() -> void:
	how_to_play_panel.visible = false
	main_menu.visible = true
