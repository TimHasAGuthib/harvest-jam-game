extends Control

func _ready() -> void:
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if Transition.get_node("AnimationPlayer").is_playing():
		return
	if event.is_action_pressed("Esc"):
		var new_pause_state = not get_tree().paused
		get_tree().paused = new_pause_state
		visible = new_pause_state
		Global.get_node("AudioStreamPlayer").switch_music()

func _on_texture_button_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().change_scene_to_file("res://menu.tscn")
	Global.get_tree().paused = false
	Transition.transition("out")
	await Transition.get_node("AnimationPlayer").animation_finished
	Global.get_node("AudioStreamPlayer").switch_music()

func _on_texture_button_2_pressed() -> void:
	$Control.visible = true
	$TextureRect.visible = false


func _on_back_pressed() -> void:
	$Control.visible = false
	$TextureRect.visible = true
