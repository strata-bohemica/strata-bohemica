extends PanelContainer
## Top centre: the epoch switch as a dropdown (SB-073, reworked from a row of one button per epoch). Closed it is one
## button with the current epoch; open it lists every epoch in a panel below, finished epochs first, epochs in
## progress (SB-364) after them with a one-line "in progress" tag. It owns no state; it reports which epoch was asked
## for. Pointer only (FOCUS_NONE); the keyboard drives the app's shortcuts, Escape closes the list.

signal epoch_chosen(epoch_id: String)

const I18n = preload("res://museum/core/i18n.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")
const TOUCH := 44.0
const LIST_MAX_SHARE := 0.6        # of the screen height; a longer list scrolls
const WIDE_COLUMNS := 2            # list columns on a wide screen (one on a phone)

var toggle: Button                 # the closed switch: the current epoch and an arrow
var list_panel: PanelContainer     # the open list, top level so the layout never clips or moves it
var scroll: ScrollContainer
var grid: GridContainer
var buttons: Dictionary = {}       # epoch id -> its row in the list, in list order
var _epochs: Array = []
var _current := ""
var _lang := "en"
var _narrow := false
var _locked := false
var _arrow: ImageTexture

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	add_theme_stylebox_override("panel", MuseumTheme.panel_style())
	_arrow = _arrow_texture()
	toggle = Button.new()
	toggle.focus_mode = Control.FOCUS_NONE
	toggle.custom_minimum_size = Vector2(TOUCH, TOUCH)
	toggle.icon = _arrow
	toggle.icon_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	toggle.expand_icon = false
	toggle.clip_text = true
	toggle.add_theme_font_size_override("font_size", 14)
	toggle.add_theme_color_override("icon_normal_color", MuseumTheme.BONE)
	toggle.add_theme_color_override("icon_hover_color", MuseumTheme.BONE)
	toggle.add_theme_color_override("icon_pressed_color", MuseumTheme.BONE)
	toggle.add_theme_color_override("icon_disabled_color", MuseumTheme.DISABLED)
	toggle.pressed.connect(_toggle_list)
	add_child(toggle)
	list_panel = PanelContainer.new()
	list_panel.top_level = true
	list_panel.z_index = 60
	list_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	list_panel.add_theme_stylebox_override("panel", MuseumTheme.panel_style())
	list_panel.visible = false
	scroll = ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	grid = GridContainer.new()
	grid.add_theme_constant_override("h_separation", 4)
	grid.add_theme_constant_override("v_separation", 4)
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(grid)
	list_panel.add_child(scroll)
	add_child(list_panel)
	visibility_changed.connect(func(): if not is_visible_in_tree(): close())

## The app's layout rect (the closed switch); the open list hangs below it.
var _placed := Rect2()

func place(rect: Rect2) -> void:
	_placed = rect
	position = rect.position
	size = rect.size
	_place_list()

func is_open() -> bool:
	return list_panel.visible

func close() -> void:
	list_panel.visible = false

func set_epochs(epochs: Array, current: String) -> void:
	for b in buttons.values():
		grid.remove_child(b)            # at once: a queued button would still count in the grid's size until the frame ends
		b.queue_free()
	buttons.clear()
	_epochs = _listed(epochs)
	_current = current
	toggle.icon = _arrow if _epochs.size() > 1 else null
	for e in _epochs:
		var b := Button.new()
		b.toggle_mode = true
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(TOUCH, TOUCH)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.add_theme_font_size_override("font_size", 14)
		var id: String = str(e.id)
		b.pressed.connect(func(): _choose(id))
		grid.add_child(b)
		buttons[id] = b
	visible = epochs.size() >= 2
	close()
	_refresh()

## Finished epochs first, then those in progress; each group keeps the registry's order (which is chronological).
static func _listed(epochs: Array) -> Array:
	var done := []
	var draft := []
	for e in epochs:
		(draft if e.get("draft", false) else done).append(e)
	return done + draft

