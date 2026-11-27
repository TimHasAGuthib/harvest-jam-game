extends Area2D


func _on_area_entered(area: Area2D) -> void:
	if area is Bullet:
		var player = get_tree().get_first_node_in_group("player")
		player.global_position = global_position
		player.able_to_shoot = true
		area.global_position = global_position
		area.destroy()
		$AudioStreamPlayer.play()
		$AnimatedSprite2D.hide()
		$GPUParticles2D.emitting = true
		$CollisionShape2D.set_deferred("disabled", true)
		await $GPUParticles2D.finished
		queue_free()
