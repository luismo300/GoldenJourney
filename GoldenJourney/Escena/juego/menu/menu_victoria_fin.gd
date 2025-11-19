extends CanvasLayer

@onready var menu_victoria = $"."

func _ready():
	menu_victoria.visible = false
	var puerta = get_tree().get_current_scene().get_node("World/puerta_ganar")
	if puerta and not puerta.is_connected("victoriaFin3", Callable(self, "_on_victoria_fin")):
		puerta.connect("victoriaFin3", Callable(self, "_on_victoria_fin"))

func _on_victoria_fin():
	print("¡Señal de victoria recibida!")
	await get_tree().create_timer(2.0).timeout
	menu_victoria.visible = true
	
	
	


func _on_menu_exit_pressed() -> void:
	Musica.cambiar_bgm(load("res://music/Música De Fondo Emotiva y Dramática  Música Instrumental - copia.mp3"))
	get_tree().change_scene_to_file("res://Escena/Menu/menu_principal/menu_del_juego.tscn")
