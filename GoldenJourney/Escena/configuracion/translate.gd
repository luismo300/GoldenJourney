extends Node

var current_language: String = "es"

func set_language(lang_code: String):
	current_language = lang_code
	TranslationServer.set_locale(lang_code)
	
func _apply_translation():
	for node in get_tree().get_nodes_in_group("translatable"):
		if node.has_method("set_text"):
			node.text = tr(node.name)
