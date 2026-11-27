extends Area2D



func _ready():
	await  get_tree().process_frame
func _on_body_entered(body: CharacterBody2D) -> void:

	for button in get_tree().get_nodes_in_group("button"):
		if button.pressed == false:
			return

	var player = get_tree().get_first_node_in_group("player")
	var game = get_tree().get_first_node_in_group("game")
	if game.changing_level == true:
		return
	if body == player:
		game.next_level.emit()
		print(get_parent())
		$CollisionShape2D.set_deferred("disabled", true)
