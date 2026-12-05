extends SceneTree
## v0.71.0 · CodexAI. Actual damage boundaries, puzzle solvability and raw controller input.
const Puzzle = preload("res://scripts/terminal_puzzle.gd")
const Solver = preload("res://tests/terminal_solver.gd")
const Drive = preload("res://scripts/campaign_drive.gd")
const Flight = preload("res://scripts/aerodyne_flight.gd")
const Arcade = preload("res://scripts/arcade/neon_kombat.gd")
var checks := 0
var failures := 0
var settings: Node
var w

func _initialize(): run.call_deferred()
func check(ok: bool, message: String):
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + message)
func freeze(node: Node):
	node.set_process(false); node.set_physics_process(false)
	for child in node.get_children(): freeze(child)
func pad(button: JoyButton):
	for pressed in [true, false]:
		var event := InputEventJoypadButton.new()
		event.device = 77; event.button_index = button; event.pressed = pressed
		Input.parse_input_event(event); await process_frame

func run():
	if not OS.get_user_data_dir().begins_with("/tmp/shadepi-"):
		push_error("Use isolated /tmp/shadepi- XDG_DATA_HOME"); quit(1); return
	settings = root.get_node("DifficultySettings")
	settings.preferences_path = "user://difficulty-validation.cfg"
	DirAccess.remove_absolute(settings.preferences_path)
	settings.load_preferences()
	check(GameDifficulty.level == GameDifficulty.Level.MEDIUM, "new and old installs default to original Medium balance")
	var invalid := ConfigFile.new()
	for value in [-1, 3, 99, true, "hard", [0]]:
		invalid.set_value("difficulty", "level", value); invalid.save(settings.preferences_path)
		settings.load_preferences()
		check(GameDifficulty.level == 1, "invalid stored difficulty falls back to Medium")
	settings.set_level(0); check(settings.save_error == OK, "Easy is persisted")
	settings.load_preferences(); check(GameDifficulty.level == 0, "Easy survives reload")
	settings.set_level(99); check(GameDifficulty.level == 0, "invalid selection cannot change balance")
	var display := root.get_node("DisplaySettings")
	display.preferences_path = "user://difficulty-display.cfg"; display.set_mode(0)
	w = load("res://scenes/main.tscn").instantiate(); root.add_child(w)
	await process_frame; freeze(w)
	w.audio_on = false
	var devices: Array[int] = [77]; w.gamepads.assign(devices, false)
	var received: Array[int] = [13,20,27]
	var dealt: Array[int] = [18,14,12]
	var drive = Drive.new(); drive.world = w
	var flight = Flight.new(); flight.world = w
	for level in 3:
		settings.set_level(level)
		for hero in [w.player, w.raven]:
			hero.health = 100; hero.health_floor = 0; hero.invulnerable = 0
			hero.take_damage(20, hero.position + Vector2.RIGHT)
			check(hero.health == 100 - received[level], "level %d actual hero damage scaled once" % level)
			hero.take_damage(20, hero.position + Vector2.RIGHT)
			check(hero.health == 100 - received[level], "existing invulnerability prevents repeated damage")
		w.raven.health_floor = 1; w.raven.invulnerable = 0
		w.raven.take_damage(1000, w.raven.position + Vector2.RIGHT)
		check(w.raven.health == 1, "story health floor preserved at each difficulty")
		var foe = w.enemy
		foe.health = 180; foe.max_health = 180; foe.min_health = 0; foe.armoured = false; foe.front_shield = false; foe.exposed = 0
		foe.take_damage(20)
		check(foe.health == 180 - dealt[level], "actual enemy receives level-specific player damage")
		foe.min_health = 90; foe.take_damage(1000)
		check(foe.health == 90, "Jackal-style protected handoff cannot be skipped")
		foe.min_health = 0
		w.menu_open = false; foe.cooldown = 1.0; foe._physics_process(0.2)
		check(is_equal_approx(foe.cooldown, 1.0 - 0.2 * [0.85,1.0,1.15][level]), "actual enemy recovery follows difficulty without speeding its windup")
		w.menu_open = true
		drive.health = 100; drive.hurt = 0; drive._hit(20)
		check(drive.health == 100 - received[level], "motorcycle damage scaled once")
		flight.health = 100; flight.hurt = 0; flight._hit(20, "")
		check(flight.health == 100 - received[level], "Aerodyne damage scaled once")
		for context in Puzzle.CATALOG:
			var puzzle = Puzzle.new(context); Solver.solve(puzzle)
			check(puzzle.solved and not puzzle.failed, "every hack remains solvable: %s level %d" % [context, level])
		var decoder = Puzzle.new("garage")
		check(decoder.attempts == [6,4,3][level], "decoder budget follows difficulty")
		decoder.attempts = 1; decoder.helper("reset")
		check(decoder.attempts == [6,4,3][level], "RESET restores the selected budget, not a hardcoded four")
		decoder.filter = decoder.filter_target + 4
		check(decoder.filter_locked() == (level < 2), "filter tolerance distinguishes Hard")
		var jumper = Puzzle.new("repair")
		check(jumper.attempts == [5,3,2][level], "hardware attempts follow difficulty")
		check(GameDifficulty.received(0) == 0 and GameDifficulty.dealt(0) == 0, "zero damage stays zero")
		check(GameDifficulty.received(1) >= 1 and GameDifficulty.dealt(1) >= 1, "positive damage cannot round away")
	w.player.health = 64; settings.set_level(2)
	check(w.player.health == 64, "changing difficulty never heals or resets current progress")
	settings.set_level(1)
	check(GameDifficulty.received(24) == 24 and GameDifficulty.dealt(25) == 25 and GameDifficulty.enemy_tempo() == 1.0, "Medium preserves original base values")
	check(preload("res://scripts/tower_extraction.gd").MAX_HITS == 3, "confirmed three-hit Raven extraction rule preserved")
	w.ui.show_menu(); w.ui._open_display_panel()
	var options = w.ui.display_panel
	options.difficulty_select.grab_focus()
	await pad(JOY_BUTTON_A)
	check(options.difficulty_select.get_popup().visible, "controller opens difficulty dropdown")
	await pad(JOY_BUTTON_DPAD_UP); await pad(JOY_BUTTON_A)
	check(GameDifficulty.level == 0 and options.visible, "controller confirms Easy without closing options")
	await pad(JOY_BUTTON_A); await pad(JOY_BUTTON_DPAD_DOWN); await pad(JOY_BUTTON_DPAD_DOWN); await pad(JOY_BUTTON_A)
	check(GameDifficulty.level == 2, "controller reaches Hard")
	await pad(JOY_BUTTON_A); await pad(JOY_BUTTON_B)
	check(options.visible and not options.difficulty_select.get_popup().visible, "B closes only dropdown, retaining options")
	check(options.status_label.text == GameDifficulty.description(), "focused difficulty explains the selected profile")
	var language := root.get_node("LanguageSettings")
	language.preferences_path = "user://difficulty-language.cfg"; language.set_language("en")
	check(GameText.t("Leicht") == "Easy" and GameText.t("Mittel") == "Medium" and GameText.t("Schwer") == "Hard", "all three names translated")
	check(GameText.t(GameDifficulty.description()).contains("Faster attacks"), "English difficulty explanation translated")
	options.dismiss(); w.started = true; w.ui.show_menu(); w.ui._open_display_panel()
	check(options.difficulty_select.selected == 2, "same saved difficulty visible in pause menu")
	options.dismiss()
	# CPU reaction changes, while two-human duels retain identical combat statistics.
	var arcade := Arcade.new(); root.add_child(arcade); arcade.set_process(false)
	var reactions: Array[float] = []
	for level in 3:
		settings.set_level(level); arcade.start_match(0,1,false)
		arcade.cpu_think = 0; arcade.rng.seed = 1234
		arcade._cpu_controls(0); reactions.append(arcade.cpu_think)
		arcade.start_match(0,1,true)
		check(arcade.fighters[0].hp == 100 and arcade.fighters[1].hp == 90, "PvP stats unchanged by difficulty")
	check(reactions[0] > reactions[1] and reactions[1] > reactions[2], "CPU think interval decreases across Easy Medium Hard")
	arcade.queue_free(); drive.free(); flight.free()
	var net = load("res://scenes/chapter_two.tscn").instantiate(); root.add_child(net)
	net.cutscene.abort(); net._enter(net.Section.DIVE,2); net.ui.clear_dialogue(); net.started=true; net.close_menu(); freeze(net)
	var boss = net.ice_guardian()
	for level in 3:
		settings.set_level(level); boss.phase=boss.Phase.AIM; boss.phase_time=0; boss.health=8
		boss._process(0.5)
		check(is_equal_approx(boss.phase_time,0.5*[0.85,1.0,1.15][level]), "ICE phase clock follows difficulty")
		boss._fire_volley()
		check(is_equal_approx(boss.bolts.back().speed,190.0*[0.85,1.0,1.15][level]), "actual ICE projectiles follow difficulty")
		check(boss.MAX_HEALTH==8 and boss.SHOT_COUNT==7, "boss hit/volley contract is preserved")
		boss.clear_bolts()
	net.free(); await process_frame
	var path: String = settings.preferences_path
	settings.preferences_path = "user://missing-difficulty-directory/preference.cfg"; settings.set_level(0)
	check(settings.save_error != OK and GameDifficulty.level == 0, "save error reported, active selection retained")
	settings.preferences_path = path; settings.set_level(1)
	language.set_language("de")
	for file in [path, display.preferences_path, language.preferences_path]: DirAccess.remove_absolute(file)
	w.free(); await process_frame
	print("Difficulty: %d checks, %d failures" % [checks,failures]); quit(1 if failures else 0)
