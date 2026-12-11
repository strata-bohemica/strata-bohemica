extends Control
## Top-left identity and status, top-right Settings, and their two popovers (help, settings with weather).
## A full-screen transparent catcher under an open popover consumes the click that closes it, so it cannot pick a homestead.
## Hidden popovers are invisible and every control is pointer-only (FOCUS_NONE), like the rest of the UI.

const I18n = preload("res://museum/core/i18n.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")
const WeatherToggle = preload("res://museum/ui/weather_toggle.gd")

signal landscape_requested
signal season_step_requested(direction: int)
signal settings_requested
signal help_requested
signal collection_requested(index: int)

var collection_menu := MenuButton.new()
var collection := preload("res://museum/core/schema.gd").load_json("res://museum/data/exhibits/collection.json") as Array

var identity: PanelContainer
var title_label: Label
var subtitle_label: Label
var status_label: Label
var help_button: Button
var mark: TextureRect
var settings_button: Button
var catcher: Control
var help_popover: PanelContainer
var settings_popover: PanelContainer
var weather: WeatherToggle
var help_title: Label
var camera_help: Label
var shortcuts: Label
var settings_title: Label
var season_label := Label.new()
var previous_season_button := Button.new()
var next_season_button := Button.new()
var compass := preload("res://museum/ui/spectator_compass.gd").new()
var landscape_button := Button.new()
var child_camera := CheckButton.new()

