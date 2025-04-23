extends TextureButton

func _on_Back_button_pressed():
	get_tree().change_scene_to_file("res://scenes/startScreen.tscn")


func _on_Back_button_level_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainScreen.tscn")
