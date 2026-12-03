extends Control

var settings_scene = preload("res://menu_settings.tscn")
var game_scene = preload("res://game.tscn")

func _ready() -> void:
	Global.get_node("AudioStreamPlayer").switch_music()

func _on_start_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$CanvasLayer/TextureRect.hide()
	get_tree().change_scene_to_packed(game_scene)
	Transition.transition("out")
	
func _on_settings_pressed() -> void:

	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$Main.visible = false
	$SettingsPage. visible = true
	$CanvasLayer/TextureRect.hide()
	Transition.transition("out")
func _on_select_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$Main.visible = false
	$MenuSelect.visible = true
	$CanvasLayer/TextureRect.hide()
	Transition.transition("out")
	
func _on_back_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$SettingsPage.visible = false
	$Main. visible = true
	$CanvasLayer/TextureRect.show()
	Transition.transition("out")


func _on_back_2_pressed() -> void:
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	$MenuSelect.visible = false
	$Main. visible = true
	$CanvasLayer/TextureRect.show()
	Transition.transition("out")
