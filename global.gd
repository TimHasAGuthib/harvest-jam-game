extends Node
const SAVE_PATH = "user://data.save"

var queued_level: int = -1

var data: Dictionary = {
	"levels_unlocked": 1
}


func _ready():
	load_game()


func load_game():
	_load_data_from_disk()

func save_game():
	_save_data_to_disk()

func _save_data_to_disk() -> void:
	var save_file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	var json: String = JSON.stringify(data)
	save_file.store_line(json)

func _load_data_from_disk() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		push_warning("No existing save exists")
		return
		
	var save_file: FileAccess = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var json: String = save_file.get_as_text()
	var loaded_data: Dictionary = JSON.parse_string(json)
	if loaded_data is Dictionary:
		data = loaded_data
		print(data)
	else:
		push_error("Saved data is not in valid format")

func _save_level_progress() -> void:
	data["levels_unlocked"] += 1 
	_save_data_to_disk()
func _load_level_progress() -> void:
	pass
