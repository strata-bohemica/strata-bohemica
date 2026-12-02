# ANIMAL-003 r001 — provenance

## Status

ANIMAL-003 r001 adds a goat and two young livestock variants, a calf and a lamb, to the ANIMAL-001 livestock kit:

- `models/goat.glb`
- `models/calf.glb`
- `models/lamb.glb`

Each is a rigged low-poly quadruped on the ANIMAL-001 rig, with in-place clips.

- `historical_status = provisional_reconstruction`
- `scale_basis = project_fit`
- `physical_dimensions_m = null`

The brief (`art/briefs/economy-batch11/ANIMAL-003.md`, batch-11 README, shared rules of the batch-4 README) is a **proposal, not a frozen pack**. It was executed under the opus-v2 `COMMON.md`/`RETURN.md` contract. Technical completion is not historical approval.

## Author and licence of this work

- **Author:** GitHub Copilot autonomous modelling agent (dispatched as the "Opus 5.5" slot) for the Bronze Bohemia project. `source/gen_young.py` generated every vertex, bone, weight, keyframe and atlas pixel. No external mesh, scan, photograph, motion capture or texture was used or adapted.
- **Licence:** unselected original project work. The manager/owner decides; this revision grants no public licence.
- **Tools:** Blender 5.2.3 LTS (glTF I/O 5.2.41), Godot 4.5.1.stable.official (Compatibility renderer, OpenGL 4.1 Metal-90.5, Apple M1 Pro), Python 3.9.6 with numpy 1.26.4 and Pillow 11.3.0, ffmpeg 9.0.2, macOS 26.7.1.
- **Project code reused:** the generator and check pipeline are adapted from the accepted ANIMAL-001 r001 return (`source/gen_animals.py`, `inspect_glb.py`, `verify_reimport.py`, `reopen_check.py`, `render_previews.py`, `compose_previews.py`, `godot/*`). This is the same project's own unlicensed work, reused inside the project. Copied functions keep their structure, and new parts are marked in the file headers. Input hashes of the reused ANIMAL-001 sources are in `checks/input_hashes.json`.

## Incorporated resources

None. `source/textures/animal003_atlas.png` (512×512) is written by the generator from colour tables (`COAT`, `CELLS`) and a deterministic value-noise function; it contains no photo-derived pixels. The calf and lamb colour columns reuse the numeric ANIMAL-001 cattle and sheep colour tables (project-internal), so a parent and young of column k match.

## Sources and how they were used

| ID | Source | Locator | Used for | Class |
|---|---|---|---|---|
| KY16 | Kyselý R. 2016, *Historie chovu domácích zvířat v Čechách a na Moravě…*, *Živa* 2016/5: 225–229 (registered in `settlement-features.md` §1; **cite only**, reprint forbidden; not opened for this job) | p. 227, as quoted in `content/research/economy/subsistence.md` §2.8 (branch `docs/economy-research`, commit `d8918fd`) | Species choice only. Farming communities were based on cattle, pig and sheep/goat; sheep/goat usually rank third, **sheep commoner than goats**. No size, colour, horn form or ratio is taken from it | E (regional), used as a boundary |
| S22 | Šálková et al. 2022, *Sci. Rep.* 12:20323 (registered in `content/research/next-batch/settlement-features.md` §1) | p. 12, via subsistence.md §2.8 | No animal bones survive at Březnice (acid soil), so any animal there is a regional R | E (negative) |
| — | subsistence.md §2.8 | "Herd size, milk yield, slaughter age, lambing/calving season: no number in inspected sources" | No season or age is implied by the young variants | boundary |
| — | subsistence.md F8 / F10 | F8 risk note: "don't present goats … as evidenced locally"; F10 milking near the pen (R) | Goat labelled regional R only; the demo shows fewer goats than sheep; the suckling clip is behaviour illustration (R), not a milking scene | boundary |
| — | `content/research/economy/crafts-exchange.md` | §2.3 ("Animal bones are not preserved (acid soil), so sheep presence is unverified locally") | Read for context; nothing taken into the models | — |

No reference image was adopted: no freely licensed Bohemian LBA goat image or verified ancient-breed reference is registered (`settlement-features.md` §3 notes the same for ANIMAL-001). The shapes are generic.

## E / R / F breakdown

- **E:** none of the geometry or motion. Evidence enters only as boundaries: goats are regional and rarer than sheep (KY16, cite-only), and no local bones survive (S22).
- **R (all modelled content):**
  - goat: size (withers ≈0.65 m, sheep-sized), lean body, small backswept horns, beard, upright tail, four restrained coat colours;
  - calf and lamb: age (a few weeks), proportions (long legs, big heads), polled, parent colours;
  - every gait and timing: walks 0.8 m/s, calf trot 1.4 m/s, lamb skip 1.0 m/s with a 77 mm hop, goat lying/rising, graze reach, browse_up rearing to ≈1.33 m;
  - the suckling posture and the calf placement beside the ANIMAL-001 cow.
- **F:** the herd composition and placement in the preview demo only.

## Fixtures and read-only inputs (hashes in `checks/input_hashes.json`)

| Input | Use |
|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` (`f2be7a0f…`) | Actual 1.70 m PERSON in every scale/village preview (Blender stills and Godot) |
| `art/returns/bronze-bohemia-v3/ANIMAL-001/r001/models/cattle.glb` (`f4e8ea48…`), `sheep.glb` (`beefdac8…`) | Parent herd in the demo. The cow is the suckling partner (fit and previews). Their rig names, anchors, colour tables, generator and inspector were the conventions followed |
| `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/hazel_leafed.glb` | Shrub context for goat browse_up previews only |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` (`14be154b…`), `POT-001/model.glb` (`9ea20160…`) | Village context (hashes match the pack `SHA256SUMS`) |

All of these were copied into a throwaway Godot project or imported into a clean Blender scene. None is part of the returned models, and none was modified.

## Third parties

No messages were sent and nothing was uploaded. No third-party media is included.
