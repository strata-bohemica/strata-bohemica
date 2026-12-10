extends SceneTree
## Level 1b: epochs (SB-072). The registry, the manifest and the loader's refusal of a bad epoch; and the guard that the
## data refactor left epoch 1 (bronze_late) unchanged: the state of every homestead over a series of times equals the
## reference captured before the refactor (checks/museum_village/fixtures/bronze_late_states.json).
## To rewrite the reference on purpose: EPOCH_REFERENCE_WRITE=1 checks/museum_village/run.sh epoch
const T = preload("res://checks/museum_village/t.gd")
const Fixture = preload("res://checks/museum_village/fixture.gd")
const Loader = preload("res://museum/app/village_loader.gd")
const Schema = preload("res://museum/core/schema.gd")
const Epoch = preload("res://museum/core/epoch.gd")
const REFERENCE := "res://checks/museum_village/fixtures/bronze_late_states.json"
const STEP_S := 10.0

## Floats rounded, vectors and arrays as lists, dictionaries with sorted string keys: a stable, comparable snapshot.
static func norm(v) -> Variant:
	if v is float:
		return snappedf(v, 1e-5)
	if v is Vector3:
		return [snappedf(v.x, 1e-5), snappedf(v.y, 1e-5), snappedf(v.z, 1e-5)]
	if v is Vector2:
		return [snappedf(v.x, 1e-5), snappedf(v.y, 1e-5)]
	if v is Array:
		return v.map(norm)
	if v is Dictionary:
		var out := {}
		for k in v:
			out[str(k)] = norm(v[k])
		return out
	return v

## Every homestead's state at t = 0, STEP_S, ... one day; plus which houses are staffed or pending.
static func snapshot(all: Dictionary) -> Dictionary:
	var day := float(all.period.day_length_s)
	var houses := {}
	for id in all.occupied:
		var states := []
		var t := 0.0
		while t < day:
			states.append(norm(all.occupied[id].schedule.state_at(t)))
			t += STEP_S
		houses[str(id)] = {"craft": all.occupied[id].craft.id, "states": states}
	var pending := []
	for id in all.pending:
		pending.append(int(id))
	pending.sort()
	return {"day_length_s": day, "pending": pending, "houses": houses}

func _init() -> void:
	var t := T.new()
	var all := Fixture.load_all(self, "bronze_late")
	var snap := snapshot(all)
	var text := JSON.stringify(snap, "", true)
	if OS.get_environment("EPOCH_REFERENCE_WRITE") == "1":
		FileAccess.open(ProjectSettings.globalize_path(REFERENCE), FileAccess.WRITE).store_string(text)
		print("wrote ", REFERENCE, " (", text.length(), " bytes)")
		quit(0)
		return
	t.eq(all.errors.size(), 0, "epoch bronze_late loads without errors %s" % [all.errors])
	t.ok(snap.houses.size() >= 11, "the reference run has the staffed homesteads (%d)" % snap.houses.size())
	var ref = JSON.parse_string(FileAccess.get_file_as_string(REFERENCE))
	t.ok(ref is Dictionary, "the reference file reads")
	if ref is Dictionary:
		var now = JSON.parse_string(text)       # same number formatting on both sides
		t.eq(now.pending, ref.pending, "the same houses are pending")
		t.eq(now.houses.keys(), ref.houses.keys(), "the same houses are staffed")
		for id in ref.houses:
			if now.houses.has(id):
				t.eq(now.houses[id].craft, ref.houses[id].craft, "hs-%s keeps its craft" % id)
				t.ok(now.houses[id].states == ref.houses[id].states, "hs-%s: its state at every %d s of the day equals the reference" % [id, int(STEP_S)])
	_registry_and_manifest(t, all)
	_refusals(t)
	quit(t.finish("epoch"))

