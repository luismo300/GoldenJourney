extends Node2D

@export var fuerza_salto_extra: float = 600.0  # ajusta según tu gravedad
@onready var anim = $Area2D/AnimatedSprite2D
@onready var sonido = $Area2D/AudioStreamPlayer2D

func _on_ready() -> void:
	sonido.stream = load("res://music/efecto_saltar.mp3")
	
func _on_area_2d_body_entered(body):
	if body.is_in_group("Player"):
		# reproducir animación o sonido
		if anim:
			anim.play("activar")
		if Musica.efecto_saltar:
			Musica.reproducir_saltar()
			
		if body.has_method("add_jump_boost"):
			body.add_jump_boost(fuerza_salto_extra)
		else:
			body.velocity.y = -fuerza_salto_extra  # solo cuando el jugador toca saltar
		
		await get_tree().create_timer(0.3).timeout
		if anim and anim.animation != "reposo":
			anim.play("reposo")
			
