extends CanvasLayer

const INDEX = "res://niveles.tscn"

func _on_button_button_down():
	get_tree().change_scene_to_file("res://niveles.tscn")
