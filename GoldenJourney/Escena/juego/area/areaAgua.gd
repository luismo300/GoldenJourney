extends Area2D
@export var buoyancy := 1.0



func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
			body.nadaras = true
			body.salir_agua = false


func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
			body.nadaras = false
			body.salir_agua = true
			


func _on_ready() -> void:
	pass # Replace with function body.
