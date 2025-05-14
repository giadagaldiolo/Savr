extends Node

var is_sound_enabled := true

@onready var point_lost = $PointLost
@onready var recipe_found = $RecipeFound
@onready var recipe_repeat = $RecipeRepeat
@onready var win = $Win
@onready var lost = $Lost
@onready var saved_ingredient = $SavedIngredient


func toggle_sound():
	is_sound_enabled = !is_sound_enabled
	print("Effetti sonori attivati:", is_sound_enabled)

func play(sound: String):
	if not is_sound_enabled:
		return
	
	match sound:
		"point_lost":
			point_lost.play()
		"recipe_found":
			recipe_found.play()
		"recipe_repeat":
			recipe_repeat.play()
		"win":
			win.play()
		"lost":
			lost.play()
		"saved_ingredient":
			saved_ingredient.play()
