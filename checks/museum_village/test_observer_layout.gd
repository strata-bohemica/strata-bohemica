extends SceneTree
## Level 2f: the floating UI reserves non-overlapping rectangles at every supported viewport (SB-273..SB-275).
## The pure geometry is checked against synthetic minima; the real app is then laid out in both languages and at DPR 1/2.
const T = preload("res://checks/museum_village/t.gd")
const I18n = preload("res://museum/core/i18n.gd")
const ObserverLayout = preload("res://museum/ui/observer_layout.gd")

const SIZES := [Vector2(1920, 1080), Vector2(1280, 720), Vector2(780, 488), Vector2(699, 568), Vector2(390, 844), Vector2(320, 568)]

func _inside(r: Rect2, vp: Vector2) -> bool:
	return r.position.x >= -0.5 and r.position.y >= -0.5 and r.end.x <= vp.x + 0.5 and r.end.y <= vp.y + 0.5

func _overlaps(a: Rect2, b: Rect2) -> bool:
	return a.size.x > 0.0 and b.size.x > 0.0 and a.intersects(b)

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var minima := {"identity": Vector2(300, 64), "settings": Vector2(120, 44), "epoch": Vector2(330, 44), "playback": Vector2(260, 110)}

	# pure geometry: inside, clear of each other, dock spans the margins, phone modes keep a 48 px scrubber
	for vp in SIZES:
		for detail in [false, true]:
			var lay := ObserverLayout.compute(vp, minima, detail)
			var tag := "%dx%d detail=%s" % [int(vp.x), int(vp.y), detail]
			for key in ["identity", "settings", "epoch", "playback"]:
				t.ok(_inside(lay[key], vp), "layout %s: %s is inside the viewport %s" % [tag, key, lay[key]])
			t.ok(not _overlaps(lay.identity, lay.settings), "layout %s: identity and settings do not overlap" % tag)
			t.ok(not _overlaps(lay.epoch, lay.identity) and not _overlaps(lay.epoch, lay.settings), "layout %s: epoch never overlaps a top corner" % tag)
			t.ok(not _overlaps(lay.playback, lay.identity) and not _overlaps(lay.playback, lay.settings), "layout %s: the dock never overlaps a top corner" % tag)
			t.ok(absf(lay.playback.size.x - (vp.x - 2.0 * lay.margin)) < 0.5, "layout %s: the dock spans the usable width" % tag)
			if detail:
				t.ok(not _overlaps(lay.epoch, lay.detail), "layout %s: the epoch switch stays clear of the card" % tag)
			if vp.x < 700.0:
				t.ok(lay.narrow, "layout %s: a phone is narrow" % tag)
				t.ok(lay.identity.size.x <= lay.settings.position.x - lay.margin, "layout %s: identity fits left of Settings" % tag)

	# the real app, both languages, every size: components use these rects and touch targets stay usable
	var app = (load("res://museum/app/museum_village.tscn") as PackedScene).instantiate()
	root.add_child(app)
	await process_frame
	app.paused = true
	for vp in SIZES:
		for lang in I18n.LANGS:
			root.size = Vector2i(vp)
			await process_frame
			await process_frame
			app.lang = lang
			app.apply_layout(vp)
			app.select(0)
			app._refresh(0.0)
			await process_frame
			await process_frame
			var tag := "%dx%d %s" % [int(vp.x), int(vp.y), lang]
			var bar: Rect2 = app.time_bar.get_global_rect()
			var ident: Rect2 = app.observer.identity.get_global_rect()
			var settings: Rect2 = app.observer.settings_button.get_global_rect()
			var epoch: Rect2 = app.epoch_dock.get_global_rect()
			for pair in [["identity", ident], ["settings", settings], ["epoch", epoch], ["dock", bar]]:
				t.ok(_inside(pair[1], vp), "%s: %s lies inside the screen %s" % [tag, pair[0], pair[1]])
			t.ok(not _overlaps(ident, settings), "%s: identity and settings are apart" % tag)
			t.ok(not _overlaps(epoch, ident) and not _overlaps(epoch, settings), "%s: the epoch switch is apart from the corners" % tag)
			t.ok(not _overlaps(bar, ident) and not _overlaps(bar, settings), "%s: the dock is apart from the top corners" % tag)
			t.ok(app.observer.settings_button.size.y >= 44.0 and app.observer.help_button.size.x >= 44.0, "%s: top buttons are touch targets" % tag)
			t.ok(bar.size.y >= 44.0 and app.time_bar.slider.size.x >= 48.0, "%s: the day scrubber keeps 48 px (%.0f)" % [tag, app.time_bar.slider.size.x])
			t.eq(app.narrow, vp.x < 700.0, "%s: the narrow threshold is exactly 700 px" % tag)
			if vp.x < 700.0:
				t.ok(not app.time_bar.speed_buttons[0].visible and app.time_bar.speed_cycle_button.visible, "%s: phone speed cycles on one button" % tag)
				t.ok(not app.time_bar.volume_slider.visible, "%s: phone mute has no volume slider" % tag)
			else:
				t.ok(app.time_bar.speed_buttons[0].visible, "%s: desktop keeps x1/x10/x40" % tag)

	# a card at 780: the one-button epoch switch still fits under the header, clear of the card and not pinned to (0, 0), also after a language change
	root.size = Vector2i(780, 488)
	await process_frame
	app.apply_layout(Vector2(780, 488))
	app.select(app.focus_ids[0])
	await process_frame
	var epoch_before: Rect2 = app.epoch_dock.get_global_rect()
	app.toggle_language()
	await process_frame
	await process_frame
	var epoch_after: Rect2 = app.epoch_dock.get_global_rect()
	t.ok(not app.epoch_dock.visible or (epoch_after.position.x >= 8.0 and epoch_after.position.y >= 8.0 and not epoch_after.intersects(app.card_panel.get_global_rect()) and Rect2(Vector2.ZERO, Vector2(780, 488)).encloses(epoch_after)), "observer_layout 780 card: the epoch switch is hidden or in place, clear of the card, not pinned to the corner (%s -> %s)" % [epoch_before, epoch_after])
	app.select(0)
	app.apply_layout(Vector2(780, 488))
	await process_frame
	t.ok(app.epoch_dock.visible, "observer_layout 780 overview: the epoch switch comes back")

	# DPR 1 and 2 at a desktop and a phone: the same CSS layout, no overflow
	for vp in [Vector2(1280, 720), Vector2(390, 844)]:
		for dpr in [1.0, 2.0]:
			root.content_scale_factor = dpr
			root.size = Vector2i(vp * dpr)
			await process_frame
			await process_frame
			app.apply_layout(vp)
			app._refresh(0.0)
			await process_frame
			await process_frame
			var tag := "%dx%d DPR %d" % [int(vp.x), int(vp.y), int(dpr)]
			for r in [app.observer.identity.get_global_rect(), app.observer.settings_button.get_global_rect(), app.epoch_dock.get_global_rect(), app.time_bar.get_global_rect()]:
				t.ok(_inside(r, vp), "%s: every visible rect is inside the CSS viewport (%s)" % [tag, r])
	root.content_scale_factor = 1.0
	root.size = Vector2i(1280, 720)
	await process_frame
	app.queue_free()
	await process_frame
	quit(t.finish("observer_layout"))
