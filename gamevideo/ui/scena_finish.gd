extends CanvasLayer

const LEVEL_1_FILE = "res://niveles/Level1.tscn"

func _on_button_button_down():
	get_tree().change_scene_to_file(LEVEL_1_FILE)
