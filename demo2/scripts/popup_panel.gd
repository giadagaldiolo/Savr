extends PopupPanel

var music_enabled : bool = true
var sound_effects_enabled : bool = true

func _ready():
	# Nascondi il popup inizialmente
	hide()
	

# Funzione per attivare/disattivare la musica
func _on_music_button_pressed():
	music_enabled = !music_enabled
	print("Musica attivata:", music_enabled)

# Funzione per attivare/disattivare gli effetti sonori
func _on_sound_effects_button_pressed():
	sound_effects_enabled = !sound_effects_enabled
	print("Effetti sonori attivati:", sound_effects_enabled)

# Funzione per tornare indietro (cambiare scena o chiudere il popup)
func _on_back_button_pressed():
	get_tree().change_scene_to_file("res://scenes/startScreen.tscn")
	hide()  # Chiude il popup
