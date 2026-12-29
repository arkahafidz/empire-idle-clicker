extends Camera2D

var min_zoom = 0.5
var max_zoom = 10.0
var zoom_step = 1.1

var zoom_level = 1.0
var is_panning = false
var last_mouse_pos = Vector2.ZERO

func _ready() -> void:
	zoom_level = clampf(zoom.x, min_zoom, max_zoom)
	zoom = Vector2.ONE * zoom_level
	
func _process(delta: float) -> void:
	var tw = 1.0 - exp(-5 * delta)
	zoom = zoom.lerp(Vector2.ONE * zoom_level, tw)
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:	
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			zoom_toward_mouse(zoom_step)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			zoom_toward_mouse(1.0 / zoom_step)
		elif event.button_index == MOUSE_BUTTON_MIDDLE or event.button_index == MOUSE_BUTTON_RIGHT:
			is_panning = event.pressed
			last_mouse_pos = event.position
	
	elif event is InputEventMouseMotion and is_panning:
		var d_screen = event.position - last_mouse_pos
		last_mouse_pos = event.position
		position -= d_screen / zoom

func zoom_toward_mouse(f: float) -> void:
	var old_z = zoom_level
	zoom_level = clampf(zoom_level * f, min_zoom, max_zoom)
	if is_equal_approx(old_z, zoom_level):
		return
	
	var viewport_size = get_viewport_rect().size
	var mouse_screen = get_viewport().get_mouse_position()
	var anchorr = mouse_screen - viewport_size * 0.5
	
	position += anchorr * (1.0 / old_z - 1.0 / zoom_level)
