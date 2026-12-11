extends PanelContainer
## Bottom floating dock: one clock, pause, 1x/10x/40x, the day slider, follow, cutaway, mute and volume.
## It owns no time; it only reports what the user asked for. No control takes the keyboard focus (SB-059 R2-1):
## the keyboard drives the app's own shortcuts. Pointer input over the dock never reaches the camera or the slider below.
## Modes: "wide" (one row), "two" (two rows, speed buttons and volume kept) and "narrow" (phone: cycling speed,
## mute without volume, two rows). The app chooses the mode in apply_layout().

signal pause_toggled
signal speed_chosen(speed: float)
signal scrubbed(fraction: float)
signal year_scrubbed(fraction: float)
signal season_step_requested(direction: int)
signal follow_toggled
signal cutaway_toggled
signal sound_toggled
signal volume_changed(volume: float)
signal volume_committed

const I18n = preload("res://museum/core/i18n.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")

var pause_button: Button
var speed_buttons: Array[Button] = []
var speed_cycle_button: Button
var slider: HSlider
var clock_label: Label
var previous_season := Button.new()
var next_season := Button.new()
var season_button: Button
var span := "day"                   # what the slider scrubs: "day" or "year"
var _season_label := ""
var follow_button: Button
var cutaway_button: Button
var sound_button: Button
var volume_slider: HSlider
var dragging := false
var mode := "wide"
var _narrow := false
var _muted := false
var _lang := "en"
var _speed := 1.0
var _paused := false
var _icons := {}

const NARROW_SLIDER_MIN := 48.0
const NARROW_SEPARATION := 4
const NARROW_MARGIN := 8.0
const NARROW_TOUCH := 44.0
const NARROW_BAR_HEIGHT := 104.0          # two rows on a phone
const TWO_BAR_HEIGHT := 104.0
const WIDE_BAR_HEIGHT := 56.0
const BOTTOM_GAP := 10.0
const SPEEDS := [1.0, 10.0, 40.0]

var _stack: VBoxContainer
var _row_top: HBoxContainer
var _row_bottom: HBoxContainer
var _clock_slot: Control

static func next_speed(speed: float) -> float:
	var i := SPEEDS.find(speed)
	return SPEEDS[(i + 1) % SPEEDS.size()] if i >= 0 else SPEEDS[0]

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	add_theme_stylebox_override("panel", MuseumTheme.panel_style())
	_stack = VBoxContainer.new()
	_stack.add_theme_constant_override("separation", 6)
	add_child(_stack)
	_row_top = HBoxContainer.new()
	_row_top.add_theme_constant_override("separation", 8)
	_row_top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_stack.add_child(_row_top)
	_row_bottom = HBoxContainer.new()
	_row_bottom.add_theme_constant_override("separation", 8)
	_row_bottom.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_stack.add_child(_row_bottom)
	_clock_slot = Control.new()
	_clock_slot.mouse_filter = Control.MOUSE_FILTER_IGNORE

	pause_button = Button.new()
	pause_button.custom_minimum_size = Vector2(0, 44)
	pause_button.pressed.connect(func(): pause_toggled.emit())
	speed_cycle_button = Button.new()
	speed_cycle_button.toggle_mode = false
	speed_cycle_button.custom_minimum_size = Vector2(52, 44)
	speed_cycle_button.pressed.connect(func(): speed_chosen.emit(next_speed(_speed)))
	for s in SPEEDS:
		var b := Button.new()
		b.text = "x%d" % int(s)
		b.toggle_mode = true
		b.custom_minimum_size = Vector2(44, 44)
		b.pressed.connect(func(): speed_chosen.emit(s))
		speed_buttons.append(b)
	slider = HSlider.new()
	slider.min_value = 0.0
	slider.max_value = 1.0
	slider.step = 0.0005
	slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	slider.custom_minimum_size = Vector2(48, 44)
	slider.drag_started.connect(func(): dragging = true)
	slider.drag_ended.connect(func(_changed): dragging = false)
	slider.value_changed.connect(func(v):
		if dragging:
			if span == "year":
				year_scrubbed.emit(v)
			else:
				scrubbed.emit(v))
	clock_label = Label.new()
	clock_label.custom_minimum_size = Vector2(56, 0)
	clock_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	clock_label.theme_type_variation = &"StrongLabel"
	clock_label.add_theme_font_size_override("font_size", 20)
	season_button = Button.new()
	season_button.flat = true
	season_button.toggle_mode = true
	season_button.focus_mode = Control.FOCUS_NONE
	season_button.custom_minimum_size = Vector2(0, 16)
	season_button.add_theme_font_size_override("font_size", 10)
	season_button.pressed.connect(_toggle_span)
	_clock_slot.custom_minimum_size = Vector2(100, 44)
	clock_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var clock_box := VBoxContainer.new()
	clock_box.add_theme_constant_override("separation", 0)
	clock_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_clock_slot.add_child(clock_box)
	clock_box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	clock_box.add_child(clock_label)
	var seasons := HBoxContainer.new()
	seasons.add_theme_constant_override("separation", 0)
	seasons.alignment = BoxContainer.ALIGNMENT_CENTER
	clock_box.add_child(seasons)
	for arrow in [previous_season, next_season]:
		arrow.flat = true
		arrow.focus_mode = Control.FOCUS_NONE
		arrow.custom_minimum_size = Vector2(25, 24)
		arrow.add_theme_font_size_override("font_size", 16)
		for style in ["normal", "hover", "pressed"]:
			arrow.add_theme_stylebox_override(style, StyleBoxEmpty.new())
	previous_season.text = "<"
	next_season.text = ">"
	previous_season.pressed.connect(func(): season_step_requested.emit(-1))
	next_season.pressed.connect(func(): season_step_requested.emit(1))
	season_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	seasons.add_child(previous_season)
	seasons.add_child(season_button)
	seasons.add_child(next_season)
	follow_button = Button.new()
	follow_button.toggle_mode = true
	follow_button.custom_minimum_size = Vector2(0, 44)
	follow_button.pressed.connect(func(): follow_toggled.emit())
	cutaway_button = Button.new()
	cutaway_button.toggle_mode = true
	cutaway_button.custom_minimum_size = Vector2(0, 44)
	cutaway_button.pressed.connect(func(): cutaway_toggled.emit())
	sound_button = Button.new()
	sound_button.toggle_mode = true
	sound_button.custom_minimum_size = Vector2(0, 44)
	sound_button.pressed.connect(func(): sound_toggled.emit())
	volume_slider = HSlider.new()
	volume_slider.min_value = 0.0
	volume_slider.max_value = 1.0
	volume_slider.step = 0.05
	volume_slider.custom_minimum_size = Vector2(72, 44)
	volume_slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	volume_slider.value_changed.connect(func(v): volume_changed.emit(v))
	volume_slider.drag_ended.connect(func(_changed): volume_committed.emit())
	for c in [pause_button, speed_cycle_button, follow_button, cutaway_button, sound_button] + speed_buttons + [slider, volume_slider]:
		(c as Control).focus_mode = Control.FOCUS_NONE
	_arrange("wide")
	set_mode("wide")

