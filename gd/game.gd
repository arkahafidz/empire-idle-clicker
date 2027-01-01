extends CanvasLayer

# WORK
@onready var work_button: Button = $WorkUI/WorkButton
@onready var cps_label: Label = $WorkUI/CPSLabel
@onready var chance_work_label: Label = $WorkUI/VBoxContainer/ChanceLabel
@onready var efficiency_work_label: Label = $WorkUI/VBoxContainer/EfficiencyLabel
@onready var resource_label: Label = $WorkUI/ResourceLabel
@onready var resource_progress: ProgressBar = $WorkUI/ResourceProgress

@onready var change_panel: Panel = $WorkUI/ChangePanel
@onready var change_buttons: Array[Button] = [
	$WorkUI/ChangePanel/VBoxContainer/Action1,
	$WorkUI/ChangePanel/VBoxContainer/Action2,
	$WorkUI/ChangePanel/VBoxContainer/Action3,
	$WorkUI/ChangePanel/VBoxContainer/Action4
]
@onready var change_work_button: Button = $WorkUI/ChangeButton

var production_buttons: Dictionary = {}
@onready var production_panel: Panel = $ProductionUI
@onready var production_open: Button = $WorkUI/SelectButton
@onready var production_close: Button = $ProductionUI/CloseButton
@onready var production_list: GridContainer = $ProductionUI/ScrollContainer/GridContainer
@onready var resource_template: Button = $ProductionUI/ScrollContainer/GridContainer/ButtonTemplate
@onready var produce_button: Button = $WorkUI/ProduceButton
@onready var specialization_label: Label = $WorkUI/SpecializationLabel
@onready var specialization_progress: ProgressBar = $WorkUI/SpecializationProgress

@onready var pickaxe: Label = $"../Pickaxe"
@onready var pickaxe_particles: CPUParticles2D = $"../CPUParticles2D"
@onready var combo_label: Label = $"../ComboLabel"
@onready var combo_progress: ProgressBar = $"../ComboProgress"
@onready var stone_dur: ProgressBar = $"../StoneProgres"
@onready var stone_label: Label = $"../StoneLabel"

# STATS
@onready var treasury_label: Label = $StatsUI/TreasuryLabel
@onready var income_ps_label: Label = $StatsUI/IncomePSLabel
@onready var rebirth_label_stats: Label = $StatsUI/RebirthLabel
@onready var effect_label: Label = $StatsUI/EffectLabel
@onready var stability_label: Label = $StatsUI/StabilityLabel
@onready var stability_ps_label: Label = $StatsUI/StabilityPSLabel
@onready var open_tier: Button = $StatsUI/TierButton
@onready var population_label: Label = $StatsUI/PopulationLabel
@onready var food_label: Label = $StatsUI/FoodLabel
@onready var water_label: Label = $StatsUI/WaterLabel
@onready var politicalpower_label: Label = $StatsUI/PoliticalPowerLabel

# REBIRTH/PRESTIGE
@onready var rebirth_button: Button = $RebirthUI/RebirthButton
@onready var rebirth_cost_label: Label = $RebirthUI/CostLabel

var p_upgrades_cards: Dictionary = {}
@onready var p_upgrade_templates: Panel = $RebirthUI/VBoxContainer/UpgradeTemplate
@onready var p_upgrade_lists: VBoxContainer = $RebirthUI/VBoxContainer

# INCIDENTS
@onready var incidents_ui: Panel = $IncidentsUI
@onready var incidents_label: Label = $IncidentsUI/IncidentsUI

@onready var option_buttons: Array[Button] = [
	$IncidentsUI/VBoxContainer/Option1,
	$IncidentsUI/VBoxContainer/Option2,
	$IncidentsUI/VBoxContainer/Option3
]

# OVERVIEW
@onready var stabilize_button: Button = $OverviewUI/StabilizeButton
@onready var open_tree: Button = $OverviewUI/OpenTreeButton
@onready var infolabel_stab_one: Label = $OverviewUI/InfoLabel
@onready var tree_progress_ov: ProgressBar = $OverviewUI/TreeProgress
@onready var gi_label: Label = $OverviewUI/GIPanel/Label
@onready var expenses_label: Label = $OverviewUI/ExpensesPanel/Label
@onready var ni_label: Label = $OverviewUI/NIPanel/Label
@onready var overview_circle: Panel = $NavigationUI/OverviewCircle

# FOCUS TREE
@onready var tree_panel: Panel = $TreeUI
@onready var close_tree: Button = $TreeUI/CloseButton
@onready var tree_viewport: Control = $TreeUI/Control
@onready var tree_canvas: Control = $TreeUI/Control/Control
@onready var tree_lines: Control = $TreeUI/Control/Control/Lines
@onready var cancel_tree_research: Button = $TreeUI/CancelButton
@onready var tree_confirm_panel: Panel = $TreeUI/TreeConfirmUI
@onready var tree_confirm_close: Button = $TreeUI/TreeConfirmUI/CancelButton
@onready var tree_confirm_research: Button = $TreeUI/TreeConfirmUI/ResearchButton
@onready var tree_confirm_title: Label = $TreeUI/TreeConfirmUI/TitleLabel
@onready var tree_confirm_desc: Label = $TreeUI/TreeConfirmUI/InfoLabel
@onready var tree_confirm_effect: Label = $TreeUI/TreeConfirmUI/EffectLabel

@onready var tree_buttons: Dictionary = {
	"open_market": $TreeUI/Control/Control/AFocusTreeBtn1,
	"invest_economy": $TreeUI/Control/Control/AFocusTreeBtn2,
	"give_absolute_freedom": $TreeUI/Control/Control/AFocusTreeBtn3,
	"empire_control": $TreeUI/Control/Control/BFocusTreeBtn1,
	"media_control": $TreeUI/Control/Control/BFocusTreeBtn2,
	"proclaim_military": $TreeUI/Control/Control/BFocusTreeBtn3,
}

# TIER
@onready var tier_panel: Panel = $TierUI
@onready var tier_progress: ProgressBar = $TierUI/ProgressBar
@onready var close_tier: Button = $TierUI/CloseButton
@onready var tier_empire_label: Label = $"../Empire/TierLabel"

# LAW
@onready var advisor_panel: Panel = $AdvisorUI
@onready var close_advisor: Button = $AdvisorUI/CloseButton
@onready var hire_advisor: Button = $LawUI/HireAdvisor

@onready var tax_buttons: Array[Button] = [
	$LawUI/HBoxContainer/Taxation1,
	$LawUI/HBoxContainer/Taxation2,
	$LawUI/HBoxContainer/Taxation3
]

@onready var military_buttons: Array[Button] = [
	$LawUI/HBoxContainer3/Military1,
	$LawUI/HBoxContainer3/Military2,
	$LawUI/HBoxContainer3/Military3
]

@onready var government_buttons: Array[Button] = [
	$LawUI/HBoxContainer4/Government1,
	$LawUI/HBoxContainer4/Government2,
	$LawUI/HBoxContainer4/Government3
]

var advisor_cards: Dictionary = {}
@onready var advisor_lists: GridContainer = $AdvisorUI/ScrollContainer/GridContainer
@onready var advisor_template: Panel = $AdvisorUI/ScrollContainer/GridContainer/AdvisorTemplate

@onready var law_advisor_slot: Array[Button] = [
	$LawUI/HBoxContainer2/Panel/Button,
	$LawUI/HBoxContainer2/Panel2/Button,
	$LawUI/HBoxContainer2/Panel3/Button
]

@onready var advisor_info: Array[Label] = [
	$LawUI/HBoxContainer2/Panel/InfoLabel,
	$LawUI/HBoxContainer2/Panel2/InfoLabel,
	$LawUI/HBoxContainer2/Panel3/InfoLabel
]

# OFFLINE
@onready var offline_panel: Panel = $OfflineUI
@onready var time_offline_label: Label = $OfflineUI/TimeLabel
@onready var acumulated_label: Label = $OfflineUI/AcumulatedLabel
@onready var close_offline_panel: Button = $OfflineUI/CloseButton

# MILESTONE
var milestone_cards: Dictionary = {}

@onready var milestone_paneL: Panel = $MilestoneUI
@onready var open_milestone: Button = $MilestoneButton
@onready var close_milestone: Button = $MilestoneUI/CloseButton
@onready var milestone_circle: Panel = $MilestoneCircle
@onready var milestone_circle_label: Label = $MilestoneCircle/MilestoneLabel
@onready var s_milestone_label: Label = $SMilestoneUI/MilestoneLabel
@onready var s_progress: ProgressBar = $SMilestoneUI/ProgressBar

@onready var milestone_list: VBoxContainer = $MilestoneUI/ScrollContainer/VBoxContainer
@onready var milestone_template: Panel = $MilestoneUI/ScrollContainer/VBoxContainer/MilestoneTemplate

