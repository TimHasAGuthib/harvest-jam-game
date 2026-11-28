extends CharacterBody2D

@export var animation_component: AnimationComponent
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var bullet = preload("res://bullet.tscn")

var able_to_shoot: bool = true:
	set(value):
		able_to_shoot = value
		if is_node_ready():
			if able_to_shoot == true:
				$AnimationPlayer.play("recharge")
			$AnimatedSprite2D/Eyes.visible = able_to_shoot


func _physics_process(delta: float) -> void:
	handle_movement(delta)
	animation_component.flip($AnimatedSprite2D, Input.get_axis("left", "right"))
	animation_component.handle_animation($AnimatedSprite2D, Input.get_axis("left", "right") != 0.0, velocity.y < 0,  velocity.y > 0)
	if Input.is_action_just_pressed("left_click"):
		_shoot()


		
		pass
func handle_movement(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if velocity.y < 0 and Input.is_action_just_released("ui_accept"):
		velocity.y *= 0.4
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		if is_on_floor():
			play_footstep_sound()
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	if is_on_ceiling() and velocity.y < 0:
		velocity.y = 0

func _shoot():
	if able_to_shoot == false:
		return
	able_to_shoot = false
	var mouse_position = get_global_mouse_position()
	var revolver_anchor = (mouse_position - global_position).angle()
	revolver_anchor = wrapf(revolver_anchor, 0.0, TAU)
	var bullet_scene = bullet.instantiate()
	bullet_scene.rotation = revolver_anchor
	bullet_scene.global_position = global_position
	add_sibling(bullet_scene)




func _on_area_2d_body_entered(_body: Node2D) -> void:
		
		able_to_shoot = false

func _on_area_2d_body_exited(_body: Node2D) -> void:
	if get_tree().get_nodes_in_group("bullet").is_empty() or get_tree().get_first_node_in_group("bullet").is_destroying == true:
			able_to_shoot = true


func play_footstep_sound():
		if $AudioStreamPlayer.playing:
			return
		$AudioStreamPlayer.play()
