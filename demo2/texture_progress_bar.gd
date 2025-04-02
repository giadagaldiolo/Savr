extends TextureProgressBar

@export var expiration_time := 10.0

var time_elapsed := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	value = max_value


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_elapsed += delta
	var ratio = time_elapsed / expiration_time
	ratio = clamp(ratio, 0.0, 1.0)
	
	value = lerp(max_value, min_value, ratio)
	
	if ratio >= 1.0:
		
		queue_free()
