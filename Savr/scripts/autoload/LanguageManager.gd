extends Node

signal language_changed
var current_language: String = "en"
var text_nodes: Array = []

func _ready():
	TranslationServer.set_locale(current_language)
	text_nodes = get_tree().get_nodes_in_group("translatable_labels")
	
func toggle_language():
	if current_language == "en":
		current_language = "it"
	else:
		current_language = "en"

	TranslationServer.set_locale(current_language)
	emit_signal("language_changed")
	update_texts()

func update_texts():
	for node in text_nodes:
		if is_instance_valid(node) and node is Label:
			node.text = tr(node.text) 
