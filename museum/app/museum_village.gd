extends Node3D
## Main scene of the open-air museum. M4: click a person for the information card, follow them, scrub the day.
## Wires data -> schedules -> views -> UI; owns the clock, light and camera. No game rules here.

const Loader = preload("res://museum/app/village_loader.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const EpochDock = preload("res://museum/ui/epoch_dock.gd")
const MuseumTheme = preload("res://museum/ui/museum_theme.gd")
const ObserverLayout = preload("res://museum/ui/observer_layout.gd")
const ObserverOverlay = preload("res://museum/ui/observer_overlay.gd")
const NightSky = preload("res://museum/view/night_sky.gd")
const VillageView = preload("res://museum/view/village_view.gd")
const Card = preload("res://museum/core/card.gd")
const Schema = preload("res://museum/core/schema.gd")
const I18n = preload("res://museum/core/i18n.gd")
const Picking = preload("res://museum/core/picking.gd")
const CardPanel = preload("res://museum/ui/card_panel.gd")
const TimeBar = preload("res://museum/ui/time_bar.gd")
const SoundView = preload("res://museum/view/sound_view.gd")
const SoundSourcesView = preload("res://museum/view/sound_sources_view.gd")
const CameraRig = preload("res://museum/core/camera_rig.gd")
const ObjectView = preload("res://museum/core/object_view.gd")
const ObjectStage = preload("res://museum/view/object_stage.gd")
const ObjectViewer = preload("res://museum/ui/object_viewer.gd")
const WeatherView = preload("res://museum/view/weather_view.gd")
const WeatherToggle = preload("res://museum/ui/weather_toggle.gd")
const Weather = preload("res://museum/core/weather.gd")
const Lighting = preload("res://museum/core/lighting.gd")
const LightView = preload("res://museum/view/light_view.gd")
const Season = preload("res://museum/core/season.gd")
const DayClock = preload("res://museum/core/day_clock.gd")

const START_FRACTION := 0.30    # a bright morning, the households already at work
const CHILD_CAMERA_DIST := 9.0
const OVERVIEW_DIST := 175.0
const FOCUS_DIST := 15.0
const NARROW_OVERVIEW_DIST := 205.0
const MINI_MIN_DIST := 2.0
const MIN_OVERVIEW_DIST := 30.0
const MIN_FOCUS_DIST := 4.0
const MAX_DIST := 1500.0
const EPOCH_SEED := 11              # the transition scene is the same every time (a pure function of p and this seed)
const HOUSE_DIST := 32.0           # an unstaffed house is looked at from further away (there is no person to see)

var world: Dictionary
var period: Dictionary
var village
var focus_ids: Array = []          # occupied house ids, sorted (keys 1-9 and Tab walk this list)
var selected := 0                  # house id, 0 = overview
var follow := true                 # the camera follows the person, not the work place
var lang := "cs"
var t := 0.0
var speed := 1.0
var season_id := "summer"          # SB-016: what the year is at t
var season_value := 1.0
var year_phase := Season.SUMMER_PHASE
var snow := 0.0
var paused := false
var cutaway := false
var hover_id := 0
var sun: DirectionalLight3D
var env: Environment
var camera: Camera3D
var hud: Label
var card_panel
var time_bar
var epoch_dock                     # ui/epoch_dock.gd: the epoch switch and the transition panel (SB-073)
var night_sky                      # view/night_sky.gd: stars and the moon when it is dark
var epoch_id := ""                 # "" = the oldest epoch that is not a draft; the checks preset another to see the refusal
var transition: Dictionary = {}    # while the village changes: {from, to, world, view, p, duration_s}; {} otherwise
var sound
var sound_sources                  # view/sound_sources_view.gd: the stream, hearth and animal sources (SB-020)
var object_stage                   # the object viewer's own little world (view/object_stage.gd)
var object_viewer                  # its panel (ui/object_viewer.gd)
var weather                        # view/weather_view.gd: applies core/weather.gd, owns on/off and quality
var weather_toggle                 # ui/weather_toggle.gd, inside the Settings popover
var observer                       # ui/observer_overlay.gd: identity, help and settings
var theme: Theme
var _observer_lang := ""
var _epoch_has_room := true
var light                          # view/light_view.gd: which fires are on and cast shadows (SB-017)
var collection_detail := {}
var detail_state: Dictionary = ObjectView.closed()
var orbit_yaw := deg_to_rad(20.0)
var orbit_pitch := deg_to_rad(-38.0)
var _view_yaw := orbit_yaw
var _view_pitch := orbit_pitch
var cam_target := Vector3(0, 4, 0)
var cam_dist := OVERVIEW_DIST
var pan := Vector3.ZERO           # how far the viewer moved the overview off the village centre (ground plane)
var dist_goal := OVERVIEW_DIST     # the distance the viewer chose; cam_dist eases to it (select() resets it)
var _card_phase := ""
var _press_pos := Vector2.ZERO     # left button: a press that does not move is a click (pick), one that moves orbits
var _pressing := false
var _dragged := false
var _touches: Dictionary = {}      # finger index -> position; two fingers pinch-zoom
var _pinch_dist := 0.0
var _pinch_center := Vector2.ZERO
var narrow := false                # a phone-sized screen: card as a bottom sheet, fewer controls
var _card_shift := 0.0            # 0..1: how far the view is pushed aside for the open card

func _ready() -> void:
	world = Loader.load_all(epoch_id, epoch_id.is_empty())           # a preset (the checks) wins; "" = the oldest epoch that is not a draft (SB-358)
	if epoch_id == "" and world.loaded:
		epoch_id = str(world.period.id)
	for e in world.errors:
		push_error(e)
	if not world.loaded:       # an epoch that cannot be loaded leaves the empty scene and its error in the log
		return
	period = world.period
	lang = I18n.default_lang()
	focus_ids = world.occupied.keys()
	focus_ids.sort()
	_build_world()
	sound = SoundView.new()
	sound.day_length = float(period.day_length_s)
	add_child(sound)
	village = VillageView.new()
	add_child(village)
	village.build(world.village, world.terrain, world.occupied, world.pending)
	sound_sources = SoundSourcesView.new()
	add_child(sound_sources)
	sound_sources.build(world, village)
	_build_weather_and_light()
	t = START_FRACTION * float(period.day_length_s)
	_fit_ui_scale()
	get_viewport().size_changed.connect(func(): apply_layout(get_viewport().get_visible_rect().size))
	_refresh(0.0)
	apply_layout(get_viewport().get_visible_rect().size)

func _build_weather_and_light() -> void:
	weather = WeatherView.new()
	weather.day_length = float(period.day_length_s)
	add_child(weather)
	weather.build(env, sun, village)
	light = LightView.new()
	add_child(light)
	light.build(village)

func _build_world() -> void:
	sun = DirectionalLight3D.new()
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 260.0
	add_child(sun)
	env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.tonemap_exposure = 0.8
	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)
	camera = Camera3D.new()
	camera.fov = 40
	camera.far = MAX_DIST + 2.0 * float(world.village.disc_radius_m) + 300.0
	add_child(camera)
	camera.current = true
	var listener := AudioListener3D.new()    # the 3D sources are heard from the village camera, also while the object viewer is open
	camera.add_child(listener)
	listener.make_current()
	night_sky = NightSky.new()
	add_child(night_sky)
	night_sky.build()
	var layer := CanvasLayer.new()
	theme = MuseumTheme.build()
	card_panel = CardPanel.new()
	card_panel.closed.connect(func(): select(0))
	card_panel.language_toggled.connect(toggle_language)
	card_panel.detail_requested.connect(open_detail)
	card_panel.theme = theme
	card_panel.z_index = 30
	layer.add_child(card_panel)
	object_stage = ObjectStage.new()
	object_viewer = ObjectViewer.new()
	object_viewer.set_stage(object_stage)
	object_viewer.view_chosen.connect(detail_go)
	object_viewer.back_pressed.connect(close_detail)
	object_viewer.theme = theme
	object_viewer.z_index = 40
	layer.add_child(object_viewer)
	time_bar = TimeBar.new()
	time_bar.pause_toggled.connect(func(): paused = not paused)
	time_bar.speed_chosen.connect(func(s): speed = s)
	time_bar.scrubbed.connect(scrub)
	time_bar.year_scrubbed.connect(scrub_year)
	time_bar.season_step_requested.connect(advance_season)
	time_bar.follow_toggled.connect(func(): follow = not follow)
	time_bar.cutaway_toggled.connect(func(): cutaway = not cutaway)
	time_bar.sound_toggled.connect(toggle_mute)
	time_bar.volume_changed.connect(func(v): sound.set_volume(v); sound.set_muted(false))
	time_bar.volume_committed.connect(func(): sound.blip())
	time_bar.theme = theme
	time_bar.z_index = 20
	layer.add_child(time_bar)
	epoch_dock = EpochDock.new()
	epoch_dock.epoch_chosen.connect(switch_epoch)
	epoch_dock.theme = theme
	epoch_dock.z_index = 10
	layer.add_child(epoch_dock)
	observer = ObserverOverlay.new()
	observer.theme = theme
	observer.z_index = 50
	observer.settings_requested.connect(open_settings)
	observer.season_step_requested.connect(advance_season)
	observer.landscape_requested.connect(toggle_landscape)
	observer.help_requested.connect(open_help)
	observer.collection_requested.connect(open_artefact)
	layer.add_child(observer)
	hud = observer.status_label
	weather_toggle = observer.weather
	weather_toggle.weather_toggled.connect(toggle_weather)
	weather_toggle.quality_toggled.connect(toggle_weather_quality)
	epoch_dock.set_epochs(dock_epochs(Loader.registry()), epoch_id)
	observer.sync(lang)
	hud.visible = false
	add_child(layer)