var _open := ""
var _lang := "en"
var _narrow := false
var _viewport := Vector2(1280, 720)

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(compass)
	catcher = Control.new()
	catcher.visible = false
	catcher.mouse_filter = Control.MOUSE_FILTER_STOP
	catcher.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	catcher.gui_input.connect(_on_catcher_input)
	add_child(catcher)

	identity = PanelContainer.new()
	identity.mouse_filter = Control.MOUSE_FILTER_STOP
	identity.add_theme_stylebox_override("panel", MuseumTheme.panel_style())
	add_child(identity)
	var id_row := HBoxContainer.new()
	id_row.add_theme_constant_override("separation", 8)
	identity.add_child(id_row)
	mark = TextureRect.new()
	mark.texture = load("res://museum/ui/brand/mark.png")
	mark.custom_minimum_size = Vector2(36, 36)
	mark.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	mark.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	mark.mouse_filter = Control.MOUSE_FILTER_PASS
	id_row.add_child(mark)
	var texts := VBoxContainer.new()
	texts.add_theme_constant_override("separation", 0)
	texts.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	id_row.add_child(texts)
	title_label = Label.new()
	title_label.text = "Strata Bohemica"
	title_label.theme_type_variation = &"TitleLabel"
	title_label.add_theme_font_size_override("font_size", 20)
	texts.add_child(title_label)
	subtitle_label = Label.new()
	subtitle_label.add_theme_font_size_override("font_size", 12)
	subtitle_label.add_theme_color_override("font_color", MuseumTheme.STRAW)
	subtitle_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	subtitle_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	subtitle_label.clip_text = true
	texts.add_child(subtitle_label)
	status_label = Label.new()
	status_label.add_theme_font_size_override("font_size", 13)
	status_label.add_theme_color_override("font_color", MuseumTheme.BONE)
	status_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	status_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	status_label.clip_text = true
	texts.add_child(status_label)
	help_button = Button.new()
	help_button.text = "?"
	help_button.custom_minimum_size = Vector2(44, 44)
	help_button.tooltip_text = I18n.tr_("ui.help", "en")
	help_button.focus_mode = Control.FOCUS_NONE
	help_button.pressed.connect(func(): help_requested.emit())
	id_row.add_child(help_button)

	settings_button = Button.new()
	settings_button.custom_minimum_size = Vector2(0, 44)
	settings_button.focus_mode = Control.FOCUS_NONE
	settings_button.pressed.connect(func(): settings_requested.emit())
	add_child(settings_button)

	help_popover = PanelContainer.new()
	help_popover.visible = false
	help_popover.mouse_filter = Control.MOUSE_FILTER_STOP
	help_popover.add_theme_stylebox_override("panel", MuseumTheme.panel_style(0.98))
	add_child(help_popover)
	var help_box := VBoxContainer.new()
	help_box.add_theme_constant_override("separation", 6)
	help_popover.add_child(help_box)
	help_title = Label.new()
	help_title.theme_type_variation = &"StrongLabel"
	help_box.add_child(help_title)
	camera_help = Label.new()
	camera_help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	camera_help.add_theme_font_size_override("font_size", 14)
	help_box.add_child(camera_help)
	shortcuts = Label.new()
	shortcuts.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	shortcuts.add_theme_font_size_override("font_size", 13)
	shortcuts.add_theme_color_override("font_color", MuseumTheme.STRAW)
	help_box.add_child(shortcuts)
	help_box.add_child(collection_menu)
	collection_menu.get_popup().id_pressed.connect(func(index: int): collection_requested.emit(index))
	for i in collection.size():
		collection_menu.get_popup().add_item("", i)

	settings_popover = PanelContainer.new()
	settings_popover.visible = false
	settings_popover.mouse_filter = Control.MOUSE_FILTER_STOP
	settings_popover.add_theme_stylebox_override("panel", MuseumTheme.panel_style(0.98))
	add_child(settings_popover)
	var set_box := VBoxContainer.new()
	set_box.add_theme_constant_override("separation", 6)
	settings_popover.add_child(set_box)
	settings_title = Label.new()
	settings_title.theme_type_variation = &"StrongLabel"
	set_box.add_child(settings_title)
	weather = WeatherToggle.new()
	set_box.add_child(weather)
	var season_row := HBoxContainer.new()
	set_box.add_child(season_row)
	previous_season_button.name = "PreviousSeason"
	previous_season_button.text = "<"
	next_season_button.name = "NextSeason"
	next_season_button.text = ">"
	for arrow in [previous_season_button, next_season_button]:
		arrow.focus_mode = Control.FOCUS_NONE
		arrow.custom_minimum_size = Vector2(44, 44)
	previous_season_button.pressed.connect(func(): season_step_requested.emit(-1))
	next_season_button.pressed.connect(func(): season_step_requested.emit(1))
	season_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	season_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	season_row.add_child(previous_season_button)
	season_row.add_child(season_label)
	season_row.add_child(next_season_button)
	landscape_button.name = "LandscapeButton"
	landscape_button.visible = false
	landscape_button.focus_mode = Control.FOCUS_NONE
	landscape_button.custom_minimum_size = Vector2(44, 44)
	landscape_button.pressed.connect(func(): landscape_requested.emit())
	set_box.add_child(landscape_button)
	child_camera.name = "ChildCamera"
	child_camera.focus_mode = Control.FOCUS_NONE
	child_camera.visible = false
	child_camera.custom_minimum_size = Vector2(44, 44)
	set_box.add_child(child_camera)

	for c in [identity, settings_button, help_popover, settings_popover]:
		c.z_index = 20
	catcher.z_index = 10
	for c in [identity, help_popover, settings_popover]:
		c.gui_input.connect(_on_surface_input)

func sync_landscape(available: bool, mini: bool, lang: String) -> void:
	landscape_button.visible = available
	child_camera.visible = available and mini
	if available:
		landscape_button.text = I18n.tr_("ui.use_maxi" if mini else "ui.use_mini", lang)

func _on_surface_input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventMouseMotion \
			or event is InputEventScreenTouch or event is InputEventScreenDrag:
		accept_event()

func _on_catcher_input(event: InputEvent) -> void:
	if (event is InputEventMouseButton and event.pressed) or (event is InputEventScreenTouch and event.pressed):
		close_popover()
		accept_event()
	elif event is InputEventMouseButton or event is InputEventMouseMotion \
			or event is InputEventScreenTouch or event is InputEventScreenDrag:
		accept_event()

func open_help() -> void:
	_open_popover("help")

func open_settings() -> void:
	_open_popover("settings")

func _open_popover(which: String) -> void:
	_open = which
	catcher.visible = true
	help_popover.visible = which == "help"
	settings_popover.visible = which == "settings"
	_position_popovers()

