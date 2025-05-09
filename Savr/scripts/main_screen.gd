extends Control

@onready var grid_container = %Gridcontainer

const JSON_PATH = "res://data/foods.json"
const OUT_PATH = "res://resources/foods/"

var num_grids = 1
var current_grid = 1
var grid_width = 762

func _ready():
	create_food_resources_from_json() #reads json and creates FoodResources.tres
	num_grids = grid_container.get_child_count()
	grid_width = grid_container.custom_minimum_size.x
	setup_level_box()
	connect_level_selected_to_level_box()
	

func create_food_resources_from_json():
	var file = FileAccess.open(JSON_PATH, FileAccess.READ)
	if file:
		var json_text = file.get_as_text()
		var food_data = JSON.parse_string(json_text) 
		
		if typeof(food_data) == TYPE_ARRAY:
			for food in food_data:
				create_food_resource(food)
			print("Food resources created")
		else:
			print("Error parsing json")
	else:
		print("File json not found")


func create_food_resource(food_data):
	var food_res = FoodResource.new()
	food_res.food_name = food_data["food_name"]
	food_res.texture = load(food_data["texture"])

	match food_data["spawn_location"]:
		"FRIDGE":
			food_res.spawn_location = FoodResource.SpawnLocation.FRIDGE
		"PANTRY":
			food_res.spawn_location = FoodResource.SpawnLocation.PANTRY
		_:
			food_res.spawn_location = FoodResource.SpawnLocation.PANTRY  


	var resource_path = OUT_PATH + food_res.food_name.to_lower() + ".tres"
	if not FileAccess.file_exists(resource_path):
		ResourceSaver.save(food_res, resource_path)


func setup_level_box():
	for grid in grid_container.get_children():
		for box in grid.get_children():
			var label = box.get_node("Label")
			var num = box.get_index() + 1 + grid.get_child_count() * grid.get_index()
			var level_index = num -1
			
			box.level_num = num
			label.text = str(num)
			
	
			# Blocca o sblocca in base a Global.level_locked
			box.locked = not (level_index < Global.level_locked.size() and Global.level_locked[level_index])
	
func connect_level_selected_to_level_box():
	for grid in grid_container.get_children():
		for box in grid.get_children():
			box.connect("level_selected", change_to_scene)
	
func change_to_scene(level_num: int):
	var next_level: String = "res://scenes/levels/level.tscn"
	if FileAccess.file_exists(next_level):
		Global.level_index = level_num -1
		get_tree().change_scene_to_file(next_level)
	else:
		printerr("Level file not found: ", next_level)
	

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


func _on_book_recipe_button_pressed() -> void:
	SceneTransition.change_scene("res://scenes/dictionary.tscn", "dissolve")


func _on_info_button_pressed() -> void:
	SceneTransition.change_scene("res://scenes/info_page.tscn", "dissolve")
