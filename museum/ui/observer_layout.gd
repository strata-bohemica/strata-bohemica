extends RefCounted
## Pure geometry for the floating UI. It reserves rectangles from the viewport and the real minimum sizes of the
## localised controls. Components never compute competing global offsets: the app applies these rects once per layout.

const MARGIN_DESKTOP := 16.0
const MARGIN_PHONE := 8.0
const GAP := 8.0

static func compute(viewport: Vector2, minima: Dictionary, detail_open := false, object_open := false) -> Dictionary:
	var narrow := viewport.x < 700.0
	var m := MARGIN_PHONE if narrow else MARGIN_DESKTOP
	var available := maxf(1.0, viewport.x - 2.0 * m)

	var id_min: Vector2 = minima.get("identity", Vector2(240, 44))
	var set_min: Vector2 = minima.get("settings", Vector2(44, 44))
	var epoch_min: Vector2 = minima.get("epoch", Vector2(0, 44))
	var play_min: Vector2 = minima.get("playback", Vector2(320, 56))

	var settings_w := minf(maxf(set_min.x, 44.0), available)
	var settings_h := maxf(set_min.y, 44.0)
	var settings := Rect2(viewport.x - m - settings_w, m, settings_w, settings_h)

	var identity_w := minf(maxf(id_min.x, 44.0), available)
	identity_w = minf(identity_w, maxf(44.0, settings.position.x - GAP - m))
	var identity := Rect2(m, m, identity_w, maxf(id_min.y, 44.0))

	var play_w := available
	var play_h := maxf(play_min.y, 44.0)
	play_h = minf(play_h, maxf(44.0, viewport.y - 2.0 * m))
	var playback := Rect2(m, viewport.y - m - play_h, play_w, play_h)

	var detail := Rect2()
	if detail_open and not object_open:
		if narrow:
			var dh := clampf(viewport.y * 0.5, 220.0, 560.0)
			detail = Rect2(m, maxf(m, playback.position.y - GAP - dh), available, dh)
		else:
			var dw := minf(460.0, available)
			detail = Rect2(viewport.x - m - dw, m, dw, maxf(120.0, playback.position.y - 2.0 * m))
	elif object_open:
		detail = Rect2(m, m, available, maxf(120.0, playback.position.y - 2.0 * m))

	if detail_open and not object_open:
		identity.size.x = minf(identity.size.x, maxf(44.0, detail.position.x - GAP - m))
		identity.position.y = m
	var epoch_w := minf(maxf(epoch_min.x, 44.0), available)
	var epoch_x := clampf((viewport.x - epoch_w) * 0.5, m, viewport.x - m - epoch_w)
	var epoch_y := m
	var top_bottom := maxf(identity.end.y, settings.end.y)
	if epoch_w > 0.0 and _overlaps_horizontally(epoch_x, epoch_w, identity, settings, GAP):
		epoch_x = m
		epoch_y = top_bottom + GAP
	if detail_open and not object_open and not narrow:
		var limit := detail.position.x - GAP - epoch_w
		if limit >= m:
			epoch_x = minf(epoch_x, limit)
		else:
			epoch_w = 0.0
	var epoch := Rect2(epoch_x, epoch_y, epoch_w, maxf(epoch_min.y, 44.0))
	if epoch_w <= 0.0:
		epoch = Rect2()

	return {
		"identity": identity,
		"epoch": epoch,
		"settings": settings,
		"playback": playback,
		"detail": detail,
		"narrow": narrow,
		"margin": m,
	}

static func _overlaps_horizontally(x: float, w: float, identity: Rect2, settings: Rect2, gap: float) -> bool:
	var e := Rect2(x, 0, w, 1)
	var a := Rect2(identity.position.x - gap, 0, identity.size.x + 2.0 * gap, 1)
	var b := Rect2(settings.position.x - gap, 0, settings.size.x + 2.0 * gap, 1)
	return e.intersects(a) or e.intersects(b)
