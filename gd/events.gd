extends Node

signal state_changed

var treasury: int = 0
var prestige: int = 1
var prestige_cost: float = 100.0
var prestige_points: int = 0

var game_running: bool = true
var current_event_id: int = 0

var upgrades: Dictionary = {
	"u1": {"type": "cps", "effect": 1, "cost": 5.0, "qty": 0, "costx": 1.5},
	"u2": {"type": "ips", "effect": 1, "cost": 10.0, "qty": 0, "costx": 1.5}
}

var prestige_upgrades: Dictionary = {
	"p1": {"type": "cps_mult", "effect": 2.0, "cost": 1.0, "qty": 0, "costx": 1.5},
	"p2": {"type": "ips_mult", "effect": 2.0, "cost": 1.0, "qty": 0, "costx": 1.5}
}

var incident_data: Dictionary = {
	1: {"text": "placeholder1", "options": ["op1", "op2", "op3"]},
	2: {"text": "placeholder2", "options": ["op1", "op2", ""]},
	3: {"text": "placeholder3", "options": ["op1", "", ""]}
}

func get_cps() -> int:
	var base: int = 1 + upgrades["u1"]["qty"] * upgrades["u1"]["effect"]
	var mult: float = float(prestige) * pow(prestige_upgrades["p1"]["mult"], prestige_upgrades["p1"]["qty"])
	return int(round(base * mult))
