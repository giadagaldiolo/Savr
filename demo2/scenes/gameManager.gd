extends Node

@export var platforms: Array[NodePath]  # Lista delle piattaforme della pentola
@export var cook_button: NodePath  # Pulsante "Cook"

# Possibili ricette valide per questo livello
var correct_recipes = [
	["eggs", "flour"],  # Pasta
	["eggs", "milk"]    # Omelette
]

func _ready():
	get_node(cook_button).connect("pressed", Callable(self, "_on_cook_pressed"))

func _on_cook_pressed():
	var placed_ingredients = []

	# Legge gli ingredienti presenti sulle piattaforme
	for platform_path in platforms:
		var platform = get_node(platform_path)
		if platform.has_method("get_ingredient"):  # Controlla se la piattaforma ha un ingrediente
			var ingredient = platform.get_ingredient()
			if ingredient:
				placed_ingredients.append(ingredient)

	# Ordina gli ingredienti raccolti
	placed_ingredients.sort()

	# Controlla se la combinazione è in `correct_recipes`
	for recipe in correct_recipes:
		var sorted_recipe = recipe.duplicate()
		sorted_recipe.sort()
		if placed_ingredients == sorted_recipe:
			print("Correct recipe!")
			return
	
	print("Wrong ingredients!")
