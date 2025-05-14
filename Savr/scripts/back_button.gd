extends TextureButton

func _on_Back_button_pressed():
	SceneTransition.change_scene("res://scenes/startScreen.tscn", "dissolve")


func _on_Back_button_level_pressed() -> void:
	SceneTransition.change_scene("res://scenes/level_select/MainScreen.tscn", "dissolve")
