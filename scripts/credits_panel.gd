extends Control
## v0.72.0 · CodexAI. Shared keyboard/pad/touch credits, below the HQ popup layer.
signal closed
const UiSkin = preload("res://scripts/ui_skin.gd")
const Notices = preload("res://scripts/legal_notices.gd")
var tabs: Array[Button] = []
var body: RichTextLabel
var close_button: Button
var sheet: Panel
var selected := 0
var current_theme := "neon"

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	z_index = 110
	var shade := ColorRect.new()
	shade.color = Color(0.005, 0.012, 0.025, 0.98)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(shade)
	sheet = Panel.new()
	sheet.position = Vector2(18, 8)
	sheet.size = Vector2(604, 344)
	add_child(sheet)
	var title := Label.new()
	title.text = "CREDITS / LIZENZEN"
	title.position = Vector2(16, 8)
	title.size = Vector2(572, 24)
	UiSkin.style_label(title, Color("a0eced"), "ui", 21)
	sheet.add_child(title)
	for i in Notices.TITLES.size():
		var tab := Button.new()
		tab.text = Notices.TITLES[i]
		tab.position = Vector2(16 + i * 192, 38)
		tab.size = Vector2(188, 26)
		tab.pressed.connect(show_section.bind(i))
		sheet.add_child(tab)
		tabs.append(tab)
	body = RichTextLabel.new()
	body.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	body.bbcode_enabled = false
	body.selection_enabled = true
	body.focus_mode = Control.FOCUS_ALL
	body.position = Vector2(16, 74)
	body.size = Vector2(572, 220)
	body.add_theme_font_override("normal_font", UiSkin.font())
	body.add_theme_font_size_override("normal_font_size", 14)
	body.add_theme_color_override("default_color", Color("d5dfe6"))
	sheet.add_child(body)
	var hint := Label.new()
	hint.text = "↑ ↓ · Scrollen     LB / RB · Bereich"
	hint.position = Vector2(16, 307)
	hint.size = Vector2(373, 22)
	UiSkin.style_label(hint, Color("99b9c9"), "ui", 13)
	sheet.add_child(hint)
	close_button = Button.new()
	close_button.text = "Zurück · Esc / B"
	close_button.position = Vector2(400, 304)
	close_button.size = Vector2(188, 28)
	close_button.pressed.connect(dismiss)
	sheet.add_child(close_button)
	for tab in tabs:
		tab.focus_neighbor_bottom = tab.get_path_to(body)
	body.focus_neighbor_top = body.get_path_to(tabs[0])
	body.focus_neighbor_bottom = body.get_path_to(close_button)
	close_button.focus_neighbor_top = close_button.get_path_to(body)
	hide()

func present(theme: String) -> void:
	current_theme = theme
	sheet.add_theme_stylebox_override("panel", UiSkin.panel(theme))
	for button in tabs + [close_button]: UiSkin.apply_button(button, theme, 15)
	show()
	show_section(0)

func show_section(index: int) -> void:
	selected = posmod(index, Notices.TITLES.size())
	body.text = Notices.section(selected)
	body.scroll_to_line(0)
	for i in tabs.size():
		tabs[i].add_theme_stylebox_override("normal", UiSkin.button(current_theme, "hover" if i == selected else "normal"))
	body.grab_focus()

func dismiss() -> void:
	hide()
	closed.emit()

func _input(event: InputEvent) -> void:
	if not visible: return
	var cancel := event.is_action_pressed("ui_cancel")
	var section_step := 0
	if event is InputEventJoypadButton and event.pressed:
		cancel = cancel or event.button_index == JOY_BUTTON_B
		if event.button_index == JOY_BUTTON_LEFT_SHOULDER: section_step = -1
		if event.button_index == JOY_BUTTON_RIGHT_SHOULDER: section_step = 1
	if cancel:
		dismiss()
		get_viewport().set_input_as_handled()
	elif section_step != 0:
		show_section(selected + section_step)
		get_viewport().set_input_as_handled()
	elif body.has_focus() and (event.is_action_pressed("ui_down", true) or event.is_action_pressed("ui_up", true)):
		var scroll := body.get_v_scroll_bar()
		scroll.value += 42 if event.is_action_pressed("ui_down", true) else -42
		get_viewport().set_input_as_handled()
