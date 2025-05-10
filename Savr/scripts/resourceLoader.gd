extends Control

const FOODS_JSON_PATH = "res://data/foods.json"
const RECIPES_JSON_PATH = "res://data/recipes.json"


var loaded := false

func _ready():
	if not loaded:
		create_food_resources()
		create_recipe_resources()
		loaded = true

#reads json and creates FoodResources.tres
func create_food_resources():
	var file = FileAccess.open(FOODS_JSON_PATH, FileAccess.READ)
	if not file:
		printerr("Foods JSON not found")
		return

	var data = JSON.parse_string(file.get_as_text())
	if typeof(data) != TYPE_ARRAY:
		printerr("Invalid format in foods.json")
		return

	for food_data in data:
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

		var out_path = food_data["output"]
		food_res.output = out_path
		print(food_res.food_name, food_res.spawn_location, food_res.output)
		if not FileAccess.file_exists(out_path):
			ResourceSaver.save(food_res, out_path)

#reads json and creates RecipeResources.tres
func create_recipe_resources():
	var file = FileAccess.open(RECIPES_JSON_PATH, FileAccess.READ)
	if not file:
		printerr("Recipes JSON not found")
		return

	var data = JSON.parse_string(file.get_as_text())
	if typeof(data) != TYPE_ARRAY:
		printerr("Invalid format in recipes.json")
		return

	for recipe_data in data:
		var recipe_res = RecipeResource.new()
		recipe_res.recipe_name = recipe_data["recipe_name"]

		for ingredient_path in recipe_data.get("ingredients", []):
			var ingredient = load(ingredient_path)
			if ingredient is FoodResource:
				recipe_res.ingredients.append(ingredient)

		var out_path = recipe_data["output"]
		recipe_res.output = out_path
		print(recipe_res.recipe_name,recipe_res.ingredients)
		if not FileAccess.file_exists(out_path):
			ResourceSaver.save(recipe_res, out_path)
