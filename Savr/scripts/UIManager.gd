extends CanvasLayer
class_name UIManager


@export var recipe_list_label_path : NodePath
@export var settings_panel_path    : NodePath
@export var level_chars_path       : NodePath
@export var score_label_path       : NodePath
@export var end_game_popup_path    : NodePath

@onready var recipe_list_label = get_node(recipe_list_label_path) as Label
@onready var score_label = get_node(score_label_path) as Label
@onready var end_game_popup = get_node(end_game_popup_path) as PopupPanel
@onready var end_game_label = end_game_popup.get_node("Control/end_game_label") as Label
@onready var restart_button = end_game_popup.get_node("Control/HBoxContainer/RestartButton") as Button
@onready var main_menu_button = end_game_popup.get_node("Control/HBoxContainer/MainMenuButton") as Button



var _current_recipes: Dictionary = {}
# Holds the current “discovered” state for each recipe.
func _ready() -> void:
	# Build the to‑do list from the level data
	var lvl = get_node(level_chars_path) as LevelCharacteristics
	_initialize_required(lvl.required_recipes)
	end_game_popup.hide()

# INTERNAL: Populate the dictionary from an Array of RecipeResource
func _initialize_required(required: Array) -> void:
	_current_recipes.clear()
	for recipe in required:
		_current_recipes[recipe.recipe_name] = false
	_update_recipe_list()

# PUBLIC: call this when you successfully cook one
func mark_recipe_completed(nameStr: String) -> void:
	if _current_recipes.has(nameStr):
		_current_recipes[nameStr] = true
		_update_recipe_list()

		# Check for win condition
		if are_all_recipes_completed():
			show_win_popup()

# Re‐draws the checklist based on _current_recipes
func _update_recipe_list() -> void:
	var text = tr("Recipes to make:") + "\n\n" #TODO: add localization
	for names in _current_recipes.keys():
		if _current_recipes[names]:
			text += "✓ " + names + "\n"
		else:
			text += "☐ " + names + "\n"
	recipe_list_label.text = text
	
func update_score(points: int) -> void:
	score_label.text = tr("Score:") + " %d" % points

func are_all_recipes_completed() -> bool:
	for status in _current_recipes.values():
		if not status:
			return false
	return true
	
func show_win_popup() -> void:
	end_game_label.text = tr("YOU_WIN")
	end_game_popup.popup_centered()

func show_lose_popup() -> void:
	end_game_label.text = tr("YOU_LOST")
	end_game_popup.popup_centered()
