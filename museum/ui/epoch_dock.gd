extends PanelContainer
## Top centre: the epoch switch (one segment per epoch, labelled with the years from its manifest). It owns no state;
## it reports which epoch was asked for (SB-073). Only shown when the registry lists more than one epoch.
## Pointer only (FOCUS_NONE); the keyboard drives the app's shortcuts.

signal epoch_chosen(epoch_id: String)

const I18n = preload("res://museum/core/i18n.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")
const TOUCH := 44.0

var switch_row: HFlowContainer
var scroll: ScrollContainer            # the rows scroll when the switch is capped to a share of a small screen (SB-358: 15 epochs)
var buttons: Dictionary = {}
var _epochs: Array = []
var _current := ""
var _lang := "en"
var _narrow := false

func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	add_theme_stylebox_override("panel", MuseumTheme.panel_style())
	switch_row = HFlowContainer.new()
	switch_row.add_theme_constant_override("h_separation", 4)
	switch_row.add_theme_constant_override("v_separation", 4)
	switch_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	switch_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll = ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	scroll.add_child(switch_row)
	add_child(scroll)
	switch_row.sort_children.connect(_shrink_to_place)

## The app's layout rect. A Control never shrinks below its minimum, and the row's minimum is only updated when it
## re-sorts, so a dock placed while it still held more buttons (or was narrower) would keep the old height; after
## every re-sort the dock shrinks back to the placed rect (or its new minimum, whichever is taller).
var _placed := Rect2()

func place(rect: Rect2) -> void:
	_placed = rect
	position = rect.position
	size = rect.size

func _shrink_to_place() -> void:
	if _placed.size == Vector2.ZERO:
		return
	var h := maxf(_placed.size.y, get_combined_minimum_size().y)
	if size.y > h + 0.5:
		size = Vector2(size.x, h)

func set_epochs(epochs: Array, current: String) -> void:
	for b in buttons.values():
		switch_row.remove_child(b)      # at once: a queued button would still count in the row's size until the frame ends
		b.queue_free()
	buttons.clear()
	_epochs = epochs
	_current = current
	for e in epochs:
		var b := Button.new()
		b.toggle_mode = true
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(TOUCH, TOUCH)
		b.add_theme_font_size_override("font_size", 14)
		var id: String = str(e.id)
		b.pressed.connect(func(): epoch_chosen.emit(id))
		switch_row.add_child(b)
		buttons[id] = b
	visible = epochs.size() >= 2
	fit_height()
	_refresh()

## Width that keeps every epoch in one row (HFlowContainer alone reports only its widest child).
func preferred_width() -> float:
	var total := 0.0
	var n := 0
	for b in buttons.values():
		if b.visible:
			total += b.get_combined_minimum_size().x
			n += 1
	if n > 1:
		total += switch_row.get_theme_constant("h_separation") * (n - 1)
	var style := get_theme_stylebox("panel")
	return total + style.get_minimum_size().x + 24.0

## Height of the switch when it may use `avail_w` of width, at most `max_h` (the rows then scroll): the buttons wrap like the HFlowContainer's (greedy rows), so a row of
## two-line buttons (an epoch in progress) or many epochs on a phone get the rows they need. Only the live buttons count.
func preferred_height(avail_w: float, max_h: float = INF) -> float:
	var style := get_theme_stylebox("panel")
	var inner := maxf(avail_w - style.get_minimum_size().x, 1.0)
	var sep_x := float(switch_row.get_theme_constant("h_separation"))
	var sep_y := float(switch_row.get_theme_constant("v_separation"))
	var rows := 0
	var row_w := 0.0
	var row_h := 0.0
	var total_h := 0.0
	for b in buttons.values():
		var m: Vector2 = b.get_combined_minimum_size()
		if rows > 0 and row_w + sep_x + m.x <= inner:
			row_w += sep_x + m.x
			row_h = maxf(row_h, m.y)
		else:
			total_h += row_h + (sep_y if rows > 1 else 0.0)
			rows += 1
			row_w = m.x
			row_h = m.y
	total_h += row_h + (sep_y if rows > 1 else 0.0)
	return minf(total_h + style.get_minimum_size().y, maxf(max_h, TOUCH + style.get_minimum_size().y))

func set_narrow(narrow: bool) -> void:
	_narrow = narrow
	for b in buttons.values():
		b.add_theme_font_size_override("font_size", 13 if narrow else 14)
	_refresh()

## `state` is core/epoch.gd's transition_state while a transition runs, {} otherwise. A running transition disables the switch.
func sync(current: String, state: Dictionary, lang: String) -> void:
	_current = current
	_lang = lang
	for b in buttons.values():
		b.disabled = not state.is_empty()
	fit_height()
	_refresh()

## Kept for the app's old callers; the layout now sizes the dock from its minimum.
func fit_height() -> void:
	pass

func _refresh() -> void:
	for e in _epochs:
		var b: Button = buttons[str(e.id)]
		b.text = button_text(e, _lang, _narrow)
		b.tooltip_text = I18n.tr_("ui.epoch", _lang)
		b.set_pressed_no_signal(str(e.id) == _current)

## The years, and for an epoch still in progress (SB-364) a second line with the "in progress" label.
## `compact` (a phone): a leading "around" becomes "~", so all registered epochs fit above the time bar at 320 px.
static func button_text(e: Dictionary, lang: String, compact: bool = false) -> String:
	var text: String = I18n.pick(e.label, lang)
	var around: String = I18n.tr_("ui.epoch_around", lang) + " "
	if compact and text.begins_with(around):
		text = "~ " + text.substr(around.length())
	if e.get("draft", false):
		text += "\n" + I18n.tr_("ui.epoch_draft", lang)
	return text

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton or event is InputEventMouseMotion \
			or event is InputEventScreenTouch or event is InputEventScreenDrag:
		accept_event()
