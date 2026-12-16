extends RefCounted
## TAS: what the TAS tells Sir Fallen Mod API, through the SF API (sf_api 2).
## tas_manager.gd makes one of these in its _ready and calls register().
##
##   input provider (SPEC 3.3)  while the TAS is on it answers the player's
##                              input reads, frame by frame, from the movie
##   mode (SPEC 3.5)            runs with the TAS on are assisted; it owns the
##                              keyboard; recording keeps the modded HUD on; the
##                              movie picker blocks H; stop_modes() turns it off
##   pause button (SPEC 3.6)    "TAS" in the pause menu opens the movie picker
##                              (not shown on public levels, where TAS is off)
##
## Mod API's action names map to the TAS's own action ids (tas_input_record.gd).

const TASInputRecord = preload("res://addons/tas/src/tas_input_record.gd")
const NAMES := {
	"left": TASInputRecord.Actions.LEFT, "right": TASInputRecord.Actions.RIGHT,
	"down": TASInputRecord.Actions.DOWN, "jump": TASInputRecord.Actions.JUMP,
	"pause": TASInputRecord.Actions.PAUSE, "action": TASInputRecord.Actions.ACTION,
	"reset_level": TASInputRecord.Actions.RESET_LEVEL, "reset_platforms": TASInputRecord.Actions.RESET_PLATFORMS,
}

# tas_manager.gd's TASMode (IDLE, PLAYBACK, RECORD)
const PLAYBACK := 1
const RECORD := 2

var tas    # the TASManager autoload (untyped: its members are script members)


func _init(manager) -> void:
	tas = manager


func register() -> void:
	ModAPI.register_input_provider("tas", self)
	ModAPI.register_mode("tas", self)
	ModAPI.add_pause_button("tas", "TAS", open_menu, 0, menu_shown)


# --- input provider ------------------------------------------------------------

func input_active() -> bool:
	return bool(tas.enabled)


## Playback: real keys must not pause or reset.
func input_locks_keyboard() -> bool:
	return bool(tas.enabled) and int(tas.mode) == PLAYBACK


func action_down(action: String):
	return tas.get_action(NAMES[action]) if NAMES.has(action) else null


func action_just_pressed(action: String):
	return tas.get_pressed(NAMES[action]) if NAMES.has(action) else null


func action_just_released(action: String):
	return tas.get_released(NAMES[action]) if NAMES.has(action) else null


func axis(neg: String, pos: String):
	if NAMES.has(neg) and NAMES.has(pos):
		return tas.get_axis(NAMES[neg], NAMES[pos])
	return null


## Recording: no squash/stretch or death tweens (what you frame-step is what you get).
func suppress_visual_tweens() -> bool:
	return bool(tas.enabled) and int(tas.mode) == RECORD


# --- mode ----------------------------------------------------------------------

func mode_active() -> bool:
	return bool(tas.enabled)


func stop_mode() -> void:
	if bool(tas.enabled):
		tas._disable()


## A movie can't be recorded with the frame counter hidden.
func hud_forced_on() -> bool:
	return int(tas.mode) == RECORD


## H does nothing while the movie picker or its name box is open.
func hud_key_blocked() -> bool:
	return bool(tas._picker_active) or bool(tas._naming_active)


# --- the pause menu's TAS button ---------------------------------------------------

## Public levels (from the level editor's Online tab) have shared boards, so
## the TAS is off there (tas_manager._public_level) and the button is hidden.
func menu_shown() -> bool:
	return not bool(tas._public_level())


## Closes the pause menu first, since open_tas_menu() drives its own pause state.
func open_menu(menu) -> void:
	var sounds = tas.get_node_or_null("/root/Sounds")
	if sounds != null:
		@warning_ignore("narrowing_conversion")
		sounds.play_sfx("click", randf_range(0.8, 1.2), -10)
	if menu != null and menu.has_method("change_pause"):
		menu.change_pause()
	tas.open_tas_menu()
