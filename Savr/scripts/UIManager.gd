extends CanvasLayer
class_name UIManager


@export var recipe_list_label_path : NodePath
@export var settings_panel_path    : NodePath
@export var level_chars_path       : NodePath
@export var score_label_path       : NodePath
@export var end_game_popup_path    : NodePath
@export var record_score_label_path : NodePath
@export var feedback_label_path    : NodePath
@export var feedback_scroll_container_path: NodePath

@onready var recipe_list_label = get_node(recipe_list_label_path) as Label
@onready var score_label = get_node(score_label_path) as Label
@onready var record_score_label = get_node(record_score_label_path) as Label
@onready var feedback_label = get_node(feedback_label_path) as Label
@onready var end_game_popup = get_node(end_game_popup_path) as PopupPanel
@onready var end_game_label = end_game_popup.get_node("Control/end_game_label") as Label
@onready var restart_button = end_game_popup.get_node("Control/HBoxContainer/RestartButton") as Button
@onready var points_label = end_game_popup.get_node("Control/LabelPointsOfLevel") as Label
@onready var main_menu_button = end_game_popup.get_node("Control/HBoxContainer/MainMenuButton") as Button
@onready var lvl = get_node(level_chars_path) as LevelCharacteristics
@onready var feedback_scroll_container = get_node(feedback_scroll_container_path) as ScrollContainer

var levelPoints = 0.0 # per la traduzione
var labelTextRecipes = "" # per la traduzione
var _feedback_messages: Array = [] #per la traduzione

var _current_recipes: Dictionary = {}
# Holds the current “discovered” state for each recipe.
func _ready() -> void:
	var lang_manager = get_node("/root/LanguageManager")  # percorso corretto
	if lang_manager:
		lang_manager.connect("language_changed", Callable(self, "update_texts"))
	update_texts()
	
	end_game_popup.hide()
	show_record_score()
	

func update_texts() -> void:
	show_record_score()
	_update_recipe_list()
	update_score(levelPoints)
	update_language_recipe_list_label()
	update_language_feedback_label()
	

func set_number_of_level() -> void:
	$HBoxContainer/LevelNumber.text = str(Global.level_index + 1)

func _initialize_required(required: Array) -> void:
	_current_recipes.clear()
	for recipe in required:
		_current_recipes[recipe.recipe_name] = false
	_update_recipe_list()

func show_record_score() -> void:
	record_score_label.text = " %d" % Global.score[lvl.level_index] + "/ 12"
	
func update_feedback_label(key: String, param: Variant = null) -> void:
	_feedback_messages.append([key, param])
	_refresh_feedback_label()
	
func _refresh_feedback_label() -> void:
	var final_text = ""
	for entry in _feedback_messages:
		var key = entry[0]
		var param = entry[1]

		var line = ""
		if param == null:
			line = tr(key)
		elif param is Array:
			# Formattazione con più parametri
			line = tr(key) % param
		else:
			line = tr(key) + " " + tr(str(param).to_upper().replace(" ", "_")).to_lower() + "!"

		final_text += line + "\n"

	feedback_label.text = final_text

	await get_tree().process_frame
	if feedback_scroll_container:
		var vbar = feedback_scroll_container.get_v_scroll_bar()
		if vbar:
			vbar.value = vbar.max_value

	

func mark_recipe_completed(nameStr: String) -> void:
	if _current_recipes.has(nameStr):
		_current_recipes[nameStr] = true
		_update_recipe_list()


# Re‐draws the checklist based on _current_recipes
func _update_recipe_list() -> void:
	var text = tr("RECIPES_TO_MAKE") + "\n\n" 
	for names in _current_recipes.keys():
		var name_translated = tr(names) 
		if _current_recipes[names]:
			text += "✓ " + name_translated + "\n"
		else:
			text += "☐ " + name_translated + "\n"
	recipe_list_label.text = text
	labelTextRecipes = text
	
func update_language_recipe_list_label() -> void:
	recipe_list_label.text = labelTextRecipes
	
func update_language_feedback_label()-> void:
	_refresh_feedback_label()
	
func update_score(points: float) -> void:
	levelPoints = points
	score_label.text = " %d" % points + "/ 12"

func are_all_recipes_completed() -> bool:
	for status in _current_recipes.values():
		if not status:
			return false
	return true
	
func show_win_popup() -> void:
	end_game_label.text = tr("YOU_WIN")
	points_label.text = str(levelPoints) + " / 12"
	end_game_popup.popup_centered()

func show_lose_popup() -> void:
	end_game_label.text = tr("YOU_LOST")
	points_label.text = str(levelPoints) + " / 12"
	end_game_popup.popup_centered()
