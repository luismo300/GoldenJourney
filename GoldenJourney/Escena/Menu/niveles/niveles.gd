extends Control



func _on_button_pressed() -> void:
	Musica.reproducir_click()
	Musica.cambiar_bgm(load("res://music/adrihuwu-the-game-209106.mp3"))
	get_tree().change_scene_to_file("res://Escena/juego/Niveles/Nivel_1.tscn")
	

func _on_button_2_pressed() -> void:
	Musica.reproducir_click()
	Musica.cambiar_bgm(load("res://music/adrihuwu-the-game-209106.mp3"))
	get_tree().change_scene_to_file("res://Escena/juego/Niveles/Nivel_2.tscn")
	
func _on_button_3_pressed() -> void:
	Musica.reproducir_click()
	Musica.cambiar_bgm(load("res://music/adrihuwu-the-game-209106.mp3"))
	get_tree().change_scene_to_file("res://Escena/juego/Niveles/Nivel_3.tscn")

func atras() -> void:
	get_tree().change_scene_to_file("res://Escena/Menu/menu_principal/menu_del_juego.tscn")




func _on_nivel_1_mouse_entered() -> void:
	Musica.reproducir_hover()	

func _on_nivel_2_mouse_entered() -> void:
	Musica.reproducir_hover()

func _on_nivel_3_mouse_entered() -> void:
	Musica.reproducir_hover()

func _on_atras_mouse_entered() -> void:
	Musica.reproducir_hover()
	
@onready var language_selector := $HBoxContainer/OPCION

var languages = {
	"Español": "es",
	"English": "en",
	"Francés": "fr",
	"Alemán": "de",
	"Indonesio": "id"
}

func _ready() -> void:
	for lang in languages.keys():
		language_selector.add_item(lang)

	# Usa el idioma guardado globalmente
	TranslationServer.set_locale(Translate.current_language)
	_apply_translation()


	# Selecciona en el menú el idioma actual
	for i in range(language_selector.item_count):
		if languages[language_selector.get_item_text(i)] == Translate.current_language:
			language_selector.select(i)
			_update_option_button_text(language_selector.get_item_text(i))
			break

	language_selector.connect("item_selected", _on_language_selected)


func _on_language_selected(index):
	var lang_name = language_selector.get_item_text(index)
	var lang_code = languages[lang_name]
	Translate.set_language(lang_code)  # Guarda globalmente
	language_selector.select(index)
	_apply_translation()
	_update_option_button_text(lang_name)


func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)

func _update_option_button_text(selected_name: String) -> void:
	# Cambia el texto visible del OptionButton al idioma actual
	var translated_name = tr(selected_name)
	language_selector.set_item_text(language_selector.selected, translated_name)
