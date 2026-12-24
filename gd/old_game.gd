extends CanvasLayer

@onready var work_button: Button = $WorkUI/WorkButton
@onready var treasury_label: Label = $StatsUI/TreasuryLabel
@onready var upgrade_button1: Button = $UpgradeUI/VBoxContainer/Upgrade1/UpgradeButton
@onready var quantity_label1: Label = $UpgradeUI/VBoxContainer/Upgrade1/QuantityLabel
@onready var cost_label1: Label = $UpgradeUI/VBoxContainer/Upgrade1/CostLabel
@onready var upgrade_button2: Button = $UpgradeUI/VBoxContainer/Upgrade2/UpgradeButton
@onready var quantity_label2: Label = $UpgradeUI/VBoxContainer/Upgrade2/QuantityLabel
@onready var cost_label2: Label = $UpgradeUI/VBoxContainer/Upgrade2/CostLabel
@onready var income_ps_label: Label = $StatsUI/IncomePSLabel
@onready var effect_label: Label = $StatsUI/EffectLabel
@onready var upg_ui: Panel = $UpgradeUI
@onready var work_ui: Panel = $WorkUI
@onready var nav_ui: Panel = $NavigationUI
@onready var nav_work: Button = $NavigationUI/HBoxContainer/WorkButton
@onready var nav_upg: Button = $NavigationUI/HBoxContainer/UpgradeButton
@onready var nav_rebirth: Button = $NavigationUI/HBoxContainer/RebirthButton
@onready var events_ui: Panel = $EventsUI
@onready var events_label: Label = $EventsUI/EventsLabel
@onready var option1: Button = $EventsUI/VBoxContainer/Option1
@onready var option2: Button = $EventsUI/VBoxContainer/Option2
@onready var option3: Button = $EventsUI/VBoxContainer/Option3
@onready var rebirth_ui: Panel = $RebirthUI
@onready var rebirth_button: Button = $RebirthUI/RebirthButton
@onready var rebirth_cost_label: Label = $RebirthUI/CostLabel
@onready var rebirth_label_stats: Label = $StatsUI/RebirthLabel
@onready var pickaxe: Label = $Pickaxe
@onready var cps_label: Label = $WorkUI/CPSLabel
@onready var particles: CPUParticles2D = $CPUParticles2D
@onready var p_upgrade_button1: Button = $RebirthUI/VBoxContainer/Upgrade1/UpgradeButton
@onready var p_quantity_label1: Label = $RebirthUI/VBoxContainer/Upgrade1/QuantityLabel
@onready var p_cost_label1: Label = $RebirthUI/VBoxContainer/Upgrade1/CostLabel
@onready var p_upgrade_button2: Button = $RebirthUI/VBoxContainer/Upgrade2/UpgradeButton
@onready var p_quantity_label2: Label = $RebirthUI/VBoxContainer/Upgrade2/QuantityLabel
@onready var p_cost_label2: Label = $RebirthUI/VBoxContainer/Upgrade2/CostLabel

var cd: float = 0.0
var events_cd: float = 0.0

func _ready() -> void:
	work_button.pressed.connect(selfwork)
	upgrade_button1.pressed.connect(buy_upgrade1)
	upgrade_button2.pressed.connect(buy_upgrade2)
	p_upgrade_button1.pressed.connect(buy_p_upgrade1)
	p_upgrade_button2.pressed.connect(buy_p_upgrade2)
	nav_work.pressed.connect(open_workui)
	nav_upg.pressed.connect(open_upgui)
	nav_rebirth.pressed.connect(open_rebirthui)
	rebirth_button.pressed.connect(rebirth_triggered)
	update_stats_ui()
	
	option1.pressed.connect(func() -> void: events_choosen(1))
	option2.pressed.connect(func() -> void: events_choosen(2))
	option3.pressed.connect(func() -> void: events_choosen(3))
	
func _physics_process(delta: float) -> void:
	cd += delta
	events_cd += delta
	if cd >= 1.0 and Events.upgrade_quantity2 >= 1 and Events.game_running == true:
		Events.treasury += int(Events.income_second)
		income_effect(Events.income_second)
		update_stats_ui()
		cd = 0
		
	if events_cd >= randf_range(5.0, 10.0) and Events.game_running == true:
		events_cd = 0.0
		events_triggered()
	
func selfwork() -> void:
	Events.treasury += int(Events.income_cps)
	income_effect(Events.income_cps)
	update_stats_ui()
	
	var tween = create_tween()
	tween.tween_property(work_button, "scale", Vector2(1.2, 1.2), 0.08).set_ease(Tween.EASE_OUT)
	tween.tween_property(work_button, "scale", Vector2(1, 1), 0.08).set_ease(Tween.EASE_IN)

	var tween_pickaxe = create_tween()
	tween_pickaxe.tween_property(pickaxe, "rotation_degrees", -68.2, 0.05)
	tween_pickaxe.tween_property(pickaxe, "rotation_degrees", 0.0, 0.1)
	
	var dup_particles = particles.duplicate()
	particles.get_parent().add_child(dup_particles)
	dup_particles.emitting = true
	
