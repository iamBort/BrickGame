extends Control

var game_manager : Node

@onready var pause_menu: Panel = $PauseMenu
@onready var victory_panel: Panel = $VictoryPanel
@onready var music_button: Button = $PauseMenu/MusicButton
@onready var sound_button: Button = $PauseMenu/SoundButton
@onready var left_move_button: TextureButton = $MobileUI/LeftButton
@onready var right_move_button: TextureButton = $MobileUI/RightButton
@onready var death_panel: Panel = $DeathPanel

@onready var SOUND_OFF = preload("res://Sprites/sound-off.svg")
@onready var SOUND_ON = preload("res://Sprites/sound-on.svg")
@onready var SPEAKER = preload("res://Sprites/speaker.svg")
@onready var SPEAKER_OFF = preload("res://Sprites/speaker-off.svg")

var is_pause_menu_on = false	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_manager = get_node("%GameManager")
	
	pause_menu.visible = false
	is_pause_menu_on = false
	
	
	#check if platform is mobile; then show MobileUI
	# if Globals.show_mobile_ui is null, the levels will set ui based on device; after change in settings, players decision is remebered
	if OS.has_feature("mobile") and Globals.show_mobile_ui == null:
		left_move_button.self_modulate.a = 1
		right_move_button.self_modulate.a = 1
	elif OS.has_feature("pc") and Globals.show_mobile_ui == null:
		left_move_button.self_modulate.a = 0
		right_move_button.self_modulate.a = 0
	elif Globals.show_mobile_ui == true:
		left_move_button.self_modulate.a = 1
		right_move_button.self_modulate.a = 1
	else:
		left_move_button.self_modulate.a = 0
		right_move_button.self_modulate.a = 0
	
	
	#Set music image
	if Globals.muted_music:
		music_button.icon = SOUND_OFF
	else:	
		music_button.icon = SOUND_ON
	
	#Set sound image
	if Globals.muted_sound:
		sound_button.icon = SPEAKER_OFF
	else:	
		sound_button.icon = SPEAKER
	
	
	#game_manager.Victory.connect(ToggleVictoryPanel)	
	#game_manager.Death.connect(ToggleDeathPanel)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#PauseMenu listener
	if Input.is_action_just_pressed("PauseMenu") and Globals.canPauseMenuToggle:
		TogglePauseMenu()


#Pausemenu handler
func TogglePauseMenu():
	if is_pause_menu_on:
		pause_menu.visible = false
		is_pause_menu_on = false
		Engine.time_scale = 1
	else:
		pause_menu.visible = true
		is_pause_menu_on = true
		Engine.time_scale = 0


#Continue button handler
func _on_continue_button_button_down() -> void:
	TogglePauseMenu()

#Reset scény a nastaví čas na 1
func _on_reset_button_button_down() -> void:
	get_tree().reload_current_scene()
	Engine.time_scale = 1
	

#Vypínal hru; nyní vrací do hlavního menu 
func _on_quit_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")


#Vypne nebo zapne hudbu
func _on_music_button_button_down() -> void:
	if game_manager.isMusicOn:
		music_button.icon = SOUND_OFF
	else:	
		music_button.icon = SOUND_ON
		
	game_manager.ToggleMusic()


#Vypne nebo zapne zvuky
func _on_sound_button_button_down() -> void:
	if game_manager.isSoundOn:
		sound_button.icon = SPEAKER_OFF
	else:	
		sound_button.icon = SPEAKER

	game_manager.ToggleSound()
	
	
func ToggleVictoryPanel():
	victory_panel.visible = not victory_panel.visible


func ToggleDeathPanel():
	print("Death panel fire")
	death_panel.visible = not death_panel.visible

func _on_victory_reset_button_button_down() -> void:
	get_tree().reload_current_scene()

func _on_pause_button_button_down() -> void:
	if Globals.canPauseMenuToggle:
		TogglePauseMenu()

func _on_hide_mobile_ui_button_button_down() -> void:
	if (left_move_button.self_modulate.a == 0 or right_move_button.self_modulate.a == 0):
		left_move_button.self_modulate.a = 1
		right_move_button.self_modulate.a = 1
		Globals.show_mobile_ui = true
	else:
		left_move_button.self_modulate.a = 0
		right_move_button.self_modulate.a = 0
		Globals.show_mobile_ui = false
	