# ---- layout ---------------------------------------------------------------------------------------------------

## Scale the UI to the screen density, so text is as large on a phone as on a desktop (in CSS pixels).
func _fit_ui_scale() -> void:
	var scale := DisplayServer.screen_get_scale()
	if OS.has_feature("web"):
		var dpr: Variant = JavaScriptBridge.eval("window.devicePixelRatio || 1")
		scale = float(dpr) if dpr != null else 1.0
	get_window().content_scale_factor = clampf(scale, 1.0, 3.0)

## Re-flow the UI for a viewport of this size (what the window reports after content scaling).
func apply_layout(size: Vector2) -> void:
	var was_narrow := narrow
	narrow = size.x < 700.0
	if narrow != was_narrow:
		dist_goal = base_dist()                  # a different layout frames the overview differently
	camera.keep_aspect = Camera3D.KEEP_WIDTH if narrow else Camera3D.KEEP_HEIGHT   # on a phone the field of view spans the width
	var margin := ObserverLayout.MARGIN_PHONE if narrow else ObserverLayout.MARGIN_DESKTOP
	var mode := "narrow" if narrow else "wide"
	time_bar.set_mode(mode)
	if not narrow and time_bar.get_combined_minimum_size().x > size.x - 2.0 * margin:
		mode = "two"
		time_bar.set_mode(mode)
	observer.set_narrow(narrow)
	observer.sync(lang)
	epoch_dock.set_lang(lang)
	epoch_dock.set_narrow(narrow)
	var epoch_pref: float = epoch_dock.preferred_width()
	var epoch_min := Vector2(epoch_pref, epoch_dock.preferred_height())
	var minima := {
		"identity": observer.identity.get_combined_minimum_size(),
		"settings": observer.settings_button.get_combined_minimum_size(),
		"epoch": epoch_min,
		"playback": time_bar.get_combined_minimum_size(),
	}
	var layout := ObserverLayout.compute(size, minima, card_panel.visible, detail_state.open)
	var bar_inset: float = size.y - layout.playback.position.y + ObserverLayout.GAP
	card_panel.set_layout(size, bar_inset)
	object_viewer.set_layout(size, bar_inset)
	if detail_state.open:
		_show_detail()                           # the buttons take the new layout
	time_bar.position = layout.playback.position
	time_bar.size = layout.playback.size
	var epoch_rect: Rect2 = layout.epoch
	_epoch_has_room = epoch_rect.size.x > 0.0
	if _epoch_has_room:
		epoch_dock.place(epoch_rect)
	observer.apply_layout(layout, size)
	_fit_hud()

