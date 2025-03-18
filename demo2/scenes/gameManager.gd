extends Node

@export var platforms: Array[NodePath]  # Lista delle piattaforme della pentola
@export var cook_button: NodePath  # Pulsante "Cook"

# Possibili ricette valide per questo livello
var correct_recipes = {
	"pasta": ["eggs", "flour"],
	"omelette": ["eggs", "milk"]   
}


var current_recipe_name: String = ""  # Nome della ricetta corretta

func _ready():
	get_node(cook_button).connect("pressed", Callable(self, "_on_cook_pressed"))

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
