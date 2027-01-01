extends Node

signal ui_changed
signal camera_shake_triggered(amt: float)

# LEVELS
enum tax_level { low, medium, high}
enum military_level {low, medium, high}
enum governemnt_level {low, medium, high}
enum work_mode {work, accelerate_research, military_drill, political_rally}

# STATS
var political_power: float = 10.0
var treasury: float = 0.0
var stability: float = 50.0
var prestige: int = 1
var prestige_cost: float = 50000.0
var prestige_points: int = 0
var population: int = 100
var res_food: float = 500.0
var res_water: float = 1000.0

var military_size: float = 0.0
var military_cost_base: float = 1.0
var military_cost_recruit: float = military_cost_base * (treasury * 0.25)

# OFFLINE
const offline_min: float = 60.0
const offline_max: float = 14400.0
var pending_offline_gain: float = 0.0
var pending_offline: int = 0

# GAME STATE
var game_running: bool = true

# WORK
var current_work_mode: work_mode = work_mode.work
var selfwork_chance: float = 0.2
var selfwork_pickaxe_damage: float = 1.0
var selfwork_stone_durability: float = 5.0
var selfwork_hit: bool = false

var work_count: int = 0
var production_points: float = 0.0
var production_specialization: float = 0.0
var added_resource: int = 1
var resources: Dictionary = {
	1: {
		"name": "food",
		"pconvert": 100.0
	},
	2: {
		"name": "water",
		"pconvert": 150.0
	}
}

# INCIDENTS/EVENTS
var current_event_id: int = 0
var incident_data: Dictionary = {
	1: {
		"text": "the famine haunts the empire", 
		"weight": 66,
		"options": [
			{"label": "help", "effect": -0.4, "stability": 5.0},
			{"label": "help but half", "effect": -0.55, "stability": 2.0},
			{"label": "no", "stability": -5.0}
		]
	},
	2: {
		"text": "sudden explosions within the empire", 
		"weight": 33,
		"options": [
			{"label": "tackle the victims and repair the damages", "effect": -0.8, "stability": 15.0},
			{"label": "repair the damages only", "effect": -0.5, "stability": 8.0},
			{"label": "no thanks i guess", "stability": -25.0}
		]
	},
	3: {
		"text": "the people wants our commitment", 
		"weight": 11,
		"options": [
			{"label": "help them", "effect": -0.5, "stability": 11.0},
			{"label": "tell them to wait", "effect": 0, "stability": 1.0},
			{"label": "no lol", "stability": -20.0}
		]
	},
	4: {
		"text": "food surplus", 
		"weight": 8,
		"options": [
			{"label": "ohohooho", "effect": 1.5, "stability": 5.0},
		]
	},
	5: {
		"text": "economic boom", 
		"weight": 5,
		"options": [
			{"label": "omagadd", "effect": 2.5, "stability": 25.0},
		]
	},
}

# UPGRADES
const upgrade_base_costs: Dictionary = {
	"ui1": 15.0,
	"ui2": 50.0,
	"ui3": 5.0,
	"ui4": 11.0,
	"ui5": 30.0,
}

var upgrades: Dictionary = {
	"ui1": {"title": "CPS", "type": "cps", "effect": 1, "cost": 15.0, "qty": 0, "costx": 1.6},
	"ui2": {"title": "Farm", "type": "ips/food", "effect": 1, "cost": 50.0, "qty": 0, "costx": 1.6},
	"ui3": {"title": "Pickaxe Hit Chance", "type": "hitchance", "effect": 0.02, "cost": 5.0, "qty": 0, "costx": 1.6},
	"ui4": {"title": "Pickaxe Efficiency", "type": "efficieny", "effect": 0.5, "cost": 11.0, "qty": 0, "costx": 1.6},
	"ui5": {"title": "Water Well", "type": "water", "effect": 1, "cost": 30.0, "qty": 0, "costx": 1.6}
}

# PRESTIGE UPGRADES
var prestige_upgrades: Dictionary = {
	"p1": {"title": "2x CPS", "type": "cps_mult", "effect": 2.0, "cost": 1.0, "qty": 0, "costx": 2.0},
	"p2": {"title": "2x IPS", "type": "ips_mult", "effect": 2.0, "cost": 1.0, "qty": 0, "costx": 2.0}
}

