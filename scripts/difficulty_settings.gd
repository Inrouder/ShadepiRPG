class_name GameDifficulty
extends Node
## v0.71.0 · CodexAI. One host-authoritative balance policy; Medium is the original game.
signal changed

enum Level { EASY, MEDIUM, HARD }
const SETTINGS_PATH := "user://shadepi-difficulty.cfg"
const NAMES := ["Leicht", "Mittel", "Schwer"]
const DESCRIPTIONS := [
	"Weniger Schaden, stärkere Treffer.\nRuhigere Gegner und mehr Hackversuche.",
	"Die bisherige Spielbalance.\nNormale Treffer, Gegner und Hackversuche.",
	"Mehr Schaden, härtere Gegner.\nSchnellere Angriffe und weniger Hackversuche."
]
const PROFILES := [
	{"taken": 0.65, "dealt": 1.25, "tempo": 0.85, "decoder": 6, "jumper": 5, "filter": 6, "buffer": 1, "cpu_think": 1.5, "cpu_block": 0.30},
	{"taken": 1.0, "dealt": 1.0, "tempo": 1.0, "decoder": 4, "jumper": 3, "filter": 4, "buffer": 0, "cpu_think": 1.0, "cpu_block": 0.55},
	{"taken": 1.35, "dealt": 0.85, "tempo": 1.15, "decoder": 3, "jumper": 2, "filter": 2, "buffer": 0, "cpu_think": 0.7, "cpu_block": 0.75}
]
static var level: int = Level.MEDIUM
var preferences_path := SETTINGS_PATH
var save_error: Error = OK

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	load_preferences()

func load_preferences(path: String = "") -> void:
	level = Level.MEDIUM
	var config := ConfigFile.new()
	if config.load(preferences_path if path.is_empty() else path) == OK:
		var stored: Variant = config.get_value("difficulty", "level", Level.MEDIUM)
		if stored is int and stored >= Level.EASY and stored <= Level.HARD: level = stored
	changed.emit()

func set_level(value: int) -> void:
	if value < Level.EASY or value > Level.HARD: return
	level = value
	var config := ConfigFile.new()
	config.set_value("difficulty", "level", level)
	save_error = config.save(preferences_path)
	changed.emit()

static func profile() -> Dictionary:
	return PROFILES[level]

static func received(amount: int) -> int:
	return maxi(1, roundi(amount * float(profile().taken))) if amount > 0 else 0

static func dealt(amount: int) -> int:
	return maxi(1, roundi(amount * float(profile().dealt))) if amount > 0 else 0

static func enemy_tempo() -> float:
	return float(profile().tempo)

static func description() -> String:
	return DESCRIPTIONS[level]
