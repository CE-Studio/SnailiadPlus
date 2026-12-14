# Copyright 2026 CE-Studio: AGPL-3.0-only
extends Node


#region Variables
enum Inputs {
	LEFT,
	RIGHT,
	UP,
	DOWN,
	JUMP,
	SHOOT,
	STRAFE,
	SPEAK,
	GRAVITY,
	PAUSE,
	MAP,
	WEAPON0,
	WEAPON1,
	WEAPON2,
	WEAPON3,
	AIM_L,
	AIM_R,
	AIM_U,
	AIM_D,
	DEBUG,
	UI_CLICK,
	UI_ACCEPT,
	UI_BACK,
	SKIP_TALKING,
	SHIELD,
}
const INPUT_PREFIXES:PackedStringArray = [ "key_", "con_", "km_" ]
const INPUT_SUFFIXES:PackedStringArray = [ "_pri", "_sec" ]

var input_strings:PackedStringArray = [
	"left", "right", "up", "down", "jump", "shoot", "strafe", "speak",
	"gravity", "pause", "map", "weapon0", "weapon1", "weapon2", "weapon3",
	"aimL", "aimR", "aimU", "aimD", "debug", "uiClick", "uiAccept", "uiBack",
	"skipTalking", "shield"
]

var input_tr_strings:PackedStringArray = [
	tr(&"Move left"), tr(&"Move right"), tr(&"Move up"), tr(&"Move down"), tr(&"Jump"),
	tr(&"Shoot"), tr(&"Strafe"), tr(&"Speak"), tr(&"Gravity jump"), tr(&"Open menu"),
	tr(&"Open map"), tr(&"Weapon 0"), tr(&"Weapon 1"), tr(&"Weapon 2"), tr(&"Weapon 3"),
	tr(&"Aim left"), tr(&"Aim right"), tr(&"Aim up"), tr(&"Aim down"), tr(&"Open debug menu"),
	tr(&"Menu click"), tr(&"Menu select"), tr(&"Menu return"), tr(&"Skip dialogue"),
	tr(&"Shield"),
]

#region Static icon variables
var icon_left:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.LEFT, cut_col)

var icon_right:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.RIGHT, cut_col)

var icon_up:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.UP, cut_col)

var icon_down:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.DOWN, cut_col)

var icon_jump:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.JUMP, cut_col)

var icon_shoot:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.SHOOT, cut_col)

var icon_strafe:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.STRAFE, cut_col)

var icon_speak:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.SPEAK, cut_col)

var icon_gravity:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.GRAVITY, cut_col)

var icon_pause:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.PAUSE, cut_col)

var icon_map:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.MAP, cut_col)

var icon_weapon0:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.WEAPON0, cut_col)

var icon_weapon1:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.WEAPON1, cut_col)

var icon_weapon2:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.WEAPON2, cut_col)

var icon_weapon3:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.WEAPON3, cut_col)

var icon_aiml:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.AIM_L, cut_col, 1)

var icon_aimr:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.AIM_R, cut_col, 1)

var icon_aimu:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.AIM_U, cut_col, 1)

var icon_aimd:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.AIM_D, cut_col, 1)

var icon_debug:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.DEBUG, cut_col)

var icon_uiclick:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.UI_CLICK, cut_col)

var icon_uiaccept:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.UI_ACCEPT, cut_col)

var icon_uiback:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.UI_BACK, cut_col)

var icon_skipdialogue:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.SKIP_TALKING, cut_col)

var icon_shield:String:
	set(_v): pass
	get(): return get_icon_as_bbcode(Inputs.SHIELD, cut_col)

var cut_col:String:
	set(_V): pass
	get(): return "Yellow"
#endregion

const INPUT_SLOTS:Array = [
	0b00001111, # Left
	0b00001111, # Right
	0b00001111, # Up
	0b00001111, # Down
	0b00001111, # Jump
	0b00001111, # Shoot
	0b00001111, # Strafe
	0b00001111, # Speak
	0b00001111, # Gravity
	0b00001010, # Pause
	0b00001010, # Map
	0b00001010, # Weapon 0
	0b00001010, # Weapon 1
	0b00001010, # Weapon 2
	0b00001010, # Weapon 3
	0b00000010, # Aim left
	0b00000010, # Aim right
	0b00000010, # Aim up
	0b00000010, # Aim down
	0b00001000, # Debug
	0b00001000, # UI click
	0b00001111, # UI accept
	0b00001111, # UI back
	0b00001111, # Skip dialogue
	0b00001111, # Shield
]