# LAW
var current_tax: tax_level = tax_level.high
var current_military: military_level = military_level.medium
var current_government: governemnt_level = governemnt_level.medium
var hired_advisors: Array[String] = []

const tax_conf: Dictionary = {
	tax_level.low: {
		"ips_mult": 0.4
	},
	tax_level.medium: {
		"ips_mult": 0.8
	},
	tax_level.high: {
		"ips_mult": 1.2
	}
}

const military_conf: Dictionary = {
	military_level.low: {
		"ips_mult": 1.0
	},
	military_level.medium: {
		"ips_mult": 0.3
	},
	military_level.high: {
		"ips_mult": 0.1
	}
}

const advisors: Dictionary = {
	"ad1": {
		"name": "Anthonny",
		"type": "economist",
		"desc": "income +10%",
		"cost": 150,
		"ips_ps": 1.10
	},
	"ad2": {
		"name": "John Sim",
		"type": "propagandist",
		"desc": "stability +0.8",
		"cost": 500,
		"stab_ps": 0.8,
	},
	"ad3": {
		"name": "Timothy",
		"type": "politician",
		"desc": "political power +15%",
		"cost": 500,
		"pp_ps": 0.15
	},
	"ad4": {
		"name": "Lt. Roger",
		"type": "military",
		"desc": "military satisfaction +20%",
		"cost": 750,
		"m_satis": 20.0
	},
	"ad5": {
		"name": "IQGenius",
		"type": "scholar",
		"desc": "research time +20%",
		"cost": 800,
		"rt": 0.2
	}
}

# FOCUS TREE
var unlocked_tree: Array[String] = []
var tree_research_time: float = 0.0
var tree_research_started: bool = false
var researching_tree_id: String = ""

const trees: Dictionary = {
	"open_market": {
		"name": "embrace open market",
		"desc": "the power of market, we believe it will brings the good for our empire's future",
		"effect": "stability +0.1s
		",
		"path": "A",
		"requires": [],
		"excludes": []
	},	
	"invest_economy": {
		"name": "invest on economy",
		"desc": "the power of market, we believe it will brings the good for our empire's future",
		"effect": "stability +0.1s
		",
		"path": "A",
		"requires": ["open_market"],
		"excludes": []
	},
	"give_absolute_freedom": {
		"name": "give absolute freedom for market",
		"desc": "the power of market, we believe it will brings the good for our empire's future",
		"effect": "stability +0.1s
		",
		"path": "A",
		"requires": ["invest_economy"],
		"excludes": []
	},
	
	"empire_control": {
		"name": "tightens empire control",
		"desc": "the power of market, we believe it will brings the good for our empire's future",
		"effect": "stability +0.1s
		",
		"path": "B",
		"requires": [],
		"excludes": ["open_market"]
	},
	"media_control": {
		"name": "pursue media control",
		"desc": "the power of market, we believe it will brings the good for our empire's future",
		"effect": "stability +0.2s
		",
		"path": "B",
		"requires": ["empire_control"],
		"excludes": []
	},
	"proclaim_military": {
		"name": "proclaim military state",
		"desc": "the power of market, we believe it will brings the good for our empire's future",
		"effect": "stability +0.1s
		",
		"path": "B",
		"requires": ["media_control"],
		"excludes": []
	}
}

# MILESTONE
var claimed_milestones: Array[String] = []

const milestones: Dictionary = {
	"m1": {
		"title": "First $1K!",
		"type": "treasury",
		"target": 1000.0,
		"rewards": 500.0
	},
	"m2": {
		"title": "First $10K!",
		"type": "treasury",
		"target": 10000.0,
		"rewards": 5000.0
	},
	"m3": {
		"title": "First $50K!",
		"type": "treasury",
		"target": 50000.0,
		"rewards": 30000.0
	},
	"m4": {
		"title": "First $10/s!",
		"type": "ips",
		"target": 10.0,
		"rewards": 500.0
	},
	"m5": {
		"title": "First $50/s!",
		"type": "ips",
		"target": 50.0,
		"rewards": 10000.0
	},
	"m6": {
		"title": "First $100/s!",
		"type": "ips",
		"target": 100.0,
		"rewards": 20000.0
	},
	"m7": {
		"title": "60% Stability",
		"type": "stability",
		"target": 60.0,
		"rewards": 5000.0
	},
	"m8": {
		"title": "70% Stability",
		"type": "stability",
		"target": 70.0,
		"rewards": 10000.0
	},
	"m9": {
		"title": "75% Stability",
		"type": "stability",
		"target": 75.0,
		"rewards": 13000.0
	},
	"m10": {
		"title": "90% Stability",
		"type": "stability",
		"target": 90.0,
		"rewards": 25000.0
	}
}

