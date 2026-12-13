extends CharacterBody2D

@export var gravity := 600
@export var acceleration := 100
@export var friction := 500
@export var max_speed := 1000
@export var jump_strength := 250
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var respawn : Vector2
var jump := false
var direction := 1
var is_wall_sliding = false
var gems = 0
var health = 100
@export var wall_slide_speed := 60
@export var wall_x := 150
@onready var texture_progress_bar: TextureProgressBar = $CanvasLayer/TextureProgressBar



func _ready():
	respawn = position
func _physics_process(delta: float) -> void:
	get_input()
	move(delta)
	move_and_slide()
	texture_progress_bar.value = health
	if health < 1:
		die()


func _process(delta: float) -> void:
	animate()

func animate():
	
	if is_wall_sliding:
		animated_sprite_2d.play("wall slide")
		animated_sprite_2d.flip_h = direction < 0
	elif velocity.y < 0:
		animated_sprite_2d.play("jump")
	elif velocity.y > 0:
		animated_sprite_2d.play("fall")
	elif direction:
		animated_sprite_2d.play("run")
		animated_sprite_2d.flip_h = direction < 0
	else:
		animated_sprite_2d.play("default")
	
	
func die():
	position = respawn
	health = 100
	velocity = Vector2.ZERO
func get_input():
	direction = Input.get_axis("left", "right")
	if Input.is_action_just_pressed("jump"):
		jump = true


func move(delta):
	if direction:
		velocity.x = move_toward(velocity.x, max_speed*direction, acceleration*delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction*delta)
	
	var normal = get_wall_normal()
	is_wall_sliding = is_on_wall_only() and velocity.y >= 0 and direction and direction == -normal.x
	
	if is_wall_sliding:
		velocity.y = move_toward(velocity.y, wall_slide_speed, gravity*delta)
	elif not is_on_floor():
		velocity.y += gravity*delta
	
	
	if jump:
		if is_wall_sliding:
			velocity.x = normal.x * wall_x
			velocity.y -= jump_strength
		elif is_on_floor():
			velocity.y -= jump_strength
	jump = false
