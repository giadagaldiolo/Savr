@tool
extends TextureButton

signal level_selected

@export var level_num: int = 1
@export var locked: bool = true:
	set(value):
		print("in function")
		locked = value
		if locked:
			level_locked()
		else:
			level_unlocked()
		

func level_locked():
	level_state(true)
	
func level_unlocked():
	level_state(false)
	
func level_state(value: bool) ->void:
	disabled = value
	$Label.visible = not value
	


func _on_level_button_pressed() -> void:
	level_selected.emit(level_num)