## The registry lists the epochs, every listed manifest validates and names its own id, and the manifest's lists match the files.
func _registry_and_manifest(t, all: Dictionary) -> void:
	var reg := Loader.registry()
	t.eq(Schema.validate_registry(reg).size(), 0, "the registry validates")
	const DRAFTS := ["eneolithic", "early_bronze", "la_tene", "hillfort_age", "roman_period", "middle_bronze", "late_neolithic", "final_eneolithic", "migration_period", "early_state", "late_medieval"]
	t.eq(reg.epochs, ["bronze_late", "hallstatt_c", "early_slavic", "high_medieval"] + DRAFTS, "the registry lists the four finished epochs in the SB-094 order, then the draft epochs (T0) in the order they were added")
	t.eq(reg.get("draft", []), DRAFTS, "the draft list is exactly the T0 epochs")
	t.ok(not reg.has("default"), "the registry has no hand-written default (SB-358)")
	var entries := Loader.epoch_entries(reg)
	t.eq(Schema.validate_epoch_entries(entries).size(), 0, "every epoch has its own year, none shared %s" % [Schema.validate_epoch_entries(entries)])
	t.eq(Epoch.default_id(entries), "bronze_late", "the default is the oldest epoch that is not a draft: bronze_late (the older ones are drafts)")
	t.eq(Loader.load_all().epoch, "bronze_late", "load_all() with no id loads that default")
	var years: Array = Epoch.sorted_entries(entries).map(func(e): return int(e.year))
	var ascending := years.duplicate()
	ascending.sort()
	t.eq(years, ascending, "the epochs come oldest first")
	t.eq(Epoch.sorted_entries(entries).map(func(e): return e.id).slice(0, 3), ["late_neolithic", "eneolithic", "final_eneolithic"], "the oldest epochs lead the order, whatever the registry order")

	for ep_id in reg.epochs:
		var ep_world := Fixture.load_all(self, ep_id)
		var ep_period: Dictionary = ep_world.period
		t.eq(ep_period.schema, Schema.PERIOD_SCHEMA, "%s: the manifest is schema 2" % ep_id)
		t.eq(Schema.validate_period(ep_period).size(), 0, "%s: the manifest validates" % ep_id)
		t.ok(str(ep_period.name.cs) != "" and str(ep_period.name.en) != "" and str(ep_period.label.cs) != "" and str(ep_period.label.en) != "", "%s: name and label in cs and en" % ep_id)
		# every homestead file of the epoch's directory is in the manifest, and the other way round
		var on_disk: Array = []
		for id in Fixture.all_homesteads(ep_id):
			on_disk.append("hs-%02d" % id)
		on_disk.sort()
		var listed: Array = ep_period.homesteads.duplicate()
		listed.sort()
		t.eq(listed, on_disk, "%s: the manifest lists exactly the homestead files of its directory" % ep_id)
		var crafts_dir := Loader.craft_path(ep_id, "x").get_base_dir() + "/"
		var craft_files := DirAccess.get_files_at(crafts_dir) if DirAccess.dir_exists_absolute(crafts_dir) else PackedStringArray()
		for file in craft_files:
			if file.ends_with(".json"):
				var used := false
				for house_id in ep_world.occupied:
					used = used or ep_world.occupied[house_id].craft.id == file.get_basename()
				t.ok(used, "%s: craft %s is used by a homestead of the epoch" % [ep_id, file])
	# a manifest may be filed before its village and homesteads exist (SB-204, SB-166): it is not in the registry yet,
	# but it must still validate and name its own file
	for file in DirAccess.get_files_at("res://museum/data/periods/"):
		if not file.ends_with(".json") or file == "index.json":
			continue
		var planned_id := file.get_basename()
		if reg.epochs.has(planned_id):
			continue
		var planned = Schema.load_json(Loader.epoch_path(planned_id))
		t.ok(planned is Dictionary, "%s: an unregistered manifest reads" % planned_id)
		if not planned is Dictionary:
			continue
		var planned_errors := Schema.validate_period(planned)
		t.eq(planned_errors.size(), 0, "%s: an unregistered manifest validates %s" % [planned_id, planned_errors])
		t.eq(str(planned.get("id", "")), planned_id, "%s: an unregistered manifest names its file" % planned_id)
		var planned_name: Dictionary = planned.get("name") if planned.get("name") is Dictionary else {}
		var planned_label: Dictionary = planned.get("label") if planned.get("label") is Dictionary else {}
		t.ok(str(planned_name.get("cs", "")) != "" and str(planned_name.get("en", "")) != "" and str(planned_label.get("cs", "")) != "" and str(planned_label.get("en", "")) != "", "%s: an unregistered manifest has name and label in cs and en" % planned_id)
	# per-type schema versions are independent: the manifest moved on, crafts and homesteads did not
	t.eq([Schema.CRAFT_SCHEMA, Schema.HOMESTEAD_SCHEMA, Schema.REGISTRY_SCHEMA], [2, 2, 1], "schema versions per file type")
	var old_manifest: Dictionary = all.period.duplicate(true)
	old_manifest.schema = 1
	t.ok(Schema.validate_period(old_manifest).size() > 0, "a schema 1 manifest is refused")

## The refusal contract for an unknown epoch id: not loaded, exactly one error, which names the epoch, nothing to build from.
static func refuses_cleanly(r: Dictionary) -> bool:
	return r.get("loaded", true) == false and r.get("errors", []).size() == 1 and str(r.errors[0]).contains("no epoch") and not r.has("occupied")

