# SLAV-HOUSE-001 — changelog

## r001 (2026-11-07) — first return

**Brief:** `art/briefs/slavic-batch1/SLAV-HOUSE-001.md` r001, Early Slavic batch 1 proposal. The contract is `art/handoffs/bronze-bohemia-opus-v2` `COMMON.md` and `RETURN.md`, kit spec 2.0.

### Delivered

- **Seven GLBs** in `models/`:
  - full houses `house_312x298`, `house_394x366`, `house_297x288`;
  - their `_roofoff` states;
  - `house_roof_variant_ground` (museum alternative).
- **Shared material and atlas.** One material, one embedded 1024² procedural atlas. Regions: loess, chernozem topsoil cut, beaten-earth floor, split fir, round wood, straw thatch, weathered thatch.
- **14 anchors per house**, as exported empties carrying a yaw.
- **Reproducible generator.** Blender generator plus atlas script, an editable `.blend`, and independent check scripts in `source/`. `source/build_all.sh` rebuilds everything.
- **Checks** in `checks/`: GLB parse, open-surface facing, Blender re-import, contact and clearance with SLAV-PERSON-001 r001, Godot import and load, GPU capture log, determinism.
- **36 Godot GPU previews plus a state GIF** in `previews/`. They include the six standard stills, the village views at ortho 25 and 16 (with clean versions), roof-off views, two sections, oven fit, contact and culling close-ups, the instance demo and the anchors map.

### Deviations from the brief (all R, editable)

1. **Gables.** The brief says "low plank gable walls N and S (0.4 m above ground)". I built them as plank gable infill standing on the ground that closes the gable triangle up to a smoke gap under the ridge (gap from about 1.50 m in the 312 house). A 0.4 m wall alone would leave the whole gable triangle open, which would make the brief's "smoke gap under the ridge at both gables" meaningless. If the 0.4 m wall was intended literally, it is a single parameter in the `Gables` block of `gen_house.py`.
2. **NW corner post.** It stands in the earth just behind the plank lining, so the oven corner stays free, as the brief asks. The bench front board also stops 1.25 m short of the NW corner.
3. **Bench width.** 3.1 m (2.95 m in the 2.97 m pit), centred in every size, as briefed for the 3.12 m house.
4. **Extra nodes.**
   - `Sills`: ground logs under the rafter feet. They are kept in the roof-off states.
   - `Posts_side`: 297x288 only.
   - `Roof_ground` and `Rafters_ground` in the roof module.
5. **`entry` anchor height.** It sits on the trampled ground apron at y = +0.012, which covers the edge of the host terrain cut, rather than at y = 0.
6. **Section cut.** The cut plane is x = +0.12 rather than exactly 0, so the Ø 0.20 centreline posts and ridge pole stay whole in the GPU section. A second section at x = 0.55 goes through the ramp.
7. **Oven demo.** SLAV-OVEN-001 is not available, so the demo uses the labelled 1.2 × 1.2 × 0.7 m grey placeholder.
8. **People.** SLAV-PERSON-001 r001 (`person_slav_a`/`b`, fetched read-only from `origin/art/slav-person-001-r001` @ `0ea85e5`) is used instead of PERSON r002, as the dispatch asked. PERSON r002 was only imported as a rig reference. People at `entry` are turned 180° in the previews to face the camera.

### Known limits

- **Walking on the ramp.** The in-place flat `walk` clip on the 0.33 m treads puts the trailing foot up to 0.20 m into a riser. Standing on every tread is in contact (0–2 mm). A stair or slope clip belongs to a motion job.
- **Host terrain.** The terrain must be cut over the pit footprint (`terrain_cut_rect_xz` in `asset.json`). Only preview ground meshes with holes were tested.
- **Low clearance at the bench ends.** The roof reaches the ground, so the lying fit keeps only 8–11 mm to the nearest rafter or batten at the west end of the bench in the 2.97 m and 3.12 m houses.
- **Historical review.** None has been done. Every superstructure choice is R.

### ZIP

`art/returns/slavic-batch1/SLAV-HOUSE-001-r001.zip` contains exactly `SLAV-HOUSE-001/r001/` and is deflate-compressed. After packaging, every member was compared byte for byte with the folder copy. The member count, archive size, largest file and expanded total were checked against the limits: < 128 MiB, files < 64 MiB, expanded < 256 MiB, ≤ 512 members. No caches, `.DS_Store`, `__pycache__` or `.blend1` files are included.
