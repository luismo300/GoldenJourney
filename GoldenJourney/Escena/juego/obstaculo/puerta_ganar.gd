extends Area2D

@onready var puerta_victoria = $Door	
signal victoriaFin	
signal victoriaFin3	
var victoria_activa := false

func _on_ready() -> void:
	for control in get_tree().get_nodes_in_group("Control"):
		control.connect("victoria", Callable(self, "_on_victoria_recibida"))

		

func _on_victoria_recibida():
	print("Puerta abierta")
	puerta_victoria.play("open")
	victoria_activa = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and victoria_activa:
		if get_tree().current_scene.name != "Nivel3":
			emit_signal("victoriaFin")
			print("Abrir menu victoria")
		else:
			emit_signal("victoriaFin3")
		#emit_signal("victoriaFin3")
		_on_doorOpen()


func _on_doorOpen():
	print("¡Señal de victoria Fin recibida!")
	puerta_victoria.play("anim_open")
	await get_tree().create_timer(2.0).timeout
	
	