# WINLOSE
@onready var winlose_panel: Panel = $WinLoseUI
@onready var restart_button: Button = $WinLoseUI/RestartButton
@onready var winlose_label: Label = $WinLoseUI/WinLoseLabel

# PAUSE
@onready var pause_button: Button = $NavigationUI/VBoxContainer/PauseButton

# SETTINGS
@onready var open_settings: Button = $NavigationUI/VBoxContainer/SettingsButton
@onready var close_settings: Button = $SettingsUI/CloseButton
@onready var settings_panel: Panel = $SettingsUI
@onready var sfx_slider: HSlider = $SettingsUI/SFXSlider
@onready var bgm_slider: HSlider = $SettingsUI/BGMSlider

# CREDIT
@onready var open_credit: Button = $CreditButton
@onready var close_credit: Button = $CreditUI/CloseButton
@onready var credit_panel: Panel = $CreditUI

# BACKGROUND VISUALS
@onready var people: Node2D = $"../People"
@onready var person: Node2D = $"../People/Person"
@onready var caravan: Node2D = $"../People/Caravan"
@onready var clouds: Node2D = $"../Clouds"
@onready var cloud: Node2D = $"../Clouds/Cloud"
@onready var trees: Node2D = $"../Trees"

@onready var whole_empire: Node2D = $"../Empire"
@onready var tier_empire1: Node2D = $"../Empire/Tier1"
@onready var tier_empire2: Node2D = $"../Empire/Tier2"
@onready var tier_empire3: Node2D = $"../Empire/Tier3"
@onready var tier_empire4: Node2D = $"../Empire/Tier4"
@onready var tier_empire5: Node2D = $"../Empire/Tier5"
@onready var empire_floating: Label = $"../FloatingLabel"

@onready var empire_flag: Panel = $"../Empire/Flag/Panel6"

# UI PANELS
@onready var panels: Dictionary = {
	"overview": $OverviewUI,
	"law": $LawUI,
	"work": $WorkUI,
	"upgrade": $UpgradeUI,
	"prestige": $RebirthUI,
	"military": $MilitaryUI
}

# NAVIGATION BUTTONS
@onready var nav_buttons: Dictionary = {
	"overview": $NavigationUI/VBoxContainer/OverviewButton,
	"law": $NavigationUI/VBoxContainer/LawButton,
	"work": $NavigationUI/VBoxContainer/WorkButton,
	"upgrade": $NavigationUI/VBoxContainer/UpgradeButton,
	"prestige": $NavigationUI/VBoxContainer/RebirthButton,
	"military": $NavigationUI/VBoxContainer/MilitaryButton
}

# UPGRADES
var upgrades_cards: Dictionary = {}
@onready var upgrade_templates: Panel = $UpgradeUI/VBoxContainer/UpgradeTemplate
@onready var upgrade_lists: VBoxContainer = $UpgradeUI/VBoxContainer
@onready var upgrade_circle: Panel = $NavigationUI/UpgradeCircle

# MILITARY
@onready var recruit_button: Button = $MilitaryUI/RecruitButton
@onready var military_number: Label = $MilitaryUI/NumberLabel
@onready var military_cost_ph: Label = $MilitaryUI/ConsumeLabel
@onready var military_satisfaction: ProgressBar = $MilitaryUI/HappinessProgress
@onready var military_satis_label: Label = $MilitaryUI/HappinessLabel

# REVOLT
@onready var revolt_panel: Panel = $RevoltUI
@onready var revolt_label: Label = $RevoltUI/Label
@onready var revolt_options: Array[Button] = [
	$RevoltUI/VBoxContainer/Option1,
	$RevoltUI/VBoxContainer/Option2,
]
@onready var revolt_ongoing: Panel = $RevoltOngoingUI
@onready var battle_progress: ProgressBar = $RevoltOngoingUI/BattleProgress
@onready var military_number_label: Label = $RevoltOngoingUI/MilitaryNumber
@onready var people_number_label: Label = $RevoltOngoingUI/PeopleNumber

# COUP
@onready var coup_panel: Panel = $CoupUI
@onready var coup_label: Label = $CoupUI/Label
@onready var coup_options: Array[Button] = [
	$CoupUI/VBoxContainer/Option1,
	$CoupUI/VBoxContainer/Option2,
]

# IMPEACH
@onready var impeach_panel: Panel = $ImpeachUI
@onready var impeach_label: Label = $ImpeachUI/Label
@onready var impeach_options: Array[Button] = [
	$ImpeachUI/VBoxContainer/Option1,
	$ImpeachUI/VBoxContainer/Option2,
]

# INTERNAL
@onready var internal_panel: Panel = $InternalUI
@onready var open_internal: Button = $InternalButton
@onready var close_internal: Button = $InternalUI/CloseButton
@onready var internal_info_label: Label = $InternalUI/InfoLabel
@onready var internal_circle: Panel = $InternalCircle

@onready var internal_public_label: Label = $InternalUI/PublicLabel
@onready var internal_military_label: Label = $InternalUI/MilitaryLabel
@onready var internal_public_progress: ProgressBar = $InternalUI/PublicProgress
@onready var internal_military_progress: ProgressBar = $InternalUI/MilitaryProgress
@onready var internal_government_label: Label = $InternalUI/GovernmentLabel
@onready var internal_government_progress: ProgressBar = $InternalUI/GovernmentProgress
@onready var internal_chance_label: Label = $InternalUI/ChanceLabel
@onready var internal_chance_progress: ProgressBar = $InternalUI/ChanceProgress

# CONFIRM
@onready var confirm_panel: Panel = $ConfirmUI
@onready var confirm_button: Button = $ConfirmUI/ConfirmButton
@onready var cancel_button: Button = $ConfirmUI/CancelButton
@onready var confirm_label: Label = $ConfirmUI/Label

# NEWS
@onready var news_panel: Panel = $NewsUI
@onready var news_label: Label = $NewsUI/Label

# SOUNDS
@onready var asp: AudioStreamPlayer = $"../AudioStreamPlayer"
@onready var pickaxe_sfx: AudioStream = preload("res://sfx/floraphonic-metal-hit-73-193332.mp3")
@onready var upgrade_sfx: AudioStream = preload("res://sfx/spinopel-hammer-nails-442325.mp3")
@onready var coins_sfx: AudioStream = preload("res://sfx/freesound_gamestudio-drop-coin-384921 (1).mp3")



## GAME LOGIC
# GAME STATE
var game_lose: bool = false

# COOLDOWNS
var tick_cd: float = 0.0
var tickk_cd: float = 0.0
var tickkk_cd: float = 0.0
var incidents_cd: float = 0.0
var stabilize_cd: float = 0.0
var combo_selfwork_cd: float = 0.0
var selfwork_space_cd: float = 0.0

# COMBO
var current_combo: int = 0

# WORK
var hit_chance_miss: float = 0.0

# COSTS
var stabilize_cost: int = int(Events.treasury * 0.75)

# FOCUS TREE
const min_zoom: float = 0.5
const max_zoom: float = 2.0
var tree_zoom_level: float = 1.0
var is_panning: bool = false
var last_mouse_pos: Vector2 = Vector2.ZERO

var selected_tree_id: String = ""
var active_panel: String = ""

# SOUNDS
var sfx_bus: int
var bgm_bus: int

# MILESTONE
var current_focus: String = ""

# UPGRADE
var any_can_upgrade: bool = false

# CONFIRM
var confirm_action: Callable

