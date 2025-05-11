extends HBoxContainer

var all_recipes: Array[RecipeResource] = []


func _ready() -> void:
	# Carica tutte le ricette dalla cartella
	var dir = DirAccess.open("res://resources/recipes")
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if file_name.ends_with(".tres"):
				var recipe: RecipeResource = load("res://resources/recipes/" + file_name)
				if recipe:
					print("Loaded recipe:", recipe.recipe_name)
				all_recipes.append(recipe)
			file_name = dir.get_next()
			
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
		label.text = recipe.to_upper().replace(" ", "_")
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
		font.base_font = load("res://assets/font/MintDayz-z8600.ttf")
		label.add_theme_font_override("font", font)
		label.add_theme_font_size_override("font_size", 40)
		label.add_theme_constant_override("outline_size", 8)
		label.add_theme_constant_override("font_outline_color", 1)
		label.add_theme_color_override("font_outline_color", Color(3/255.0, 177/255.0, 221/255.0, 1))


		texture_button.add_child(label)
		texture_button.connect("pressed", Callable(self, "_on_recipe_button_pressed").bind(recipe))
		$MarginContainer/ScrollContainer/RecipeList.add_child(texture_button)


func _on_recipe_button_pressed(recipe_name: String):
	var recipe_data = get_recipe_by_name(recipe_name)
	var container = $IngredientDisplay/MarginContainer/ScrollContainer/IngredientsList
	if not container:
		push_error("IngredientsList node not found!")
		return
	
	clear_container(container)  # Delete previous ingredients

	for ingredient in recipe_data.ingredients:
		var hbox = HBoxContainer.new()
		hbox.add_theme_constant_override("separation", 50)

		var texture_image = TextureRect.new()
		texture_image.texture = ingredient.texture
		texture_image.custom_minimum_size = Vector2(80, 80)
		texture_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		texture_image.stretch_mode = TextureRect.STRETCH_SCALE
		
		var label = Label.new()
		var font := FontVariation.new()
		label.text = ingredient.food_name.to_upper().replace(" ", "_")
		font.base_font = load("res://assets/font/MintDayz-z8600.ttf")
		label.add_theme_font_override("font", font)
		label.add_theme_font_size_override("font_size", 55)
		label.add_theme_constant_override("outline_size", 10)
		label.add_theme_constant_override("font_outline_color", 1)
		label.add_theme_color_override("font_outline_color", Color(173/255.0, 109/255.0, 17/255.0, 1))

		hbox.add_child(texture_image)
		hbox.add_child(label)

		$IngredientDisplay/MarginContainer/ScrollContainer/IngredientsList.add_child(hbox)


func get_recipe_by_name(nameOfRecipe: String) -> RecipeResource:
	for recipe in all_recipes:
		if recipe.recipe_name == nameOfRecipe:
			return recipe
	return null

func clear_container(container: Node):
	for child in container.get_children():
		container.remove_child(child)
		child.queue_free()
