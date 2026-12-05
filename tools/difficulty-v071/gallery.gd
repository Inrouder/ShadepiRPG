extends SceneTree
## v0.71.0 · CodexAI. Real difficulty controls, in the existing pixel UI.
const OUT := "/tmp/shadepi-difficulty-gallery"
var w
func _initialize(): run.call_deferred()
func shot(tag: String):
	for i in 5: await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(OUT + "/" + tag + ".png")
func run():
	if DisplayServer.get_name() == "headless" or not OS.get_user_data_dir().begins_with("/tmp/shadepi-"):
		quit(1); return
	DirAccess.make_dir_recursive_absolute(OUT)
	Engine.max_fps = 30
	root.get_node("DisplaySettings").mode = 0
	root.mode = Window.MODE_WINDOWED; root.size = Vector2i(1280,720)
	w = load("res://scenes/chapter_one.tscn").instantiate(); root.add_child(w); w.set_process(false)
	w.ui.show_menu(); w.ui._open_display_panel()
	var options = w.ui.display_panel
	root.get_node("DifficultySettings").set_level(1)
	options.difficulty_select.grab_focus(); await shot("medium-de")
	options.difficulty_select.show_popup(); await shot("list-de")
	options.difficulty_select.get_popup().hide()
	root.get_node("DifficultySettings").set_level(0)
	options.difficulty_select.grab_focus(); await shot("easy-de")
	root.get_node("LanguageSettings").set_language("en")
	root.get_node("DifficultySettings").set_level(2)
	options.difficulty_select.grab_focus(); await shot("hard-en")
	options.dismiss()
	var terminal = load("res://scripts/terminal_ui.gd").new(); terminal.context = "repair"; root.add_child(terminal)
	await shot("repair-hard-en")
	terminal.queue_free(); await process_frame
	root.get_node("DifficultySettings").set_level(1)
	root.get_node("LanguageSettings").set_language("de")
	w.queue_free(); await process_frame
	print("Difficulty gallery v0.71.0 CodexAI: 5 native captures")
	quit()