## The status line lives in the identity block; the layout sizes it. Kept as the app's hook after text or layout changes.
func _fit_hud() -> void:
	if hud != null:
		hud.visible = hud.text != "" and not detail_state.open

## The width of the phone's top-right column (kept for checks that ask about the old layout).
func right_column_width() -> float:
	return maxf(time_bar.speed_cycle_width(), weather_toggle.get_combined_minimum_size().x if weather_toggle.visible else 0.0)

# ---- state changes (also what the checks drive) ---------------------------------------------------------

## The distance a selection starts from (zoom changes dist_goal, never this).
func base_dist() -> float:
	if selected == 0:
		return NARROW_OVERVIEW_DIST if narrow else OVERVIEW_DIST
	return FOCUS_DIST if world.occupied.has(selected) else HOUSE_DIST

func min_dist() -> float:
	if world.get("mini", false):
		return MINI_MIN_DIST
	return MIN_OVERVIEW_DIST if selected == 0 else MIN_FOCUS_DIST

## Move the overview by a screen-space drag, the way a map moves: the ground follows the pointer.
## Only in the overview; a selected homestead has its own target.
func pan_by_pixels(delta: Vector2) -> void:
	if selected != 0:
		return
	if observer.child_camera.button_pressed and world.get("mini", false) and village.child_camera_target() != null:
		observer.child_camera.set_pressed_no_signal(false)
		var center: Array = world.village.get("overview_center", [0, 0])
		pan = Vector3(cam_target.x - center[0], 0, cam_target.z - center[1])
		dist_goal = cam_dist
	var vp := get_viewport().get_visible_rect().size
	var per_px := 2.0 * cam_dist * tan(deg_to_rad(camera.fov * 0.5)) / (vp.x if narrow else vp.y)
	var right := camera.global_transform.basis.x
	right.y = 0.0
	var fwd := -camera.global_transform.basis.z
	fwd.y = 0.0
	var foreshorten := 1.0 / maxf(sin(-_view_pitch), 0.25)     # a screen pixel covers more ground when looking along it
	var drag := (-right.normalized() * delta.x + fwd.normalized() * delta.y * foreshorten) * per_px
	var center: Array = world.village.get("overview_center", [0, 0])
	var start := Vector2(center[0] + pan.x, center[1] + pan.z)
	var ground = village.terrain
	var radius: float = minf(world.village.disc_radius_m, ground.step * (ground.size - 1) * 0.5)
	# Project onto the rim so a diagonal drag can still follow the boundary.
	var end := (start + Vector2(drag.x, drag.z)).limit_length(radius)
	var initial_y: float = ground.height_at(start.x, start.y)
	var rise_limit := 70.0 * delta.length() / vp.y
	if not world.get("mini", false) and absf(ground.height_at(end.x, end.y) - initial_y) > rise_limit:
		# Find the usable part of the gesture continuously across a steep bank.
		var low := 0.0
		var high := 1.0
		for i in 10:
			var mid := (low + high) * 0.5
			var sample := start.lerp(end, mid)
			if absf(ground.height_at(sample.x, sample.y) - initial_y) <= rise_limit:
				low = mid
			else:
				high = mid
		end = start.lerp(end, low)
	pan = Vector3(end.x - center[0], 0.0, end.y - center[1])
	cam_target = _focus_target()                    # direct, like the pinch; the height follows the ground, so it moves by at most slope x step

