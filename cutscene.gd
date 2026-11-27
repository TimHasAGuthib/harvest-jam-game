extends Node2D
var transitioning = false
func _ready() -> void:
	await $AnimatedSprite2D.animation_finished
	transition()
func transition():
	if transitioning == true:
		return
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().change_scene_to_file("res://menu.tscn")
	#get_tree().change_scene_to_file("res://game.tscn")
	Transition.transition("out")
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left_click"):
		$AnimatedSprite2D.pause()
		transition()
