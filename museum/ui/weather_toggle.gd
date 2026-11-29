extends VBoxContainer
## Weather and quality, inside the Settings popover (SB-015). The weather is a simulation, never "(F)" (SB-059 R2-3).
## It owns no setting; it only reports what the user asked for.

signal weather_toggled
signal quality_toggled

const I18n = preload("res://museum/core/i18n.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")
const TOUCH := 44.0

var weather_button: Button
var quality_button: Button
var _narrow := false
var _interacting := false
var _shown_enabled: Variant = null

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	add_theme_constant_override("separation", 6)
	weather_button = Button.new()
	weather_button.toggle_mode = true
	weather_button.action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS
	weather_button.custom_minimum_size = Vector2(0, TOUCH)
	weather_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	weather_button.pressed.connect(func(): weather_toggled.emit())
	add_child(weather_button)
	quality_button = Button.new()
	quality_button.custom_minimum_size = Vector2(0, TOUCH)
	quality_button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	quality_button.pressed.connect(func(): quality_toggled.emit())
	add_child(quality_button)
	for b in [weather_button, quality_button]:
		b.focus_mode = Control.FOCUS_NONE

func _on_control_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch or event is InputEventMouseButton:
		if event.pressed:
			_interacting = true
		else:
			_interacting = false
	elif event is InputEventMouseMotion or event is InputEventScreenDrag:
		pass

func set_narrow(narrow: bool, _narrow_top := 8.0) -> void:
	_narrow = narrow
	for b in [weather_button, quality_button]:
		b.custom_minimum_size = Vector2(0, TOUCH)

## Reflect the state (no signals fired).
func sync(enabled: bool, quality: String, lang: String) -> void:
	var note := I18n.tr_("ui.weather_note", lang)
	weather_button.text = "%s  ·  %s" % [I18n.tr_("ui.weather_switch", lang), I18n.tr_("ui.on" if enabled else "ui.off", lang)]
	weather_button.tooltip_text = note
	if _shown_enabled == null or enabled != _shown_enabled:
		weather_button.set_pressed_no_signal(enabled)
		_shown_enabled = enabled
	quality_button.text = I18n.tr_("ui.weather_quality_%s" % quality, lang)
	quality_button.tooltip_text = "%s\n%s" % [I18n.tr_("ui.weather_quality_note", lang), note]
	quality_button.visible = enabled
	quality_button.disabled = not enabled

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventMouseMotion \
			or event is InputEventScreenTouch or event is InputEventScreenDrag:
		accept_event()
