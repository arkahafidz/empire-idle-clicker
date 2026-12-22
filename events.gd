extends Node

var treasury = 0
var income_cps = 1
var income_second = 0
var rebirth = 1
var rebirth_cost = 100
var prestige_points = 0

var upgrade_cost1 = 5
var upgrade_quantity1 = 0
var upgrade_cost2 = 10
var upgrade_quantity2 = 0

var p_upgrade_cost1 = 1
var p_upgrade_quantity1 = 0
var p_upgrade_cost2 = 1
var p_upgrade_quantity2 = 0

var game_running = true
var current_event_id = 0

var events_data = {
	1: {
		"text": "placeholder1",
		"options": ["op1", "op2", ""],
	},
	2: {
		"text": "placeholder2",
		"options": ["op1", "", ""],
	},
	3: {
		"text": "placeholder3",
		"options": ["op1", "op2", "op3"],
	},
}
func recalculate() -> void:
	income_cps *= rebirth
	income_second *= rebirth

func get_event_data(number: int) -> Dictionary:
	current_event_id = number if events_data.has(number) else 0
	return events_data.get(number, {"text": "", "options": []})

func event_pick_text(number: int) -> String:
	match number:
		1:
			print("1")
			current_event_id = 1
			return "1"
		2:
			print("2")
			current_event_id = 2
			return "2"
		3:
			print("3")
			current_event_id = 3
			return "3"
		_:
			current_event_id = 0
			return ""
