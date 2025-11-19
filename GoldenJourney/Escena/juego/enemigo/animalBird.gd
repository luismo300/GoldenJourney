extends CharacterBody2D

@export var speed: float
@onready var anim: AnimatedSprite2D = $bird

var direction: int = 1  # 1 = derecha, -1 = izquierda

func _process(delta: float) -> void:
	# Movimiento constante
	position.x += direction * speed * delta

	# Rebote al llegar a los límites
	if position.x >= 980:
		direction = -1
		flip_sprite()
	elif position.x <= -50:
		direction = 1
		flip_sprite()

	# Animación
	anima()

func anima():
	anim.play("fly")


func flip_sprite():
	anim.flip_h = not anim.flip_h
