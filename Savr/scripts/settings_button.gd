extends TextureButton

var settings_panel : PopupPanel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	settings_panel = get_node("../SettingsPanel")



func _on_settings_button_pressed():
	settings_panel.popup()
	
	
