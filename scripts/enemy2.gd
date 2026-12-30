extends Node2D

const SPEED = 20
var direction = -1

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ray_cast_right.is_colliding() and direction > 0:
		var collider = ray_cast_right.get_collider()
		if collider and not collider.is_in_group("Player1") and not collider.is_in_group("Player2"):
			direction = -1
			animated_sprite.flip_h = true
	elif ray_cast_left.is_colliding() and direction < 0:
		var collider = ray_cast_left.get_collider()
		if collider and not collider.is_in_group("Player1") and not collider.is_in_group("Player2"):
			direction = 1
			animated_sprite.flip_h = false
	position.x += direction * SPEED * delta