## Zoom by a factor (<1 in, >1 out) around the current target.
func zoom_by(factor: float, pointer := Vector2(-1, -1)) -> void:
	var mini: bool = world.get("mini", false)
	var previous := dist_goal
	dist_goal = clampf(previous * factor, min_dist(), 300.0 if mini else MAX_DIST)
	if not mini or selected != 0 or dist_goal >= previous or pointer.x < 0 or pointer.y < 0:
		return
	if observer.child_camera.button_pressed and village.child_camera_target() != null:
		return
	# Keep the inspected part of the village under the cursor while dollying in.
	var ray := camera.project_ray_normal(pointer)
	if ray.y >= -0.05:
		return
	var plane := Plane(Vector3.UP, cam_target.y)
	var hit = plane.intersects_ray(camera.project_ray_origin(pointer), ray)
	if hit == null:
		return
	var center: Array = world.village.get("overview_center", [0, 0])
	var shift: Vector3 = (hit - cam_target) * (1.0 - dist_goal / previous)
	var at := Vector2(center[0] + pan.x + shift.x, center[1] + pan.z + shift.z)
	at = at.limit_length(float(world.village.disc_radius_m))
	pan = Vector3(at.x - center[0], 0, at.y - center[1])

## Select a house (0 = overview): the camera goes there and its card opens.
func select(id: int) -> void:
	if id != 0 and not transition.is_empty():
		return                                   # the village is changing: nobody is at work to look at
	if detail_state.open:
		close_detail()
	if id != 0 and observer != null:
		observer.close_popover()
	selected = id
	pan = Vector3.ZERO
	dist_goal = base_dist()
	_card_phase = ""
	if id == 0:
		card_panel.hide_card()
	else:
		_update_card(true)
		card_panel.scroll_to_top()               # another homestead's card starts at its top
	if observer != null:
		apply_layout(get_viewport().get_visible_rect().size)

func open_settings() -> void:
	if detail_state.open:
		close_detail()
	if selected != 0:
		select(0)
	if observer != null:
		observer.open_settings()

func open_help() -> void:
	if detail_state.open:
		close_detail()
	if selected != 0:
		select(0)
	if observer != null:
		observer.open_help()

func toggle_mute() -> void:
	sound.set_muted(not sound.muted)

func toggle_weather() -> void:
	weather.set_enabled(not weather.enabled)

func toggle_weather_quality() -> void:
	weather.set_quality("low" if weather.quality == "high" else "high")

func toggle_language() -> void:
	lang = "cs" if lang == "en" else "en"
	if observer != null:
		observer.sync(lang)
	_card_phase = ""
	if detail_state.open:
		_show_detail()
	elif selected != 0:
		_update_card(true)
	apply_layout(get_viewport().get_visible_rect().size)

# ---- the object viewer (SB-056): a close look at one object of the selected craft, lit by its own light ----------

## The `card.detail` of the selected homestead's craft, {} if it has none.
func current_detail() -> Dictionary:
	if not collection_detail.is_empty():
		return collection_detail
	if not world.occupied.has(selected):
		return {}
	return world.occupied[selected].craft.card.get("detail", {})

func open_artefact(index: int) -> void:
	var record: Dictionary = observer.collection[index]
	var bounds: Array = record.bounds
	var extent := maxf(bounds[0], maxf(bounds[1], bounds[2]))
	var views := []
	for id in ["front", "side", "back"]:
		var direction: Vector3 = {"front": Vector3(0, 0.6, 1), "side": Vector3(1, 0.4, 0), "back": Vector3(0, 0.6, -1)}[id]
		var eye := direction.normalized() * extent * 2.5
		var label := {"en": I18n.tr_("ui.collection." + id, "en"), "cs": I18n.tr_("ui.collection." + id, "cs")}
		views.append({"id": id, "label": label, "caption": record.caption, "target": {"anchor": "bounds_center"},
			"eye": [eye.x, eye.y, eye.z], "fov_deg": 38, "light": {"dir": [-0.5,-1,-0.6], "energy": 1.2}})
	var low: Array = record.min
	collection_detail = {"model": record.model, "title": record.title, "views": views, "notes": record.notes,
		"sources": [record.source], "center": Vector3(low[0]+bounds[0]/2,low[1]+bounds[1]/2,low[2]+bounds[2]/2)}
	village.assemblies.update_camera(camera.global_position, false)
	open_detail()

