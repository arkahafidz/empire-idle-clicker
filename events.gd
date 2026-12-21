extends Node

var treasury = 0
var income_cps = 1
var income_second = 0

var upgrade_cost1 = 5
var upgrade_quantity1 = 0
var upgrade_cost2 = 10
var upgrade_quantity2 = 0

var game_running = true
var current_event_id = 0

func event_pick_text(number: int) -> String:
	match number:
		1:
			return "1"
			print("1")
			current_event_id = 1
		2:
			return "2"
			print("2")
			current_event_id = 2
		3:
			return "3"
			print("3")
			current_event_id = 3
		_:
			return ""
			current_event_id = 0
