# Copyright 2026 CE-Studio: AGPL-3.0-only
class_name PauseLayer
extends Node2D


#region Variables
const MENU:PackedScene = preload("uid://c84sydpddlb6c")
const SUBSCREEN:PackedScene = preload("uid://dpfe8sxp7e2kp")
const DEBUG:PackedScene = preload("uid://c0jv4y1p8dri1")

var subscreen:Subscreen = null

## If [code]true[/code], will prevent any menu from being opened even when the player has control.
static var suppress_menuing:bool = false

@onready var cam:UICore = UICore.instance
@onready var game:GameCore = GameCore.instance
#endregion


func _physics_process(_delta: float) -> void:
	if not cam and UICore.instance:
		cam = UICore.instance
	if not game and GameCore.instance:
		game = GameCore.instance
	if suppress_menuing or get_tree().paused:
		return
	if SInput.input_just_pressed(SInput.Inputs.PAUSE):
		pause_fade_in()
		add_child(MENU.instantiate())
		cam.minimap.process_mode = Node.PROCESS_MODE_INHERIT
	if SInput.input_just_pressed(SInput.Inputs.MAP) and not Statics.is_in_boss_rush:
		pause_fade_in()
		subscreen = SUBSCREEN.instantiate()
		add_child(subscreen)
		subscreen.position = Vector2(0, 240)
	if SInput.input_just_pressed(SInput.Inputs.DEBUG):
		pause_no_fade()
		add_child(DEBUG.instantiate())


func pause_fade_in() -> void:
	get_tree().paused = true
	Statics.is_any_game_menu_open = true
	SInput.update_all_deadzones(SInput.MENU_DEADZONE)
	cam.color_cover.set_new_fade(cam.color_cover.modulate, Color(0.0, 0.0, 0.0, 0.6), 0.25)
	cam.popup_layer.visible = false
	cam.set_reticle_visibility(false)
	if subscreen:
		subscreen = null


func pause_no_fade() -> void:
	get_tree().paused = true
	Statics.is_any_game_menu_open = true
	SInput.update_all_deadzones(SInput.MENU_DEADZONE)
	cam.popup_layer.visible = false
	cam.set_reticle_visibility(false)
	if subscreen:
		subscreen = null


func unpause_fade_out() -> void:
	get_tree().paused = false
	Statics.is_any_game_menu_open = false
	SInput.update_all_deadzones()
	cam.color_cover.set_new_fade(cam.color_cover.modulate, Color(0.0, 0.0, 0.0, 0.0), 0.25)
	cam.popup_layer.visible = true
	cam.set_all_visibility_from_settings()
	cam.minimap.subscreen_mode = false
	cam.minimap.modulate = Color.WHITE
	cam.minimap.tick_minimap(0, false, true)
	cam.cam.set_cam_mode()
	cam.darkness_layer.update_col()
	cam.shake_setting = ProjectSettings.get_setting("game/visuals/screen_shake")
	game.current_room.set_environment_visibility()
	game.current_room.update_hint_layer_visibility()
	cam.set_reticle_visibility(SInput.active_con_mode == 2)