const CON_MAPPINGS:Array[Array] = [
	[ "FaceA", "FaceB", "FaceX", "FaceY", "XboxSel", "", "XboxStart" ],
	[ "FaceB", "FaceA", "FaceY", "FaceX", "NinSel", "", "NinStart" ],
	[ "PSX", "Circle", "Square", "Triangle", "PSSel", "", "PSStart" ],
	[ "FaceO", "FaceA", "FaceU", "FaceY", "Sel", "", "Start" ],
	[ "L3", "R3", "L1", "R1", "DpadUp", "DpadDown", "DpadLeft", "DpadRight" ]
]
const CON_TYPE_GENERAL:int = 7
const CON_TYPE_GENERAL_ARRAY:int = 4

const DEFAULTS:Array[Array] = [
	[ KEY_LEFT, KEY_A, Vector2i(0, -1), Vector2i(0, -1) ],
	[ KEY_RIGHT, KEY_D, Vector2i(0, 1), Vector2i(0, 1) ],
	[ KEY_UP, KEY_W, Vector2i(1, -1), Vector2i(1, -1) ],
	[ KEY_DOWN, KEY_S, Vector2i(1, 1), Vector2i(1, 1) ],
	[ KEY_Z, KEY_K, JOY_BUTTON_A, JOY_BUTTON_RIGHT_SHOULDER ],
	[ KEY_X, KEY_J, JOY_BUTTON_X, JOY_BUTTON_X ],
	[ KEY_C, KEY_H, JOY_BUTTON_B, JOY_BUTTON_B ],
	[ KEY_V, KEY_G, JOY_BUTTON_Y, JOY_BUTTON_Y ],
	[ KEY_SPACE, KEY_SPACE, JOY_BUTTON_LEFT_SHOULDER, JOY_BUTTON_LEFT_SHOULDER ],
	[ KEY_ESCAPE, KEY_ESCAPE, JOY_BUTTON_START, JOY_BUTTON_START ],
	[ KEY_M, KEY_M, JOY_BUTTON_BACK, JOY_BUTTON_BACK ],
	[ KEY_0, KEY_0, JOY_BUTTON_DPAD_LEFT, JOY_BUTTON_DPAD_LEFT ],
	[ KEY_1, KEY_1, JOY_BUTTON_DPAD_DOWN, JOY_BUTTON_DPAD_DOWN ],
	[ KEY_2, KEY_2, JOY_BUTTON_DPAD_UP, JOY_BUTTON_DPAD_UP ],
	[ KEY_3, KEY_3, JOY_BUTTON_DPAD_RIGHT, JOY_BUTTON_DPAD_RIGHT ],
	[ KEY_NONE, KEY_NONE, Vector2i(2, -1), Vector2i(2, -1) ],
	[ KEY_NONE, KEY_NONE, Vector2i(2, 1), Vector2i(2, 1) ],
	[ KEY_NONE, KEY_NONE, Vector2i(3, -1), Vector2i(3, -1) ],
	[ KEY_NONE, KEY_NONE, Vector2i(3, 1), Vector2i(3, 1) ],
	[ KEY_QUOTELEFT, KEY_QUOTELEFT, JOY_BUTTON_INVALID, JOY_BUTTON_INVALID ],
	[ KEY_NONE, KEY_NONE, JOY_BUTTON_INVALID, JOY_BUTTON_INVALID ],
	[ KEY_Z, KEY_ENTER, JOY_BUTTON_A, JOY_BUTTON_A ],
	[ KEY_X, KEY_ESCAPE, JOY_BUTTON_B, JOY_BUTTON_B ],
	[ KEY_Z, KEY_X, JOY_BUTTON_A, JOY_BUTTON_B ],
	[ KEY_SHIFT, KEY_SHIFT, Vector2i(4, 1), Vector2i(4, 1) ],
]
const DEFAULTS_KEYBOARD:Array[Array] = [
	[ KEY_LEFT, KEY_A ], # Left
	[ KEY_RIGHT, KEY_D ], # Right
	[ KEY_UP, KEY_W ], # Up
	[ KEY_DOWN, KEY_S ], # Down
	[ KEY_Z, KEY_K ], # Jump
	[ KEY_X, KEY_J ], # Shoot
	[ KEY_C, KEY_H ], # Strafe
	[ KEY_V, KEY_G ], # Speak
	[ KEY_SPACE, KEY_SPACE ], # Gravity
	[ KEY_ESCAPE, KEY_NONE ], # Pause
	[ KEY_M, KEY_NONE ], # Map
	[ KEY_0, KEY_NONE ], # Weapon 0
	[ KEY_1, KEY_NONE ], # Weapon 1
	[ KEY_2, KEY_NONE ], # Weapon 2
	[ KEY_3, KEY_NONE ], # Weapon 3
	[ KEY_NONE, KEY_NONE ], # Aim left
	[ KEY_NONE, KEY_NONE ], # Aim right
	[ KEY_NONE, KEY_NONE ], # Aim up
	[ KEY_NONE, KEY_NONE ], # Aim down
	[ KEY_QUOTELEFT, KEY_QUOTELEFT ], # Debug
	[ KEY_NONE, KEY_NONE ], # UI click
	[ KEY_Z, KEY_ENTER ], # UI accept
	[ KEY_X, KEY_ESCAPE ], # UI back
	[ KEY_Z, KEY_X ], # Skip dialogue
	[ KEY_SHIFT, KEY_SHIFT ], # Shield
]
const DEFAULTS_CONTROLLER:Array[Array] = [
	[ Vector2i(0, -1), JOY_BUTTON_INVALID ], # Left
	[ Vector2i(0, 1), JOY_BUTTON_INVALID ], # Right
	[ Vector2i(1, -1), JOY_BUTTON_INVALID ], # Up
	[ Vector2i(1, 1), JOY_BUTTON_INVALID ], # Down
	[ JOY_BUTTON_A, JOY_BUTTON_RIGHT_SHOULDER ], # Jump
	[ JOY_BUTTON_X, JOY_BUTTON_X ], # Shoot
	[ JOY_BUTTON_B, JOY_BUTTON_B ], # Strafe
	[ JOY_BUTTON_Y, JOY_BUTTON_Y ], # Speak
	[ JOY_BUTTON_LEFT_SHOULDER, JOY_BUTTON_LEFT_SHOULDER ], # Gravity
	[ JOY_BUTTON_START, JOY_BUTTON_INVALID ], # Pause
	[ JOY_BUTTON_BACK, JOY_BUTTON_INVALID ], # Map
	[ JOY_BUTTON_DPAD_LEFT, JOY_BUTTON_INVALID ], # Weapon 0
	[ JOY_BUTTON_DPAD_DOWN, JOY_BUTTON_INVALID ], # Weapon 1
	[ JOY_BUTTON_DPAD_UP, JOY_BUTTON_INVALID ], # Weapon 2
	[ JOY_BUTTON_DPAD_RIGHT, JOY_BUTTON_INVALID ], # Weapon 3
	[ Vector2i(2, -1), JOY_BUTTON_INVALID ], # Aim left
	[ Vector2i(2, 1), JOY_BUTTON_INVALID ], # Aim right
	[ Vector2i(3, -1), JOY_BUTTON_INVALID ], # Aim up
	[ Vector2i(3, 1), JOY_BUTTON_INVALID ], # Aim down
	[ JOY_BUTTON_INVALID, JOY_BUTTON_INVALID ], # Debug
	[ JOY_BUTTON_INVALID, JOY_BUTTON_INVALID ], # UI click
	[ JOY_BUTTON_A, JOY_BUTTON_A ], # UI accept
	[ JOY_BUTTON_B, JOY_BUTTON_B ], # UI back
	[ JOY_BUTTON_A, JOY_BUTTON_B ], # Skip dialogue
	[ Vector2i(4, 1), Vector2i(4, 1) ], # Shield
]
const DEFAULTS_KEYMOUSE:Array[Array] = [
	[ KEY_A, KEY_LEFT ], # Left
	[ KEY_D, KEY_RIGHT ], # Right
	[ KEY_W, KEY_UP ], # Up
	[ KEY_S, KEY_DOWN ], # Down
	[ KEY_SPACE, KEY_SPACE ], # Jump
	[ Vector2i(MOUSE_BUTTON_LEFT, 0), Vector2i(MOUSE_BUTTON_LEFT, 0) ], # Shoot
	[ Vector2i(MOUSE_BUTTON_RIGHT, 0), Vector2i(MOUSE_BUTTON_RIGHT, 0) ], # Strafe
	[ KEY_E, KEY_E ], # Speak
	[ KEY_ALT, KEY_ALT ], # Gravity
	[ KEY_ESCAPE, KEY_NONE ], # Pause
	[ KEY_M, KEY_NONE ], # Map
	[ KEY_0, KEY_NONE ], # Weapon 0
	[ KEY_1, KEY_NONE ], # Weapon 1
	[ KEY_2, KEY_NONE ], # Weapon 2
	[ KEY_3, KEY_NONE ], # Weapon 3
	[ KEY_NONE, KEY_NONE ], # Aim left
	[ KEY_NONE, KEY_NONE ], # Aim right
	[ KEY_NONE, KEY_NONE ], # Aim up
	[ KEY_NONE, KEY_NONE ], # Aim down
	[ KEY_QUOTELEFT, KEY_QUOTELEFT ], # Debug
	[ KEY_NONE, KEY_NONE ], # UI click
	[ KEY_ENTER, KEY_SPACE ], # UI accept
	[ KEY_ESCAPE, KEY_ESCAPE ], # UI back
	[ KEY_E, Vector2i(MOUSE_BUTTON_LEFT, 0) ], # Skip dialogue
	[ KEY_SHIFT, KEY_SHIFT ], # Shield
]

