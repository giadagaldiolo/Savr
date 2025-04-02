extends TextureButton


func _on_Back_button_pressed():
	# manda al mainScreen quando lo creerai
	get_tree().change_scene_to_file("res://scenes/startScreen.tscn")
