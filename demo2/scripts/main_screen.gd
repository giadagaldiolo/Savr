extends Control

var settings_panel : PopupPanel
signal level_selected

func _ready():
	settings_panel = get_node("SettingsPanel")
	
func _on_settings_button_pressed():
	settings_panel.popup()


func _on_level_button_pressed() -> void:
	level_selected.emit(level_num)
