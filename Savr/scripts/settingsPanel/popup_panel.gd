extends PopupPanel


@onready var music_button : TextureButton = $VBoxContainer/BackgroundMusic
@onready var enit_button : TextureButton = $VBoxContainer/En_ItButton
@onready var sound_effects_button : TextureButton = $VBoxContainer/SoundEffect
@export var normal_texture : Texture  # Texture per lo stato normale
@export var disabled_texture : Texture  # Texture per lo stato disabilitato
@export var normal_textureEnIt : Texture
@export var disabled_textureEnIt : Texture
@export var normal_texture_sound : Texture
@export var disabled_texture_sound : Texture



func _ready():
	# Nascondi il popup inizialmente
	hide()
	apply_saved_language()
	update_music_button()
	update_sound_effects_button()
	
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

func update_sound_effects_button():
	if SoundEffects.is_sound_enabled:
		sound_effects_button.texture_normal = normal_texture_sound
	else:
		sound_effects_button.texture_normal = disabled_texture_sound

func _on_en_it_toggled(_toggled_on: bool) -> void:
	LanguageManager.toggle_language()
	apply_saved_language()	


func _on_sound_effects_button_pressed():
	SoundEffects.toggle_sound()
	update_sound_effects_button()


func _on_background_music_toggled(_toggled_on: bool) -> void:
	GlobalAudioStreamPlayer.toggle_music()
	update_music_button() 
