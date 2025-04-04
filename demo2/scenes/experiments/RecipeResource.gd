extends Resource
class_name RecipeResource

@export var recipe_name: String = ""
@export var ingredients: Array[FoodResource] = []  # Drag & drop FoodResource assets here
@export var output: FoodResource                     # The resulting cooked food (a FoodResource)
