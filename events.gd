extends Node

var treasury = 0
var income_cps = 1
var income_second = 0

var upgrade_cost1 = 5
var upgrade_quantity1 = 0
var upgrade_cost2 = 10
var upgrade_quantity2 = 0

func event_pick_text(number: int) -> void:
	match number:
		1:
			print("1")
		2:
			print("2")
		3:
			print("3")
