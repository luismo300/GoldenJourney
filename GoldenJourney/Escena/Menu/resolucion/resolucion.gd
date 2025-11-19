extends Control

@onready var opcion = $VBoxContainer/OptionButton as OptionButton

const resolucion_size : Dictionary = {
	"1152 x 648": Vector2i(1152,648),
	"1280 x 720": Vector2i(1280,720),
	"1920 x 1080": Vector2i(1920,1080)
}

@onready var language_selector := $HBoxContainer/OPCION
var languages = {
	"Español": "es",
	"English": "en",
	"Francés": "fr",
	"Alemán": "de",
	"Indonesio": "id"
}

func _ready() -> void:
	add_resolucion_items()
	opcion.connect("item_selected", Callable(self, "_on_resolucion_selected"))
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

func add_resolucion_items() -> void:
	for key in resolucion_size.keys():
		opcion.add_item(key)

func _on_resolucion_selected(index: int) -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	var key = opcion.get_item_text(index)
	var new_size = resolucion_size[key]
	DisplayServer.window_set_size(new_size)
	var screen_size = DisplayServer.screen_get_size()
	var new_position = (screen_size - new_size) / 2
	DisplayServer.window_set_position(new_position)
	
	





func _on_language_selected(index):
	var lang_name = language_selector.get_item_text(index)
	var lang_code = languages[lang_name]
	Translate.set_language(lang_code)  # Guarda globalmente
	_update_option_button_text(lang_name)
	_apply_translation()


func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)

func _update_option_button_text(selected_name: String) -> void:
	# Cambia el texto visible del OptionButton al idioma actual
	var translated_name = tr(selected_name)
	language_selector.set_item_text(language_selector.selected, translated_name)



func _on_option_button_pressed() -> void:
	Musica.reproducir_click()
	
func _on_atras_pressed() -> void:
	Musica.reproducir_click()
	get_tree().change_scene_to_file("res://Escena/Menu/opciones/opciones.tscn")

func _on_option_button_mouse_entered() -> void:
	Musica.reproducir_hover()	
	
func _on_atras_mouse_entered() -> void:
	Musica.reproducir_hover()	
	


func _on_ampliar_pressed() -> void:   
	Musica.reproducir_click()
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)


func _on_minimizar_pressed() -> void:
	Musica.reproducir_click()
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MINIMIZED)





	



func _on_ampliar_mouse_entered() -> void:
	Musica.reproducir_hover()	
	


func _on_minimizar_mouse_entered() -> void:
	Musica.reproducir_hover()	
