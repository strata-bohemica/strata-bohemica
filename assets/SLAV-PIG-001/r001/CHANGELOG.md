# SLAV-PIG-001 r001 — changelog

**Brief:** `art/briefs/slavic-batch1/SLAV-PIG-001.md`, Early Slavic batch 1 proposal, priority 7.

**Revision:** r001 (first return). Status: draft. Technical completion and historical acceptance are separate manager decisions.

## Delivered

| GLB | Content |
|---|---|
| `models/pig_sow.glb` | 1 720 tris. Clips: idle, walk, root, graze, lie_down, lie_idle, suckle_lie, plus stand_up. Anchors: `head`, `suckle_slot_1..6`. |
| `models/pig_piglet.glb` | 1 126 tris. Clips: idle, run, suckle, root. Anchors: `head`, `carry_anchor`. |
| `models/pig_young.glb` | 1 572 tris. Sow clips minus suckle_lie, plus stand_up. |
| `models/pig_boar.glb` | 1 764 tris. Clips: idle, walk, root, alert. Mane and short tusks. |
| `models/acorn_ground.glb` | 576 tris for both states (`Litter_full` 282, `Litter_rooted` 294). Anchors: `root_spot_1..4`. |
| `models/person_herd_pigs.glb` | SLAV-PERSON-001 `person_slav_a`, byte-identical, with herd_walk_stick, herd_tap, shake_branch, call_pigs and the unchanged idle. Herding stick and acorn pole under `hand.R`. |

- One shared 1024² coat atlas with coat variants `coat_dark`, `coat_spotted`, `coat_grey` (piglet: `coat_striped`), selected by `uv1_offset`. One 512² ground atlas shared by the patch and the herder's props.
- Reproducible generators, editable `.blend` sources and independent checks: GLB parser with its own skinning, Blender re-import, reopen/re-export SHA match, two-run determinism, Godot 4.5.1 headless probe A/B.
- Godot GPU previews: village ortho 25 and 16 (grid and clean), line-ups, coat sheet, instance demo, contact and culling close-ups, six standard stills, GIF/MP4 loops.

## Design iterations (viewed or measured, then changed)

1. **Head and neck.** The first loft (separate torso, neck and head pieces with a thin neck) read as an anteater in Workbench snapshots. Torso, neck and head became one loft, with deeper jowls, a thick short neck, a steeper head (33°) and a shorter reach from the shoulder to the snout.
2. **Leg tops.** The first leg rings poked 2–5 cm out of the shoulder and thigh as flat dark flaps. The leg rings were moved inward and made slimmer.
3. **Ears.** The first ears pointed up and backward like horns in the side view, because the frame was tilted by the head axis. Their direction is now built from world up plus forward, with a forward lop of 28° (sow), 12° (boar) and 8° (piglet).
4. **Root.**
   - The first solve hit the neck limit and the floor correction lifted the whole body by 8 cm. The neck range was widened.
   - Next, the jaw rather than the snout touched the soil. The head angle was set to 74° and the target was limited to the snout disk.
   - Measured result: snout disk 3.0 mm above the floor, hooves planted.
5. **Suckling.**
   - Slot order was reversed so that slot 1 is the front teat.
   - The piglet target changed from the head-bone tail to the snout-disk centre. The measured gap fell from 13–35 mm to 0.3–1.7 mm.
   - The upper legs of the lying sow were lowered.
6. **Boar alert and piglet suckle.** The raised fore-quarters lifted the front hooves by 35 mm and 6 mm. The body pitch and lift were reduced, and both are now 0 mm.
7. **Piglet run.** At 2 strides per 0.6 s the legs over-reached and the stance hooves floated. Changed to 3 strides (1.0 m/s); the hover is now ≤ 4.4 mm.
8. **Coats.** `coat_dark` was too black. It now has a brown flank with a darker saddle over the shoulders and back. `coat_spotted` was toned down from near-white to buff-grey.
9. **Acorn patch.** The square patch with hard edges became an irregular radial outline. Rooted craters are painted exactly at the root spots. Props are kept inside the outline. Both states together are kept under 600 tris.
10. **Herder.**
    - The left-hand pole grip was out of reach during the strikes (12.8 cm IK error). The left grip moved to 0.40 m up the pole and the reach error is now 0.
    - A staff-tip dip (−31 mm) in call_pigs is avoided by a per-frame tip lift.
    - The pole was lengthened to 3.4 m so it reaches the oak canopy edge.
    - The herder was moved beside the oak so the pole reads at ortho 16.
11. **Previews.**
    - Godot's wireframe debug draw does not render with the Compatibility renderer, so `wireframe.png` is rendered in Blender from the exported GLBs.
    - Fixture labels were re-placed to avoid overlap.
    - The Godot `.godot` import cache vanished from the scratch project between runs (cause outside this job; possibly a shared cleanup). The project was rebuilt from scratch and every preview re-rendered; the logs show no missing-resource errors in the final run.

## Deviations from the brief

- **ANIMAL-002 is not merged.** The pigs follow ANIMAL-001 r001 conventions and rig naming. The line-up has no ANIMAL-002 pig.
- **`stand_up` is added** to the sow and the young pig, so lying animals can get up.
- **Material variants are atlas columns** selected by `uv1_offset`, as in ANIMAL-001, rather than `KHR_materials_variants`, which keeps the files to core glTF. Adults have a fourth column, `coat_dark_copy`, so every offset stays inside the atlas.
- **`person_herd_pigs.glb` has 3 materials:** the character's 2 unchanged ones plus `PIG_ground` for the props.
- **Prop swap at clip boundaries.** The stick shows in idle and the stick clips; the pole shows only in `shake_branch`.
- **Demo 1** shows five suckling piglets on slots 1–5 and a sixth running. The close-ups use all six slots.
- **`previews/wireframe.png`** is a Blender Workbench render, for the reason in iteration 11.
