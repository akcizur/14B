extends CanvasLayer
var message_label: Label
var pause_panel: PanelContainer

func _ready() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(root)
	var crosshair := Label.new()
	crosshair.text = "+"
	crosshair.add_theme_font_size_override("font_size", 22)
	crosshair.add_theme_color_override("font_color", Color("#f4e7ca"))
	crosshair.anchor_left = 0.5
	crosshair.anchor_top = 0.5
	crosshair.anchor_right = 0.5
	crosshair.anchor_bottom = 0.5
	crosshair.position = Vector2(-7, -15)
	root.add_child(crosshair)
	var help := Label.new()
	help.text = "WASD pohyb   SHIFT běh   SPACE skok   E interakce   ESC pauza"
	help.position = Vector2(24, 22)
	help.add_theme_font_size_override("font_size", 15)
	help.add_theme_color_override("font_color", Color("#f4e7ca"))
	root.add_child(help)
	message_label = Label.new()
	message_label.text = "DISTRICT 14  /  MAIN STREET"
	message_label.position = Vector2(24, 56)
	message_label.add_theme_font_size_override("font_size", 18)
	message_label.add_theme_color_override("font_color", Color("#e6b978"))
	root.add_child(message_label)
	pause_panel = PanelContainer.new()
	pause_panel.visible = false
	pause_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	pause_panel.custom_minimum_size = Vector2(360, 170)
	var column := VBoxContainer.new()
	pause_panel.add_child(column)
	var title := Label.new()
	title.text = "DISTRICT 14"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	column.add_child(title)
	var resume := Button.new()
	resume.text = "Pokračovat"
	resume.pressed.connect(func(): get_tree().root.get_node("District14")._set_paused(false))
	column.add_child(resume)
	var hint := Label.new()
	hint.text = "ESC  /  návrat do ulice"
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(hint)
	root.add_child(pause_panel)

func show_message(value: String) -> void:
	message_label.text = value

func set_paused(value: bool) -> void:
	pause_panel.visible = value
