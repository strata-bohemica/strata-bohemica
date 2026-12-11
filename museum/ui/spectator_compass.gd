extends Control
## A plan-view bearing: north is -Z in the village's east/south coordinates.
const Palette = preload("res://museum/ui/museum_theme.gd")
var north := Vector2.UP
var letter := "N"

func _init() -> void:
	size = Vector2(56, 56)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func set_bearing(yaw: float, north_letter: String) -> void:
	var direction := Vector2(sin(yaw), -cos(yaw))
	if not north.is_equal_approx(direction) or letter != north_letter:
		north = direction
		letter = north_letter
		queue_redraw()

func _draw() -> void:
	var center := size * 0.5
	draw_circle(center, 26, Color(Palette.SOIL, 0.9), true, -1, true)
	draw_arc(center, 26, 0, TAU, 64, Palette.HUMUS, 1, true)
	var side := north.orthogonal() * 3.5
	draw_colored_polygon(PackedVector2Array([center + north * 13, center + side, center - side]), Palette.BRONZE)
	draw_colored_polygon(PackedVector2Array([center - north * 12, center - side, center + side]), Palette.BONE)
	var font := get_theme_default_font()
	var anchor := center + north * 19
	var baseline := (font.get_ascent(11) - font.get_descent(11)) * 0.5
	draw_string(font, anchor + Vector2(-9, baseline), letter, HORIZONTAL_ALIGNMENT_CENTER, 18, 11, Palette.BONE)
