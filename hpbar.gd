extends Control
@onready var hp_bar = $HPBar
@onready var hp_ghost = $HPGhost
@export var ghost_delay = 0.25
@export var ghost_time = 0.45


var hp = 100.0
var max_hp = 100.0
var tween


func _ready():
	hp_bar.max_value = 100
	hp_ghost.max_value = 100
	set_hp(hp, max_hp)
	
	
func set_hp(value, max_value):
	if max_value <= 0:
		return
	hp = clamp(value, 0, max_value)
	max_hp = max_value
	var percent = (hp / max_hp) * 100
	hp_bar.value = percent
	update_ghost(percent)
	
	
func update_ghost(percent):
	if tween:
		tween.kill()
	
	if percent >= hp_ghost.value:
		hp_ghost.value = percent
		return
	
	tween = create_tween()
	tween.tween_interval(ghost_delay)
	tween.tween_property(hp_ghost, "value", percent, ghost_time)
	
	
# Q to test
func _unhandled_input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_Q:
			set_hp(hp - 20, max_hp)
