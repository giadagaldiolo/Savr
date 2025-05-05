extends PopupPanel


var sound_effects_enabled : bool = true
@onready var music_button : TextureButton = $VBoxContainer/BackgroundMusic
@onready var enit_button : TextureButton = $VBoxContainer/En_ItButton
@export var normal_texture : Texture  # Texture per lo stato normale
@export var disabled_texture : Texture  # Texture per lo stato disabilitato
@export var normal_textureEnIt : Texture
@export var disabled_textureEnIt : Texture



func _ready():
	# Nascondi il popup inizialmente
	hide()
	apply_saved_language()
	update_music_button()
	
func apply_saved_language():
	if LanguageManager.current_language == "it":
		enit_button.texture_normal = disabled_textureEnIt
	else:
		enit_button.texture_normal = normal_textureEnIt

func update_music_button():
	if GlobalAudioStreamPlayer.music_enabled:
		music_button.texture_normal = normal_texture
	else:
		music_button.texture_normal = disabled_texture 


func _on_en_it_toggled(_toggled_on: bool) -> void:
	LanguageManager.toggle_language()
	apply_saved_language()	

# Funzione per attivare/disattivare gli effetti sonori
func _on_sound_effects_button_pressed():
	sound_effects_enabled = !sound_effects_enabled
	print("Effetti sonori attivati:", sound_effects_enabled)


func _on_background_music_toggled(_toggled_on: bool) -> void:
	GlobalAudioStreamPlayer.toggle_music()
	update_music_button() 
