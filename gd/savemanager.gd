extends Node

const save_path = "user://data.cfg"

func _ready() -> void:
	load_g()

func save_g() -> void:
	var cfg = ConfigFile.new()
	
	cfg.set_value("stats", "treasury", Events.treasury)
	cfg.set_value("stats", "stability", Events.stability)
	cfg.set_value("stats", "prestige", Events.prestige)
	cfg.set_value("stats", "prestige_points", Events.prestige_points)
	cfg.set_value("stats", "prestige_cost", Events.prestige_cost)
	cfg.set_value("clock", "last_saved", Time.get_unix_time_from_system())
	
	for id in Events.upgrades:
		var u: Dictionary = Events.upgrades[id]
		cfg.set_value("upgrades", id + "qty", u["qty"])
		cfg.set_value("upgrades", id + "cost", u["cost"])
	for id in Events.prestige_upgrades:
		var u: Dictionary = Events.prestige_upgrades[id]
		cfg.set_value("prestige_upgrades", id + "qty", u["qty"])
		cfg.set_value("prestige_upgrades", id + "cost", u["cost"])
		
	cfg.save(save_path)
		
func load_g() -> void:
	var cfg = ConfigFile.new()
	if cfg.load(save_path) != OK:
		return
		
	Events.treasury = int(cfg.get_value("stats", "treasury", Events.treasury))
	Events.stability = int(cfg.get_value("stats", "stability", Events.stability))
	Events.prestige = int(cfg.get_value("stats", "prestige", Events.prestige))
	Events.prestige_points = int(cfg.get_value("stats", "prestige_points", Events.prestige_points))
	Events.prestige_cost = float(cfg.get_value("stats", "prestige_cost", Events.prestige_cost))
	var last_saved: float = float(cfg.get_value("clock", "last_saved", 0.0))
	
	for id in Events.upgrades:
		var u: Dictionary = Events.upgrades[id]
		u["qty"] = cfg.get_value("upgrades", id + "qty", u["qty"])
		u["cost"] = cfg.get_value("upgrades", id + "cost", u["cost"])
		
	for id in Events.prestige_upgrades:
		var u: Dictionary = Events.prestige_upgrades[id]
		u["qty"] = cfg.get_value("prestige_upgrades", id + "qty", u["qty"])
		u["cost"] = cfg.get_value("prestige_upgrades", id + "cost", u["cost"])
	
	Events.apply_offline_progress(last_saved)
	Events.ui_changed.emit()
	
func delete_data() -> void:
	DirAccess.remove_absolute("user://data.cfg")
