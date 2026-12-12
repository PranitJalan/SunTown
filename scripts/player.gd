extends CharacterBody2D

@export var gravity := 600
@export var acceleration := 100
@export var friction := 500
@export var max_speed := 1000
@export var jump_strength := 250
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var jump := false
var direction := 1


func _process(delta: float) -> void:
	get_input()
	move(delta)
	move_and_slide()
	animate()


func animate():
	if direction:
		animated_sprite_2d.play("run")
		animated_sprite_2d.flip_h = direction < 0
	else:
		animated_sprite_2d.play("default")
	if velocity.y < 0:
		animated_sprite_2d.play("jump")
	elif velocity.y > 0:
		animated_sprite_2d.play("fall")

func get_input():
	direction = Input.get_axis("left", "right")
	if Input.is_action_just_pressed("jump"):
		jump = true


func move(delta):
	if direction:
		velocity.x = move_toward(velocity.x, max_speed*direction, acceleration*delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction*delta)
	if not is_on_floor():
		velocity.y += gravity*delta
	elif jump:
		velocity.y -= jump_strength
	jump = false
