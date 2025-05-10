# CookManager.gd
extends Node2D
class_name CookManager

@export var level_chars_path   : NodePath        # e.g. "GameManager/LevelCharacteristics"
@export var pan_path           : NodePath        # e.g. "World/PanArea"
@export var combining_distance : float    = 100.0 # radius to consider “in the pan”
@export var food_scene         : PackedScene     # your Food.tscn
@export var ui_path            : NodePath
@export var player_progress_manager_path : NodePath # Nodo PlayerProgressManager

@onready var pan = get_node(pan_path) as Node2D
@onready var level_chars = get_node(level_chars_path) as LevelCharacteristics
@onready var player_progress_manager = get_node(player_progress_manager_path) as PlayerProgressManager
@onready var ui = get_node(ui_path) as UIManager

var required_recipes      : Array[RecipeResource] = []
var food_objects : Array = []
var points: int = 0.0
var completed_recipes: Array = []
var _score_per_recipe: float = 0
var level_index = 0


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
	print(recipe)
	if recipe == null:
		points -= 1.0
		points = max(points, 0.0)
		ui.update_score(points) 
		ui.update_feedback_label(tr("NO_VALID_RECIPE"))
		return

	# Now you have the RecipeResource, so:
	var recipe_name = recipe.recipe_name

	# Mark it completed in the UI:
	ui.mark_recipe_completed(recipe_name)
	points += _score_per_recipe
	ui.update_feedback_label("%s %d %s" % [tr("VALID_RECIPE"), _score_per_recipe, tr("POINTS")])
	
	# controlla se ci sono ingredienti extra
	var foods_in_pan = _get_foods_in_pan()
	if foods_in_pan.size() > recipe.ingredients.size():
		var extra = foods_in_pan.size() - recipe.ingredients.size()
		points -= extra 
		ui.update_feedback_label(tr("TOO_MANY_INGREDIENDS"))

	points = max(points, 0.0)
	ui.update_score(points)
   
	# aggiorna ricette completate
	if not completed_recipes.has(recipe_name):
		completed_recipes.append(recipe_name)

	# vinci se tutte le required sono fatte
	if completed_recipes.size() == level_chars.required_recipes.size():
		win()

func lose():
	for recipe_name in completed_recipes:
		if not Global.discovered_recipes.has(recipe_name):
			Global.discovered_recipes.append(recipe_name) 
			
	var updated = false
	# Controlla se hai fatto un nuovo record
	if points >= Global.score[level_index]:
		Global.score[level_index] = points
		player_progress_manager.update_score_and_unlock_next_level()

func win():
	#stop Timer
	for bar in get_tree().get_nodes_in_group("food_timer"):
		bar.set_process(false)
	ui.show_win_popup();
	# update dictionary
	for recipe_name in completed_recipes:
		if not Global.discovered_recipes.has(recipe_name):
			Global.discovered_recipes.append(recipe_name) 
	var updated = false

	# Controlla se hai fatto un nuovo record
	if points >= Global.score[level_index]:
		Global.score[level_index] = points
		updated = true

	# Controlla se c'è un livello successivo da sbloccare
	if level_index + 1 < Global.level_locked.size() and not Global.level_locked[level_index + 1]:
		Global.level_locked[level_index + 1] = true
		updated = true

	# Se c'è stato un miglioramento, aggiorna Appwrite
	if updated:
		player_progress_manager.update_score_and_unlock_next_level()