# REVOLT
var revolt_active: bool = false
var revolt_chance: float = 0.0
var revolt_battle_progress: float = 50.0
var revolt_enemy_size: float = 0.0
var revolt_enemy_size_last: float = 0.0
var revolt_buffer_cd: float = 0.0
var current_revolt_id: int = 0
var revolt_data: Dictionary = {
	1: {
		"text": "the people decides to revolt and take down our government.
the military are willing to help us.", 
		"options": [
			{"label": "supress them down", "action": "battle"},
			{"label": "surrender (you'll lose)", "action": "lose"}
		]
	},
	2: {
		"text": "the people decides to revolt and take down our government.
the military are not willing to help us", 
		"options": [
			{"label": "surrender (you'll lose)", "action": "lose"}
		]
	},
	3: {
		"text": "the people decides to revolt and take down our government.
the military are likely willing to help us", 
		"options": [
			{"label": "supress them down", "action": "battle"},
			{"label": "surrender (you'll lose)", "action": "lose"}
		]
	}
}

# COUP
var current_coup_id: int = 0
var coup_buffer_cd: float = 0.0
var coup_data: Dictionary = {
	1: {
		"text": "the military are upset with our action.
the only solution is pay them and enact medium military control law", 
		"options": [
			{"label": "pay them", "action": "pay"},
			{"label": "surrender (you'll lose)", "action": "lose"}
		]
	}
}
# GOVERNMENT
var current_impeach_id: int = 0
var impeach_buffer_cd: float = 0.0
var impeach_data: Dictionary = {
	1: {
		"text": "the parliament are upset with our action.
the only solution is pay them and enact medium government spending law", 
		"options": [
			{"label": "pay them", "action": "pay"},
			{"label": "surrender (you'll lose)", "action": "lose"}
		]
	}
}

# INTERNAL
var internal_data: Dictionary = {
	1: {
		"text": "your empire are not in critical situation"
	},
	2: {
		"text": "your people are not happy"
	},
	3: {
		"text": "your military are not happy"
	},
	4: {
		"text": "your government are not happy"
	}
}

# NEWS
var news_data: Dictionary = {
	0: {
		"text": "Sir I Want Eat just found a mysterious cup in his house!"
	},
	1: {
		"text": "our people are eating right now"
	},
	2: {
		"text": "a man just found a mysterious flying plate on his garden!"
	},
	3: {
		"text": "your people are hungry bro.."
	},
	4: {
		"text": "ok3"
	}
}

# GET LOGIC
func get_stability_ps() -> float:
	var total: float = 0.0
	
	match current_tax:
		tax_level.low: total -= 0.2
		tax_level.medium: total -= 0.6
		tax_level.high: total -= 1.2
	match current_military:
		military_level.low: total += 0.2
		military_level.medium: total += 0.6
		military_level.high: total += 1.2
	if res_food < population * 0.1:
		total -= 0.5
	if res_water < population * 0.1:
		total -= 0.5
	if has_advisor("ad2"):
		total += 0.8
	if has_tree("open_market"):
		total -= 0.4
	if has_tree("invest_economy"):
		total -= 0.6
	if has_tree("give_absolute_freedom"):
		total -= 1.0
	if has_tree("empire_control"):
		total += 0.7
	if has_tree("media_control"):
		total += 0.4
	if has_tree("proclaim_military"):
		total += 0.8
	
	return total
	
func get_cps() -> float:
	var base: float = 1 + upgrades["ui1"]["qty"] * upgrades["ui1"]["effect"]
	var mult: float = float(prestige) * pow(prestige_upgrades["p1"]["effect"], prestige_upgrades["p1"]["qty"])
	var tree_mult: float = 1.0
	if has_tree("invest_economy"):
		tree_mult *= 1.5
	return round(base * mult * tree_mult)
	