## Close the highest (the only) open popover. Returns whether an Escape was consumed.
func close_popover() -> bool:
	if _open == "":
		return false
	_open = ""
	catcher.visible = false
	help_popover.visible = false
	settings_popover.visible = false
	return true

func has_open_popover() -> bool:
	return _open != ""

## Re-fit an open popover after its content changed (the quality row hides with the weather).
func refresh_popover() -> void:
	if _open != "":
		_position_popovers()

func set_narrow(narrow: bool) -> void:
	_narrow = narrow
	mark.visible = true
	subtitle_label.visible = not narrow
	identity.custom_minimum_size.x = 240.0 if narrow else 420.0
	title_label.add_theme_font_size_override("font_size", 17 if narrow else 20)
	mark.custom_minimum_size = Vector2(26, 26) if narrow else Vector2(36, 36)
	settings_button.text = "⚙" if narrow else "⚙  " + I18n.tr_("ui.settings", _lang)
	settings_button.custom_minimum_size = Vector2(44, 44) if narrow else Vector2(0, 44)
	weather.set_narrow(narrow)
	_refresh_texts()
	_position_popovers()

## All static and language-dependent text; called by the app on start and when the language changes.
func sync(lang: String) -> void:
	_lang = lang
	_refresh_texts()

func _refresh_texts() -> void:
	title_label.text = "Strata Bohemica"
	subtitle_label.text = I18n.tr_("ui.brand_subtitle", _lang)
	help_button.tooltip_text = I18n.tr_("ui.help", _lang)
	settings_button.text = "⚙" if _narrow else "⚙  " + I18n.tr_("ui.settings", _lang)
	collection_menu.text = I18n.tr_("ui.collection", _lang)
	for i in collection.size():
		collection_menu.get_popup().set_item_text(i, I18n.pick(collection[i].title, _lang))
	help_title.text = I18n.tr_("ui.help_title", _lang)
	camera_help.text = I18n.tr_("ui.camera_help", _lang)
	shortcuts.text = I18n.tr_("ui.help", _lang)
	settings_title.text = I18n.tr_("ui.settings", _lang)
	child_camera.text = I18n.tr_("ui.child_camera", _lang)
	previous_season_button.tooltip_text = I18n.tr_("ui.previous_season", _lang)
	next_season_button.tooltip_text = I18n.tr_("ui.next_season", _lang)

## Place identity, settings button and the popovers inside the layout rects the app computed.
func apply_layout(top: Dictionary, viewport: Vector2) -> void:
	_viewport = viewport
	size = viewport
	var identity_rect: Rect2 = top.identity
	identity.position = identity_rect.position
	identity.size = identity_rect.size
	var playback: Rect2 = top.playback
	compass.position = playback.position - Vector2(0, compass.size.y + MuseumTheme.GAP)
	var settings_rect: Rect2 = top.settings
	settings_button.position = settings_rect.position
	settings_button.size = settings_rect.size
	_position_popovers()

func _position_popovers() -> void:
	var m := MuseumTheme.MARGIN_PHONE if _narrow else MuseumTheme.MARGIN_DESKTOP
	var width := clampf(_viewport.x - 2.0 * m, 240.0, 380.0)
	camera_help.custom_minimum_size.x = width - 32.0
	shortcuts.custom_minimum_size.x = width - 32.0
	help_popover.custom_minimum_size = Vector2(width, 0)
	help_popover.size = Vector2(width, help_popover.get_combined_minimum_size().y)
	help_popover.position = Vector2(m, identity.position.y + maxf(identity.size.y, identity.get_combined_minimum_size().y) + MuseumTheme.GAP)
	settings_popover.custom_minimum_size.x = width
	settings_popover.size = Vector2(width, settings_popover.get_combined_minimum_size().y)
	settings_popover.position = Vector2(
		clampf(settings_button.position.x + settings_button.size.x - width, m, _viewport.x - m - width),
		settings_button.position.y + settings_button.size.y + MuseumTheme.GAP)

func set_detail_hidden(hidden: bool) -> void:
	identity.visible = not hidden
	settings_button.visible = not hidden
	if hidden:
		close_popover()
