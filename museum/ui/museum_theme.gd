extends RefCounted
## The museum's shared UI theme: brand colours, IBM Plex Sans / Fraunces type, flat panels and controls.
## Only presentation; no component owns application state. Built once by app/museum_village.gd.

const SOIL := Color("#1E1914")
const INK := Color("#2A211A")
const BONE := Color("#F3EBDD")
const PATINA := Color("#5E9C8A")
const BRONZE := Color("#D1A24B")
const CLAY := Color("#C46A3F")
const HUMUS := Color("#8A6B4B")
const HUMUS_DARK := Color("#5A4635")
const STRAW := Color("#E6D5A8")
const DISABLED := Color("#6B6158")

const RADIUS := 12
const GAP := 8
const MARGIN_DESKTOP := 16
const MARGIN_PHONE := 8
const TOUCH := 44.0

const BODY_FONT := "res://museum/ui/fonts/IBMPlexSans-Regular.ttf"
const STRONG_FONT := "res://museum/ui/fonts/IBMPlexSans-SemiBold.ttf"
const TITLE_FONT := "res://museum/ui/fonts/Fraunces-SemiBold.ttf"

## A flat panel used by every floating surface (the dock, the top bars, the popovers).
static func panel_style(alpha := 0.94, radius := RADIUS) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = Color(SOIL, alpha)
	s.border_color = Color(HUMUS, 0.75)
	s.set_border_width_all(1)
	s.set_corner_radius_all(radius)
	s.set_content_margin_all(8)
	return s

## A button face: flat, with a border so active and focused states never rely on colour alone.
static func button_style(bg: Color, border: Color, width := 1, radius := 10) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(width)
	s.set_corner_radius_all(radius)
	s.content_margin_left = 12
	s.content_margin_right = 12
	s.content_margin_top = 8
	s.content_margin_bottom = 8
	return s

static func _grabber(fill: Color, ring: Color, size := 18) -> ImageTexture:
	var img := Image.create(size, size, false, Image.FORMAT_RGBA8)
	img.fill(Color(0, 0, 0, 0))
	var c := (size - 1) * 0.5
	for y in size:
		for x in size:
			var d := Vector2(x - c, y - c).length()
			var col := Color(0, 0, 0, 0)
			if d <= c - 1.0:
				col = fill
			elif d <= c - 0.2:
				col = ring
			img.set_pixel(x, y, col)
	return ImageTexture.create_from_image(img)

## Build the theme. Every styled control inherits it from its nearest Control ancestor.
static func build() -> Theme:
	var th := Theme.new()
	var body: Font = load(BODY_FONT)
	var strong: Font = load(STRONG_FONT)
	var title: Font = load(TITLE_FONT)
	th.default_font = body
	th.default_font_size = 16

	th.set_font("font", "TitleLabel", title)
	th.set_font_size("font_size", "TitleLabel", 22)
	th.set_color("font_color", "TitleLabel", BONE)
	th.set_font("font", "StrongLabel", strong)
	th.set_color("font_color", "StrongLabel", BONE)

	th.set_color("font_color", "Label", BONE)
	th.set_color("font_shadow_color", "Label", Color(SOIL, 0.0))
	th.set_color("font_color", "RichTextLabel", BONE)
	th.set_color("default_color", "RichTextLabel", BONE)
	th.set_font_size("normal_font_size", "RichTextLabel", 16)

	th.set_stylebox("panel", "PanelContainer", panel_style())
	th.set_stylebox("panel", "Panel", panel_style())

	th.set_font_size("font_size", "Button", 15)
	th.set_color("font_color", "Button", BONE)
	th.set_color("font_hover_color", "Button", BONE)
	th.set_color("font_pressed_color", "Button", BONE)
	th.set_color("font_focus_color", "Button", BONE)
	th.set_color("font_disabled_color", "Button", DISABLED)
	th.set_stylebox("normal", "Button", button_style(INK, Color(HUMUS, 0.8), 1))
	th.set_stylebox("hover", "Button", button_style(Color("#3A2E24"), BRONZE, 1))
	th.set_stylebox("pressed", "Button", button_style(Color("#24443C"), PATINA, 2))
	th.set_stylebox("hover_pressed", "Button", button_style(Color("#2C5248"), PATINA, 2))
	th.set_stylebox("disabled", "Button", button_style(Color(SOIL, 0.55), Color(HUMUS, 0.4), 1))
	th.set_stylebox("focus", "Button", button_style(Color(0, 0, 0, 0), BRONZE, 2))
	th.set_constant("h_separation", "Button", 8)

	th.set_stylebox("normal", "CheckButton", button_style(INK, Color(HUMUS, 0.8), 1))
	th.set_stylebox("hover", "CheckButton", button_style(Color("#3A2E24"), BRONZE, 1))
	th.set_stylebox("pressed", "CheckButton", button_style(Color("#24443C"), PATINA, 2))
	th.set_stylebox("hover_pressed", "CheckButton", button_style(Color("#2C5248"), PATINA, 2))
	th.set_stylebox("disabled", "CheckButton", button_style(Color(SOIL, 0.55), Color(HUMUS, 0.4), 1))
	th.set_stylebox("focus", "CheckButton", button_style(Color(0, 0, 0, 0), BRONZE, 2))
	th.set_color("font_color", "CheckButton", BONE)
	th.set_color("font_pressed_color", "CheckButton", BONE)
	th.set_color("font_hover_color", "CheckButton", BONE)
	th.set_font_size("font_size", "CheckButton", 15)

	var track := StyleBoxFlat.new()
	track.bg_color = Color(HUMUS_DARK, 0.95)
	track.set_corner_radius_all(3)
	track.content_margin_top = 4
	track.content_margin_bottom = 4
	var filled: StyleBoxFlat = track.duplicate()
	filled.bg_color = BRONZE
	var filled_hover: StyleBoxFlat = track.duplicate()
	filled_hover.bg_color = Color("#E0B766")
	for type in ["HSlider"]:
		th.set_stylebox("slider", type, track)
		th.set_stylebox("grabber_area", type, filled)
		th.set_stylebox("grabber_area_highlight", type, filled_hover)
		th.set_icon("grabber", type, _grabber(BONE, SOIL))
		th.set_icon("grabber_highlight", type, _grabber(Color.WHITE, SOIL))
		th.set_icon("grabber_disabled", type, _grabber(DISABLED, SOIL))

	th.set_color("font_color", "TooltipLabel", BONE)
	th.set_stylebox("panel", "TooltipPanel", panel_style(0.98, 8))
	return th
