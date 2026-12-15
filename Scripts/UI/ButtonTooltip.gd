# Copyright 2026 CE-Studio: AGPL-3.0-only
class_name ButtonTooltip
extends PanelContainer


const FADE_SPEED:float = 4.5
const POS_BUFFER:float = 4.0

var raw_tooltip:String
var split_tooltips:PackedStringArray
var button:SnailyButton
var menu_pos:float = 0.0

@export var text:SnailyText


func setup(_button:SnailyButton) -> void:
	button = _button
	modulate.a = 0.0
	if button.parent_layer:
		menu_pos = button.parent_layer.menu.position.y
	raw_tooltip = button.tooltip
	split_tooltips = raw_tooltip.split("|")


func _process(delta: float) -> void:
	if button:
		modulate.a += FADE_SPEED * delta * (1.0 if button.has_focus() else -1.0)
		modulate.a = clampf(modulate.a, 0.0, 1.0)
		if button.has_focus():
			update_position()
		size = Vector2.ZERO


func set_tooltip_to(new_text:String = raw_tooltip) -> void:
	text.set_snaily_text(new_text)
	set_deferred("size", text.size)
	update_position()


func set_tooltip_to_cycled_option(option_id:int) -> void:
	if option_id < 0: option_id = 0
	option_id %= split_tooltips.size() - 1
	set_tooltip_to(split_tooltips[0] + "\n\n" + split_tooltips[option_id + 1])


func update_position() -> void:
	position.x = (button.size.x * 0.5) - (size.x * 0.5)
	if (button.global_position.y + (button.size.y * 0.5)) >= menu_pos + 120.0:
		position.y = -size.y - POS_BUFFER
	else:
		position.y = button.size.y + POS_BUFFER
	position += button.global_position
