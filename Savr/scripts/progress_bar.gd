extends ProgressBar


signal expired
var time_elapsed := 0.0

var start_color = Color(0, 1, 0)  # green
var end_color   = Color(1, 0, 0)  # red

var style_box := StyleBoxFlat.new()
var expiration_time := 1.0         # default

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	value = max_value
	style_box.bg_color = start_color
	add_theme_stylebox_override("fill", style_box)
	add_to_group("ProgressBars")
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_elapsed += delta
	var progress_ratio = time_elapsed / expiration_time
	progress_ratio = clamp(progress_ratio, 0.0, 1.0)
	
	value = lerp(max_value, min_value, progress_ratio)
	
	style_box.bg_color = start_color.lerp(end_color, progress_ratio)
	add_theme_stylebox_override("fill", style_box)
	
	
	if progress_ratio >= 1.0:
		emit_signal("expired")