func _ready() -> void:
	sfx_bus = AudioServer.get_bus_index("SFX")
	bgm_bus = AudioServer.get_bus_index("BGM")
	sfx_slider.value = db_to_linear(AudioServer.get_bus_volume_db(sfx_bus))
	bgm_slider.value = db_to_linear(AudioServer.get_bus_volume_db(bgm_bus))
	sfx_slider.value_changed.connect(set_sfx_volume)
	bgm_slider.value_changed.connect(set_bgm_volume)
	asp.play()
	setup_nav_buttons()

	stabilize_button.pressed.connect(stabilize)
	work_button.pressed.connect(on_work_pressed)
	rebirth_button.pressed.connect(func() -> void:
		ask_confirm("you sure want to prestige now? \n all of your progress will be zero again", func() -> void:
			if Events.trigger_rebirth():
				print("test")
				print(Events.prestige)
		)
	)
		
	for a in range(option_buttons.size()):
		option_buttons[a].pressed.connect(option_triggered.bind(a))
		
	for a in range(revolt_options.size()):
		revolt_options[a].pressed.connect(r_option_triggered.bind(a))
		
	for a in range(coup_options.size()):
		coup_options[a].pressed.connect(c_option_triggered.bind(a))
		
	for a in range(impeach_options.size()):
		impeach_options[a].pressed.connect(i_option_triggered.bind(a))
		
	for a in range(law_advisor_slot.size()):
		law_advisor_slot[a].pressed.connect(fire_advisor.bind(a))
		
	build_tree_lines()
	open_tree.pressed.connect(func() -> void: 
		tree_panel.visible = true
		)
	close_tree.pressed.connect(func() -> void: 
		tree_panel.visible = false
		)
	tree_viewport.gui_input.connect(on_tree_input)
	tree_confirm_close.pressed.connect(close_tree_confirm)
	tree_confirm_research.pressed.connect(confirm_tree_research)
	for id in tree_buttons:
		var btn: Button = tree_buttons[id]
		btn.pressed.connect(open_tree_confirm.bind(id))
	
	cancel_tree_research.pressed.connect(func() -> void: 
		ask_confirm("you sure want to cancel your research?", Events.cancel_tree_research)
		)
	open_tier.pressed.connect(func() -> void: 
		tier_panel.visible = true
		)
	close_tier.pressed.connect(func() -> void: 
		tier_panel.visible = false
		)
		
	hire_advisor.pressed.connect(func() -> void: 
		advisor_panel.visible = true
		)
	close_advisor.pressed.connect(func() -> void: 
		advisor_panel.visible = false
		)
		
	open_milestone.pressed.connect(func() -> void: 
		milestone_paneL.visible = true
		)
	close_milestone.pressed.connect(func() -> void: 
		milestone_paneL.visible = false
		)
		
	close_offline_panel.pressed.connect(func() -> void: 
		offline_panel.visible = false
		)
		
	open_settings.pressed.connect(func() -> void: 
		settings_panel.visible = true
		)
		
	close_settings.pressed.connect(func() -> void: 
		settings_panel.visible = false
		)
	production_open.pressed.connect(func() -> void: 
		production_panel.visible = true
		)
	production_close.pressed.connect(func() -> void: 
		production_panel.visible = false
		)
	open_credit.pressed.connect(func() -> void: 
		credit_panel.visible = true
		)
	close_credit.pressed.connect(func() -> void: 
		credit_panel.visible = false
		)
	open_internal.pressed.connect(func() -> void: 
		internal_panel.visible = true
		)
	close_internal.pressed.connect(func() -> void: 
		internal_panel.visible = false
		)
	change_work_button.pressed.connect(func() -> void: 
		change_panel.visible = true
		)
		
	restart_button.pressed.connect(restart)
	pause_button.pressed.connect(play_pause)
	produce_button.pressed.connect(Events.convert_prod_reso)
	recruit_button.pressed.connect(recruit_military)
	confirm_button.pressed.connect(ok_confirm)
	cancel_button.pressed.connect(close_confirm)
		
	Events.ui_changed.connect(refresh_all_ui)
	setup_tax_buttos()
	setup_military_buttons()
	setup_government_buttons()
	setup_change_buttons()
	dynamic_miletstone_ui()
	dynamic_upgrades_ui()
	dynamic_production_ui()
	dynamic_p_upgrades_ui()
	dynamic_advisor_ui()
	sway_trees()
	wave_empire_flag()
	next_news()
	refresh_all_ui()
	
	await get_tree().create_timer(2.0).timeout
	offline_popup()
	
func _unhandled_input(event: InputEvent) -> void:
	if Events.game_running == false:
		return
	if event.is_action_pressed("work") and Events.current_work_mode == Events.work_mode.work and selfwork_space_cd <= 0.0:
		selfwork_space_cd = 0.1
		selfwork()
	elif event.is_action_pressed("work") and Events.current_work_mode == Events.work_mode.accelerate_research:
		accelerate_research()
	elif event.is_action_pressed("work") and Events.current_work_mode == Events.work_mode.military_drill:
		military_drill()
	elif event.is_action_pressed("work") and Events.current_work_mode == Events.work_mode.political_rally:
		political_rally()
		
func _physics_process(delta: float) -> void:
	if Events.revolt_active == true:
		tickk_cd += delta
		if tickk_cd >= 0.1:
			tickk_cd = 0.0
			var result: String = Events.tick_revolt()
			battle_progress.value = Events.revolt_battle_progress
			military_number_label.text = str(Events.military_size)
			people_number_label.text = str(Events.revolt_enemy_size)
			if result == "win":
				revolt_ongoing.visible = false
				Events.game_running = true
				Events.revolt_active = false
				Events.stability = 50.0
				Events.revolt_buffer_cd = 60.0
			elif result == "lose":
				game_lose = true
				winlose_label.text = "you lose"
				winlose_panel.visible = true

	if Events.game_running == false:
		return
		
	tick_cd += delta
	tickkk_cd += delta
	Events.revolt_buffer_cd -= delta
	Events.coup_buffer_cd -= delta
	Events.impeach_buffer_cd -= delta
	if tick_cd >= 1.0:
		var ips: float = Events.get_ips()
		tick_cd = 0.0
		check_winlose()
		check_milestones()
		
		Events.treasury -= Events.get_military_cost_ps()
		var pp_mult: float = 1.0
		if Events.has_advisor("ad3"):
			pp_mult = 1.15
		Events.political_power += (0.1 * Events.stability_penalty_political() * pp_mult)
		var consumption: float = float(Events.population) * 0.05
		Events.res_food -= consumption
		Events.res_water -= consumption
		if Events.get_population_growth() > 0:
			Events.population += Events.get_population_growth()
		Events.res_food += Events.get_res_food()
		Events.res_water += Events.get_res_water()
		if ips > 0:
			Events.treasury += ips
			spawn_floating_income(ips)
			refresh_all_ui()
		stabilize_cost = int(Events.treasury * 0.75)
		Events.tree_stability_penalty()
		Events.advisor_effect()
		Events.tax_penalty()
		Events.military_penalty()
		Events.government_penalty()	
		Events.res_food_penalty()
		Events.res_water_penalty()

		spawn_person()
		spawn_caravan()
		spawn_and_move_clouds()
		if Events.stability > 100:
			Events.stability = 100
		if Events.stability <= 25 and Events.revolt_buffer_cd <= 0.0:
			Events.revolt_buffer_cd = 0.0
			if randf() < Events.get_revolt_chance():
				trigger_revolt()
		if Events.get_military_satisfaction() <= 25 and Events.coup_buffer_cd <= 0.0:
			Events.coup_buffer_cd = 0.0
			var a: int = randi_range(1, 10)
			if a == 1:
				trigger_coup()
		if Events.get_government_satisfaction() <= 25 and Events.impeach_buffer_cd <= 0.0:
			Events.impeach_buffer_cd = 0.0
			var a: int = randi_range(1, 10)
			if a == 1:
				trigger_impeachment()
		refresh_all_ui()
		
	news_label.position.x -= 50.0 * delta
	if news_label.position.x + news_label.size.x < 0.0:
		next_news()

	selfwork_space_cd -= delta
	if selfwork_space_cd <= 0.0:
		selfwork_space_cd = 0.0
	
	stabilize_cd -= delta
	if stabilize_cd <= 0.0:
		stabilize_cd = 0.0
		stabilize_button.disabled = false
		
	combo_selfwork_cd -= delta
	combo_progress.value -= delta
	if combo_selfwork_cd <= 0.0:
		current_combo = 0
		combo_progress.value = 0.0
		combo_selfwork_cd = 0.0
		combo_label.text = ""

	if Events.tree_research_started == true:
		Events.tick_research(delta)
		tree_progress_ov.value = Events.tree_research_time
	
	incidents_cd += delta
	if incidents_cd >= randi_range(20, 35):
		incidents_cd = 0.0
		trigger_incident_ui()
		
