extends Node2D
@warning_ignore("unused_signal")
signal next_level

@export var levels: Array[PackedScene] = []
@export var start_level_debug: int
var level = 1
@onready var player = get_tree().get_first_node_in_group("player")
func _ready() -> void:
	
	
	if Global.queued_level != -1:
		start_level_debug = Global.queued_level
		level = start_level_debug
		Global.queued_level = -1
	load_level()
var changing_level := false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		var game = get_tree().get_first_node_in_group("game")
		game._restart_level()

func load_level():
	print(level)
	if level == 19:
		Global.get_node("AudioStreamPlayer").playing = false
		Global.get_tree().call_deferred("change_scene_to_file", "res://end_custcene.tscn")
		return
	var level_scene = levels[level-1].instantiate()
	add_child(level_scene)
	
func place_player(player_position: Vector2):
	player.global_position = player_position
	player.velocity = Vector2.ZERO
func delete_current_level():
	for child in get_children():
		if child is Level:
			child.queue_free()

func _on_next_level() -> void:
	#checks to see if level is changing or not
	if changing_level:
		return
	changing_level = true

	#transition thingy
	get_tree().paused = true
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().paused = false
	#destroys bullet
	for child in get_children():
		if child is Level:
			child.destroy_bullet()
			
	delete_current_level()
	
	level += 1
	await get_tree().process_frame
	load_level()
	Transition.transition("out")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().paused = false
	changing_level = false



func _restart_level():
	#checks to see if level is changing or not
	if changing_level:
		return
	changing_level = true
	player.get_node("AnimatedSprite2D/Eyes").visible = false
	player.get_node("AnimatedSprite2D").play("choke")
	#transition thingy
	get_tree().paused = true
	Transition.transition("in")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().paused = false
	#destroys bullet
	for child in get_children():
		if child is Level:
			child.destroy_bullet()
			
	delete_current_level()
	await get_tree().process_frame

	load_level()
	await get_tree().process_frame
	player.get_node("AnimatedSprite2D/Eyes").visible = true
	Transition.transition("out")
	await Transition.get_node("AnimationPlayer").animation_finished
	get_tree().paused = false
	changing_level = false
