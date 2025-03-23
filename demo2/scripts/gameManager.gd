extends Node

@export var platforms: Array[NodePath]  # Lista delle piattaforme della pentola
@export var cook_button: NodePath  # button "Cook"
@export var recipe_list_label: NodePath  # Nodo Label per la lista delle ricette
@export var reset_button: NodePath  # button "Reset"
@export var all_ingredients: Array[Node] = [] 

# possible recipes for this level
var correct_recipes = {
	"pasta": ["eggs", "flour"],
	"omelette": ["eggs", "milk"]   
}


var current_recipe_name: String = ""  # Nome della ricetta corretta

func _ready():
	var ingredients = get_tree().get_nodes_in_group("ingredient")
	print(ingredients)
	for ingredient in ingredients:
		print("1 found")
		all_ingredients.append(ingredient)
	get_node(cook_button).connect("pressed", Callable(self, "_on_cook_pressed"))
	get_node(reset_button).connect("pressed", Callable(self, "_on_reset_pressed"))
	update_recipe_list();
	

func update_recipe_list():
	var label = get_node(recipe_list_label)
	
	var recipe_text = "Available Recipes:\n"
	for recipe_name in correct_recipes.keys():
		recipe_text += "- " + recipe_name + "\n"
	
	label.text = recipe_text

func _on_cook_pressed():
	var placed_ingredients = []

	# read ingredients on platforms
	for platform_path in platforms:
		var platform = get_node(platform_path)
		if platform.has_method("get_ingredient"):  
			var ingredient = platform.get_ingredient()
			if ingredient:
				placed_ingredients.append(ingredient)
	print(placed_ingredients)

	# Ordina gli ingredienti raccolti
	var placed_ingredients_set = {}  # Usa un dizionario come un Set
	for ingredient in placed_ingredients:
		placed_ingredients_set[ingredient] = true 

	# Controlla se la combinazione è in `correct_recipes`
	for recipe_name in correct_recipes.keys():
		var recipe_ingredients_set = {}  # Crea un set per la ricetta usando un dizionario
		for ingredient in correct_recipes[recipe_name]:
			recipe_ingredients_set[ingredient] = true  # Aggiungi gli ingredienti come chiavi
			
		if placed_ingredients_set == recipe_ingredients_set:
			print("Correct recipe:", recipe_name)
			current_recipe_name = recipe_name  # Memorizza il nome della ricetta corretta
			return
	
	print("Wrong ingredients!")

func _on_reset_pressed():
	for ingredient in all_ingredients:
		var tween = get_tree().create_tween()
		tween.tween_property(ingredient, "global_position", ingredient.initialPos, 0.2).set_ease(Tween.EASE_OUT)
		
