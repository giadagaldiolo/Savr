extends TextureButton

@onready var popup_menu = $PopupMenu  

func _ready():
	popup_menu.hide()  # Nasconde il menu all'inizio

func _on_settings_button_pressed():
	# show PopupMenu
	popup_menu.popup(Rect2(global_position + Vector2(0, size.y), Vector2(200, 0)))

func _on_item_pressed(id):
	match id:
		0: popup_menu.toggle_item_checked(id) # background music
		1: popup_menu.toggle_item_checked(id)  # sound effects
		2: print("Cambia lingua selezionato")
		3: get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