const ICON_PATH:String = "res://Assets/Images/UI/ControlIcons/%s.png"

const ECHO_DELAY_INITIAL:float = 0.6
const ECHO_DELAY_REPEAT:float = 0.04
const DEBUG_PRINT_INPUTS:bool = false

const DOUBLE_TAP_THRESHOLD:float = 0.25
const STICK_DOUBLE_TOLERANCE:float = 0.1
const MENU_DEADZONE:float = 0.5

const USE_LEGACY_INPUT:bool = true

var read_inputs:bool = true
var cutscene_has_control:bool = false
var player_is_alive:bool = true

var active_con_mode:int = -1
var last_input_was_con:bool = false
var last_ten_keys:Array = []
var ui_echo_delay:float = ECHO_DELAY_INITIAL
var send_con_as_echo:bool = false
var send_any_as_echo:bool = false
var inputs_down:int = 0
var last_key:Key = Key.KEY_UNKNOWN
var last_con:JoyButton = JoyButton.JOY_BUTTON_INVALID
var last_stick:Vector2i = Vector2i.ZERO
var time_since_last_input:float = 0.0
var double_tapped:bool = false
var last_mouse_pos:Vector2 = Vector2.ZERO

var viewport:Viewport
#endregion


func _ready() -> void:
	active_con_mode = ProjectSettings.get_setting("game/control/control_method")
	viewport = get_viewport()
	process_mode = Node.PROCESS_MODE_ALWAYS
	create_all_actions()
	rebind_all()
	update_all_deadzones()


