extends CanvasLayer

@onready var menu_lose = $"."
@onready var callback = Callable(self, "_on_lose_recibida")

func _on_ready() -> void:
	menu_lose.visible = false
	if not GlobalControl.is_connected("lose", callback):
		GlobalControl.connect("lose", callback)
	
	#Translate
	TranslationServer.set_locale(Translate.current_language)
	# Actualizar todos los textos traducibles
	Translate._apply_translation()

func _on_lose_recibida():
	print("¡Señal de lose recibida!")
	menu_lose.visible = true
	#get_tree().paused = true
	
	


func _on_menu_re_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Escena/juego/Niveles/Nivel_1.tscn")

func _on_menu_exit_pressed() -> void:
	get_tree().paused = false
	Musica.cambiar_bgm(load("res://music/Música De Fondo Emotiva y Dramática  Música Instrumental - copia.mp3"))
	get_tree().change_scene_to_file("res://Escena/Menu/menu_principal/menu_del_juego.tscn")
