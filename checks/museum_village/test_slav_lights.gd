extends SceneTree
## SB-359 (and the open SB-145 criterion): the early Slavic village's lights in the running scene. The epoch is
## registered now, so the same machinery the bronze village is measured with runs on it: a hearth and a doorway glow
## per homestead plus the two craft fires, and over a whole day at most the light budget's live count is on.
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Lighting = preload("res://museum/core/lighting.gd")
const VillageView = preload("res://museum/view/village_view.gd")
const LightView = preload("res://museum/view/light_view.gd")

func _initialize() -> void:
	await process_frame
	var t := T.new()
	var all := Fixture.load_all(self, "early_slavic")
	t.eq(all.errors.size(), 0, "the registered SLAV epoch loads without errors %s" % [all.errors])
	var village := VillageView.new()
	root.add_child(village)
	village.build(all.village, all.terrain, all.occupied, all.pending)
	var lv := LightView.new()
	root.add_child(lv)
	lv.build(village)
	t.eq(village.homesteads.size(), 4, "the four homesteads are staffed and built (%d)" % village.homesteads.size())
	t.eq(lv.entries.size(), 2 * village.homesteads.size(),
		"a doorway glow and a hearth per homestead, and no craft fire in this epoch (%d)" % lv.entries.size())
	var day := float(all.period.day_length_s)
	var worst_high := 0
	var worst_low := 0
	var worst_shadow := 0
	var lit_at_night := 0
	var camps := [Vector3(0, 120, 160)]
	for id in village.homesteads:
		camps.append((village.homesteads[id].view.glow as OmniLight3D).global_position + Vector3(2, 6, 9))
	for q in ["low", "high"]:
		for k in range(48):
			var x := k * day / 48.0 + 0.37
			var night := 1.0 - smoothstep(-0.15, 0.3, Lighting.elevation(x, day))
			village.apply(x, night, false, 1.0)
			for camp in camps:
				var r: Dictionary = lv.apply(camp, false, q, night)
				var visible := lv.entries.filter(func(e): return (e.light as OmniLight3D).visible).size()
				var shadowed := lv.entries.filter(func(e): return (e.light as OmniLight3D).visible and (e.light as OmniLight3D).shadow_enabled).size()
				t.ok(visible == r.live.size(), "control: the counted lights are the ones the view switched on")
				if q == "high":
					worst_high = maxi(worst_high, visible)
					worst_shadow = maxi(worst_shadow, shadowed)
				else:
					worst_low = maxi(worst_low, visible)
				if k == 41:
					lit_at_night = maxi(lit_at_night, visible)
	t.ok(worst_high <= int(Lighting.QUALITY.high.live), "over a day at most %d lights are on at higher quality (%d)" % [int(Lighting.QUALITY.high.live), worst_high])
	t.ok(worst_low <= int(Lighting.QUALITY.low.live), "and at most %d at lower quality (%d)" % [int(Lighting.QUALITY.low.live), worst_low])
	t.ok(worst_shadow <= int(Lighting.QUALITY.high.shadows), "at most %d of them cast a shadow (%d)" % [int(Lighting.QUALITY.high.shadows), worst_shadow])
	t.ok(worst_high <= 8, "the card's ceiling: at most 8 live lights (%d)" % worst_high)
	t.ok(lit_at_night > 0, "control: at night the village does light up (%d on)" % lit_at_night)
	print("slav_lights: %d light entries (a hearth and a doorway glow per homestead, no craft fire), at most %d live at higher / %d at lower quality, %d shadowed; inside the 8-light cap" % [lv.entries.size(), worst_high, worst_low, worst_shadow])
	quit(t.finish("slav_lights"))
