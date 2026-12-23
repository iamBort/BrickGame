extends Node


var gameStart = false
var canPauseMenuToggle = false
var muted_music = false
var muted_sound = false
var show_mobile_ui = null # if left null, the levels will set ui based on device; after change in settings, players decision is remebered

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
