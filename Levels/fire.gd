extends Node2D

var move = false

func _physics_process(delta: float) -> void:
	if get_tree().get_first_node_in_group("player").velocity.x != 0:
		move = true
	if move == true:
		position.y += -100 * delta
	





func _on_area_2d_body_entered(body: Node2D) -> void:
	var game = Global.get_tree().get_first_node_in_group("game")
	game._restart_level()
