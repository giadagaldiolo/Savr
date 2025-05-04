extends Control

@onready var grid_container = %Gridcontainer

var num_grids = 1
var current_grid = 1
var grid_width = 553

func _ready():
	num_grids = grid_container.get_child_count()
	grid_width = grid_container.custom_minimum_size.x
	setup_level_box()
	connect_level_selected_to_level_box()
	
func setup_level_box():
	for grid in grid_container.get_children():
		for box in grid.get_children():
			var level_index = box.get_index() + grid.get_child_count() * grid.get_index()
			var label = box.get_node("Label")
			
			box.level_num = level_index + 1
			label.text = str(level_index + 1)
			
			# Blocca o sblocca in base a Global.level_locked
			box.locked = not (level_index < Global.level_locked.size() and Global.level_locked[level_index])
	
func connect_level_selected_to_level_box():
	for grid in grid_container.get_children():
		for box in grid.get_children():
			box.connect("level_selected", change_to_scene)
	
func change_to_scene(level_num: int):
	var next_level: String = "res://level" + str(level_num) + ".tscn"
	 # if FileAccess.file_exists(next_level): get_tree().change_scene_to_file(next_level)
	get_tree().change_scene_to_file("res://scenes/level1.tscn")
	
	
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
	