func open_detail() -> void:
	var detail := current_detail()
	if detail.is_empty():
		return
	if observer != null:
		observer.close_popover()
	detail_state = ObjectView.open(detail)
	object_stage.show_model(str(detail.model), not collection_detail.is_empty())
	card_panel.visible = false                  # the viewer takes its place; Back brings the card back
	_show_detail()
	apply_layout(get_viewport().get_visible_rect().size)

func detail_go(id: String) -> void:
	detail_state = ObjectView.go(detail_state, current_detail(), id)
	_show_detail()

func close_detail() -> void:
	if not collection_detail.is_empty():
		object_stage.clear_model()
	collection_detail = {}
	detail_state = ObjectView.close(detail_state)
	object_viewer.hide_viewer()
	object_stage.set_active(false)
	if selected != 0:
		_update_card(true)
	apply_layout(get_viewport().get_visible_rect().size)

func _show_detail() -> void:
	var detail := current_detail()
	if not detail_state.open or detail.is_empty():
		return
	object_stage.set_active(true)
	var anchors := object_stage.anchors() as Dictionary
	var sources: Array
	if collection_detail.is_empty():
		sources = world.occupied[selected].craft.card.sources
	else:
		anchors["bounds_center"] = collection_detail.center
		sources = collection_detail.sources
	object_stage.apply(ObjectView.framing(detail, detail_state.view, anchors))
	object_viewer.show_page(ObjectView.page(detail, detail_state, lang, sources))

## Read the selector's display data. An epoch's world is loaded when it is chosen.
static func dock_epochs(registry: Dictionary) -> Array:
	var epochs: Array = []
	for e in Epoch.sorted_entries(Loader.epoch_entries(registry).filter(func(e): return e.year != null)):
		if e.label is Dictionary:
			epochs.append({"id": e.id, "label": e.label, "menu_name": e.menu_name, "draft": e.draft})
	return epochs

# ---- epochs (SB-073): the choice, and the transition scene between two of them ------------------------------------

## Go to another epoch: its data is loaded now (not before), then the old village decays and the new one is built, as a
## function of the progress p (core/epoch.gd) over `duration_s` seconds. Returns false (and changes nothing) if the epoch is
## the one on show, unknown, cannot be loaded, or a transition is already running.
func switch_epoch(id: String, duration_s := Epoch.DEFAULT_DURATION_S) -> bool:
	if not transition.is_empty() or id == epoch_id or not Loader.registry().get("epochs", []).has(id):
		return false
	return _change_village(id, false, duration_s)

func toggle_landscape() -> void:
	if period.has("mini_village") and transition.is_empty():
		_change_village(epoch_id, not world.mini, 0.0)

func _change_village(id: String, mini: bool, duration_s: float) -> bool:
	var target := Loader.load_all(id, mini)
	for e in target.errors:
		push_error(e)
	if not target.loaded or not target.errors.is_empty():
		return false
	var view := VillageView.new()
	add_child(view)
	view.build(target.village, target.terrain, target.occupied, target.pending)
	if id == epoch_id:
		_install_village(target, view)
		return true
	view.set_landscape_visible(false)    # the incoming terrain/trees wait for p = 1 (the returning cover is SB-079)
	transition = {"from": Epoch.describe(world), "to": Epoch.describe(target), "world": target, "view": view, "p": 0.0, "duration_s": duration_s}
	select(0)
	_apply_transition(0.0)
	return true

## Show the transition at progress p: the old houses sink away, the new ones rise; nobody works (time stands still).
func _apply_transition(p: float) -> void:
	transition.p = Epoch.clamp_p(p)
	var state := Epoch.transition_state(transition.from, transition.to, transition.p, EPOCH_SEED)
	transition["state"] = state
	for h in state.houses:
		var v = village if h.epoch == "from" else transition.view
		v.show_house(int(h.id), 1.0 - float(h.decay) if h.epoch == "from" else float(h.build))
	if state.active == "to":
		_install_village(transition.world, transition.view)

func _install_village(target: Dictionary, incoming: Node3D) -> void:
	var was_enabled: bool = weather.enabled
	var quality: String = weather.quality
	village.set_landscape_visible(false)    # the incoming landscape is shown below; no frame draws both
	village.queue_free()
	weather.queue_free()
	light.queue_free()
	sound_sources.queue_free()
	world = target
	period = target.period
	epoch_id = str(period.id)
	village = incoming
	incoming.set_landscape_visible(true)
	focus_ids = world.occupied.keys()
	focus_ids.sort()
	sound.day_length = float(period.day_length_s)
	sound_sources = SoundSourcesView.new()
	add_child(sound_sources)
	sound_sources.build(world, village)
	_build_weather_and_light()
	weather.set_enabled(was_enabled)
	weather.set_quality(quality)
	transition = {}
	select(0)
	cam_target = _focus_target()

