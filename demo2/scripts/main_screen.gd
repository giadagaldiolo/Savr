extends Control

var settings_panel : PopupPanel
signal level_selected
@onready var grid_container = %Gridcontainer

var num_grids = 1
var current_grid = 1
var grid_width = 762

func _ready():
	settings_panel = get_node("SettingsPanel")
	num_grids = grid_container.get_child_count()
	grid_width = grid_container.custom_minimum_size.x
	setup_level_box()
	connect_level_selected_to_level_box()
	
func setup_level_box():
	for grid in grid_container.get_children():
		for box in grid.get_children():
			var label = box.get_node("Label")
			var num = box.get_index() + 1 + grid.get_child_count() * grid.get_index()
			box.level_num = num
			label.text = str(num)
			if num < 11:
				box.locked = false
			else: 
				box.locked = true
	grid_container.get_child(0).get_child(0).locked = false
	
func connect_level_selected_to_level_box():
	for grid in grid_container.get_children():
		for box in grid.get_children():
			box.connect("level_selected", change_to_scene)
	
func change_to_scene(level_num: int):
	var next_level: String = "res://scenes/levels/level" + str(level_num) + ".tscn"
	 # if FileAccess.file_exists(next_level): get_tree().change_scene_to_file(next_level)
	get_tree().change_scene_to_file(next_level)
	
	
func _on_back_button_pressed() -> void:
	if current_grid >1:
		current_grid -= 1
	
		animateGridPosition(grid_container.position.x + grid_width)

func _on_next_button_pressed() -> void:
	if current_grid < num_grids:
		current_grid += 1
		animateGridPosition(grid_container.position.x - grid_width)
	
func animateGridPosition(finalValue):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(grid_container, "position:x", finalValue, 0.5)


func _on_settings_button_pressed():
	settings_panel.popup()
	