func update_stats_ui() -> void:
	treasury_label.text = str(Events.treasury) + "$"
	income_ps_label.text = str(Events.income_second) + "/s"
	rebirth_label_stats.text = "Prestige Points: " + str(Events.prestige_points)
	cps_label.text = "Income per click: " + str(Events.income_cps) + "$"
	
func open_workui() -> void:
	work_ui.visible = true
	upg_ui.visible = false
	rebirth_ui.visible = false
	cps_label.text = "Income per click: " + str(Events.income_cps) + "$"
	
func open_upgui() -> void:
	work_ui.visible = false
	upg_ui.visible = true
	rebirth_ui.visible = false
	
func open_rebirthui() -> void:
	work_ui.visible = false
	upg_ui.visible = false
	rebirth_ui.visible = true
	rebirth_cost_label.text = "Cost: $" + str(Events.prestige_cost) + " & Stability >= 75%"
	
func buy_upgrade1() -> void:
	if Events.treasury >= Events.upgrade_cost1:
		Events.treasury -= Events.upgrade_cost1
		Events.upgrade_cost1 *= 1.5
		Events.upgrade_quantity1 += 1
		quantity_label1.text = str(Events.upgrade_quantity1) + "x"
		cost_label1.text = "Cost: " + str(int(Events.upgrade_cost1)) + "$"
		Events.income_cps += 1
		Events.treasury = int(Events.treasury)
		update_stats_ui()

func buy_upgrade2() -> void:
	if Events.treasury >= Events.upgrade_cost2:
		Events.treasury -= Events.upgrade_cost2
		Events.upgrade_cost2 *= 1.5
		Events.upgrade_quantity2 += 1
		quantity_label2.text = str(Events.upgrade_quantity2) + "x"
		cost_label2.text = "Cost: " + str(int(Events.upgrade_cost2)) + "$"
		Events.income_second += 1
		Events.treasury = int(Events.treasury)
		update_stats_ui()
		
func income_effect(income: int) -> void:
	var duplicated_effect_label = effect_label.duplicate()
	duplicated_effect_label.text = "+" + str(income)
	add_child(duplicated_effect_label)
	var tween_pos = create_tween()
	var tween_opa = create_tween()
	tween_pos.tween_property(duplicated_effect_label, "position:y", 100, 1.0)
	tween_opa.tween_property(duplicated_effect_label, "modulate:a", 0.0, 1.0)
	await tween_pos.finished
	duplicated_effect_label.queue_free()
	
func events_triggered() -> void:
	var event_variant = randi_range(1, 3)
	var choosed_event = event_variant
	var data = Events.get_event_data(choosed_event)
	
	events_label.text = str(data.get("text", ""))
	var options: Array = data.get("options", [])
	var option_buttons: Array[Button] = [option1, option2, option3]
	
	for a in range(option_buttons.size()):
		var btn = option_buttons[a]
		if a < options.size() and str(options[a]):
			btn.text = str(options[a])
			btn.visible = true
		else:
			btn.visible = false
	
	events_ui.visible = true
	Events.game_running = false

func events_choosen(choice: int) -> void:
	match Events.current_event_id:
		1:
			if choice == 1:
				print("+300 monehhh")
			elif choice == 2:
				print("noooo")
		2:
			if choice == 1:
				print("aawawpaw")
			elif choice == 2:
				print("waawpowapowap")
		3:
			if choice == 1:
				print("awawawaaaa")
			elif choice == 2:
				print("aaaaaaaaaaaaaaaaaaa")

	Events.current_event_id = 0
	events_ui.visible = false
	events_cd = 0.0
	Events.game_running = true
	update_stats_ui()
	
func rebirth_triggered() -> void:
	if Events.treasury >= Events.rebirth_cost:
		Events.treasury -= Events.rebirth_cost
		Events.rebirth_cost *= 1.2
		rebirth_cost_label.text = "$" + str(Events.rebirth_cost) + " Stability >= 75%"
		Events.rebirth += 1
		Events.prestige_points += 1
		print(Events.rebirth)
		Events.recalculate()
		update_stats_ui()
		
func buy_p_upgrade1() -> void:
	if Events.prestige_points >= Events.p_upgrade_cost1:
		Events.prestige_points -= Events.p_upgrade_cost1
		Events.p_upgrade_cost1 *= 1.5
		Events.p_upgrade_quantity1 += 1
		p_quantity_label1.text = str(Events.p_upgrade_quantity1) + "x"
		p_cost_label1.text = "Cost: " + str(int(Events.p_upgrade_cost1)) + "$"
		Events.income_cps *= 2
		Events.prestige_points = int(Events.prestige_points)
		update_stats_ui()
		
func buy_p_upgrade2() -> void:
	if Events.prestige_points >= Events.p_upgrade_cost2:
		Events.prestige_points -= Events.p_upgrade_cost2
		Events.p_upgrade_cost2 *= 1.5
		Events.p_upgrade_quantity2 += 1
		p_quantity_label2.text = str(Events.p_upgrade_quantity2) + "x"
		p_cost_label1.text = "Cost: " + str(int(Events.p_upgrade_cost2)) + "$"
		Events.income_second *= 2
		Events.prestige_points = int(Events.prestige_points)
		update_stats_ui()