func _process(delta: float) -> void:
	var any_down:bool = Input.is_anything_pressed()
	send_con_as_echo = false
	send_any_as_echo = false
	if any_down:
		ui_echo_delay -= delta
		if ui_echo_delay <= 0.0:
			ui_echo_delay += ECHO_DELAY_REPEAT
			send_any_as_echo = true
			if last_input_was_con:
				send_con_as_echo = true
		print(ui_echo_delay)
	else:
		ui_echo_delay = ECHO_DELAY_INITIAL

	double_tapped = false
	time_since_last_input += delta


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if DEBUG_PRINT_INPUTS:
			(OS.get_keycode_string(event.physical_keycode))
		last_input_was_con = false
		if event.pressed:
			last_ten_keys.append(event.keycode)
			if last_ten_keys.size() > 10:
				last_ten_keys.pop_front()
			if event.keycode == last_key and time_since_last_input <= DOUBLE_TAP_THRESHOLD:
				double_tapped = true
			last_key = event.keycode
			time_since_last_input = 0

	elif event is InputEventJoypadButton:
		if DEBUG_PRINT_INPUTS:
			print(event.button_index)
		last_input_was_con = true
		if event.pressed:
			if event.button_index == last_con and time_since_last_input <= DOUBLE_TAP_THRESHOLD:
				double_tapped = true
			last_con = event.button_index
			time_since_last_input = 0

	elif event is InputEventJoypadMotion:
		if DEBUG_PRINT_INPUTS:
			print(event)
		last_input_was_con = true
	
	elif event is InputEventMouseButton:
		if DEBUG_PRINT_INPUTS:
			print(event)
	
	elif event is InputEventMouseMotion:
		if DEBUG_PRINT_INPUTS:
			print(event)
		last_mouse_pos = viewport.get_mouse_position()