## Called by the app after a layout change: "wide", "two" or "narrow".
func set_mode(p_mode: String) -> void:
	mode = p_mode
	_narrow = p_mode == "narrow"
	_arrange(p_mode)
	for b in speed_buttons:
		b.visible = p_mode != "narrow"
	speed_cycle_button.visible = p_mode == "narrow"
	volume_slider.visible = p_mode != "narrow"
	clock_label.visible = true
	add_theme_constant_override("separation", NARROW_SEPARATION if p_mode == "narrow" else 8)
	_row_top.add_theme_constant_override("separation", 6 if p_mode == "narrow" else 8)
	_row_bottom.add_theme_constant_override("separation", 6 if p_mode == "narrow" else 8)
	_row_bottom.visible = p_mode != "wide"
	slider.custom_minimum_size.x = NARROW_SLIDER_MIN if p_mode != "wide" else 80.0
	for b in [pause_button, follow_button, cutaway_button]:
		b.custom_minimum_size = Vector2(b.custom_minimum_size.x, 44)
	sound_button.custom_minimum_size = Vector2(NARROW_TOUCH if p_mode == "narrow" else 0.0, 44)
	_refresh_labels()
	_refresh_sound_button()

## Compatibility with the old API (the app calls apply_layout()); true = the phone mode.
func set_narrow(narrow: bool) -> void:
	set_mode("narrow" if narrow else "wide")

func _arrange(p_mode: String) -> void:
	for c in [pause_button, speed_cycle_button, slider, follow_button, cutaway_button, sound_button, volume_slider] + speed_buttons + [_clock_slot]:
		if c.get_parent() != null:
			c.get_parent().remove_child(c)
	for c in [_clock_slot, pause_button] + speed_buttons + [speed_cycle_button, slider]:
		_row_top.add_child(c)
	if p_mode == "wide":
		for c in [follow_button, cutaway_button, sound_button, volume_slider]:
			_row_top.add_child(c)
	else:
		for c in [follow_button, cutaway_button, sound_button, volume_slider]:
			_row_bottom.add_child(c)

func _notification(what: int) -> void:
	if what == NOTIFICATION_PREDELETE and is_instance_valid(speed_cycle_button) and speed_cycle_button.get_parent() == null:
		speed_cycle_button.free()

func speed_cycle_width() -> float:
	return maxf(NARROW_TOUCH, speed_cycle_button.get_combined_minimum_size().x)

func _toggle_span() -> void:
	span = "year" if span == "day" else "day"
	_refresh_labels()

