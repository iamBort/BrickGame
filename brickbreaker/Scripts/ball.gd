extends CharacterBody2D

var game_manager: Node
@export var Speed : float = 500 # current speed of the ball
@export var normal_speed : float = 500 # speed of the ball in normal circumstances
@export var speedup : float = 1000 # speed of the ball when it hits certain amount of objects that or not bricks 
@export var allowed_brick_hits : int = 5
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var start_timer: Timer = $StartTimer
@onready var death_timer: Timer = $DeathTimer


var rng : RandomNumberGenerator

func _ready() -> void:
	rng = RandomNumberGenerator.new()
	
	game_manager = get_node_or_null("%GameManager")
	if !game_manager == null : print("GameManager not found.")
	
	Speed = normal_speed
	
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		CollisionHandling(collision)

# ball sets velocity at the start of the game after timeout
func _on_timer_timeout() -> void:
	velocity = Vector2(rng.randf_range(-200.0, 200.0), rng.randf_range(-200.0, -100)).normalized() * Speed

#Začne process zničení bally
func Delete():
	game_manager.DecreaseBallNumber()
	velocity = Vector2(0,0)
	death_timer.start()

func _on_death_timer_timeout() -> void:
	DestroyBall()

func DestroyBall():
	queue_free()

var brick_hits: int = 0
var half_width := 64.0  # half of hover's width in pixels
func CollisionHandling(collision : KinematicCollision2D):
	if !death_timer.is_stopped(): return
	
	audio_stream_player.pitch_scale = rng.randf_range(0.8,1.2)
	audio_stream_player.play()
	
	var collidedObject = collision.get_collider()
	
	#Speed modifier for wall hitting 
	if !collidedObject.is_in_group("Brick") and !collidedObject.is_in_group("Player"):
		if(brick_hits >= allowed_brick_hits):
			Speed = speedup
		else:
			brick_hits += 1
	else:
		brick_hits = 0
		Speed = normal_speed
	
	UpdateColor()
	
	if collidedObject.is_in_group("Player"):
		var offset = clamp((global_position.x - collidedObject.global_position.x) / half_width, -1.0, 1.0)
		var angle = offset * deg_to_rad(60.0)  # max 60° from vertical
		velocity = Vector2(sin(angle), -cos(angle)) * Speed
	else:
		velocity = velocity.bounce(collision.get_normal()).normalized() * Speed
	
	if collidedObject.is_in_group("Brick") and collidedObject.has_method("HitBrick"):
		# Získání globální pozice kolize
		var collision_position = collision.get_position()
		
		# Získání normály kolize
		var normal = collision.get_normal()
		
		# Úprava pozice pro přesnou detekci buňky v TileMap
		var adjusted_position = collision_position - normal * 0.1
		# Převod na lokální souřadnice TileMap
		var tilemap_local_pos = collidedObject.to_local(adjusted_position)
		# Získání souřadnic buňky v TileMap
		var tile_coords = collidedObject.local_to_map(tilemap_local_pos)
		
		# Volání metody pro zničení cihly
		collidedObject.HitBrick(tile_coords)

func UpdateColor():
	var t := float(brick_hits) / float(allowed_brick_hits)
	modulate = Color.WHITE.lerp(Color.RED, clampf(t, 0.0, 1.0))
