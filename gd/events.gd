extends Node

signal ui_changed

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
	var mult: float = float(prestige) * pow(prestige_upgrades["p1"]["effect"], prestige_upgrades["p1"]["qty"])
	return int(round(base * mult))
	
func get_ips() -> int:
	if upgrades["u2"]["qty"] <= 0:
		return 0
	var base: int = upgrades["u2"]["qty"] * upgrades["u2"]["bonus"]
	var mult: float = float(prestige) * pow(prestige_upgrades["p2"]["effect"], prestige_upgrades["p2"]["qty"])
	return int(round(base * mult))
	
func buy_upgrade(id: String) -> bool:
	var u: Dictionary = upgrades[id]
	var cost = int(u["cost"])
	if treasury < cost:
		return false
	treasury -= cost
	u["qty"] += 1
	u["cost"] = u["cost"] * u["costx"]
	ui_changed.emit()
	return true
	
func buy_prestige_upgrade(id: String) -> bool:
	var u: Dictionary = prestige_upgrades[id]
	var cost = int(u["cost"])
	if prestige_upgrades < cost:
		return false
	prestige_upgrades -= cost
	u["qty"] += 1
	u["cost"] = u["cost"] * u["costx"]
	ui_changed.emit()
	return true
	
func trigger_rebirth() -> bool:
	var cost = int(prestige_cost)
	if treasury < cost:
		return false
	treasury -= cost
	prestige += 1
	prestige_points += 1
	prestige_cost *= 1.2
	ui_changed.emit()
	return true
