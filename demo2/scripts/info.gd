extends Control

var settings_panel : PopupPanel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	settings_panel = get_node("SettingsPanel")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


	
func _on_settings_button_pressed():
	settings_panel.popup()
	
