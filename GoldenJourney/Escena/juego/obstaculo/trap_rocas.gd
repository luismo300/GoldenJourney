extends Node2D

var ya_activada = false
var dentro = false

func _on_area_2d_body_entered(body):
	if body.is_in_group("Player") and not ya_activada:
		dentro = true
		await get_tree().create_timer(2.0).timeout  # espera 1 segundo
		if dentro and not ya_activada:  # sigue adentro después del segundo
			ya_activada = true
			$Area2D/AnimatedSprite2D.play("activar")
			$StaticBody2D/piso.disabled = true

func _on_area_2d_body_exited(body):
	if body.is_in_group("Player"):
		dentro = false
