extends PopupPanel


var sound_effects_enabled : bool = true
@onready var music_button : TextureButton = $VBoxContainer/BackgroundMusic
@export var normal_texture : Texture  # Texture per lo stato normale
@export var disabled_texture : Texture  # Texture per lo stato disabilitato


func _ready():
	# Nascondi il popup inizialmente
	hide()
	update_music_button()
	

# Funzione per attivare/disattivare la musica
func _on_music_button_pressed():
	GlobalAudioStreamPlayer.toggle_music()
	update_music_button() 
		
		
func update_music_button():
	if GlobalAudioStreamPlayer.music_enabled:
		music_button.texture_normal = normal_texture
	else:
		music_button.texture_normal = disabled_texture 

# Funzione per attivare/disattivare gli effetti sonori
func _on_sound_effects_button_pressed():
	sound_effects_enabled = !sound_effects_enabled
	print("Effetti sonori attivati:", sound_effects_enabled)

# Funzione per tornare indietro (cambiare scena o chiudere il popup)
func _on_back_button_pressed():
	get_tree().change_scene_to_file("res://scenes/startScreen.tscn")
	hide()  # Chiude il popup
