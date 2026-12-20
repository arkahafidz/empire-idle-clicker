extends CanvasLayer

@onready var work_button: Button = $WorkButton
@onready var treasury_label: Label = $StatsUI/TreasuryLabel
@onready var upgrade_button1: Button = $UpgradeUI/VBoxContainer/Upgrade1/UpgradeButton
@onready var quantity_label1: Label = $UpgradeUI/VBoxContainer/Upgrade1/QuantityLabel
@onready var cost_label1: Label = $UpgradeUI/VBoxContainer/Upgrade1/CostLabel
@onready var upgrade_button2: Button = $UpgradeUI/VBoxContainer/Upgrade2/UpgradeButton
@onready var quantity_label2: Label = $UpgradeUI/VBoxContainer/Upgrade2/QuantityLabel
@onready var cost_label2: Label = $UpgradeUI/VBoxContainer/Upgrade2/CostLabel
@onready var income_ps_label: Label = $StatsUI/IncomePSLabel

var cd: float = 0.0

func _ready() -> void:
	work_button.pressed.connect(selfwork)
	upgrade_button1.pressed.connect(buy_upgrade1)
	upgrade_button2.pressed.connect(buy_upgrade2)
	
func _physics_process(delta: float) -> void:
	cd += delta
	if cd >= 1.0:
		Events.treasury += int(Events.income_second)
		update_stats_ui()
		cd = 0
	
func selfwork() -> void:
	Events.treasury += int(Events.income_cps)
	update_stats_ui()

func update_stats_ui() -> void:
	treasury_label.text = str(Events.treasury) + "$"
	income_ps_label.text = str(Events.income_second) + "/s"
	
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
