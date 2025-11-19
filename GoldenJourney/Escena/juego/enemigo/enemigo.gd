extends Area2D

@onready var path_follow = get_parent()
var speed = 20.0

var direccion: Vector2
var posicion_anterior: Vector2


func _ready():
	posicion_anterior = path_follow.global_position

	

func _physics_process(delta: float) -> void:
	# Mueve el PathFollow2D a lo largo del Path2D
	path_follow.progress += speed * delta

	# 🔹 SINCRONIZA la posición del CharacterBody2D con el PathFollow2D
	global_position = path_follow.global_position
	
	# Calcula la dirección del movimiento
	var pos = path_follow.global_position
	direccion = (pos - posicion_anterior).normalized()
	posicion_anterior = pos

func _process(_delta: float) -> void:
	actualizar_animacion()

func actualizar_animacion():
	var DireccionAnimacion = "mover"  # mantienes la animación que quieres reproducir
	

	if direccion.x < 0:
		$AnimatedSprite2D.flip_h = false
	elif direccion.x > 0:
			$AnimatedSprite2D.flip_h = true

	$AnimatedSprite2D.play(DireccionAnimacion)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		GlobalControl.morir()