## Width of the closed switch: the longest epoch label plus the arrow, so the width does not jump when the epoch changes.
func preferred_width() -> float:
	var font := toggle.get_theme_font("font")
	var fs := toggle.get_theme_font_size("font_size")
	var widest := 0.0
	for e in _epochs:
		widest = maxf(widest, font.get_string_size(toggle_text(e, _lang, _narrow), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x)
	var button_pad := toggle.get_theme_stylebox("normal").get_minimum_size().x
	return widest + button_pad + _arrow.get_width() + 12.0 + get_theme_stylebox("panel").get_minimum_size().x

## Height of the closed switch: one touch row (the list is a popup, so it never makes the dock taller).
func preferred_height() -> float:
	return TOUCH + get_theme_stylebox("panel").get_minimum_size().y

## The language the switch measures and labels itself in; the app sets it before it lays the screen out.
func set_lang(lang: String) -> void:
	_lang = lang
	_refresh()

func set_narrow(narrow: bool) -> void:
	_narrow = narrow
	var fs := 13 if narrow else 14
	toggle.add_theme_font_size_override("font_size", fs)
	for b in buttons.values():
		b.add_theme_font_size_override("font_size", fs)
	_refresh()

## `state` is core/epoch.gd's transition_state while a transition runs, {} otherwise. A running transition disables the
## switch (and closes the list).
func sync(current: String, state: Dictionary, lang: String) -> void:
	_current = current
	_lang = lang
	_locked = buttons.size() < 2 or not state.is_empty()
	if _locked:
		close()
	toggle.disabled = _locked
	for b in buttons.values():
		b.disabled = _locked
	_refresh()

func _toggle_list() -> void:
	if list_panel.visible:
		close()
		return
	if _locked or buttons.is_empty():
		return
	_place_list()
	list_panel.visible = true

func _choose(id: String) -> void:
	close()
	epoch_chosen.emit(id)

func _refresh() -> void:
	toggle.text = _toggle_label()
	toggle.tooltip_text = I18n.tr_("ui.epoch", _lang)
	for e in _epochs:
		var b: Button = buttons[str(e.id)]
		b.text = list_text(e, _lang, _narrow)
		b.tooltip_text = I18n.tr_("ui.epoch", _lang)
		b.set_pressed_no_signal(str(e.id) == _current)
		b.modulate = Color(1, 1, 1, 0.72) if e.get("draft", false) else Color.WHITE
	if list_panel.visible:
		_place_list()

func _toggle_label() -> String:
	for e in _epochs:
		if str(e.id) == _current:
			return toggle_text(e, _lang, _narrow)
	return I18n.tr_("ui.epoch", _lang)

## Columns, width and height of the open list for the screen it is on, then its position below the closed switch.
func _place_list() -> void:
	if grid == null or _epochs.is_empty():
		return
	var vp := get_viewport_rect().size if is_inside_tree() else Vector2(1280, 720)
	var margin := 8.0
	grid.columns = 1 if _narrow else mini(WIDE_COLUMNS, _epochs.size())
	var col_w := 0.0
	for b in buttons.values():
		col_w = maxf(col_w, b.get_combined_minimum_size().x)
	var style := list_panel.get_theme_stylebox("panel")
	var pad := style.get_minimum_size()
	var w := col_w * grid.columns + 4.0 * (grid.columns - 1) + pad.x
	w = clampf(maxf(w, _placed.size.x), TOUCH, vp.x - 2.0 * margin)
	var rows := ceili(float(_epochs.size()) / grid.columns)
	var content_h := rows * TOUCH + 4.0 * (rows - 1) + pad.y
	var top := _placed.end.y + 4.0
	var h := minf(content_h, minf(vp.y * LIST_MAX_SHARE, vp.y - top - margin))
	h = maxf(h, TOUCH + pad.y)
	var x := clampf(_placed.position.x + (_placed.size.x - w) * 0.5, margin, vp.x - margin - w)
	list_panel.position = Vector2(x, top)
	list_panel.size = Vector2(w, h)

func _input(event: InputEvent) -> void:
	if not list_panel.visible:
		return
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		close()
		get_viewport().set_input_as_handled()
	elif (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT) or (event is InputEventScreenTouch and event.pressed):
		var at: Vector2 = event.position
		if not list_panel.get_global_rect().has_point(at) and not get_global_rect().has_point(at):
			close()          # a click elsewhere closes the list and still reaches what it hit

## The years of the epoch, with the arrow added by the button's icon; for an epoch in progress the tag follows.
## `compact` (a phone): a leading "around" becomes "~", so the switch stays narrow.
static func toggle_text(e: Dictionary, lang: String, compact: bool = false) -> String:
	return label_text(e, lang, compact)

## List rows may use a short epoch name. Draft rows also carry the "in progress" label.
static func list_text(e: Dictionary, lang: String, compact: bool = false) -> String:
	var menu_name = e.get("menu_name")
	var text := I18n.pick(menu_name, lang) if menu_name is Dictionary else label_text(e, lang, compact)
	if e.get("draft", false):
		text += " · " + I18n.tr_("ui.epoch_draft", lang)
	return text

static func label_text(e: Dictionary, lang: String, compact: bool = false) -> String:
	var text: String = I18n.pick(e.label, lang)
	var around: String = I18n.tr_("ui.epoch_around", lang) + " "
	if compact and text.begins_with(around):
		text = "~ " + text.substr(around.length())
	return text

## A small downward triangle (the font has no reliable arrow glyph).
static func _arrow_texture() -> ImageTexture:
	var w := 12
	var h := 7
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	for y in h:
		var half := (w - 1) * 0.5 * (1.0 - float(y) / (h - 1))
		for x in w:
			if absf(x - (w - 1) * 0.5) <= half + 0.01:
				img.set_pixel(x, y, Color.WHITE)
	return ImageTexture.create_from_image(img)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventMouseMotion \
			or event is InputEventScreenTouch or event is InputEventScreenDrag:
		accept_event()
