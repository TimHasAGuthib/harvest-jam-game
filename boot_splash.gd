extends Control

@export var anim: AnimationPlayer
@export_file("*.*scn") var file: String = ""

var scene: PackedScene

func _ready() -> void:
	anim.play("splash")
	scene = load(file)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	get_tree().change_scene_to_packed(scene)
