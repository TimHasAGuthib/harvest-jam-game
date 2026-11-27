extends Control

var settings_scene = preload("res://menu_settings.tscn")


func _on_start_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().change_scene_to_file("res://game.tscn")
	Transition.transition("out")
	
func _on_settings_pressed() -> void:

	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished

	get_tree().change_scene_to_packed(settings_scene)
	Transition.transition("out")
func _on_select_pressed() -> void:
	Transition.transition("in")