func pressed(action:String) -> bool:
	if not accepting_input():
		return false
	if not InputMap.has_action(INPUT_PREFIXES[0] + action + INPUT_SUFFIXES[0]) or action == "uiClick":
		return Input.is_action_pressed(action)
	var out:bool = false
	for suf in INPUT_SUFFIXES:
		if active_con_mode < 2: # Keyboard (0), controller (1), or invalid/not set (-1)
			out = out or Input.is_action_pressed(INPUT_PREFIXES[0] + action + suf)
		out = out or Input.is_action_pressed(INPUT_PREFIXES[1] + action + suf)
		if active_con_mode == 2: # (Keyboard/mouse)
			out = out or Input.is_action_pressed(INPUT_PREFIXES[2] + action + suf)
	return out


func just_pressed(action:String, accept_con_echo:bool = false, accept_any_echo:bool = false) -> bool:
	if not accepting_input():
		return false
	if not InputMap.has_action(INPUT_PREFIXES[0] + action + INPUT_SUFFIXES[0]) or action == "uiClick":
		return Input.is_action_just_pressed(action)
	var out:bool = false
	var out_just:bool = false
	for suf in INPUT_SUFFIXES:
		if active_con_mode < 2:
			out = out or Input.is_action_pressed(INPUT_PREFIXES[0] + action + suf)
			out_just = out_just or Input.is_action_just_pressed(INPUT_PREFIXES[0] + action + suf)
		out = out or Input.is_action_pressed(INPUT_PREFIXES[1] + action + suf)
		out_just = out_just or Input.is_action_just_pressed(INPUT_PREFIXES[1] + action + suf)
		if active_con_mode == 2:
			out = out or Input.is_action_pressed(INPUT_PREFIXES[2] + action + suf)
			out_just = out_just or Input.is_action_just_pressed(INPUT_PREFIXES[2] + action + suf)
	if accept_any_echo:
		return (out_just or out and send_any_as_echo)
	elif accept_con_echo:
		return (out_just or out and send_con_as_echo)
	return out_just


func just_pressed_as_echo(action:String) -> bool:
	if just_pressed(action) or not accepting_input():
		return false
	return just_pressed(action, true)


func check_input(action:Inputs, just:bool, accept_con_echo:bool = false) -> bool:
	if not accepting_input():
		return false
	var this_action:String = get_input_str(action)
	if just:
		return just_pressed(this_action, accept_con_echo)
	return pressed(this_action)


func check_input_as_echo(action:Inputs) -> bool:
	var this_action:String = get_input_str(action)
	if just_pressed(this_action) or not accepting_input():
		return false
	return just_pressed(this_action, true)


func check_any_button() -> bool:
	if not accepting_input():
		return false
	return (check_input(Inputs.JUMP, true) or check_input(Inputs.SHOOT, true)
	or check_input(Inputs.STRAFE, true) or check_input(Inputs.SPEAK, true)
	or check_input(Inputs.GRAVITY, true) or check_input(Inputs.PAUSE, true)
	or check_input(Inputs.MAP, true) or check_input(Inputs.UI_CLICK, true)
	or check_input(Inputs.WEAPON0, true) or check_input(Inputs.WEAPON1, true)
	or check_input(Inputs.WEAPON2, true) or check_input(Inputs.WEAPON3, true))


func check_primary_input(action:Inputs, just:bool, accept_con_echo:bool = false) -> bool:
	var raw_state:bool = check_input(action, just, accept_con_echo)
	if not raw_state:
		return false
	var slot_states:int = INPUT_SLOTS[action as int]
	if slot_states != 0b00001111:
		return raw_state
	var inputs:Array = InputMap.action_get_events(input_strings[action as int])
	if inputs.size() == 2:
		inputs = [inputs[0], inputs[0], inputs[1], inputs[1]].duplicate()
	elif inputs.size() == 3:
		if inputs[1] is InputEventKey:
			inputs = [inputs[0], inputs[1], inputs[2], inputs[2]].duplicate()
		elif inputs[1] is InputEventJoypadButton or inputs[1] is InputEventJoypadMotion:
			inputs = [inputs[0], inputs[0], inputs[1], inputs[2]].duplicate()
	if inputs.size() == 4:
		var prikey:bool = false
		var seckey:bool = false
		var pricon:bool = false
		var seccon:bool = false
		if inputs[0] is InputEventKey:
			prikey = Input.is_key_pressed(inputs[0].keycode)
		if inputs[1] is InputEventKey:
			seckey = Input.is_key_pressed(inputs[1].keycode)
		if inputs[2] is InputEventJoypadButton:
			pricon = Input.is_joy_button_pressed(0, inputs[2].button_index)
		elif inputs[2] is InputEventJoypadMotion:
			pricon = Input.get_joy_axis(0, inputs[2].axis) != 0.0
		if inputs[3] is InputEventJoypadButton:
			seccon = Input.is_joy_button_pressed(0, inputs[3].button_index)
		elif inputs[3] is InputEventJoypadMotion:
			seccon = Input.get_joy_axis(0, inputs[3].axis) != 0.0
		if seckey and (inputs[0] == inputs[1]):
			seckey = false
		if seccon and (inputs[2] == inputs[3]):
			seccon = false
		return (prikey or pricon) and not seckey and not seccon
	return raw_state


