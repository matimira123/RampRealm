class_name Personaje
extends CharacterBody2D

const SCENE_FINISH_FILE = "res://ui/scena_finish.tscn"

signal player_hit()

@export var gravity = 100
@export var jump_speed = 100
@export var speed = 100
@onready var sprite_2d = $Sprite2D
@export var demasiado_abajo = 2850

func _physics_process(delta):
	
	#horizontal
	var direction = Input.get_axis("Izquierda", "Derecha")
	velocity.x = speed * direction
	
	if direction !=0:
		sprite_2d.scale.x = direction
	
	#gravedad
	if not is_on_floor():
		velocity.y = velocity.y + gravity * delta
		
	#saltar
	var jump_pressed = Input.is_action_just_pressed("Saltar")
	if jump_pressed and is_on_floor():
		velocity.y = velocity.y - jump_speed
	
	move_and_slide()
	
func _process(delta):
	if position.y > demasiado_abajo:
		queue_free()
		get_tree().change_scene_to_file(SCENE_FINISH_FILE)

func _on_area_2d_body_entered(body):
	print("un cuerpo ha entrado: ", body.name) 

func damage_received():
	print("daño recibido")
	player_hit.emit()