## An unknown, missing or invalid epoch is one clear error and no crash; and the check has teeth (mutants).
func _refusals(t) -> void:
	for bad in ["no_such_epoch", "../periods/bronze_late", "bronze_late/", "BRONZE_LATE", "epoch2"]:
		var r := Loader.load_all(bad)
		t.ok(refuses_cleanly(r), "epoch '%s' is refused with one clear error %s" % [bad, r.get("errors")])
	t.eq(Schema.validate_registry({"schema": 1, "default": "a", "epochs": ["a"]}).size(), 1, "a registry that still has a hand-written default is one clear error")
	t.ok(Schema.validate_registry({"schema": 1, "epochs": []}).size() > 0, "an empty registry is refused")
	t.ok(Schema.validate_registry({"schema": 9, "epochs": ["a"]}).size() > 0, "a registry of another schema is refused")
	# SB-364: draft epochs. A draft is a listed epoch.
	var reg := {"schema": 1, "epochs": ["a", "b"]}
	t.eq(Schema.validate_registry(reg.merged({"draft": ["b"]})).size(), 0, "a registry with a listed draft epoch validates")
	t.eq(Schema.validate_registry(reg.merged({"draft": []})).size(), 0, "an empty draft list validates")
	t.eq(Schema.validate_registry(reg.merged({"draft": ["zz"]})).size(), 1, "a draft that is not listed is one clear error")
	t.eq(Schema.validate_registry(reg.merged({"draft": "b"})).size(), 1, "a draft that is not a list is one clear error")
	t.eq(Schema.validate_registry({"schema": 1, "epochs": 5, "draft": ["a"]}).size(), 1, "a broken epochs list with a draft list is still one error")
	t.eq(Schema.validate_registry(reg.merged({"draft": [3]})).size(), 1, "a draft id that is not a string is one clear error, not a crash")
	# SB-358: order and default come from `year`. Registry order does not matter; a draft is never the default.
	var e := func(id, year, draft): return {"id": id, "year": year, "draft": draft}
	var shuffled := [e.call("c", 600, false), e.call("a", -1100, false), e.call("b", -650, false)]
	t.eq(Epoch.sorted_entries(shuffled).map(func(x): return x.id), ["a", "b", "c"], "epochs written in another order are shown oldest first")
	t.eq(Epoch.default_id(shuffled), "a", "the default is the oldest")
	var with_older_draft := shuffled + [e.call("d", -2900, true)]
	t.eq(Epoch.default_id(with_older_draft), "a", "an older draft is not the default")
	var with_older_finished := shuffled + [e.call("d", -2900, false)]
	t.eq(Epoch.default_id(with_older_finished), "d", "once an older epoch is finished, it becomes the default")
	t.eq(Epoch.default_id([e.call("d", -2900, true)]), "", "only drafts: no default")
	t.eq(Schema.validate_epoch_entries(shuffled).size(), 0, "a clean set of epochs validates")
	t.eq(Schema.validate_epoch_entries([e.call("a", null, false)]).size(), 1, "an epoch without a year is one clear error")
	t.eq(Schema.validate_epoch_entries([e.call("a", "x", false)]).size(), 1, "a year that is not a number is one clear error, not a crash")
	t.eq(Schema.validate_epoch_entries([e.call("a", 1.5, false)]).size(), 1, "a year with a fraction is one clear error")
	t.eq(Schema.validate_epoch_entries([e.call("a", 5, false), e.call("b", 5, false)]).size(), 1, "two epochs with the same year are one clear error")
	t.eq(Schema.validate_epoch_entries([e.call("a", 5, true)]).size(), 1, "no finished epoch is one clear error")
	var undated: Dictionary = Loader.load_all("bronze_late").period.duplicate(true)
	undated.erase("year")
	t.ok(Schema.validate_period(undated).size() == 1, "a manifest without year is one clear error")
	var manifest: Dictionary = Loader.load_all("bronze_late").period.duplicate(true)
	manifest.erase("homesteads")
	t.ok(Schema.validate_period(manifest).size() == 1, "a manifest without its homesteads is one clear error")
	# positive controls: the judge accepts a good refusal and rejects bad ones
	t.ok(refuses_cleanly({"loaded": false, "errors": PackedStringArray(["epochs: no epoch 'x'"])}), "control: a clean refusal passes the judge")
	t.ok(not refuses_cleanly({"loaded": true, "errors": PackedStringArray()}), "control: a loader that loads anyway is caught")
	t.ok(not refuses_cleanly({"loaded": false, "errors": PackedStringArray(["a", "b"])}), "control: two errors are caught")
	# mutants of the real loader: drop the registry check (the epoch id then reaches the file path), or let a bad epoch through
	var src := FileAccess.get_file_as_string("res://museum/app/village_loader.gd")
	var guard := "if not reg.epochs.has(epoch_id):"
	t.ok(src.contains(guard), "the guard line is where the mutant expects it")
	var mutant_a := _compile(src.replace(guard, "if false:"))
	t.ok(not refuses_cleanly(mutant_a.load_all("no_such_epoch")), "mutant: without the registry check the unknown epoch is not refused cleanly")
	var mutant_b := _compile(src.replace(guard, "if false:\n\t\treturn {\"loaded\": true, \"errors\": PackedStringArray()}\n\tif false:"))
	t.ok(not refuses_cleanly(mutant_b.load_all("no_such_epoch")), "mutant: a loader that reports success is caught")

static func _compile(source: String) -> GDScript:
	var script := GDScript.new()
	script.source_code = source
	script.reload()
	return script