func _refresh_labels() -> void:
	previous_season.tooltip_text = I18n.tr_("ui.previous_season", _lang)
	next_season.tooltip_text = I18n.tr_("ui.next_season", _lang)
	season_button.text = _season_label
	season_button.tooltip_text = I18n.tr_("ui.span_%s" % span, _lang)
	season_button.set_pressed_no_signal(span == "year")
	speed_cycle_button.text = "x%d" % int(_speed)
	speed_cycle_button.tooltip_text = I18n.tr_("ui.speed", _lang)
	pause_button.text = I18n.tr_("ui.play", _lang) if _paused else I18n.tr_("ui.pause", _lang)
	follow_button.text = I18n.tr_("ui.follow", _lang)
	var short := _narrow and not _cutaway_fits()
	cutaway_button.text = I18n.tr_("ui.cutaway_short" if short else "ui.cutaway", _lang)
	cutaway_button.tooltip_text = I18n.tr_("ui.cutaway", _lang) if short else ""

func _cutaway_fits() -> bool:
	var font := cutaway_button.get_theme_font("font")
	var font_size := cutaway_button.get_theme_font_size("font_size")
	var full := font.get_string_size(I18n.tr_("ui.cutaway", _lang), HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	var shown := font.get_string_size(cutaway_button.text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	var parent_w := get_parent_area_size().x if get_parent() is Control else 320.0
	var panel_width := get_theme_stylebox("panel").get_minimum_size().x
	return _row_bottom.get_combined_minimum_size().x + (full - shown) + panel_width <= parent_w - 2.0 * NARROW_MARGIN

func _refresh_sound_button() -> void:
	var label := I18n.tr_("ui.muted" if _muted else "ui.sound", _lang)
	sound_button.tooltip_text = "%s\n%s" % [label, I18n.tr_("ui.sound_note", _lang)]
	sound_button.text = "" if _narrow else label
	sound_button.icon = _icon(_muted) if _narrow else null
	sound_button.set_pressed_no_signal(_muted)

func _icon(muted: bool) -> Texture2D:
	if not _icons.has(muted):
		_icons[muted] = ImageTexture.create_from_image(speaker_image(muted))
	return _icons[muted]

static func speaker_image(muted: bool, size := 18) -> Image:
	var img := Image.create(size, size, false, Image.FORMAT_RGBA8)
	var ss := 4
	for py in size:
		for px in size:
			var hit := 0
			for sy in ss:
				for sx in ss:
					var x := (px + (sx + 0.5) / ss) / size
					var y := (py + (sy + 0.5) / ss) / size
					if _speaker_hit(x, y, muted):
						hit += 1
			img.set_pixel(px, py, Color(1, 1, 1, float(hit) / (ss * ss)))
	return img

static func _speaker_hit(x: float, y: float, muted: bool) -> bool:
	var dy := y - 0.5
	if x >= 0.08 and x <= 0.26 and absf(dy) <= 0.12:
		return true
	if x > 0.26 and x <= 0.48 and absf(dy) <= 0.12 + (x - 0.26) / 0.22 * 0.28:
		return true
	if muted:
		var u := x - 0.76
		return absf(u) <= 0.16 and (absf(u - dy) <= 0.055 or absf(u + dy) <= 0.055)
	var dx := x - 0.48
	var r := sqrt(dx * dx + dy * dy)
	return dx > 0.0 and absf(dy) <= dx * 1.1 and ((r >= 0.2 and r <= 0.27) or (r >= 0.37 and r <= 0.44))

## Reflect the app's state (no signals fired).
func sync(fraction: float, paused: bool, speed: float, follow: bool, cutaway: bool, lang: String, muted := false, volume := 0.5, season := "", year_phase := -1.0) -> void:
	if not dragging:
		slider.set_value_no_signal(year_phase if span == "year" and year_phase >= 0.0 else fraction)
	var hours := fraction * 24.0
	clock_label.text = "%02d:%02d" % [int(hours), int(fmod(hours, 1.0) * 60.0)]
	_paused = paused
	pause_button.text = I18n.tr_("ui.play", lang) if paused else I18n.tr_("ui.pause", lang)
	for i in range(speed_buttons.size()):
		speed_buttons[i].set_pressed_no_signal(int(speed) == int(SPEEDS[i]))
	_speed = speed
	follow_button.set_pressed_no_signal(follow)
	cutaway_button.set_pressed_no_signal(cutaway)
	_lang = lang
	_muted = muted
	_season_label = season
	_refresh_labels()
	_refresh_sound_button()
	volume_slider.set_value_no_signal(volume)

## The whole dock belongs to the UI: a press, drag or wheel over it never reaches the camera or a control below.
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventMouseMotion \
			or event is InputEventScreenTouch or event is InputEventScreenDrag:
		accept_event()