func get_gross_income() -> float:
	var base: int = upgrades["ui2"]["qty"] * upgrades["ui2"]["effect"]
	var pop_bonus: float = float(get_population_growth()) * 2.0
	var p_mult: float = float(prestige) * pow(prestige_upgrades["p2"]["effect"], prestige_upgrades["p2"]["qty"])
	return round((base + pop_bonus) * p_mult)
	
func get_income_mult() -> float:
	var mult: float = stability_penalty_economy() * get_tax_mult() * get_military_mult()
	if has_tree("open_market"):
		print("yess")
		mult *= 1.1
	if has_tree("invest_economy"):
		mult *= 1.2
	if has_tree("give_absolute_freedom"):
		mult *= 1.4
	if has_advisor("ad1"):
		mult *= 1.10
	return mult
	
func get_ips() -> float:
	return round(get_gross_income() * get_income_mult())
	
func get_expenses() -> float:
	return get_gross_income() - get_ips()
	
func get_hitchance() -> float:
	var base: float = 0.4 + upgrades["ui3"]["qty"] * upgrades["ui3"]["effect"]
	return base
	
func get_efficiency() -> float:
	var base: float = 1.0 + upgrades["ui4"]["qty"] * upgrades["ui4"]["effect"]
	return base
	
func get_res_food() -> float:
	var base: float = upgrades["ui2"]["qty"] * upgrades["ui2"]["effect"] * 10
	return round(base)
	
func get_res_water() -> float:
	var base: float = upgrades["ui5"]["qty"] * upgrades["ui5"]["effect"] * 10
	return round(base)
	
func get_tax_mult() -> float:
	return float(tax_conf[current_tax]["ips_mult"])

func get_military_mult() -> float:
	return float(military_conf[current_military]["ips_mult"])
	
func get_population_growth() -> int:
	var f_surplus: bool = res_food > population * 0.2
	var w_surplus: bool = res_water > population * 0.2
	if not f_surplus or not w_surplus:
		return 0
	
	var growth: float = 1.0
	if w_surplus == true:
		growth += 0.5
	if f_surplus == true:
		growth += 0.5
	if current_tax == tax_level.high:
		growth *= 0.3
	return maxi(0, int(round(growth)))
	
func get_military_cost() -> float:
	return military_cost_base * (treasury * 0.25)
	
func get_military_cost_ps() -> float:
	return (military_size * 0.05)
	
func get_military_satisfaction() -> float:
	var total: float = 0.0
	if current_military == military_level.high:
		total = 80.0
	elif current_military == military_level.medium:
		total = 40.0
	elif current_military == military_level.low:
		total = 20.0	
	if has_advisor("ad4"):
		total += 20.0
	return clampf(total, 0.0, 100.0)
	
func get_government_satisfaction() -> float:
	if current_government == governemnt_level.high:
		return 90.0
	elif current_government == governemnt_level.medium:
		return 50.0
	elif current_government == governemnt_level.low:
		return 20.0
	return 0.0
	
func get_revolt_id() -> int:
	if get_military_satisfaction() >= 60.0:
		return 1
	elif get_military_satisfaction() <= 30.0:
		return 2
	return 3

func get_revolt_chance() -> float:
	if stability > 25.0:
		return 0.0
	var base_chance: float = lerpf(0.35, 0.10, stability / 25.0)
	var pop: float = maxf(1.0, float(population))
	var military_ratio: float = military_size / pop
	var unrest: float = clampf(1.0 - military_ratio, 0.2, 1.0)
	return clampf(base_chance * unrest, 0.01, 0.5)
	
	
func get_coup_id() -> int:
	return 1
	
func get_impeach_id() -> int:
	return 1
	
func get_internal_id() -> Array[int]:
	var texts: Array[int] = []
	if stability <= 25.0:
		texts.append(2)
	if get_military_satisfaction() <= 30.0:
		texts.append(3)
	if get_government_satisfaction() <= 30.0:
		texts.append(4)
	if texts.is_empty():
		texts.append(1)
	return texts
	
func get_news_id() -> int:
	var pool: Array[int] = [0, 1, 2]
	if stability <= 25.0:
		pool.append(3)
	return pool.pick_random()
	
