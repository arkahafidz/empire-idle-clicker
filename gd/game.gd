extends CanvasLayer

@onready var work_button: Button = $WorkUI/WorkButton
@onready var cps_label: Label = $WorkUI/CPSLabel
@onready var treasury_label: Label = $StatsUI/TreasuryLabel
@onready var income_ps_label: Label = $StatsUI/IncomePSLabel
@onready var rebirth_label_stats: Label = $StatsUI/RebirthLabel
@onready var effect_label: Label = $StatsUI/EffectLabel
@onready var pickaxe: Label = $Pickaxe
@onready var pickaxe_particles: CPUParticles2D = $CPUParticles2D

func _ready() -> void:
	work_button.pressed.connect(selfwork)

func selfwork() -> void:
	var cps = Events.get_cps()
	Events.treasury += cps
	swing_pickaxe()
	spawn_pickaxe_particles()

func swing_pickaxe() -> void:
	var tween = create_tween()
	tween.tween_property(pickaxe, "rotation_degrees", -68.5, 0.05)
	tween.tween_property(pickaxe, "rotation_degrees", 0, 0.10)
	
func spawn_pickaxe_particles() -> void:
	var dup = pickaxe_particles.duplicate()
	pickaxe_particles.get_parent().add_child(dup)
	dup.emitting = true
	await get_tree().create_timer(1.0).timeout
	dup.queue_free()