## Jump to a time of day (0..1), keeping the day number.
func scrub(fraction: float) -> void:
	t = DayClock.new(float(period.day_length_s)).time_at(t, fraction)

## Keep the hour and progress within the season, including when winter wraps to spring.
func advance_season(direction: int = 1) -> void:
	t += direction * Season.year_length(float(period.day_length_s)) / Season.SEASONS.size()

## Jump to an annual phase (0..1), keeping the time of day.
func scrub_year(phase: float) -> void:
	t = Season.time_at_year(t, phase, float(period.day_length_s))

## The index (1-9) of the selected homestead in the sorted list, 0 for overview or an unstaffed house.
func focus_index() -> int:
	return focus_ids.find(selected) + 1 if selected != 0 and focus_ids.has(selected) else 0

func _phase_of(id: int) -> String:
	return world.occupied[id].schedule.state_at(t).phase if world.occupied.has(id) else ""

func _update_card(force: bool) -> void:
	if selected == 0:
		return
	var phase := _phase_of(selected)
	if not force and phase == _card_phase:
		return
	_card_phase = phase
	if detail_state.open:
		return                                   # the card stays hidden under the viewer
	var card: Dictionary
	if world.occupied.has(selected):
		var info: Dictionary = world.occupied[selected]
		card = Card.build(info.craft, info.homestead, lang, phase)
	elif world.pending.has(selected):
		card = Card.build_pending(world.pending[selected], lang)
	else:
		card = {"title": I18n.tr_("ui.empty_house", lang), "craft": "", "status": "F", "status_label": I18n.tr_("ui.status.F", lang), "now": "",
			"sections": [], "footer": I18n.tr_("ui.provisional", lang)}
	card_panel.show_card(card, lang)

func _name_of(id: int) -> String:
	if world.occupied.has(id):
		return I18n.pick(world.occupied[id].homestead.name, lang)
	if world.pending.has(id):
		return I18n.pick(world.pending[id].name, lang)
	return I18n.tr_("ui.empty_house", lang)

# ---- per frame ----------------------------------------------------------------------------------------------

func _process(delta: float) -> void:
	if not world.get("loaded", false):
		return
	if not transition.is_empty():
		_apply_transition(Epoch.step(transition.p, delta, transition.duration_s))
	elif not paused:
		t += delta * speed
	_pan_keys(delta)
	_refresh(delta)
	sound.apply(t, paused, speed, delta, Season.value(t, float(period.day_length_s)), Weather.storm(weather.current), cam_dist)
	_hover()

## Arrow keys move the overview, always at the same speed on screen.
func _pan_keys(delta: float) -> void:
	if selected != 0:
		return
	var dir := Vector2(Input.get_axis(&"ui_left", &"ui_right"), Input.get_axis(&"ui_up", &"ui_down"))
	if dir != Vector2.ZERO:
		pan_by_pixels(-dir * delta * 0.4 * get_viewport().get_visible_rect().size.y)     # 40% of the screen height per second at any zoom

func _focus_target() -> Vector3:
	if selected == 0:
		var center: Array = world.village.get("overview_center", [0, 0])
		var target := CameraRig.overview_target(pan + Vector3(center[0],0,center[1]), village.terrain)
		if world.get("mini", false):
			# Lower the pivot from roofline to working height as the spectator zooms in.
			target.y -= 2.1 * (1.0 - smoothstep(MINI_MIN_DIST, MIN_OVERVIEW_DIST, dist_goal))
		return target
	if not world.occupied.has(selected):
		return village.house_world(selected) + Vector3(0, 1.5, 0)
	return (village.character_world(selected) if follow else village.workplace_world(selected)) + Vector3(0, 0.9, 0)

