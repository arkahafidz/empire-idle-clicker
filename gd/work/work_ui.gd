extends Panel

@onready var work_button: Button = $WorkButton
@onready var work_logic: Node2D = $"../game_logic/work_logic_gd"

func _ready() -> void:
	work_button.pressed.connect(work_logic.work)
