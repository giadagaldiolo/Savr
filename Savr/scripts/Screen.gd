extends Node

var vp: Viewport
var base_size := Vector2(1920, 1080)

func _ready():
	vp = get_tree().root
	set_fullscreen()
	#set_windowed()


func set_fullscreen():
	var window_size = DisplayServer.screen_get_size()
	var window := get_window()
	
	var scale = min(window_size.x / base_size.x, window_size.y / base_size.y)
	var scaled_size = (base_size * scale).round()
	
	var margins = Vector2(window_size.x - scaled_size.x, window_size.y - scaled_size.y)
	var screen_rect = Rect2((margins / 2).round(), scaled_size)
	
	window.borderless = true
	window.size = Vector2(window_size.x, window_size.y + 1)
	window.position = DisplayServer.screen_get_position()
	
	vp.size = scaled_size
	# Niente più set_attach_to_screen_rect


func set_windowed():
	var window_size = DisplayServer.screen_get_size()
	var window := get_window()
	
	var scale = min(window_size.x / base_size.x, window_size.y / base_size.y) * 0.8
	var scaled_size = (base_size * scale).round()
	
	var window_x = (window_size.x / 2) - (scaled_size.x / 2)
	var window_y = (window_size.y / 2) - (scaled_size.y / 2)

	window.borderless = false
	window.size = scaled_size
	window.position = Vector2(window_x, window_y)
	
	vp.size = scaled_size
