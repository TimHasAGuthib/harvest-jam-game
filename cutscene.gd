extends Node2D

func _ready() -> void:
	await $AnimatedSprite2D.animation_finished
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().change_scene_to_file("res://menu.tscn")
	#get_tree().change_scene_to_file("res://game.tscn")
	Transition.transition("out")
	
