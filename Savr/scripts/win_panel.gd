extends PopupPanel



func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_main_menu_button_pressed() -> void:
	SceneTransition.change_scene("res://scenes/level_select/MainScreen.tscn", "dissolve")