# REFRESH ALL UI LOGIC
func refresh_all_ui() -> void:
	if Events.game_running == true:
		treasury_label.text = "$" + Events.format_number(Events.treasury)
		income_ps_label.text = "$" + Events.format_number(Events.get_ips()) + "/s"
		rebirth_label_stats.text = "PP: " + str(Events.prestige_points)
		cps_label.text = "Income per click: $" + Events.format_number(Events.get_cps() * current_combo * 1)
		rebirth_cost_label.text = "Cost: $" + str(Events.prestige_cost) + " & Stability >= 75%"
		stability_label.text = "%.1f%%" % Events.stability
		tier_progress.value = Events.prestige
		open_tier.text = "Tier: " + str(Events.prestige)
		tier_empire_label.text = "Tier: " + str(Events.prestige)
		chance_work_label.text = "pickaxe chance hit: %" + str(Events.get_hitchance() + hit_chance_miss * 100.0)
		efficiency_work_label.text = "pickaxe efficiency: " + str(Events.get_efficiency())
		gi_label.text = "$" + str(Events.get_gross_income())
		expenses_label.text = "$" + str(Events.get_expenses())
		ni_label.text = "$" + str(Events.get_ips())
		population_label.text = Events.format_number(Events.population)
		food_label.text = Events.format_number(Events.res_food)
		water_label.text = Events.format_number(Events.res_water)
		politicalpower_label.text = str(Events.political_power)
		resource_progress.value = Events.production_points
		specialization_progress.value = Events.production_specialization
		military_number.text = Events.format_number(Events.military_size)
		military_cost_ph.text = "$" + Events.format_number(Events.get_military_cost_ps()) + "/s"
		recruit_button.text = "recruit \n$" + Events.format_number(Events.get_military_cost())
		military_satis_label.text = "military satisfaction: " + str(Events.get_military_satisfaction()) + "%"
		military_satisfaction.value = Events.get_military_satisfaction()
		internal_public_label.text = "public satisfaction: " + str(Events.stability) + "%"
		internal_public_progress.value = Events.stability
		internal_military_label.text = "military satisfaction: " + str(Events.get_military_satisfaction()) + "%"
		internal_military_progress.value = Events.get_military_satisfaction()
		internal_government_label.text = "government satisfaction: " + str(Events.get_government_satisfaction()) + "%"
		internal_government_progress.value = Events.get_government_satisfaction()
		stability_ps_label.text = str(Events.get_stability_ps())
		internal_chance_label.text = "revolt chance: " + str(Events.get_revolt_chance() * 100.0) + "%"
		internal_chance_progress.value = Events.get_revolt_chance() * 100.0
		
		if Events.treasury >= 3.0:
			infolabel_stab_one.text = "Cost: $" + str(stabilize_cost)
		else:
			infolabel_stab_one.text = "Cost: not enough"
		
		for id in upgrades_cards:
			var u: Dictionary = Events.upgrades[id]
			var ui: Dictionary = upgrades_cards[id]
			var amt: int = get_bulk_amount(id)
			var qty: int = amt
			var cost: float = Events.get_bulk_cost(float(u["cost"]), float(u["costx"]), qty)
			var can_afford: bool = Events.treasury >= cost
			ui["qty"].text = "x" + str(u["qty"])
			ui["btn"].disabled = not can_afford
			if can_afford == true:
				ui["cost"].text = "Cost: $" + Events.format_number(cost)
				ui["btn"].text = "Upgrade"
				any_can_upgrade = true
			else:
				ui["cost"].text = "Cost: $" + Events.format_number(cost)
				ui["btn"].text = "not enough"
				any_can_upgrade = false
				
		upgrade_circle.visible = any_can_upgrade
			
		for id in p_upgrades_cards:
			var u: Dictionary = Events.prestige_upgrades[id]
			var ui: Dictionary = p_upgrades_cards[id]
			var cost: int = int(u["cost"])
			var can_afford: bool = Events.prestige_points >= cost
			ui["qty"].text = "x" + str(u["qty"])
			ui["btn"].disabled = not can_afford
			if can_afford == true:
				ui["cost"].text = "Cost: " + Events.format_number(cost) + " PP"
				ui["btn"].text = "Upgrade"
			else:
				ui["cost"].text = "Cost: " + Events.format_number(cost) + " PP"
				ui["btn"].text = "not enough"
				
		for id in advisor_cards:
			var btn: Button = advisor_cards[id]["btn"]
			var cost_ad: float = float(Events.advisors[id].get("cost", 0.0))
			if Events.has_advisor(id):
				btn.text = "Hired"
				btn.disabled = true
			elif Events.treasury < cost_ad:
				btn.text = "not enough"
				btn.disabled = true
			else:
				btn.text = "Hire"
				btn.disabled = false
				
		if Events.stability >= 70:
			stability_label.label_settings.font_color = Color(0.0, 0.413, 0.0, 1.0)
		elif Events.stability >= 31:
			stability_label.label_settings.font_color = Color(0.746, 0.339, 0.0, 1.0)
		elif Events.stability <= 30:
			stability_label.label_settings.font_color = Color(0.606, 0.0, 0.0, 1.0)
			
		if Events.prestige == 1:
			tier_empire1.visible = true
			tier_empire2.visible = false
			tier_empire3.visible = false
			tier_empire4.visible = false
			tier_empire5.visible = false
		elif Events.prestige == 2:
			tier_empire1.visible = false
			tier_empire2.visible = true
			tier_empire3.visible = false
			tier_empire4.visible = false
			tier_empire5.visible = false
		elif Events.prestige == 3:
			tier_empire1.visible = false
			tier_empire2.visible = false
			tier_empire3.visible = true
			tier_empire4.visible = false
			tier_empire5.visible = false
		elif Events.prestige == 4:
			tier_empire1.visible = false
			tier_empire2.visible = false
			tier_empire3.visible = false
			tier_empire4.visible = true
			tier_empire5.visible = false
		elif Events.prestige >= 5:
			tier_empire1.visible = false
			tier_empire2.visible = false
			tier_empire3.visible = false
			tier_empire4.visible = false
			tier_empire5.visible = true
			
		if Events.treasury >= Events.prestige_cost and Events.stability >= 75:
			var button: Button = nav_buttons["prestige"]
			var style: StyleBoxFlat = button.get_theme_stylebox("normal")
			var style2: StyleBoxFlat = button.get_theme_stylebox("pressed")
			var style3: StyleBoxFlat = button.get_theme_stylebox("hover")
			style.set_border_width_all(3)
			style.border_color = Color(1.0, 0.347, 0.28, 1.0)
			style2.set_border_width_all(3)
			style2.border_color = Color(1.0, 0.347, 0.28, 1.0)
			style3.set_border_width_all(3)
			style3.border_color = Color(1.0, 0.347, 0.28, 1.0)
			
		if Events.tree_research_started == false:
			tree_progress_ov.value = 0.0
			
		for id in tree_buttons:
			var btn: Button = tree_buttons[id]
			if Events.unlocked_tree.has(id):
				btn.text = "researched"
				btn.disabled = true
			elif Events.tree_research_started == true and Events.researching_tree_id == id:
				btn.text = "researching..."
				btn.disabled = true
			else:
				btn.text = "research"
				btn.disabled = false
				
		if Events.tree_research_started == true:
			var data: Dictionary = Events.trees.get(Events.researching_tree_id, {})
			open_tree.text = str(data.get("name", Events.researching_tree_id))
		else:
			open_tree.text = "empire's focus"
				
		if Events.treasury < Events.prestige_cost or Events.stability < 75.0:
			rebirth_button.text = "not enough"
			rebirth_button.disabled = true
		else:
			rebirth_button.text = "prestige now"
			rebirth_button.disabled = false
			
		if Events.can_convert() == false:
			produce_button.disabled = true
			produce_button.text = "not enough"
		else:
			produce_button.disabled = false
			produce_button.text = "produce"
			
		if Events.treasury <= 0.0:
			recruit_button.disabled = true
			recruit_button.text = "not enough"
		else:
			recruit_button.disabled = false
			recruit_button.text = "recruit \n$" + Events.format_number(Events.get_military_cost())
			
		overview_circle.visible = not Events.tree_research_started
		cancel_tree_research.visible = Events.tree_research_started
		check_milestones()
		sync_focused_milestone()
		sync_law_advisor_slot()
		sync_tax_buttons()
		sync_military_buttons()
		sync_government_buttons()
		sync_work_mode_ui()
		set_internal_label()
		apply_resources()
		
# WORK LOGIC
func on_work_pressed() -> void:
	match Events.current_work_mode:
		Events.work_mode.work:
			selfwork()
		Events.work_mode.accelerate_research:
			accelerate_research()
		Events.work_mode.military_drill:
			military_drill()
		Events.work_mode.political_rally:
			political_rally()

func apply_cam_shake() -> void:
	match current_combo:
		1:
			Events.camera_shake_triggered.emit(0.20)
		2:
			Events.camera_shake_triggered.emit(0.22)
		3:
			Events.camera_shake_triggered.emit(0.28)
		4:
			Events.camera_shake_triggered.emit(0.30)
		
func selfwork() -> void:
	if Events.game_running == true:
		combo_selfwork()
		play_sfx(pickaxe_sfx)
		swing_pickaxe()
		spawn_pickaxe_particles()
		Events.register_work_production()
		apply_cam_shake()
		
		var tween: Tween = create_tween()
		tween.tween_property(work_button, "scale", Vector2(1.5, 1.5), 0.05)
		tween.tween_property(work_button, "scale", Vector2(1., 1), 0.1)
		
		var total_gained: float = 0.0
		Events.selfwork_stone_durability -= Events.get_efficiency()
		stone_dur.value = Events.selfwork_stone_durability
		Events.work_count += 1
		if Events.work_count >= 10:
			Events.work_count = 0
			Events.production_specialization += 1.0
		if Events.selfwork_stone_durability <= 0.0:
			Events.selfwork_stone_durability = 5.0
			stone_dur.value = Events.selfwork_stone_durability
			if randf() <= Events.get_hitchance() + hit_chance_miss:
				hit_chance_miss = 0.0
				total_gained = Events.get_cps() * current_combo
				Events.treasury += total_gained
				spawn_floating_income(total_gained)
				Events.selfwork_hit = true
				spawn_floating_label()
			else:
				hit_chance_miss += 0.05
				total_gained = Events.get_cps() * current_combo * 0.1
				Events.treasury += total_gained
				spawn_floating_income(total_gained)
				Events.selfwork_hit = false
				spawn_floating_label()
		Events.selfwork_hit = false
		refresh_all_ui()
		Savemanager.save_g()

