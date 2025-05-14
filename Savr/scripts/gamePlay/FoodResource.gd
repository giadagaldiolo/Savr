extends Resource
class_name FoodResource

@export var food_name: String = "Unnamed"
@export var texture: Texture2D
@export var spawn_location: SpawnLocation = SpawnLocation.FRIDGE
@export var output: String 
@export var expiration_time : float = 15.0

enum SpawnLocation {
	FRIDGE,
	PANTRY
}
