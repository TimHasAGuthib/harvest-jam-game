extends Node2D

var transitioning = false

func _ready() -> void:
	await Transition.get_node("AnimationPlayer").animation_finished
	$AnimatedSprite2D.play("cutscene")
	Global.get_node("AudioStreamPlayer").playing = false
	Global.get_node("AudioStreamPlayer").switch_music()
	await $AnimatedSprite2D.animation_finished
	transition()

func transition() -> void:
	if transitioning:
		return
	transitioning = true
	
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	
	if is_inside_tree():
		get_tree().change_scene_to_file("res://menu.tscn")
		Global.get_node("AudioStreamPlayer").playing = true
	Transition.transition("out")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_click"):
		$AnimatedSprite2D.pause()
		transition()
