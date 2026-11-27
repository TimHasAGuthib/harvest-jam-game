extends Area2D
class_name GameButton
var pressed = false

func _on_body_entered(_body: Node2D) -> void:
		pressed = true
		$AnimatedSprite2D.play("pressed")


#func _on_area_entered(area: Area2D) -> void:
		#area.destroy()
		#pressed = true
		#$AnimatedSprite2D.play("pressed")