func input_pressed(action:Inputs) -> bool:
	if not accepting_input():
		return false
	return check_input(action, false)


func input_just_pressed(action:Inputs) -> bool:
	if not accepting_input():
		return false
	return check_input(action, true)


func _get_vector(negative_x:String, positive_x:String, negative_y:String, positive_y:String, deadzone:float) -> Vector2:
	var out_vectors:Array[Vector2]
	for pre in INPUT_PREFIXES:
		var this_vector:Vector2 = Vector2.ZERO
		for suf in INPUT_SUFFIXES:
			this_vector += Input.get_vector(
				pre + negative_x + suf, pre + positive_x + suf,
				pre + negative_y + suf, pre + positive_y + suf,
				deadzone
			)
		this_vector = Vector2(
			clampf(this_vector.x, -1.0, 1.0),
			clampf(this_vector.y, -1.0, 1.0)
		)
		out_vectors.append(this_vector)
	var pick_id:int = 0
	var biggest_magnitude:float = 0.0
	var valid_vectors:Array[int] = []
	match active_con_mode:
		0: valid_vectors = [0, 1]
		1: valid_vectors = [1, 0]
		2: valid_vectors = [2, 1]
	for i in valid_vectors:
		if out_vectors[i].length() >= biggest_magnitude:
			biggest_magnitude = out_vectors[i].length()
			pick_id = i
	return out_vectors[pick_id]


func vector_move(raw:bool = false) -> Vector2:
	if not accepting_input():
		return Vector2.ZERO
	var deadzone:float = ProjectSettings.get_setting("game/control/deadzone_move")
	if Statics.is_menu_open:
		deadzone = clampf(deadzone, 0.5, 1.0)
	var vector:Vector2 = _get_vector("left", "right", "up", "down", deadzone)
	if raw:
		return vector
	if vector.x < -deadzone: vector.x = -1
	elif vector.x > deadzone: vector.x = 1
	else: vector.x = 0
	if vector.y < -deadzone: vector.y = -1
	elif vector.y > deadzone: vector.y = 1
	else: vector.y = 0
	return vector


func vector_aim() -> Vector2:
	if not accepting_input():
		return Vector2.ZERO
	var deadzone:float = ProjectSettings.get_setting("game/control/deadzone_aim")
	if Statics.is_menu_open:
		deadzone = clampf(deadzone, 0.5, 1.0)
	var vector:Vector2 = _get_vector("aimL", "aimR", "aimU", "aimD", deadzone).normalized()
	if not ProjectSettings.get_setting("game/control/omni_stick_aim"):
		if vector.x < -deadzone: vector.x = -1
		elif vector.x > deadzone: vector.x = 1
		else: vector.x = 0
		if vector.y < -deadzone: vector.y = -1
		elif vector.y > deadzone: vector.y = 1
		else: vector.y = 0
	return vector


func get_icon_from_enum_str(string:String, con_mode:int = -1) -> String:
	string = string.to_upper()
	var keys:Array = Inputs.keys()
	assert(keys.has(string), "'%s' is not a valid Inputs value!" % string)
	var index:int = keys.find(string)
	return get_icon_from_enum(index as Inputs, con_mode)


func get_icon_from_enum(input:Inputs, con_mode:int = -1) -> String:
	var action = pull_action(input, con_mode)
	if con_mode == 1 or (last_input_was_con and not con_mode == 0):
		if action[0] is Vector2 or action[0] is Vector2i:
			return get_axis_icon(action[0])
		return get_button_icon(action[0])
	if action[0] is Vector2 or action[0] is Vector2i:
		return get_mouse_icon(action[0])
	return get_key_icon(action[0])


func get_icon_as_bbcode(input:Inputs, variant:String = "", con_mode:int = -1) -> String:
	return get_icon_as_bbcode_from_string(get_icon_from_enum(input, con_mode), variant)


