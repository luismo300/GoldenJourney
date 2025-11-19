extends Area2D

@onready var path_follow = get_parent()
var speed = 50.0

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
