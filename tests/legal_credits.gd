extends SceneTree
## v0.72.0 · CodexAI. Full texts, real controller input and nested-panel lifecycle.
const Notices = preload("res://scripts/legal_notices.gd")
const Options = preload("res://scripts/display_panel.gd")
var checks := 0
var failures := 0

func _initialize(): run.call_deferred()
func check(ok: bool, message: String):
	checks += 1
	if not ok:
		failures += 1
		push_error("FAIL: " + message)
func pad(button: JoyButton):
	for pressed in [true, false]:
		var event := InputEventJoypadButton.new()
		event.device = 77; event.button_index = button; event.pressed = pressed
		Input.parse_input_event(event); await process_frame
func run():
	var bindings: Array = []
	for pair in [["ui_accept", JOY_BUTTON_A], ["ui_cancel", JOY_BUTTON_B], ["ui_up", JOY_BUTTON_DPAD_UP], ["ui_down", JOY_BUTTON_DPAD_DOWN]]:
		var event := InputEventJoypadButton.new(); event.device = 77; event.button_index = pair[1]
		InputMap.action_add_event(pair[0], event); bindings.append([pair[0], event])
	for filename in Notices.FILES:
		check(FileAccess.file_exists("res://legal/" + filename), "offline notice exists: " + filename)
		check(Notices.read_notice(filename).length() > 200, "notice is full text: " + filename)
	for filename in ["OFL-ShadepiPixel-Jersey10.txt", "OFL-Silkscreen.txt"]:
		var text := Notices.read_notice(filename)
		check(text.contains("SIL OPEN FONT LICENSE") and text.contains("TERMINATION") and text.contains("DISCLAIMER"), "OFL includes every section")
	check(Notices.section(1).contains("qubodup") and Notices.section(1).contains("Pixel-boy"), "sound authors credited")
	check(Notices.section(2).contains(Engine.get_license_text()), "actual compiled engine license is verbatim")
	for text in Engine.get_license_info().values():
		check(Notices.section(2).contains(str(text)), "every linked engine license is accessible")
	var options := Options.new(); root.add_child(options); await process_frame
	options.present("raven"); await process_frame
	options.credits_button.grab_focus(); await pad(JOY_BUTTON_A)
	var credits = options.credits
	check(credits.visible and options.visible, "A opens credits inside options")
	check(credits.body.auto_translate_mode == Node.AUTO_TRANSLATE_MODE_DISABLED, "legal texts never machine-translated")
	await pad(JOY_BUTTON_RIGHT_SHOULDER)
	check(credits.selected == 1 and credits.body.text.contains("SIL OPEN FONT LICENSE"), "RB opens full OFL text")
	await pad(JOY_BUTTON_DPAD_DOWN)
	check(credits.body.get_v_scroll_bar().value > 0, "D-pad scrolls long notices")
	await pad(JOY_BUTTON_RIGHT_SHOULDER)
	check(credits.selected == 2 and credits.body.text.contains("Permission is hereby granted"), "RB opens engine MIT license")
	await pad(JOY_BUTTON_LEFT_SHOULDER)
	check(credits.selected == 1, "LB returns to previous section")
	await pad(JOY_BUTTON_B)
	check(not credits.visible and options.visible, "B closes credits without also closing options")
	check(options.credits_button.has_focus(), "focus returns to invoking credits button")
	root.get_node("LanguageSettings").set_language("en")
	options.credits_button.pressed.emit(); await process_frame
	check(credits.tabs[0].text == "Projekt & Nutzung" and credits.tabs[0].tr(credits.tabs[0].text) == "Project & Use", "credits headings have English translations")
	credits.show_section(1)
	check(credits.body.text.contains("SIL OPEN FONT LICENSE"), "English UI preserves original licenses")
	options.dismiss()
	check(not credits.visible and not options.visible, "external dismiss clears nested credits")
	root.get_node("LanguageSettings").set_language("de")
	if DisplayServer.get_name() != "headless":
		options.present("raven"); credits.present("raven"); credits.show_section(1)
		await process_frame; await process_frame; await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://docs/previews/credits-licenses-v072.png")
	options.queue_free()
	for pair in bindings: InputMap.action_erase_event(pair[0], pair[1])
	await process_frame
	print("Legal credits: %d checks, %d failures" % [checks, failures]); quit(1 if failures else 0)