func get_max_upgrades(id: String) -> int:
	var u: Dictionary = upgrades[id]
	var base: float = float(u["cost"])
	var mult: float = float(u["costx"])
	
	if treasury < base:
		return 0
	if is_equal_approx(mult, 1.0):
		return int(float(treasury / base))
		
	var val: float = (treasury * (mult - 1.0) / base) + 1.0
	var count: int = int(floor(log(val) / log(mult)))
	
	return count
	
# UPGRADES LOGIC
func buy_prestige_upgrade(id: String) -> bool:
	var u: Dictionary = prestige_upgrades[id]
	var cost: int = int(u["cost"])
	if prestige_points < cost:
		return false
	prestige_points -= cost
	u["qty"] += 1
	u["cost"] = u["cost"] * u["costx"]
	ui_changed.emit()
	return true
	
func get_bulk_cost(base: float, mult: float, count: int) -> float:
	if count <= 0:
		return 0.0
	if is_equal_approx(mult, 1.0):
		return base * float(count)
	return base * (pow(mult, count) - 1.0)  / (mult - 1.0)
	
func buy_upgrade_bulk(id: String, amount: int) -> int:
	if amount <= 0:
		return 0
	var u: Dictionary = upgrades[id]
	var base: float = float(u["cost"])
	var mult: float = float(u["costx"])
	
	var total_cost: float = get_bulk_cost(base, mult, amount)
	if treasury < total_cost:
		return 0
	treasury -= total_cost
	u["qty"] += amount
	u["cost"] = base * pow(mult, amount)
	ui_changed.emit()
	return amount
	
# PRESTIGE LOGIC
func trigger_rebirth() -> bool:
	var cost: int = int(prestige_cost)
	if treasury < cost or stability < 75.0:
		return false
	treasury = 0
	for id in upgrades:
		upgrades[id]["qty"] = 0
		upgrades[id]["cost"] = float(upgrade_base_costs[id])
	hired_advisors.clear()
	prestige += 1
	prestige_points += 1
	prestige_cost *= 2.5
	prestige_cost = int(prestige_cost)
	ui_changed.emit()
	return true

# INCIDENTS/EVENTS LOGIC
func pick_indidents(number: int) -> Dictionary:
	if not incident_data.has(number):
		current_event_id = 0
		return {"text": "not found", "options": []}
	current_event_id = number
	return incident_data[number]
	
func apply_incident_effects(choice: int) -> void:
	var opts: Array = incident_data[current_event_id].get("options", [])
	var opt: Dictionary = opts[choice]
	if opt.has("effect"):
		treasury += treasury * float(opt["effect"])
	if opt.has("stability"):
		stability = clampf(stability + float(opt["stability"]), 0.0, 100.0)
	current_event_id = 0
	ui_changed.emit()
	
func pick_random_incidents() -> int:
	var total: int = 0
	for id in incident_data:
		total += int(incident_data[id].get("weight", 1))
		
	var roll: int = randi_range(1, total)
	var current: int = 0
	for id in incident_data:
		current += int(incident_data[id].get("weight", 1))
		if roll <= current:
			return id
	return 00
	
# PENALTY LOGIC
func stability_penalty_economy() -> float:
	if Events.stability >= 70:
		print("2x")
		return 1.3
	elif Events.stability >= 31:
		print("1x")
		return 1.0
	elif Events.stability <= 30:
		print("0.5x")
		return 0.4
	return 1.0
	
func stability_penalty_political() -> float:
	if Events.stability >= 70:
		print("2x")
		return 1.5
	elif Events.stability >= 31:
		print("1x")
		return 1.0
	elif Events.stability <= 30:
		print("0.5x")
		return 0.5
	return 1.0
	
func tax_penalty() -> void:
	if Events.current_tax == Events.tax_level.low:
		Events.stability -= 0.2
	elif Events.current_tax == Events.tax_level.medium:
		Events.stability -= 0.6
	elif Events.current_tax == Events.tax_level.high:
		Events.stability -= 1.2
		
func military_penalty() -> void:
	if Events.current_military == Events.military_level.low:
		Events.stability += 0.2
	elif Events.current_military == Events.military_level.medium:
		Events.stability += 0.6
	elif Events.current_military == Events.military_level.high:
		stability += 1.2
		
func government_penalty() -> void:
	if Events.current_government == governemnt_level.low:
		Events.political_power += 0.2
	elif Events.current_government == Events.governemnt_level.medium:
		Events.political_power += 0.4
	elif Events.current_government == Events.governemnt_level.high:
		political_power += 0.8

