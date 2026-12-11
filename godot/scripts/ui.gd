extends CanvasLayer

signal start_requested
signal resume_requested
signal quit_requested

var root: Control
var menu: PanelContainer
var pause_panel: PanelContainer
var message_label: Label
var hud_label: Label
var is_paused := false

func _ready() -> void:
    _build_ui()

func _build_ui() -> void:
    root = Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(root)

    hud_label = Label.new()
    hud_label.position = Vector2(24, 20)
    hud_label.add_theme_font_size_override("font_size", 15)
    hud_label.add_theme_color_override("font_color", Color("#e8e4d7"))
    hud_label.text = "D14  /  RESIDENTIAL HABITAT"
    root.add_child(hud_label)

    message_label = Label.new()
    message_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
    message_label.position = Vector2(-260, -92)
    message_label.size = Vector2(520, 48)
    message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    message_label.add_theme_font_size_override("font_size", 16)
    message_label.add_theme_color_override("font_color", Color("#f0c98b"))
    root.add_child(message_label)

    menu = _make_panel("DISTRICT 14", "A SMALL PLACE / A LIVING WORLD", "ENTER WORLD")
    root.add_child(menu)
    _add_button(menu, "ENTER WORLD", func(): start_requested.emit())
    _add_button(menu, "QUIT", func(): quit_requested.emit())

    pause_panel = _make_panel("PAUSE", "SESSION SUSPENDED", "CONTINUE")
    root.add_child(pause_panel)
    _add_button(pause_panel, "CONTINUE", func(): resume_requested.emit())
    _add_button(pause_panel, "QUIT TO DESKTOP", func(): quit_requested.emit())
    pause_panel.visible = false

func _make_panel(title_text: String, subtitle: String, _button_text: String) -> PanelContainer:
    var panel := PanelContainer.new()
    panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-230, -190)
    panel.size = Vector2(460, 380)
    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.055, 0.07, 0.065, 0.96)
    style.border_color = Color("#b68a57")
    style.set_border_width_all(1)
    style.set_corner_radius_all(3)
    style.content_margin_left = 34
    style.content_margin_right = 34
    style.content_margin_top = 30
    style.content_margin_bottom = 30
    panel.add_theme_stylebox_override("panel", style)
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 18)
    panel.add_child(column)
    var eyebrow := Label.new()
    eyebrow.text = "D14  /  HABITAT SANDBOX"
    eyebrow.add_theme_color_override("font_color", Color("#b68a57"))
    column.add_child(eyebrow)
    var title := Label.new()
    title.text = title_text
    title.add_theme_font_size_override("font_size", 38)
    title.add_theme_color_override("font_color", Color("#f0eadc"))
    column.add_child(title)
    var line := HSeparator.new()
    column.add_child(line)
    var copy := Label.new()
    copy.text = subtitle
    copy.add_theme_color_override("font_color", Color("#aeb6ad"))
    column.add_child(copy)
    return panel

func _add_button(panel: PanelContainer, text_value: String, callback: Callable) -> void:
    var column := panel.get_child(0) as VBoxContainer
    var button := Button.new()
    button.text = text_value
    button.custom_minimum_size = Vector2(0, 48)
    button.add_theme_font_size_override("font_size", 15)
    button.add_theme_color_override("font_color", Color("#f0eadc"))
    var normal := StyleBoxFlat.new()
    normal.bg_color = Color("#314b47")
    normal.border_color = Color("#6d9a8b")
    normal.set_border_width_all(1)
    normal.set_corner_radius_all(2)
    button.add_theme_stylebox_override("normal", normal)
    button.pressed.connect(callback)
    column.add_child(button)

func set_hud_text(value: String) -> void:
    hud_label.text = value

func show_main_menu() -> void:
    menu.visible = true
    pause_panel.visible = false

func hide_main_menu() -> void:
    menu.visible = false

func show_pause(value: bool) -> void:
    is_paused = value
    pause_panel.visible = value

func show_message(value: String) -> void:
    message_label.text = value
    message_label.visible = true
    await get_tree().create_timer(2.6).timeout
    if is_instance_valid(message_label) and message_label.text == value:
        message_label.visible = false
