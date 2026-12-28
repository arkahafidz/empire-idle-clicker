extends Camera2D

var min_zoom = 0.5
var max_zoom = 2.0
var zoom_step = 0.5
var pan_b = Rect2(Vector2(-100, -100), Vector2(900, 600))

var zoom_level = 1.0
var is_panning = false
var last_mouse_pos = Vector2.ZERO

func _ready() -> void:
	zoom_level = clampf(zoom.x, min_zoom, max_zoom)
	zoom = Vector2.ONE * zoom_level
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			zoom_toward_mouse(zoom_step)
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			zoom_toward_mouse(1.0 / zoom_step)
		elif event.button_index == MOUSE_BUTTON_MIDDLE or event.button_index == MOUSE_BUTTON_RIGHT:
			is_panning = event.pressed
			last_mouse_pos = event.position
	
	elif event is InputEventMouseMotion and is_panning:
		var d_screen = event.position - last_mouse_pos
		last_mouse_pos = event.position
		position -= d_screen / zoom
		c_pos()	

func zoom_toward_mouse(f: float) -> void:
	var old_z = zoom_level
	zoom_level = clampf(zoom_level * f, min_zoom, max_zoom)
	if is_equal_approx(old_z, zoom_level):
		return
	
	var mouse_before = get_global_mouse_position()
	zoom = Vector2.ONE * zoom_level
	var mouse_after = get_global_mouse_position()
	
	position += mouse_before - mouse_after
	c_pos()
	
func c_pos() -> void:
	position.x = clampf(position.x, pan_b.position.x, pan_b.end.x)
	position.y = clampf(position.y, pan_b.position.y, pan_b.end.y)
