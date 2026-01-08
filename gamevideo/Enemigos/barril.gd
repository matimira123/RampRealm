class_name Barril
extends RigidBody2D

const BARRIL_RED = preload("res://545/barril_rojo.png")
@export var demasiado_abajo = 2500
var damage_done = false

func _process(delta):
	if position.y > demasiado_abajo:
		queue_free()


func _on_body_entered(body):
	if body is Personaje:
		if not damage_done:
			print("jugador herido")
			damage_done = true
			$Sprite2D.texture = BARRIL_RED
			if body.has_method("damage_received"):
				body.damage_received()
