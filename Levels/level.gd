extends Node2D
class_name Level

@onready var player = get_tree().get_first_node_in_group("player")
@onready var game = get_tree().get_first_node_in_group("game")
func _ready() -> void:
	
	if game.level != -1 and game.level > Global.data["levels_unlocked"]:
		Global._save_level_progress()
	player.get_node("Camera2D").position_smoothing_enabled = false
	player.global_position = $SpawnPoint.global_position
	await get_tree().process_frame
	player.get_node("Camera2D").position_smoothing_enabled = true



func destroy_bullet() -> void:
	var bullet = get_tree().get_first_node_in_group("bullet")
	if bullet != null:
		player.able_to_shoot = true
		bullet.queue_free()