func _refresh(delta: float) -> void:
	var clock = DayClock.new(float(period.day_length_s))      # the epoch's day; an epoch with no staffed house (T0) has no schedule to borrow it from
	var day_length := float(period.day_length_s)
	year_phase = Season.phase(t, day_length)
	season_id = Season.season(t, day_length)
	season_value = Season.value(t, day_length)
	snow = Season.snow_cover(t, day_length)
	var daylight: float = Season.daylight(t, day_length)
	light.set_speed(speed)                       # before the fires are set: what flickers depends on the speed
	village.apply(t, 1.0 - daylight, cutaway, season_value, day_length)
	village.apply_season(season_id, year_phase, snow)
	if not transition.is_empty():
		transition.view.apply(t, 1.0 - daylight, cutaway, season_value)    # frozen at this moment: the people stand still while the village changes
		transition.view.apply_season(season_id, year_phase, snow)
	var f: float = clock.fraction(t)
	# the light of the day (core/lighting.gd, SB-017); the weather only multiplies it (view/weather_view.gd)
	var base_light := Lighting.base(t, day_length, season_value)
	sun.rotation_degrees = Vector3(float(base_light.sun_pitch_deg), float(base_light.sun_yaw_deg), 0.0)
	sun.light_color = base_light.sun_color
	var k := 1.0 - exp(-4.0 * delta) if delta > 0.0 else 1.0
	var kz := 1.0 - exp(-12.0 * delta) if delta > 0.0 else 1.0      # zoom follows the fingers/wheel quickly
	var target := _focus_target()
	var distance := dist_goal
	if selected == 0 and not detail_state.open and transition.is_empty() and world.get("mini", false) and observer.child_camera.button_pressed:
		var moment: Variant = village.child_camera_target()
		if moment != null:
			target = moment
			var close_dist := CHILD_CAMERA_DIST * (1.35 if narrow else 1.0)
			distance = clampf(close_dist * dist_goal / base_dist(), 5.0, 25.0)
	var manual_mini: bool = selected == 0 and world.get("mini", false) and not observer.child_camera.button_pressed
	cam_target = cam_target.lerp(target, kz if manual_mini else k)
	cam_dist = lerpf(cam_dist, distance, kz)
	var orbit_blend := 1.0 - exp(-18.0 * delta) if delta > 0.0 else 1.0
	_view_yaw = lerp_angle(_view_yaw, orbit_yaw, orbit_blend)
	_view_pitch = lerpf(_view_pitch, orbit_pitch, orbit_blend)
	camera.position = CameraRig.position(cam_target, _view_yaw, _view_pitch, cam_dist, village.terrain)     # never under the ground
	camera.look_at(cam_target)
	observer.compass.set_bearing(_view_yaw, I18n.tr_("ui.north_initial", lang))
	observer.compass.visible = not detail_state.open and not card_panel.visible and not observer.has_open_popover()
	village.assemblies.update_camera(camera.global_position, collection_detail.is_empty())
	night_sky.global_position = camera.global_position
	night_sky.apply(1.0 - daylight)
	weather.season = season_value
	var conditions: Dictionary = weather.apply(t, base_light, camera.position)
	var wind := float(conditions.wind) if weather.quality == "high" else 0.0
	village.terrain_view.set_canopy_wind(t, wind, Vector2(Weather.WIND_DIR.x, Weather.WIND_DIR.z))
	sun.visible = sun.light_energy > 1e-3        # below the horizon: no light, and no shadow map to draw
	light.apply(camera.position, cutaway, weather.quality, 1.0 - daylight)
	sound_sources.apply(t, camera.position, 1.0 - daylight, cutaway, paused, speed)
	# Keep the subject in the free part of the screen when the card opens.
	_card_shift = lerpf(_card_shift, 1.0 if card_panel.visible else 0.0, k)
	var viewport_size := get_viewport().get_visible_rect().size
	var aspect := viewport_size.aspect()
	var span := 2.0 * cam_dist * tan(deg_to_rad(camera.fov * 0.5))     # world size of the kept dimension at the target
	var view_w := span if narrow else span * aspect
	var view_h := span / aspect if narrow else span
	camera.h_offset = 0.0 if narrow else _card_shift * 0.17 * view_w
	camera.v_offset = 0.0
	if narrow and _card_shift > 0.0:
		var sheet_top: float = card_panel.get_global_rect().position.y
		var header_bottom: float = observer.identity.get_global_rect().end.y
		var clear_middle := (minf(header_bottom, sheet_top) + sheet_top) * 0.5
		camera.v_offset = _card_shift * minf(0.0, clear_middle / viewport_size.y - 0.5) * view_h
	_update_card(false)
	var line := ""
	if selected != 0:
		line = "%s: %s" % [_name_of(selected), I18n.tr_("phase.%s" % _phase_of(selected), lang) if _phase_of(selected) != "" else ""]
	elif hover_id != 0:
		line = _name_of(hover_id)
	if paused:
		line += ("  " if line != "" else "") + "(%s)" % I18n.tr_("ui.paused", lang)
	hud.text = line
	hud.visible = line != "" and not detail_state.open
	if _observer_lang != lang:
		_observer_lang = lang
		observer.sync(lang)
		apply_layout(get_viewport().get_visible_rect().size)
	observer.sync_landscape(period.has("mini_village") and transition.is_empty(), world.get("mini", false), lang)
	observer.set_detail_hidden(detail_state.open)
	observer.identity.visible = not detail_state.open and (not card_panel.visible or narrow or get_viewport().get_visible_rect().size.x >= 1000.0)
	observer.settings_button.visible = not detail_state.open and (narrow or not card_panel.visible)
	if card_panel.visible and observer.has_open_popover():
		observer.close_popover()
	var season_name := I18n.tr_("season.%s" % season_id, lang)
	observer.season_label.text = season_name
	time_bar.sync(f, paused, speed, follow, cutaway, lang, sound.muted, sound.volume, season_name, year_phase)
	time_bar.speed_cycle_button.visible = narrow and not detail_state.open
	weather_toggle.sync(weather.enabled, weather.quality, lang)
	observer.refresh_popover()
	epoch_dock.visible = not detail_state.open and _epoch_has_room and (not card_panel.visible or not narrow)
	epoch_dock.sync(epoch_id, transition.get("state", {}), lang)
	_fit_hud()

