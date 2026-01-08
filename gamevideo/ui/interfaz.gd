class_name interfaz
extends CanvasLayer

const TILE_HEART = preload("res://545/tile_heart.png")
const TILE_HEART_VACIO = preload("res://545/tile_heart_vacio.png")

func _on_game_controller_player_life_updated(new_player_life):
	$HBoxContainer/Corazon2.texture = TILE_HEART if new_player_life >= 1 else TILE_HEART_VACIO
	$HBoxContainer/Corazon3.texture = TILE_HEART if new_player_life >= 2 else TILE_HEART_VACIO
