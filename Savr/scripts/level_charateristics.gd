# LevelCharacteristics.gd
extends Node2D
class_name LevelCharacteristics

@export var initial_foods           : Array[FoodResource]  = []
@export var required_recipes        : Array[RecipeResource] = [] 
@export var level_index             : int = 0         # 0-> level 1
@export var food_scene              : PackedScene

@export var fridge_spawn_container  : NodePath = "Fridge/SpawnPoints"
@export var pantry_spawn_container  : NodePath = "Pantry/SpawnPoints"

@export var ui_manager              : NodePath  
@export var cook_manager            : NodePath

# internal pools
var _fridge_positions : Array[Vector2] = []
var _pantry_positions : Array[Vector2] = []

func _ready() -> void:
	load_levels_from_json(Global.level_index)
	var ui_instance = get_node(ui_manager) as UIManager
	var cook_instance = get_node(cook_manager) as CookManager
	
	# 1) spawn all foods at (0,0)
	for res in initial_foods:
		var inst = food_scene.instantiate()
		inst.food_data = res
		inst.position = Vector2.ZERO
		add_child(inst)
		inst.ui_manager = ui_instance
		inst.cook_manager = cook_instance


	reset_food_positions()
	ui_instance._initialize_required(required_recipes)

# single function: rebuild spawn pools and reposition every "food"
func reset_food_positions() -> void:
	# rebuild fridge pool
	_fridge_positions.clear()
	var fc = get_node_or_null(fridge_spawn_container) as Node2D
	if fc:
		for m in fc.get_children():
			if m is Marker2D:
				_fridge_positions.append(m.global_position)

	# rebuild pantry pool
	_pantry_positions.clear()
	var pc = get_node_or_null(pantry_spawn_container) as Node2D
	if pc:
		for m in pc.get_children():
			if m is Marker2D:
				_pantry_positions.append(m.global_position)

	# reposition each food exactly once
	var foods = get_tree().get_nodes_in_group("food")
	for f in foods:
		var loc = f.food_data.spawn_location
		var pool: Array[Vector2]
		if loc == FoodResource.SpawnLocation.FRIDGE:
			pool = _fridge_positions
		else:
			pool = _pantry_positions

		# pick a random spot or fallback
		var target_pos: Vector2
		if pool.is_empty():
			target_pos = global_position
		else:
			var idx = randi() % pool.size()
			target_pos = pool[idx]
			pool.remove_at(idx)

		# crea e usa un Tween
		var tween = create_tween()
		tween.tween_property(f, "global_position", target_pos, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)


func load_levels_from_json(level_idx: int):
	var path = "res://data/levels_data_json/level_%d.json" % level_idx
	if not FileAccess.file_exists(path):
		print("Level JSON not found: " + path)
		return

	var file = FileAccess.open(path, FileAccess.READ)
	if not file:
		print("Could not open level file: " + path)
		return

	var json_data = JSON.parse_string(file.get_as_text())
	if typeof(json_data) != TYPE_DICTIONARY:
		print("Invalid JSON format in: " + path)
		return

	initial_foods.clear()
	for food_path in json_data.get("initial_foods", []):
		var food = load(food_path)
		if food is FoodResource:
			initial_foods.append(food)

	required_recipes.clear()
	for recipe_path in json_data.get("required_recipes", []):
		var recipe = load(recipe_path)
		if recipe is RecipeResource:
			required_recipes.append(recipe)
	print("required recipes: ")
	print(required_recipes)
	level_index = level_idx


func _on_reset_position_button_pressed() -> void:
	reset_food_positions()
