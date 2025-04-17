extends TextureButton

func ready():
	TranslationServer.set_locale("en")

func _on_en_it_toggled(toggled_on: bool) -> void:
	if toggled_on:
		TranslationServer.set_locale("it")
	else:
		TranslationServer.set_locale("en")
		