## Which homestead is under the mouse? (Only while no button is held, so orbiting does not flicker the cursor.)
func _hover() -> void:
	if Input.get_mouse_button_mask() != 0:
		return
	var pos := get_viewport().get_mouse_position()
	hover_id = pick_at(pos)
	DisplayServer.cursor_set_shape(DisplayServer.CURSOR_POINTING_HAND if hover_id != 0 else DisplayServer.CURSOR_ARROW)

## The homestead whose target a ray through the screen point hits; 0 for none.
func pick_at(screen_pos: Vector2) -> int:
	return Picking.pick(village.pick_targets(), camera.project_ray_origin(screen_pos), camera.project_ray_normal(screen_pos))

func _unhandled_input(event: InputEvent) -> void:
	if not world.get("loaded", false):
		return
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_SPACE: paused = not paused
			KEY_Q: speed = 1.0
			KEY_W: speed = 10.0
			KEY_E: speed = 40.0
			KEY_L: cutaway = not cutaway
			KEY_F: follow = not follow
			KEY_M: toggle_mute()
			KEY_C: toggle_language()
			KEY_P: toggle_weather()
			KEY_0: select(0)
			KEY_ESCAPE:
				if observer != null and observer.close_popover():
					get_viewport().set_input_as_handled()
				elif detail_state.open:
					close_detail()
				else:
					select(0)
			KEY_TAB:
				var i := focus_index()
				select(focus_ids[i] if i < focus_ids.size() else 0)
			KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6, KEY_7, KEY_8, KEY_9:
				var n: int = event.keycode - KEY_0
				if n <= focus_ids.size():
					select(focus_ids[n - 1])
			KEY_HOME:
				orbit_yaw = deg_to_rad(20.0)
				orbit_pitch = deg_to_rad(-38.0)
				pan = Vector3.ZERO
	elif event is InputEventScreenTouch:
		if event.pressed:
			_touches[event.index] = event.position
		else:
			_touches.erase(event.index)
		if _touches.size() == 2:
			_pinch_dist = _pinch_distance()
			_pinch_center = _touch_center()
			_dragged = true                       # the emulated mouse press of the first finger must not become a click
	elif event is InputEventScreenDrag:
		_touches[event.index] = event.position
		if _touches.size() == 2:
			var d := _pinch_distance()
			if _pinch_dist > 1.0 and d > 1.0:
				zoom_by(_pinch_dist / d, _pinch_center)
				cam_dist = dist_goal                   # the view tracks the fingers directly
			_pinch_dist = d
			var c := _touch_center()
			pan_by_pixels(c - _pinch_center)       # two fingers also move the map
			_pinch_center = c
	elif event is InputEventMouseMotion:
		var left: bool = (event.button_mask & MOUSE_BUTTON_MASK_LEFT) != 0
		var other: bool = (event.button_mask & (MOUSE_BUTTON_MASK_RIGHT | MOUSE_BUTTON_MASK_MIDDLE)) != 0
		var panning: bool = other or (left and event.shift_pressed and _touches.size() < 2)
		if left and _pressing and _touches.size() < 2 and event.position.distance_to(_press_pos) > 8.0:
			_dragged = true
		if panning:
			pan_by_pixels(event.relative)
		elif left and _dragged and _touches.size() < 2:
			orbit_yaw -= event.relative.x * 0.006
			orbit_pitch = clampf(orbit_pitch - event.relative.y * 0.006, deg_to_rad(-85.0), deg_to_rad(-3.0))
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				_pressing = true
				_dragged = _touches.size() >= 2
				_press_pos = event.position
			elif _pressing:
				_pressing = false
				if not _dragged:
					var id := pick_at(event.position)
					if id != 0:
						select(id)
		elif event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_LEFT, MOUSE_BUTTON_WHEEL_RIGHT]:
			var pixels := CameraRig.horizontal_scroll_pixels(event.button_index, event.factor, OS.has_feature("web"))
			pan_by_pixels(Vector2.RIGHT * pixels)
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom_by(pow(0.88, event.factor if event.factor > 0.0 else 1.0), event.position)
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom_by(pow(1.0 / 0.88, event.factor if event.factor > 0.0 else 1.0))
	elif event is InputEventPanGesture:
		# Godot reports scroll units for a native trackpad pan, versus pixels for a drag.
		pan_by_pixels(-event.delta * 24.0)
	elif event is InputEventMagnifyGesture:        # trackpad pinch (desktop browsers, Safari)
		zoom_by(1.0 / maxf(event.factor, 0.1), event.position)

func _touch_center() -> Vector2:
	var pts := _touches.values()
	return ((pts[0] as Vector2) + (pts[1] as Vector2)) * 0.5 if pts.size() >= 2 else Vector2.ZERO

func _pinch_distance() -> float:
	var pts := _touches.values()
	return (pts[0] as Vector2).distance_to(pts[1]) if pts.size() >= 2 else 0.0