func get_icon_as_bbcode_from_string(input:String, variant:String = "") -> String:
	if variant.strip_edges() != "":
		input = "/".join([variant, input])
	return "[img=top,top]" + (ICON_PATH % input) + "[/img]"


func get_input_icon(event:InputEvent) -> String:
	if event is InputEventKey:
		return get_key_icon(event.physical_keycode)
	if event is InputEventJoypadMotion:
		return get_axis_icon(Vector2i(
			event.axis,
			-1 if event.axis_value < 0 else 1
		))
	if event is InputEventJoypadButton:
		return get_button_icon(event.button_index)
	if event is InputEventMouseButton:
		return get_mouse_icon(Vector2i(event.button_index, 0))
	return "Unknown"


func get_input_str(input:Inputs, prefix:int = -1, suffix:int = -1) -> StringName:
	var string:String = Inputs.keys()[input].to_camel_case()
	if prefix >= 0:
		string = INPUT_PREFIXES[prefix] + string
	if suffix >= 0:
		string += INPUT_SUFFIXES[suffix]
	return string


func get_input_tr_str(input:Inputs) -> StringName:
	return input_tr_strings[input as int]


func _check_icon_exists(key:String) -> String:
	if ResourceLoader.exists(ICON_PATH % key):
		return key
	return "Unknown"


func get_key_icon(key:int) -> String:
	return _check_icon_exists(OS.get_keycode_string(key))


func get_button_icon(button:int) -> String:
	var key:String = ""
	if button < CON_TYPE_GENERAL:
		var con_type = ProjectSettings.get_setting("game/control/controller_type")
		key = CON_MAPPINGS[con_type][button]
	else:
		key = CON_MAPPINGS[CON_TYPE_GENERAL_ARRAY][button - CON_TYPE_GENERAL]
	return _check_icon_exists(key)


func get_axis_icon(axis:Vector2i) -> String:
	var key:String = ""
	match axis.x:
		0: key = "LLeft" if axis.y < 0 else "LRight"
		1: key = "LUp" if axis.y < 0 else "LDown"
		2: key = "RLeft" if axis.y < 0 else "RRight"
		3: key = "RUp" if axis.y < 0 else "RDown"
		4: key = "L2"
		5: key = "R2"
		_: key = "Unknown"
	return _check_icon_exists(key)


func get_mouse_icon(data:Vector2i) -> String:
	var key:String = ""
	match data.x:
		MOUSE_BUTTON_LEFT: key = "MouseLeft"
		MOUSE_BUTTON_MIDDLE: key = "MouseMiddle"
		MOUSE_BUTTON_RIGHT: key = "MouseRight"
		_: key = "Unknown"
	return _check_icon_exists(key)


func pull_action(input:Inputs, type:int = -1) -> Array:
	var action:Array = []
	match type:
		0: action = ProjectSettings.get_setting("game/control/controls_keyboard")[input].duplicate()
		1: action = ProjectSettings.get_setting("game/control/controls_controller")[input].duplicate()
		2: action = ProjectSettings.get_setting("game/control/controls_keymouse")[input].duplicate()
		_: action = ProjectSettings.get_setting("game/control/controls")[input].duplicate()
	for i in range(action.size()):
		var event = action[i]
		if event is String and event.contains("("):
			action[i] = str_to_var("Vector2i" + event)
	return action


func rebind_ctrl(action:Inputs, new_event:InputEvent, slot:int, mode:int = -1) -> void:
	var option_path:String = "game/control/controls"
	match mode:
		0: option_path = "game/control/controls_keyboard"
		1: option_path = "game/control/controls_controller"
		2: option_path = "game/control/controls_keymouse"
	var controls:Array = ProjectSettings.get_setting(option_path)
	var old_action:Array = controls[action].duplicate()
	var slot_state:int = INPUT_SLOTS[action as int]

	var event_data:Variant
	if new_event is InputEventKey:
		event_data = new_event.keycode
	elif new_event is InputEventJoypadButton:
		event_data = new_event.button_index
	elif new_event is InputEventJoypadMotion:
		event_data = Vector2i(new_event.axis, -1 if new_event.axis_value < 0 else 1)
	elif new_event is InputEventMouseButton:
		event_data = Vector2i(new_event.button_index, 0)

	old_action[slot] = event_data
	if mode == -1:
		# Bitwise op: check slot to the right of current slot by indexing slot_state where slot = 0b----0123
		var state_index:int = 2 - slot # slot (range 0-3) is flipped (3 - slot), then subtract 1 to bump index right
		if ((slot == 0 or slot == 2) and ((1 << state_index) & slot_state) == 0):
			old_action[slot + 1] = event_data
	else:
		old_action[slot] = event_data

	controls[action] = old_action.duplicate()
	ProjectSettings.set_setting(option_path, controls.duplicate())


