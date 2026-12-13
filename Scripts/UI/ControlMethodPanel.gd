class_name ControlMethodPanel
extends PanelContainer

const LERP_RATE:float = 12.0

@export var button_key:ActionSnailyButton
@export var button_con:ActionSnailyButton
@export var button_km:ActionSnailyButton

var menu:MainMenu
var panel_up:bool = false

signal on_method_selected


func _ready() -> void:
	modulate.a = 0.0
	position = Vector2(200 - (size.x * 0.5), 240)
	_set_buttons_can_focus(false)


func _process(delta: float) -> void:
	position.y = lerpf(
		position.y,
		120.0 - (size.y * 0.5) if panel_up else 240.0,
		LERP_RATE * delta
	)
	modulate.a = lerpf(
		modulate.a,
		1.0 if panel_up else 0.0,
		LERP_RATE * delta
	)


func show_panel() -> void:
	menu.control_panel_active = true
	panel_up = true
	_set_buttons_can_focus(true)
	button_key.grab_focus()


func hide_panel() -> void:
	panel_up = false
	_set_buttons_can_focus(false)
	Statics.save_general()
	on_method_selected.emit()


func _set_buttons_can_focus(state:bool) -> void:
	button_key.can_focus = state
	button_con.can_focus = state
	button_km.can_focus = state


func _on_key_pressed(_value:Variant) -> void:
	ProjectSettings.set_setting("game/control/control_method", 0)
	hide_panel()


func _on_con_pressed(_value:Variant) -> void:
	ProjectSettings.set_setting("game/control/control_method", 1)
	hide_panel()


func _on_km_pressed(_value:Variant) -> void:
	ProjectSettings.set_setting("game/control/control_method", 2)
	hide_panel()
