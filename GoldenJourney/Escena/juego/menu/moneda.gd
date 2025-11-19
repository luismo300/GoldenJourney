extends Area2D

signal moneditas


func _ready() -> void:
	add_to_group("Monedas")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		emit_signal("moneditas")
		Musica.reproducir_moneda()
		queue_free()
