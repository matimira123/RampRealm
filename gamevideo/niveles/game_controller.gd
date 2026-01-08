extends Node2D

const SCENE_FINISH_FILE = "res://ui/scena_finish.tscn"
const SCENA_VICTORY = "res://ui/scena_victory.tscn"

signal player_life_updated()
signal time_updated(second_left)

@export var player_life = 2
@export var time_second = 100

func game_over():
	get_tree().change_scene_to_file(SCENE_FINISH_FILE)
	
func game_victory():
	get_tree().change_scene_to_file(SCENA_VICTORY)


func _on_area_2d_body_entered(body):
	game_victory()

func _on_timer_timeout():
	if time_second > 0:
		time_second = time_second - 1
	if time_second <= 0:
		game_over()
	time_updated.emit(time_second)

func _on_personaje_player_hit():
	print("Game controller se ha enterado de que el jugador sufrio daño")
	if player_life > 0:
		player_life = player_life - 1
		player_life_updated.emit(player_life)
	else:
		game_over()
