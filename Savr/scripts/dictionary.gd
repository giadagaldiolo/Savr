extends HBoxContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for recipe in Global.discovered_recipes:
		var atlas_texture_normal = AtlasTexture.new()
		atlas_texture_normal.atlas = preload("res://assets/Button.png") 
		atlas_texture_normal.region = Rect2(Vector2(173, 433), Vector2(425, 189)) 
		
		var atlas_texture_hover = AtlasTexture.new()
		atlas_texture_hover.atlas = preload("res://assets/Button.png") 
		atlas_texture_hover.region = Rect2(Vector2(1541, 433), Vector2(426, 189)) 
		
		var texture_button = TextureButton.new()
		texture_button.name = recipe
		texture_button.stretch_mode = TextureButton.STRETCH_SCALE
		texture_button.ignore_texture_size = true
		texture_button.custom_minimum_size = Vector2(315, 77)  
		texture_button.texture_normal = atlas_texture_normal
		texture_button.texture_hover = atlas_texture_hover
		
		# Crea la Label da mettere sopra
		var label := Label.new()
		label.text = tr(recipe)
		label.anchor_left = 0
		label.anchor_right = 1
		label.anchor_top = 0
		label.anchor_bottom = 1
		label.offset_left = 0
		label.offset_top = 0
		label.offset_right = 0
		label.offset_bottom = 0
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER

	
		var font := FontVariation.new()
		font.base_font = load("res://font/MintDayz-z8600.ttf")
		label.add_theme_font_override("font", font)
		label.add_theme_font_size_override("font_size", 40)
		label.add_theme_constant_override("outline_size", 8)
		label.add_theme_constant_override("font_outline_color", 1)


		texture_button.add_child(label)
		texture_button.connect("pressed", Callable(self, "_on_recipe_button_pressed").bind(recipe))
		$MarginContainer/ScrollContainer/RecipeList.add_child(texture_button)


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
	# Find recipe list from CookManager
	var cook_manager := get_tree().root.get_node("Game/GameManager/CookManager") as CookManager 
	for recipe in cook_manager.recipes:
		if recipe.recipe_name == name:
			return recipe
	return null
