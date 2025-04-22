extends CanvasLayer
class_name UIManager


@export var recipe_list_label_path : NodePath
@export var settings_panel_path    : NodePath
@export var level_chars_path       : NodePath

@onready var recipe_list_label = get_node(recipe_list_label_path) as Label
@onready var settings_panel    = get_node(settings_panel_path)    as PopupPanel


var _current_recipes: Dictionary = {}
# Holds the current “discovered” state for each recipe.
func _ready() -> void:
	TranslationServer.set_locale("en")
	# Build the to‑do list from the level data
	var lvl = get_node(level_chars_path) as LevelCharacteristics
	_initialize_required(lvl.required_recipes)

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

# Re‐draws the checklist based on _current_recipes
func _update_recipe_list() -> void:
	var text = tr("Recipes to make:") + "\n\n" #TODO: add localization
	for names in _current_recipes.keys():
		if _current_recipes[names]:
			text += "✓ " + names + "\n"
		else:
			text += "☐ " + names + "\n"
	recipe_list_label.text = text

# ————————————————————
# Editor‐connected signals (no manual .connect() needed):


func _on_settings_button_pressed() -> void:
	settings_panel.popup()

func _on_en_it_toggled(toggled_on: bool) -> void:
	if toggled_on:
		TranslationServer.set_locale("it")
	else:
		TranslationServer.set_locale("en")
	_update_recipe_list()
