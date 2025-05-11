# CookManager.gd
extends Node2D
class_name CookManager

@export var level_chars_path   : NodePath        
@export var pan_path           : NodePath        
@export var combining_distance : float    = 100.0 # radius to consider “in the pan”
@export var food_scene         : PackedScene    
@export var ui_path            : NodePath
@export var player_progress_manager_path : NodePath # Nodo PlayerProgressManager

@onready var pan = get_node(pan_path) as Node2D
@onready var level_chars = get_node(level_chars_path) as LevelCharacteristics
@onready var player_progress_manager = get_node(player_progress_manager_path) as PlayerProgressManager
@onready var ui = get_node(ui_path) as UIManager

var required_recipes      : Array[RecipeResource] = []
var food_objects : Array = []
var points: float = 0.0
var completed_recipes: Array = []
var _score_per_recipe: float = 0
var level_index = 0
var saved_ingredients: Array[String] = []


func _ready() -> void:
	# Pull in this level’s recipes
	required_recipes = level_chars.required_recipes
	level_index = level_chars.level_index
	_score_per_recipe = 12.0 / level_chars.required_recipes.size()

	# Gather all existing Food nodes
	food_objects = get_tree().get_nodes_in_group("food")
	ui.update_score(points) 



# Helper: which foods are “in” the pan area?
func _get_foods_in_pan() -> Array:
	var in_pan := []
	for f in food_objects:
		if pan.global_position.distance_to(f.global_position) <= combining_distance:
			in_pan.append(f)
	return in_pan


# Helper: match a group of foods to one of our recipes
func _find_matching_recipe(foods: Array) -> RecipeResource:
	var names := []
	for f in foods:
		names.append(f.food_data.food_name)
	names.sort()

	for recipe in required_recipes:
		var req := []
		for ing in recipe.ingredients:
			req.append(ing.food_name)
		req.sort()

		if names == req:
			return recipe
	return null

# Spawn the cooked food(s) around a center point
func _spawn_outputs(outputs: Array, center: Vector2) -> void:
	var count = outputs.size()
	for i in range(count):
		var inst = food_scene.instantiate()
		inst.food_data = outputs[i]

		if count == 1:
			inst.global_position = center
		else:
			var angle  = TAU * i / count
			var offset = Vector2(combining_distance * cos(angle),
								 combining_distance * sin(angle))
			inst.global_position = center + offset

		add_child(inst)
		food_objects.append(inst)


# Remove and free the input foods
func _remove_inputs(group: Array) -> void:
	for f in group:
		if is_instance_valid(f):
			f.queue_free()
			food_objects.erase(f)



func _on_cook_button_pressed() -> void:
	var group  = _get_foods_in_pan()
	var recipe = _find_matching_recipe(group)
	
	if recipe == null:
		# No valid recipe -> lose 1 point
		points -= 1.0
		points = max(points, 0.0) # points should not be <0
		ui.update_score(points) 
		ui.update_feedback_label("NO_VALID_RECIPE")
		SoundEffects.play("point_lost")
		return


	var recipe_name = recipe.recipe_name

	# Mark recipe completed in the UI if not already done:
	if not completed_recipes.has(recipe_name):
		ui.mark_recipe_completed(recipe_name)
		points += _score_per_recipe 
		ui.update_feedback_label("VALID_RECIPE_FORMATTED", [_score_per_recipe])
		completed_recipes.append(recipe_name)
		SoundEffects.play("recipe_found")
	else:
		ui.update_feedback_label("RECIPE_ALREADY_DONE")
		SoundEffects.play("recipe_repeat")
	
	# check for extra ingredients -> lose 1 point for each
	var foods_in_pan = _get_foods_in_pan()
	if foods_in_pan.size() > recipe.ingredients.size():
		var extra = foods_in_pan.size() - recipe.ingredients.size()
		points -= extra 
		ui.update_feedback_label("TOO_MANY_INGREDIENDS")
		SoundEffects.play("point_lost")

	points = max(points, 0.0) # points should not be <0
	ui.update_score(points)
   
	# update completed recipes
	if not completed_recipes.has(recipe_name):
		completed_recipes.append(recipe_name)
		
	#stop progress bar of saved ingredients
	stop_progress_bar()

	# win if every required recipe is completed
	if completed_recipes.size() == level_chars.required_recipes.size():
		win()
		
#stop progress bar of saved ingredients
func stop_progress_bar() -> void:
	var remaining_ingredients := []
	for recipe in required_recipes:
		if completed_recipes.has(recipe.recipe_name):
			continue
		for ing in recipe.ingredients:
			if not remaining_ingredients.has(ing.food_name):
				remaining_ingredients.append(ing.food_name)

	for f in food_objects:
		if f.food_data.spawn_location == FoodResource.SpawnLocation.FRIDGE:
			var food_name = f.food_data.food_name
			if not remaining_ingredients.has(food_name) and not saved_ingredients.has(food_name):
				var bar = f.get_node("ProgressBar")
				bar.set_process(false)
				saved_ingredients.append(food_name)
				ui.update_feedback_label("YOU_SAVED", food_name)
				SoundEffects.play("saved_ingredient")
				
func lose() -> void:
	SoundEffects.play("lost")
	# update dictionary
	for recipe_name in completed_recipes:
		if not Global.discovered_recipes.has(recipe_name):
			Global.discovered_recipes.append(recipe_name) 
			
	# Check for a new record
	if points >= Global.score[level_index]:
		Global.score[level_index] = points
		player_progress_manager.update_score_and_unlock_next_level()

func win() -> void:
	#stop Timer
	get_tree().call_group("ProgressBars", "set_process", false)
	
	ui.show_win_popup();
	
	# update dictionary
	for recipe_name in completed_recipes:
		if not Global.discovered_recipes.has(recipe_name):
			Global.discovered_recipes.append(recipe_name) 
	var updated = false

	# Check for new record
	if points >= Global.score[level_index]:
		Global.score[level_index] = points
		updated = true

	# check if the next level is available then unlock it
	if level_index + 1 < Global.level_locked.size() and not Global.level_locked[level_index + 1]:
		Global.level_locked[level_index + 1] = true
		updated = true

	# update database if needed
	if updated:
		player_progress_manager.update_score_and_unlock_next_level()
