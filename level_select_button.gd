extends TextureButton
@export var send_to_level: int

func _ready() -> void:
	$Label.text = str(send_to_level)
	if Global.data["levels_unlocked"] >= send_to_level:
		disabled = false
		$Label.show()


func _on_pressed() -> void:
	var game = get_tree().get_first_node_in_group("game")
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().change_scene_to_file("res://game.tscn")
	Global.queued_level = send_to_level
	Transition.transition("out")