func res_food_penalty() -> void:
	if res_food < population * 0.1:
		stability -= 0.5
	
func res_water_penalty() -> void:
	if res_water < population * 0.1:
		stability -= 0.5
		
func tree_stability_penalty() -> void:
	if has_tree("open_market"):
		stability -= 0.4
	if has_tree("invest_economy"):
		stability -= 0.6
	if has_tree("give_absolute_freedom"):
		stability -= 1.0
		
	if has_tree("empire_control"):
		stability += 0.7
	if has_tree("media_control"):
		stability += 0.4
	if has_tree("proclaim_military"):
		stability += 0.8
	
# FORMAT NUMBER LOGIC
func format_number(val: float) -> String:
	var sign_number: String = "-" if val < 0.0 else ""
	var n: float = absf(val)
	
	if n < 1000.0:
		return sign_number + str(int(n))
		
	var belakangnya: Array[String] = ["", "K", "M", "B", "T", "Qa", "Qi"]
	var idx: int = 0
	while n >= 1000.0 and idx < belakangnya.size() - 1:
		n /= 1000.0
		idx += 1

	if n < 100.0:
		var rounded: float = snappedf(n, 0.1)
		if is_equal_approx(rounded, floor(rounded)):
			return sign_number + str(int(rounded)) + belakangnya[idx]
		return sign_number + str(rounded) + belakangnya[idx]
	return sign_number + str(int(round(n))) + belakangnya[idx]

# SET LOGIC
func set_tax_level(lvl: tax_level) -> void:
	if current_tax == lvl:
		return
	if absi(lvl - current_tax) != 1:
		return
	if political_power <= 3.0:
		return
	political_power -= 3.0
	current_tax = lvl
	ui_changed.emit()
	
func set_military_level(lvl: military_level) -> void:
	if current_military == lvl:
		return
	if absi(lvl - current_military) != 1:
		return
	if political_power <= 3.0:
		return
	political_power -= 3.0
	current_military = lvl
	ui_changed.emit()
	
func set_government_level(lvl: governemnt_level) -> void:
	if current_government == lvl:
		return
	if absi(lvl - current_government) != 1:
		return
	if political_power <= 3.0:
		return
	political_power -= 3.0
	current_government = lvl
	ui_changed.emit()

# FOCUS TREE LOGIC
func accelerate_research(amt: float) -> bool:
	if not tree_research_started:
		return false
	tick_research(amt)
	return true

func choose_tree(id: String) -> bool:
	if unlocked_tree.has(id):
		return false
	if not can_choose_tree(id):
		return false
	researching_tree_id = id
	tree_research_time = 0.0
	tree_research_started = true
	ui_changed.emit()
	return true
		
func tick_research(delta: float) -> void:
	var speed_mult: float = 1.0
	if has_advisor("ad5"):
		speed_mult += 0.2
	tree_research_time += delta * speed_mult
	if tree_research_time >= 10.0:
		var done: String = researching_tree_id
		tree_research_started = false
		tree_research_time = 0.0
		researching_tree_id = ""
		if done != "" and not unlocked_tree.has(done):
			unlocked_tree.append(done)
		ui_changed.emit()

func cancel_tree_research() -> void:
	tree_research_started = false
	tree_research_time = 0.0
	researching_tree_id = ""
	ui_changed.emit()

func has_tree(id: String) -> bool:
	return unlocked_tree.has((id))
	
func can_choose_tree(id: String) -> bool:
	var data: Dictionary = trees[id]
	
	for x in data["excludes"]:
		if unlocked_tree.has(x):
			return false
	
	for y in data["requires"]:
		if not unlocked_tree.has(y):
			return false
			
	return true
	
func set_work_mode(mode: work_mode) -> void:
	if current_work_mode == mode:
		return
	current_work_mode = mode
	ui_changed.emit()
	
# ADVISOR LOGIC
func has_advisor(id: String) -> bool:
	return hired_advisors.has(id)
	
func hire_advisor(id: String) -> bool:
	if has_advisor(id) or hired_advisors.size() >= 3:
		return false
	var data: Dictionary = advisors[id]
	var cost: int = int(data.get("cost", 0))
	if treasury < cost:
		return false
	treasury -= cost
	hired_advisors.append(id)
	ui_changed.emit()
	return true
	
