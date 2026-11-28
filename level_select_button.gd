extends TextureButton
@export var send_to_level: int
func _ready() -> void:
	if Global.data["levels_unlocked"] >= send_to_level:
		disabled = false
