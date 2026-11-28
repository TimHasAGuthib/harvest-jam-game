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
	$Main.visible = false
	$SettingsPage. visible = true
	Transition.transition("out")
func _on_select_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$Main.visible = false
	$MenuSelect.visible = true
	Transition.transition("out")
	
func _on_back_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$SettingsPage.visible = false
	$Main. visible = true
	Transition.transition("out")


func _on_back_2_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$MenuSelect.visible = false
	$Main. visible = true
	Transition.transition("out")
