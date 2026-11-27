extends Node
class_name AnimationComponent

func flip(sprite, direction):
	if direction > 0:
		sprite.scale.x = 1.0
	elif direction < 0:
		sprite.scale.x = -1.0

func handle_animation(sprite, is_moving, is_jumping, is_falling):
	if is_jumping or is_falling:
		sprite.play("jump")
	elif is_moving == true and $"..".is_on_floor():
		sprite.play("run")
	elif is_moving == false and $"..".is_on_floor():
		sprite.play("idle")
