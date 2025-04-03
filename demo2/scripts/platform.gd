extends StaticBody2D

var ingredient = null 

# Called when the node enters the scene tree for the first time.
func _ready():
	modulate = Color(Color.MEDIUM_PURPLE, 0.7)
	visible = false

func get_ingredient():
	return ingredient
	
func add_ingredient(obj):
	if obj.ingredient_name != "":
		ingredient = obj.ingredient_name
		print("Ingredient added:", ingredient)

func remove_ingredient(obj):
	if ingredient == obj.ingredient_name:
		ingredient = null
		obj.body_ref = null
		print("Ingredient removed")

		
func has_ingredient():
	return ingredient != null
