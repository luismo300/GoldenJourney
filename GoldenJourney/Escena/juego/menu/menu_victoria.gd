extends CanvasLayer

@onready var menu_victoria = $"."

func _ready():
	menu_victoria.visible = false
	var puerta = get_tree().get_current_scene().get_node("World/puerta_ganar")
	if puerta and not puerta.is_connected("victoriaFin", Callable(self, "_on_victoria_recibida")):
		puerta.connect("victoriaFin", Callable(self, "_on_victoria_recibida"))
		
	#Translate
	TranslationServer.set_locale(Translate.current_language)
	# Actualizar todos los textos traducibles
	Translate._apply_translation()

func _on_victoria_recibida():
	print("¡Señal de victoria recibida!")
	await get_tree().create_timer(2.0).timeout
	menu_victoria.visible = true
	
	
	
func _on_menu_next_pressed() -> void:
	var current_scene_path := get_tree().current_scene.scene_file_path
	var prefix := "res://Escena/juego/Niveles/Nivel_"
	
	# Obtiene el número actual (por ejemplo, 1)
	var current_number := int(current_scene_path.get_basename().trim_prefix(prefix))
	var next_number := current_number + 1
	var next_scene_path := "%s%d.tscn" % [prefix, next_number]

	get_tree().change_scene_to_file(next_scene_path)

func _on_menu_exit_pressed() -> void:
	Musica.cambiar_bgm(load("res://music/Música De Fondo Emotiva y Dramática  Música Instrumental - copia.mp3"))
	get_tree().change_scene_to_file("res://Escena/Menu/menu_principal/menu_del_juego.tscn")