func advisor_effect() -> void:
	if has_advisor("ad1"):
		print("ada")
	if has_advisor("ad2"):
		stability += 0.8
	if has_advisor("ad3"):
		print("ok")

func fire_advisor(id: String) -> bool:
	hired_advisors.erase(id)
	ui_changed.emit()
	return true
		
# OFFLINE LOGIC
func apply_offline_progress(last_saved: float) -> void:
	var rn: float = Time.get_unix_time_from_system()
	var elapsed: float = rn - last_saved
	if elapsed < offline_min:
		return
	elapsed = minf(elapsed, offline_max)
	
	var ips: float = get_ips()
	if ips <= 0:
		return
	
	var gain: int = int(round(elapsed * float(ips) * 0.3))
	if gain <= 0:
		return
	
	treasury += gain
	pending_offline_gain = gain
	pending_offline = int(elapsed)
	ui_changed.emit()
	
# MILESTONE LOGIC
func is_milestone_unlocked(id: String) -> bool:
	var m: Dictionary = milestones.get(id, {})
	var ips: float = get_ips()
	match str(m.get("type", "")):
		"treasury":
			return treasury >= float(m.get("target", 0.0))
		"ips":
			return ips >= float(m.get("target", 0.0))
		"stability":
			return stability >= float(m.get("target", 0.0))
	return false
	
func is_milestone_claimed(id: String) -> bool:
	return claimed_milestones.has(id)
	
func can_claim_milestone(id: String) -> bool:
	return is_milestone_unlocked(id) and not is_milestone_claimed(id)
	
func get_claimable_notification() -> int:
	var count: int = 0
	for id in milestones:
		if can_claim_milestone(id):
			count += 1
	return count

func claim_milestone(id: String) -> bool:
	if not can_claim_milestone(id):
		return false
	claimed_milestones.append(id)
	treasury += float(milestones[id].get("rewards", 0.0))
	ui_changed.emit()
	return true
	
func add_resource_to_prod(id: int) -> void:
	if added_resource == id:
		return
	added_resource = id
	production_specialization = 0.0
	work_count = 0
	ui_changed.emit()
	
func register_work_production() -> void:
	production_points = minf(production_points + 1.0, 100.0)
	ui_changed.emit()
		
func can_convert() -> bool:
	return production_points >= 100.0
	
func convert_prod_reso() -> bool:
	if not can_convert():
		return false
	var reso: Dictionary = resources[added_resource]
	var reso_name: String = str(reso.get("name", ""))
	var pconvert: float = float(reso.get("pconvert", 0.0))
	var multi: float = 1.0 + (production_specialization / 100.0)
	var amt: float = pconvert * multi
	
	if reso_name == "food":
		res_food += amt
	elif reso_name == "water":
		res_water += amt
	else:
		print("error")
	
	production_points = 0.0
	ui_changed.emit()
	return true
	
# REVOLT LOGIC
func start_revolt_battle() -> void:
	revolt_active = true
	game_running = false
	revolt_battle_progress = 50.0
	revolt_enemy_size = maxf(10.0, military_size * 0.8)
	revolt_enemy_size_last = revolt_enemy_size
	ui_changed.emit()
	
func tick_revolt() -> String:
	var empire_power: float = maxf(1.0, military_size)
	var casualties: float = 1.0 - (revolt_enemy_size / revolt_enemy_size_last)
	revolt_battle_progress = clampf(casualties * 100.0, 0.0, 100.0)
	
	military_size = maxf(0.0, military_size - (revolt_enemy_size * 0.01))
	revolt_enemy_size = maxf(0.0, revolt_enemy_size - (empire_power * 0.01))
	
	if military_size <= 0.0:
		revolt_active = false
		return "lose"
	if revolt_battle_progress >= 100.0:
		revolt_active = false
		return "win"
	return "idk"
	
# MILITARY LOGIC
func military_drill(amt: float) -> bool:
	military_size += amt
	ui_changed.emit()
	return true
	
# RALLY LOGIC
func political_rally(amt: float) -> bool:
	political_power += amt
	ui_changed.emit()
	return true
	
# DANGER ZONE :3
func reset_the_whole_game() -> void:
	Savemanager.delete_data()
	Events.set_script(preload("res://gd/fresh_events.gd"))
