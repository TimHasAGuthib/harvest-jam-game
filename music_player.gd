extends AudioStreamPlayer
var is_alt_track := true
func _ready():
	pass


func switch_music() -> void:
	is_alt_track = not is_alt_track
	stream.set_sync_stream_volume(0, -60.0 if is_alt_track else -5.0)
	stream.set_sync_stream_volume(1, -5.0 if is_alt_track else -60.0)
