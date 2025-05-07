extends HBoxContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for recipe in Global.discovered_recipes:
		var button = TextureButton.new()
		button.text = recipe
		button.connect("pressed", Callable(self, "_on_recipe_button_pressed").bind(recipe))
		$MarginContainer/ScrollContainer/RecipesList.add_child(button)


func _on_recipe_button_pressed(recipe_name: String):
	var recipe_data = get_recipe_by_name(recipe_name)
	$IngredientDisplay/MarginContainer/IngredientsList.clear()  # Cancella vecchi ingredienti

	for ingredient in recipe_data.ingredients:
		var hbox = HBoxContainer.new()

		var tex = TextureRect.new()
		tex.texture = load(ingredient.image_path)  # o direttamente ingredient.image if è già una Texture2D
		tex.custom_minimum_size = Vector2(64, 64)

		var label = Label.new()
		label.text = ingredient.food_name

		hbox.add_child(tex)
		hbox.add_child(label)

		$IngredientDisplay/IngredientsList.add_child(hbox)

func get_recipe_by_name(name: String) -> RecipeResource:
	for recipe in Global.all_recipes:
		if recipe.recipe_name == name:
			return recipe
	return null