func rebind_action(action:String) -> void:
	var actions_raw:Array = SInput.Inputs.keys()
	var actions:Array = []
	for act in actions_raw:
		actions.append(act.to_camel_case())
	var action_id:int = actions.find(action)
	if action.contains("_"):
		action_id = actions.find(action.split("_")[1])
	
	var controls:Array
	var input_type:int = -1
	var is_primary:bool = true
	if action.contains("_"):
		var parts:PackedStringArray = action.split("_")
		match parts[0] + "_":
			INPUT_PREFIXES[0]:
				controls = ProjectSettings.get_setting("game/control/controls_keyboard")
				input_type = 0
			INPUT_PREFIXES[1]:
				controls = ProjectSettings.get_setting("game/control/controls_controller")
				input_type = 1
			INPUT_PREFIXES[2]:
				controls = ProjectSettings.get_setting("game/control/controls_keymouse")
				input_type = 2
			_:
				controls = ProjectSettings.get_setting("game/control/controls")
		if parts.size() <= 3:
			is_primary = parts[2] == INPUT_SUFFIXES[0].remove_chars("_")
	else:
		controls = ProjectSettings.get_setting("game/control/controls")
	if input_type == -1:
		return
	
	InputMap.action_erase_events(action)
	var new_event:InputEvent = null
	
	#if input_type == -1: # Legacy input handling
	#	for i in range(4):
	#		if i < 2:
	#			new_event = InputEventKey.new()
	#			new_event.keycode = controls[action_id][i]
	#		elif controls[action_id][i] is Vector2 or controls[action_id][i] is Vector2i:
	#			new_event = InputEventJoypadMotion.new()
	#			new_event.axis = controls[action_id][i].x
	#			new_event.axis_value = controls[action_id][i].y
	#		else:
	#			new_event = InputEventJoypadButton.new()
	#			new_event.button_index = controls[action_id][i]
	#		InputMap.action_add_event(action, new_event)
	#	return
	
	var this_control:Variant = controls[action_id][0 if is_primary else 1]
	match input_type:
		0:
			new_event = InputEventKey.new()
			new_event.keycode = this_control
		1:
			if this_control is Vector2 or this_control is Vector2i:
				new_event = InputEventJoypadMotion.new()
				new_event.axis = this_control.x
				new_event.axis_value = this_control.y
			else:
				new_event = InputEventJoypadButton.new()
				new_event.button_index = this_control
		2:
			if this_control is Vector2 or this_control is Vector2i:
				new_event = InputEventMouseButton.new()
				new_event.button_index = this_control.x
			else:
				new_event = InputEventKey.new()
				new_event.keycode = this_control
	InputMap.action_add_event(action, new_event)


func create_all_actions() -> void:
	var actions:Array = Inputs.keys()
	for key in actions:
		if key != "uiClick":
			for pre in INPUT_PREFIXES:
				for suf in INPUT_SUFFIXES:
					InputMap.add_action(pre + str(key).to_camel_case() + suf)


func rebind_all() -> void:
	var keys:Array = Inputs.keys()
	for i in range(keys.size()):
		keys[i] = keys[i].to_camel_case()

	var actions:Array[StringName] = InputMap.get_actions()
	for action in actions:
		if keys.has(action) and action != "uiClick":
			rebind_action(action)
			for pre in INPUT_PREFIXES:
				for suf in INPUT_SUFFIXES:
					rebind_action(pre + action + suf)


func update_deadzone(action:StringName, deadzone:float = -1.0) -> void:
	var this_deadzone:float = deadzone
	if this_deadzone == -1.0:
		if [&"aimL", &"aimR", &"aimU", &"aimD"].has(action):
			this_deadzone = ProjectSettings.get_setting("game/control/deadzone_aim")
		else:
			this_deadzone = ProjectSettings.get_setting("game/control/deadzone_move")
	InputMap.action_set_deadzone(action, this_deadzone)


func update_all_deadzones(deadzone:float = -1.0) -> void:
	var actions:Array[StringName] = InputMap.get_actions()
	for action in actions:
		update_deadzone(action, deadzone)


func load_from_project_settings() -> void:
	pass


func accepting_input() -> bool:
	return read_inputs and not cutscene_has_control and player_is_alive
