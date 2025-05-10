extends Resource
class_name FoodResource

@export var food_name: String = "Unnamed"
@export var texture: Texture2D
@export var spawn_location: SpawnLocation = SpawnLocation.FRIDGE
@export var output: String 

enum SpawnLocation {
	FRIDGE,
	PANTRY
}
