extends Node2D


@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var ray_cast_2d_2: RayCast2D = $RayCast2D2
@onready var animatable_body_2d: AnimatedSprite2D = $AnimatableBody2D

var speed = 60
var direction = 1

func _process(delta: float) -> void:
	if ray_cast_2d.is_colliding():
		direction = 1
		animatable_body_2d.flip_h = true
	elif ray_cast_2d_2.is_colliding():
		direction = -1
		animatable_body_2d.flip_h = false
	position.x += speed*delta*direction



func _on_area_2d_body_entered(body: Node2D) -> void:
	print("here")
	if body.is_in_group("player"):
		print("killed")
		body.health -= 20
