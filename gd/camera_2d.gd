extends Camera2D

var min_zoom: float = 0.5
var max_zoom: float = 10.0
var zoom_step: float = 1.1

var zoom_level: float = 1.0
var is_panning: bool = false
var last_mouse_pos: Vector2 = Vector2.ZERO

var decay: float = 2.0
var max_offset: Vector2 = Vector2(100, 50)
var max_rotation: float = 0.1

var trauma: float = 0.0

func _ready() -> void:
	zoom_level = clampf(zoom.x, min_zoom, max_zoom)
	zoom = Vector2.ONE * zoom_level
	Events.camera_shake_triggered.connect(add_trauma)
	
func _process(delta: float) -> void:
	var tw: float = 1.0 - exp(-5 * delta)
	zoom = zoom.lerp(Vector2.ONE * zoom_level, tw)
	
	if trauma > 0.0:
		trauma = max(trauma - decay * delta, 0.0)
		var shake: float = trauma * trauma
		offset.x = max_offset.x * shake * randf_range(-1.0, 1.0)
		offset.y = max_offset.y * shake * randf_range(-1.0, 1.0)
		rotation = max_rotation * shake * randf_range(-1.0, 1.0)
	else:
		offset = Vector2.ZERO
		rotation = 0.0
	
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
		var d_screen: Vector2 = event.position - last_mouse_pos
		last_mouse_pos = event.position
		position -= d_screen / zoom

func zoom_toward_mouse(f: float) -> void:
	var old_z: float = zoom_level
	zoom_level = clampf(zoom_level * f, min_zoom, max_zoom)
	if is_equal_approx(old_z, zoom_level):
		return
	
	var viewport_size: Vector2 = get_viewport_rect().size
	var mouse_screen: Vector2 = get_viewport().get_mouse_position()
	var anchorr: Vector2 = mouse_screen - viewport_size * 0.5
	
	position += anchorr * (1.0 / old_z - 1.0 / zoom_level)
	
func add_trauma(amt: float) -> void:
	trauma = clamp(trauma + amt, 0.0, 1.0)
