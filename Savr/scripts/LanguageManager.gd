extends Node

signal language_changed
var current_language: String = "en"

func _ready():
	TranslationServer.set_locale(current_language)
	
func toggle_language():
	if current_language == "en":
		current_language = "it"
	else:
		current_language = "en"

	TranslationServer.set_locale(current_language)
	emit_signal("language_changed")