func combo_selfwork() -> void:
	combo_selfwork_cd = 0.5
	current_combo += 1
	if current_combo > 4:
		current_combo = 4
	combo_label.text = str(current_combo) + "x"
	combo_progress.value = combo_selfwork_cd

func swing_pickaxe() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(pickaxe, "rotation_degrees", -68.5, 0.05)
	tween.tween_property(pickaxe, "rotation_degrees", 0, 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
func spawn_pickaxe_particles() -> void:
	var dup: CPUParticles2D = pickaxe_particles.duplicate()
	pickaxe_particles.get_parent().add_child(dup)
	dup.emitting = true
	await get_tree().create_timer(1.0).timeout
	dup.queue_free()
		
func accelerate_research() -> void:
	if not Events.tree_research_started:
		return
	var tweena: Tween = create_tween()
	tweena.tween_property(work_button, "scale", Vector2(1.5, 1.5), 0.05)
	tweena.tween_property(work_button, "scale", Vector2(1., 1), 0.1)
	Events.accelerate_research(0.1)
	tree_progress_ov.value = Events.tree_research_time
	squishy_empire()
	spawn_floating_empire("research time +1%")
	refresh_all_ui()
	
func squishy_empire() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(whole_empire, "scale", Vector2(1.1, 0.8), 0.1)
	tween.tween_property(whole_empire, "scale", Vector2(0.8, 1.1), 0.1)
	tween.tween_property(whole_empire, "scale", Vector2.ONE, 0.1)
	
func military_drill() -> void:
	var tweena: Tween = create_tween()
	tweena.tween_property(work_button, "scale", Vector2(1.5, 1.5), 0.05)
	tweena.tween_property(work_button, "scale", Vector2(1., 1), 0.1)
	Events.military_drill(10.0)
	squishy_empire()
	spawn_floating_empire("military size +10")
	refresh_all_ui()
	
func political_rally() -> void:
	var tweena: Tween = create_tween()
	tweena.tween_property(work_button, "scale", Vector2(1.5, 1.5), 0.05)
	tweena.tween_property(work_button, "scale", Vector2(1., 1), 0.1)
	Events.political_rally(0.05)
	squishy_empire()
	spawn_floating_empire("political power +0.05")
	refresh_all_ui()

# SETUP LOGIC
func setup_nav_buttons() -> void:
	for key in nav_buttons:
		var btn: Button = nav_buttons[key]
		btn.toggle_mode = true
		btn.pressed.connect(toggle_panel.bind(key))
	sync_nav_buttons()
	
func setup_military_buttons() -> void:
	var lvls = [Events.military_level.low, Events.military_level.medium, Events.military_level.high]
	for a in range(military_buttons.size()):
		var btn: Button = military_buttons[a]
		var lvl: Events.military_level = lvls[a]
		btn.toggle_mode = true
		btn.pressed.connect(func() -> void:
			Events.set_military_level(lvl)
			sync_military_buttons()
			)
	sync_military_buttons()
	
func setup_tax_buttos() -> void:
	var lvls = [Events.tax_level.low, Events.tax_level.medium, Events.tax_level.high]
	for a in range(tax_buttons.size()):
		var btn: Button = tax_buttons[a]
		var lvl: Events.tax_level = lvls[a]
		btn.toggle_mode = true
		btn.pressed.connect(func() -> void:
			Events.set_tax_level(lvl)
			sync_tax_buttons()
			)
	sync_tax_buttons()
	
func setup_government_buttons() -> void:
	var lvls = [Events.governemnt_level.low, Events.governemnt_level.medium, Events.governemnt_level.high]
	for a in range(government_buttons.size()):
		var btn: Button = government_buttons[a]
		var lvl: Events.governemnt_level = lvls[a]
		btn.toggle_mode = true
		btn.pressed.connect(func() -> void:
			Events.set_government_level(lvl)
			sync_government_buttons()
			)
	sync_government_buttons()
	
func setup_change_buttons() -> void:
	var modes = [
		Events.work_mode.work,
		Events.work_mode.accelerate_research,
		Events.work_mode.military_drill,
		Events.work_mode.political_rally
	]
	for a in range(change_buttons.size()):
		var btn: Button = change_buttons[a]
		var mode: Events.work_mode = modes[a]
		btn.toggle_mode = true
		btn.pressed.connect(func() -> void:
			Events.set_work_mode(mode)
			change_panel.visible = false
			)
	sync_work_mode_ui()
	
# SYNC LOGIC
func sync_nav_buttons() -> void:
	for key in nav_buttons:
		var btn: Button = nav_buttons[key]
		btn.set_pressed_no_signal(key == active_panel)
		
func sync_tax_buttons() -> void:
	var lvls = [Events.tax_level.low, Events.tax_level.medium, Events.tax_level.high]
	var name: Array[String] = ["low", "medium", "high"]
	
	for a in range(tax_buttons.size()):
		var btn: Button = tax_buttons[a]
		var is_active: bool = (lvls[a] == Events.current_tax)
		var is_adj: bool = (absi(lvls[a] - Events.current_tax) == 1)
		btn.set_pressed_no_signal(is_active)
		btn.disabled = is_active
		
		if is_active == true:
			btn.text = name[a]
		elif is_adj == false:
			btn.text = name[a] + "🔒"
		else: 
			btn.text = name[a]

func sync_military_buttons() -> void:
	var lvls = [Events.military_level.low, Events.military_level.medium, Events.military_level.high]
	var name: Array[String] = ["low", "medium", "high"]
	
	for a in range(military_buttons.size()):
		var btn: Button = military_buttons[a]
		var is_active = (lvls[a] == Events.current_military)
		var is_adj: bool = (absi(lvls[a] - Events.current_military) == 1)
		btn.set_pressed_no_signal(is_active)
		btn.disabled = is_active
		
		if is_active == true:
			btn.text = name[a]
		elif is_adj == false:
			btn.text = name[a] + "🔒"
		else: 
			btn.text = name[a]
			
func sync_government_buttons() -> void:
	var lvls = [Events.governemnt_level.low, Events.governemnt_level.medium, Events.governemnt_level.high]
	var name: Array[String] = ["low", "medium", "high"]
	
	for a in range(government_buttons.size()):
		var btn: Button = government_buttons[a]
		var is_active = (lvls[a] == Events.current_government)
		var is_adj: bool = (absi(lvls[a] - Events.current_government) == 1)
		btn.set_pressed_no_signal(is_active)
		btn.disabled = is_active
		
		if is_active == true:
			btn.text = name[a]
		elif is_adj == false:
			btn.text = name[a] + "🔒"
		else: 
			btn.text = name[a]

func sync_law_advisor_slot() -> void:
	for a in range(law_advisor_slot.size()):
		var slot: Button = law_advisor_slot[a]
		var info: Label = advisor_info[a]
		if a < Events.hired_advisors.size():
			var ad_id: String = Events.hired_advisors[a]
			var data: Dictionary = Events.advisors.get(ad_id, {})
			var ad_name: String = str(data.get("name", ad_id))
			var ad_type: String = str(data.get("type", ad_id))
			slot.text = "fire"
			slot.disabled = false
			info.text = ad_name + "\n" + ad_type
		else:
			slot.text = "vacant"
			slot.disabled = true
			info.text = ""
			
func sync_focused_milestone() -> void:
	var id: String = current_focus
	if id == "":
		s_milestone_label.text = "no focus yet"
		s_progress.value = 0.0
	else:
		var m: Dictionary = Events.milestones[id]
		var type: String = str(m.get("type"))
		var target: float = float(m.get("target", 0.0))
		var ips: float = Events.get_ips()
		s_milestone_label.text = str(m.get("title", id))
		s_progress.max_value = target
		if type == "treasury":
			s_progress.value = minf(Events.treasury, target)
		elif type == "ips":
			s_progress.value = minf(ips, target)
		elif type == "stability":
			s_progress.value = minf(Events.stability, target)
	for m_id in milestone_cards:
		var fbtn = milestone_cards[m_id]["focus"]
		var is_focused = (m_id == id)
		fbtn.text = "focused" if is_focused else "focus"
		fbtn.disabled = Events.is_milestone_claimed(m_id)
		
func sync_work_mode_ui() -> void:
	var modes = [
		Events.work_mode.work,
		Events.work_mode.accelerate_research,
		Events.work_mode.military_drill,
		Events.work_mode.political_rally
	]
	for a in range(change_buttons.size()):
		var btn: Button = change_buttons[a]
		var is_active: bool = (modes[a] == Events.current_work_mode)
		btn.set_pressed_no_signal(is_active)
		btn.disabled = is_active
		
	match Events.current_work_mode:
		Events.work_mode.work:
			work_button.text = "work"
			work_button.disabled = false
		Events.work_mode.accelerate_research:
			if Events.tree_research_started:
				work_button.text = "accelerate"
				work_button.disabled = false
			else:
				work_button.text = "no research"
				work_button.disabled = true
		Events.work_mode.military_drill:
			work_button.text = "drill"
			work_button.disabled = false
		Events.work_mode.political_rally:
			work_button.text = "rally"
			work_button.disabled = false
		
# PANEL LOGIC
func toggle_panel(key: String) -> void:
	if active_panel == key:
		active_panel = ""
	else:
		active_panel = key
		
	for k in panels:
		var p: Panel = panels[k]
		if k == active_panel:
			show_panel(p)
		else:
			hide_panel(p)
	sync_nav_buttons()
	
# FLOATING LOGIC
func spawn_floating_income(type: float) -> void:
	var dup: Label = effect_label.duplicate()
	effect_label.get_parent().add_child(dup)
	dup.text = "+$" + str(type)
	var tween: Tween = create_tween()
	var tween_opa: Tween = create_tween()
	tween.tween_property(dup, "position:y", 200, 3.0)
	tween_opa.tween_property(dup, "modulate:a", 0.0, 3.0)
	await tween.finished
	dup.queue_free()
		
func spawn_floating_label() -> void:
	var dup: Label = stone_label.duplicate()
	stone_label.get_parent().add_child(dup)
	dup.position = Vector2(randi_range(250, 300), randi_range(540, 580))
	
	if dup.label_settings:
		dup.label_settings = dup.label_settings.duplicate()
		if Events.selfwork_hit == true:
			dup.text = "hit"
			dup.label_settings.font_color = Color(0.0, 0.413, 0.0, 1.0)
			play_sfx(coins_sfx)
		elif Events.selfwork_hit == false:
			dup.text = "miss"
			dup.label_settings.font_color = Color(0.606, 0.0, 0.0, 1.0)
	var tween: Tween = create_tween()
	var tween_opa: Tween = create_tween()
	tween.tween_property(dup, "position:y", 300, 3.0)
	tween_opa.tween_property(dup, "modulate:a", 0.0, 3.0)
	await tween.finished
	dup.queue_free()
	
func spawn_floating_empire(type: String) -> void:
	var dup: Label = empire_floating.duplicate()
	empire_floating.get_parent().add_child(dup)
	dup.text = type
	dup.position.x = randi_range(140, 180)
	var tween: Tween = create_tween()
	var tween_opa: Tween = create_tween()
	tween.tween_property(dup, "position:y", 150, 2.0)
	tween_opa.tween_property(dup, "modulate:a", 0.0, 2.0)
	await tween.finished
	dup.queue_free()
	
# INCIDENTS LOGIC
func trigger_incident_ui() -> void:
	if Events.game_running == true:
		pause_button.text = "⏸"
	elif Events.game_running == false:
		pause_button.text = "▶ \n paused"

	var picked_id: int = Events.pick_random_incidents()
	var data: Dictionary = Events.pick_indidents(picked_id)
	incidents_label.text = str(data.get("text", ""))
	var opts: Array = data.get("options", [])
	for a in range (option_buttons.size()):
		var has_opt: bool = a < opts.size() and str(opts[a]) != ""
		option_buttons[a].visible = has_opt
		if has_opt:
			var opt: Dictionary = opts[a]
			option_buttons[a].text = str(opt.get("label", ""))
	incidents_ui.visible = true
	Events.game_running = false
		
func option_triggered(choice: int) -> void:
	if Events.game_running == false:
		pause_button.text = "⏸"
	elif Events.game_running == true:
		pause_button.text = "▶ \n paused"
	
	Events.apply_incident_effects(choice)
	incidents_ui.visible = false
	incidents_cd = 0.0
	Events.game_running = true
	refresh_all_ui()
		
# OVERVIEW LOGIC
func stabilize() -> void:
	if Events.stability < 50 and Events.treasury >= stabilize_cost and stabilize_cd <= 0.0 and Events.treasury >= 5.0:
		stabilize_cd = 10.0
		stabilize_button.disabled = true
		Events.treasury -= stabilize_cost
		Events.stability = 51
		refresh_all_ui()
		
# MILESTONE LOGIC
func dynamic_miletstone_ui() -> void:
	for id in milestone_cards:
		var card: Control = milestone_cards[id].get("root")
		if is_instance_valid(card):
			card.queue_free()
	milestone_cards.clear()
	
	for id in Events.milestones:
		var data: Dictionary = Events.milestones[id]
		var card: Control = milestone_template.duplicate()
		card.name = str(id)
		card.visible = true
		milestone_list.add_child(card)
		
		var title_label: Label = card.get_node("MilestoneLabel")
		var reward_label: Label = card.get_node("RewardsLabel")
		var claim_button: Button = card.get_node("ClaimButton")
		var focus_button: Button = card.get_node("FocusButton")
		
		var title: String = str(data.get("title", id))
		var reward: float = float(data.get("rewards", 0.0))
		
		title_label.text = title
		reward_label.text = "Rewards: $" + str(reward)
		
		claim_button.pressed.connect(Events.claim_milestone.bind(id))
		focus_button.pressed.connect(set_focused_milestone.bind(id))
		milestone_cards[id] = {
			"root": card,
			"btn": claim_button,
			"focus": focus_button
		}

func check_milestones() -> void:
	var count: int = Events.get_claimable_notification()
	milestone_circle.visible = count > 0
	milestone_circle_label.text = str(count)
	
	for id in milestone_cards:
		var card: Dictionary = milestone_cards[id]
		
		var btn: Button = card["btn"]
		if Events.is_milestone_claimed(id):
			btn.text = "claimed"
			btn.disabled = true
		elif Events.can_claim_milestone(id):
			btn.text = "claim"
			btn.disabled = false
		else:
			btn.text = "not yet"
			btn.disabled = true
			
func set_focused_milestone(id: String) -> void:
	current_focus = id
	sync_focused_milestone()
		
func get_milestone_progress(id: String) -> float:
	var m: Dictionary = Events.milestones.get(id, {})
	var target = float(m.get("target", 0.0))
	var ips: float = Events.get_ips()
	if target <= 0.0:
		return 0.0
	match str(m.get("type", "")):
		"treasury":
			return Events.treasury / target
		"ips":
			return ips / target
		"stability":
			return Events.stability / target
	return 0.0
	
# OFFLINE LOGIC
func offline_popup() -> void:
	if Events.pending_offline_gain <= 0:
		return
	var time: int = int(Events.pending_offline / 60.0)
	var hours: int = time / 60
	var mins: int = time % 60
	var text: String = ""
	if hours > 0:
		text = str(hours) + "h " + str(mins) + "m"
	else:
		text = str(mins) + "m"
	
	offline_panel.visible = true
	time_offline_label.text = "not playing game for " + text
	acumulated_label.text = "you got $" + str(Events.pending_offline_gain)
	Events.pending_offline = 0
	Events.pending_offline_gain = 0

# WINLOSE LOGIC
func check_winlose() -> void:
	if Events.stability <= 0.0:
		Events.stability = 0.0
		Events.game_running = false
		game_lose = true
		winlose_label.text = "You lose"
		winlose_panel.visible = true
		refresh_all_ui()
	if Events.prestige >= 5.0:
		Events.game_running = false
		game_lose = true
		winlose_label.text = "You win"
		winlose_panel.visible = true
		refresh_all_ui()

func restart() -> void:
	if game_lose == true:
		Events.reset_the_whole_game()
		get_tree().reload_current_scene()

# PAUSE LOGIC
func play_pause() -> void:
	if incidents_cd > 0.0:
		if Events.game_running == true:
			pause_button.text = "▶"
			Events.game_running = false
		elif Events.game_running == false:
			pause_button.text = "⏸"
			Events.game_running = true
			
# FOCUS TREE LOGIC
func on_tree_input(event: InputEvent) -> void:
	print(event)
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			zoom_at(1.1, event.position)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			zoom_at(1.0 / 1.1, event.position)
		elif event.button_index == MOUSE_BUTTON_MIDDLE or event.button_index == MOUSE_BUTTON_RIGHT:
			is_panning = event.pressed
			last_mouse_pos = event.position
	elif event is InputEventMouseMotion and is_panning:
		tree_canvas.position += event.position - last_mouse_pos
		last_mouse_pos = event.position
			
func zoom_at(fr: float, anchor: Vector2) -> void:
	var old: float = tree_zoom_level
	tree_zoom_level = clampf(tree_zoom_level * fr, min_zoom, max_zoom)
	var ratio: float = tree_zoom_level / old
	tree_canvas.scale = Vector2.ONE * tree_zoom_level
	tree_canvas.position = anchor - (anchor - tree_canvas.position) * ratio
	
func build_tree_lines() -> void:
	for a in tree_lines.get_children():
		a.queue_free()
		
	for id in Events.trees:
		if not tree_buttons.has(id):
			continue
		var child_btn: Button = tree_buttons[id]
		var req: Array = Events.trees[id].get("requires", [])
		
		for req_id in req:
			if not tree_buttons.has(req_id):
				continue
			var parent_btn: Button = tree_buttons[req_id]
			
			var line: Line2D = Line2D.new()
			line.width = 2.0
			line.default_color = Color.BLACK
			
			var start: Vector2 = parent_btn.position + Vector2(parent_btn.size.x * 0.5, parent_btn.size.y)
			var end: Vector2 = child_btn.position + Vector2(child_btn.size.x * 0.5, 0.0)
			var mid: float = (start.y + end.y) * 0.5
			
			line.add_point(start)
			line.add_point(Vector2(start.x, mid))
			line.add_point(Vector2(end.x, mid))
			line.add_point(end)
			
			tree_lines.add_child(line)
			
func open_tree_confirm(id: String) -> void:
	if Events.tree_research_started or Events.unlocked_tree.has(id):
		return
	var data: Dictionary = Events.trees.get(id, {})
	
	selected_tree_id = id
	tree_confirm_title.text = str(data.get("name", id))
	tree_confirm_desc.text = str(data.get("desc", ""))
	tree_confirm_effect.text = str(data.get("effect", ""))
	
	var can_pick: bool = Events.can_choose_tree(id)
	tree_confirm_research.disabled = can_pick == false
	tree_confirm_panel.visible = true
	
func close_tree_confirm() -> void:
	selected_tree_id = ""
	tree_confirm_panel.visible = false
	
func confirm_tree_research() -> void:
	if Events.choose_tree(selected_tree_id):
		close_tree_confirm()
		refresh_all_ui()
	
# UPGRADES LOGIC
func dynamic_upgrades_ui() -> void:
	for id in upgrades_cards:
		var card: Control = upgrades_cards[id].get("root")
		if is_instance_valid(card):
			card.queue_free()
	upgrades_cards.clear()
	
	for id in Events.upgrades:
		var data: Dictionary = Events.upgrades[id]
		var card: Control = upgrade_templates.duplicate()
		card.name = str(id)
		card.visible = true
		upgrade_lists.add_child(card)
		
		var title_label: Label = card.get_node("UpgradeLabel")
		var cost_label: Label = card.get_node("CostLabel")
		var qty_label: Label = card.get_node("QuantityLabel")
		var upgrade_button: Button = card.get_node("UpgradeButton")
		var bulk_edit: LineEdit = card.get_node("BulkEdit")
		var max_button: Button = card.get_node("MaxButton")
		
		var title: String = str(data.get("title", id))
		var cost: float = float(data.get("cost", 0.0))
		var qty: float = float(data.get("qty"))
		
		title_label.text = title
		cost_label.text = "Cost: $" + str(cost)
		qty_label.text = str(qty) + "x"
		
		upgrade_button.pressed.connect(func() -> void:
			var amount: int = get_bulk_amount(id)
			if Events.buy_upgrade_bulk(id, amount) > 0:
				play_sfx(upgrade_sfx)
			)
		max_button.pressed.connect(func() -> void:
			var max_mat: int = Events.get_max_upgrades(id)
			if max_mat > 0 and Events.buy_upgrade_bulk(id, max_mat) > 0:
				play_sfx(upgrade_sfx)
			)
			
		upgrades_cards[id] = {
			"root": card,
			"btn": upgrade_button,
			"qty": qty_label,
			"cost": cost_label,
			"bulk": bulk_edit,
			"maxbtn": max_button
		}

func get_bulk_amount(id: String) -> int:
	var bulk: LineEdit = upgrades_cards[id].get("bulk")
	if bulk == null:
		return 1
	var raw: String = bulk.text.strip_edges().to_lower()
	if not raw.is_valid_int():
		return 1
	var val: int = raw.to_int()
	return 1 if val <= 0 else val

# SOUNDS LOGIC
func play_sfx(sfx: AudioStream) -> void:
	var playback: AudioStreamPlaybackPolyphonic = asp.get_stream_playback()
	if playback:
		playback.play_stream(sfx)
		
func set_sfx_volume(value: float) -> void:
	AudioServer.set_bus_volume_db(sfx_bus, linear_to_db(value))
	
func set_bgm_volume(value: float) -> void:
	AudioServer.set_bus_volume_db(bgm_bus, linear_to_db(value))
	
# VISUALS LOGIC
func spawn_person() -> void:
	var g: int = people.get_child_count()
	if g < Events.population * 0.1:
		var dup: Node2D = person.duplicate()
		people.add_child(dup)
		dup.visible = true
		dup.position.x = randi_range(-50, 900)
		var tween: Tween = create_tween()
		tween.tween_property(dup, "modulate:a", 1.0, 1.0)
		tween.parallel().tween_property(dup, "position:x", randi_range(-50, 900), 25.0)
		tween.tween_property(dup, "modulate:a", 0.0, 1.0)
		tween.tween_callback(dup.queue_free)
		
func spawn_caravan() -> void:
	var r: int = randi_range(1, 5)
	if r == 1:
		return
	elif r == 2:
		return
	elif r == 3:
		return
	elif r == 4:
		return
	elif r == 5:
		var dup: Node2D = caravan.duplicate()
		var claim_btn: Button = dup.get_node_or_null("ClaimButton")
		var label: Label = dup.get_node_or_null("Label")
		people.add_child(dup)
		dup.visible = true
		dup.position.x = -50
		var tween: Tween = create_tween()
		tween.tween_property(dup, "modulate:a", 1.0, 1.0)
		tween.parallel().tween_property(label, "modulate:a", 1.0, 1.0)
		tween.parallel().tween_property(dup, "position:x", 870, 30.0)
		tween.tween_property(dup, "modulate:a", 0.0, 1.0)
		tween.tween_callback(dup.queue_free)
		
		claim_btn.pressed.connect(func() -> void:
			var prize: float = 20.0
			Events.treasury += prize
			spawn_floating_income(prize)
			refresh_all_ui()
			label.visible = false
			claim_btn.queue_free()
			)
		
func spawn_and_move_clouds() -> void:
	var r: int = randi_range(1, 5)
	if r == 1:
		return
	elif r == 2:
		return
	elif r == 3:
		return
	elif r == 4:
		return
	elif r == 5:
		var dup: Node2D = cloud.duplicate()
		clouds.add_child(dup)
		dup.position.y = randi_range(0, 100)
		dup.visible = true
		var tween: Tween = create_tween()
		tween.tween_property(dup, "modulate:a", 1.0, 1.0)
		tween.parallel().tween_property(dup, "position:x", 1100.0, randf_range(30.0, 60.0))
		tween.tween_property(dup, "modulate:a", 0.0, 1.0)
		tween.tween_callback(dup.queue_free)
		
func sway_trees() -> void:
	for tree: Node2D in trees.get_children():
		var leaf: Node2D = tree.get_node_or_null("Leaf")
		var tween: Tween = create_tween().set_loops()
		tween.tween_property(leaf, "rotation_degrees", randf_range(0.5, 3.5), randf_range(1.5, 3.0)).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		tween.tween_property(leaf, "rotation_degrees", randf_range(-0.5, -3.5), randf_range(1.5, 3.0)).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		
func wave_empire_flag() -> void:
	empire_flag.pivot_offset = Vector2(0.0, empire_flag.size.y * 0.5)
	var tween: Tween = create_tween().set_loops()
	tween.tween_property(empire_flag, "scale:x", randf_range(0.0, 0.88), randf_range(2.0, 5.0))
	tween.parallel().tween_property(empire_flag, "rotation_degrees", 4.0, randf_range(2.0, 5.0))
	tween.tween_property(empire_flag, "scale:x", 1.0, randf_range(2.0, 5.0))
	tween.parallel().tween_property(empire_flag, "rotation_degrees", 0.0, randf_range(2.0, 5.0))
		
# PRODUCTION LOGIC
func dynamic_production_ui() -> void:
	for id in production_buttons:
		var button: Button = production_buttons[id].get("root")
		if is_instance_valid(button):
			button.queue_free()
	production_buttons.clear()
		
	for id in Events.resources:
		var data: Dictionary = Events.resources[id]
		var button: Button = resource_template.duplicate()
		button.name = str(id)
		button.visible = true
		button.text = str(data.get("name", id))
		production_list.add_child(button)
		
		button.pressed.connect(func() -> void:
			ask_confirm("you sure? \n specialization and stuff will be resetted", func() -> void:
				Events.add_resource_to_prod(id)
				production_panel.visible = false
				apply_resources()
			)
		)
		production_buttons[id] = {
			"btn": button
		}
		
func apply_resources() -> void:
	if Events.resources.has(Events.added_resource):
		var reso: Dictionary = Events.resources[Events.added_resource]
		resource_label.text = str(reso.get("name", "")) + " " + str(Events.production_points) + "/100"
		specialization_label.text = "specialization: " + str(reso.get("name", "")) + " " + str(Events.production_specialization) + "%"
	else:
		resource_label.text = "none " + str( Events.production_points) + "/100"
		
# REBIRTH LOGIC
func dynamic_p_upgrades_ui() -> void:
	for id in p_upgrades_cards:
		var card: Control = p_upgrades_cards[id].get("root")
		if is_instance_valid(card):
			card.queue_free()
	p_upgrades_cards.clear()
	
	for id in Events.prestige_upgrades:
		var data: Dictionary = Events.prestige_upgrades[id]
		var card: Control = p_upgrade_templates.duplicate()
		card.name = str(id)
		card.visible = true
		p_upgrade_lists.add_child(card)
		
		var title_label: Label = card.get_node("UpgradeLabel")
		var cost_label: Label = card.get_node("CostLabel")
		var qty_label: Label = card.get_node("QuantityLabel")
		var upgrade_button: Button = card.get_node("UpgradeButton")
		
		var title: String = str(data.get("title", id))
		var cost: float = float(data.get("cost", 0.0))
		var qty: float = float(data.get("qty"))
		
		title_label.text = title
		cost_label.text = "Cost: " + str(cost) + " PP"
		qty_label.text = str(qty) + "x"
		
		upgrade_button.pressed.connect(func() -> void:
			if Events.buy_prestige_upgrade(id):
				play_sfx(upgrade_sfx)
			)
		p_upgrades_cards[id] = {
			"root": card,
			"btn": upgrade_button,
			"qty": qty_label,
			"cost": cost_label,
		}

# UI PANEL TWEEN
func show_panel(panel: Panel) -> void:
	panel.visible = true
	panel.pivot_offset = Vector2(panel.size.x * 0.5, 0.0)
	panel.scale = Vector2(0.95, 0.95)
	var tween: Tween = create_tween()
	tween.parallel().tween_property(panel, "scale", Vector2(1.0, 1.0), 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
func hide_panel(panel: Panel) -> void:
	var tween: Tween = create_tween()
	tween.parallel().tween_property(panel, "scale", Vector2(0.0, 0.0), 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_callback(func() -> void:
		panel.visible = false)

# ADVISOR LOGIC
func dynamic_advisor_ui() -> void:
	for id in advisor_cards:
		var card: Control = advisor_cards[id].get("root")
		if is_instance_valid(card):
			card.queue_free()
	advisor_cards.clear()
	
	for id in Events.advisors:
		var data: Dictionary = Events.advisors[id]
		var card: Control = advisor_template.duplicate()
		card.name = str(id)
		card.visible = true
		advisor_lists.add_child(card)
		
		var info_label: Label = card.get_node("InfoLabel")
		var hire_button: Button = card.get_node("HireButton")

		var ad_name: String = str(data.get("name", id))
		var ad_type: String = str(data.get("type", id))
		var cost: String = "Cost: $" + str(data.get("cost", id))
		var desc: String = str(data.get("desc", id))
		
		info_label.text = ad_name + "\n" + ad_type + "\n" + desc + "\n" + cost
		
		hire_button.pressed.connect(func() -> void:
			Events.hire_advisor(id)
			)
		advisor_cards[id] = {
			"root": card,
			"btn": hire_button,
			"info": info_label,
		}
		
func fire_advisor(button_index: int) -> void:
	if button_index >= Events.hired_advisors.size():
		return
	var ad_id: String = Events.hired_advisors[button_index]
	ask_confirm("you sure want to fire this guy?", Events.fire_advisor.bind(ad_id))
	
# MILITARY LOGIC
func recruit_military() -> void:
	if Events.treasury >= Events.get_military_cost():
		Events.treasury -= Events.get_military_cost()
		Events.military_size += 100.0
		Events.military_cost_base *= 1.2
	refresh_all_ui()
	
# REVOLT LOGIC
func trigger_revolt() -> void:
	var id: int = Events.get_revolt_id()
	Events.current_revolt_id = id
	var data: Dictionary = Events.revolt_data[id]
	revolt_label.text = str(data.get("text", ""))
	
	var opts: Array = data.get("options", [])
	for a in range(revolt_options.size()):
		var has_opt: bool = a < opts.size()
		revolt_options[a].visible = has_opt
		if has_opt == true:
			revolt_options[a].text = str(opts[a].get("label", ""))
			
	revolt_panel.visible = true
	Events.game_running = false
	
func r_option_triggered(choice: int) -> void:
	if Events.game_running == false:
		pause_button.text = "⏸"
	elif Events.game_running == true:
		pause_button.text = "▶"
	
	var opts: Array = Events.revolt_data[Events.current_revolt_id].get("options", [])
	var action: String = str(opts[choice].get("action", ""))
	revolt_panel.visible = false
	Events.current_revolt_id = 0
	if action == "battle":
		Events.game_running = true
		open_revolt_battle()
	if action == "lose":
		Events.game_running = false
		game_lose = true
		winlose_label.text = "You lose"
		winlose_panel.visible = true
	refresh_all_ui()
		
func open_revolt_battle() -> void:
	Events.start_revolt_battle()
	battle_progress.value = Events.revolt_battle_progress
	revolt_ongoing.visible = true

# COUP LOGIC
func trigger_coup() -> void:
	var id: int = Events.get_coup_id()
	Events.current_coup_id = id
	var data: Dictionary = Events.coup_data[id]
	coup_label.text = str(data.get("text", ""))
	
	var opts: Array = data.get("options", [])
	for a in range(coup_options.size()):
		var has_opt: bool = a < opts.size()
		coup_options[a].visible = has_opt
		if has_opt == true:
			coup_options[a].text = str(opts[a].get("label", ""))
			
	coup_panel.visible = true
	Events.game_running = false
	
func c_option_triggered(choice: int) -> void:
	if Events.game_running == false:
		pause_button.text = "⏸"
	elif Events.game_running == true:
		pause_button.text = "▶"
	
	var opts: Array = Events.coup_data[Events.current_coup_id].get("options", [])
	var action: String = str(opts[choice].get("action", ""))
	coup_panel.visible = false
	Events.current_coup_id = 0
	if action == "pay":
		Events.game_running = true
		Events.current_military = Events.military_level.medium
		coup_panel.visible = false
	if action == "lose":
		Events.game_running = false
		game_lose = true
		winlose_label.text = "You lose"
		winlose_panel.visible = true
	refresh_all_ui()

# IMPEACHMENT LOGIC
func trigger_impeachment() -> void:
	var id: int = Events.get_impeach_id()
	Events.current_impeach_id = id
	var data: Dictionary = Events.impeach_data[id]
	impeach_label.text = str(data.get("text", ""))
	
	var opts: Array = data.get("options", [])
	for a in range(impeach_options.size()):
		var has_opt: bool = a < opts.size()
		impeach_options[a].visible = has_opt
		if has_opt == true:
			impeach_options[a].text = str(opts[a].get("label", ""))
			
	impeach_panel.visible = true
	Events.game_running = false
	
func i_option_triggered(choice: int) -> void:
	if Events.game_running == false:
		pause_button.text = "⏸"
	elif Events.game_running == true:
		pause_button.text = "▶"
	
	var opts: Array = Events.impeach_data[Events.current_impeach_id].get("options", [])
	var action: String = str(opts[choice].get("action", ""))
	impeach_panel.visible = false
	Events.current_impeach_id = 0
	if action == "pay":
		Events.game_running = true
		Events.current_government = Events.governemnt_level.medium
		impeach_panel.visible = false
	if action == "lose":
		Events.game_running = false
		game_lose = true
		winlose_label.text = "You lose"
		winlose_panel.visible = true
	refresh_all_ui()

# INTERNAL LOGIC
func set_internal_label() -> void:
	var id: Array[int] = Events.get_internal_id()
	var texts: Array[String] = []
	if id.has(2) or id.has(3) or id.has(4):
		internal_circle.visible = true
	else:
		internal_circle.visible = false
	for text in id:
		var data: Dictionary = Events.internal_data[text]
		texts.append(str(data.get("text", "")))
	internal_info_label.text = "\n".join(texts)
	
# CONFIRM LOGIC
func ask_confirm(msg: String, action: Callable) -> void:
	confirm_action = action
	confirm_label.text = msg
	confirm_panel.visible = true
	
func close_confirm() -> void:
	confirm_action = Callable()
	confirm_panel.visible = false
	
func ok_confirm() -> void:
	var action: Callable = confirm_action
	close_confirm()
	if action.is_valid():
		action.call()
		
# NEWS LOGIC
func next_news() -> void:
	var id: int = Events.get_news_id()
	var data: Dictionary = Events.news_data[id]
	news_label.text = str(data.get("text", ""))
	news_label.reset_size()
	news_label.position.x = news_panel.size.x
