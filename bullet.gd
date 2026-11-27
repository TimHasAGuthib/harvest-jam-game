extends Area2D
class_name Bullet
@onready var ray: RayCast2D = $RayCast2D
var speed: float = 400.0
@onready var direction := Vector2(cos(rotation), sin(rotation)).normalized()
var num_bounces = 0

var is_destroying = false


func _physics_process(delta: float) -> void:
	if is_destroying == true:
		return
	# Convert global direction into local space so rotating the Area2D doesn't skew the ray
	ray.target_position = to_local(global_position + direction * speed * delta)
	ray.force_raycast_update() 

	if ray.is_colliding():
		num_bounces += 1
		if num_bounces > 2:
			destroy()
		var normal := ray.get_collision_normal()
		direction = direction.bounce(normal).normalized()
		global_position = ray.get_collision_point() + normal * 0.1
		global_rotation = direction.angle()
	else:
		global_position += direction * speed * delta

func destroy():
	if is_destroying:
		return
	is_destroying = true
	if not get_tree().get_first_node_in_group("player").get_node("Area2D").get_overlapping_bodies().is_empty():
		$AnimationPlayer.play("fade")
		await $AnimationPlayer.animation_finished
		queue_free.call_deferred()
		return
	var player = get_tree().get_first_node_in_group("player")
	player.able_to_shoot = true
	$CollisionShape2D.set_deferred("disabled", true)
	$GPUParticles2D.emitting = false
	$AnimationPlayer.play("fade")
	await $AnimationPlayer.animation_finished
	queue_free.call_deferred()

func _on_body_entered(body: Node2D) -> void:
	if num_bounces == 0:
		return
	var player = get_tree().get_first_node_in_group("player")
	if body == player:
		destroy()


func _on_area_2d_body_entered(_body: Node2D) -> void:
	destroy()
