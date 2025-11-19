extends Control

@onready var general = $General

@onready var bocina_background = Musica.bgm
@onready var bocina_efecto = Musica.efecto_boton
@onready var bocina_lose = Musica.efecto_lose
@onready var bocina_moneda = Musica.efecto_moneda
@onready var bocina_caminar = Musica.efecto_caminar
@onready var bocina_saltar = Musica.efecto_saltar

@onready var language_selector := $HBoxContainer/OPCION

var languages = {
	"Español": "es",
	"English": "en",
	"Francés": "fr",
	"Alemán": "de",
	"Indonesio": "id"
}

func _on_ready() -> void:
	#configuracion de slider
	var config = ConfigFile.new()
	var valor: float
	var err = config.load("user://config.cfg")
	if err == OK:
		valor = config.get_value("audio", "slider_value", 1.0)
	else:
		# Primera vez: asignar valor por defecto
		valor = 1.0
		config.set_value("audio", "slider_value", valor)
		config.save("user://config.cfg")
	$VBoxContainer/general.value = valor
	bocina_background.volume_db = linear_to_db(valor)
	bocina_efecto.volume_db = linear_to_db(valor)
	bocina_lose.volume_db = linear_to_db(valor)
	bocina_moneda.volume_db = linear_to_db(valor)
	bocina_caminar.volume_db = linear_to_db(valor)
	bocina_saltar.volume_db = linear_to_db(valor)
	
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

#GENERAL
func _on_h_slider_value_changed(value: float) -> void:
	Musica.reproducir_click()
	# Guardar si el volumen es 0
	var silencioso = value <= 0
	if silencioso:
		bocina_background.stop()
		bocina_efecto.stop()
		bocina_lose.stop()
		bocina_moneda.stop()
		bocina_caminar.stop()
		bocina_saltar.stop()
	else:
		if not bocina_background.playing:
			bocina_background.play()
		if not bocina_efecto.playing:
			bocina_efecto.play()
			
	bocina_background.volume_db = linear_to_db(value)
	bocina_efecto.volume_db = linear_to_db(value)
	bocina_lose.volume_db = linear_to_db(value)
	bocina_moneda.volume_db = linear_to_db(value)
	bocina_caminar.volume_db = linear_to_db(value)
	bocina_saltar.volume_db = linear_to_db(value)
	# Guardar configuración
	var config = ConfigFile.new()
	config.set_value("audio", "slider_value", value)
	config.save("user://config.cfg")  # se guarda en carpeta de usuario

func _on_background_value_changed(value: float) -> void:
	Musica.reproducir_click()
	if value <= 0:
		bocina_background.stop()  # si es 0, silencio total
	else:
		if not bocina_background.playing:
			bocina_background.play()  # reproduce si estaba en 0
	bocina_background.volume_db = linear_to_db(value)
	
func _on_efecto_value_changed(value: float) -> void:
	Musica.reproducir_click()
	if value <= 0:
		bocina_efecto.stop()  # si es 0, silencio total
	else:
		if not bocina_efecto.playing:
			bocina_efecto.play()  # reproduce si estaba en 0
	bocina_efecto.volume_db = linear_to_db(value)
	

func _on_atras_pressed() -> void:
	Musica.reproducir_click()
	get_tree().change_scene_to_file("res://Escena/Menu/opciones/opciones.tscn")



func _on_h_slider_mouse_entered() -> void:
	Musica.reproducir_hover()
	



func _on_atras_mouse_entered() -> void:
	Musica.reproducir_hover()	


func _on_background_mouse_entered() -> void:
	Musica.reproducir_hover()	


func _on_efecto_mouse_entered() -> void:
	Musica.reproducir_hover()	
