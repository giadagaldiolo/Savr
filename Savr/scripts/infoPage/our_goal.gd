extends TextureButton


func _on_pressed() -> void:
	SceneTransition.change_scene("res://scenes/infoPage/info_page.tscn", "dissolve")
