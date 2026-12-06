# STATE-CHURCH-001 — Changelog

## r001: first return (draft)

**Brief:** `art/briefs/early-state-batch1/STATE-CHURCH-001.md` (Early-state batch 1, priority 1).
**Contract:** bronze-bohemia-opus-v2 COMMON.md and RETURN.md, kit spec 2.0.

### Delivered

**Models.** All 7 required GLBs, sharing one opaque single-sided material and one 1024² atlas:

| GLB | Contents |
|---|---|
| church_aisleless | default |
| church_aisleless_roofoff | default without roof; floor, platform, altar, bench |
| church_rotunda | variant |
| church_timber | optional earlier state, R |
| church_build_states | Footings / Walls / Roofing / Done |
| churchyard_fence | 10 m wattle run, 10 m run with roofed lych gate, end post |
| church_lod | LOD_aisleless 188 tris, LOD_rotunda 316 tris |

**Anchors:** door_front, altar_front, gate_churchyard, scaffold_work_01…04 and label_anchor.

**Evidence:**
- Blender previews.
- 36 Godot 4.5.1 GPU shots, with the state-sequence GIF and MP4.
- Measured checks: budgets, contacts (80/80), PERSON fixture collisions (15/15), Blender re-import, reopen/re-export identity and two-run determinism.

### Changes made during r001 (before return)

- **Seating fixes.** Contact seating corrected after the first contact run, which failed 29/74:
  - door leaves and thresholds in all three churches;
  - altar, mensa and bench legs;
  - putlog and ledger heights (`ledger_y()`);
  - ladder rails resting on the ledger.
- **Gate anchor moved.** `gate_churchyard` moved from the gate centre (0, 0, 0) to (0, 0, −0.95), outside and facing the gate. The PERSON body intersected the closed gate leaves (found by the new `fixture_clearance.py`).
- **Contact check fixed.** It now:
  - probes the bowed wattle panels on their centre line;
  - counts every check result in its summary (two fence results had been skipped);
  - adds a pass rule for the gate leaf ground clearance.
- **Preview framing.** Blender sheet isometric and wireframe views widened so the end items are not cropped.
- **Generator.** No longer leaves a `.blend1` backup.

### Deviations from the brief

| ID | Deviation |
|---|---|
| D1 | The door is in the south (−Z) wall as briefed, so the contract "front" (+Z) still shows the blank north wall. Added `previews/south_door_elevation.png`. |
| D2 | Extra anchors footings_work_01/02 and roofing_work_01/02 (PERSON places for the Footings and Roofing states). |
| D3 | `wall_10m_eroded` is not on main: the village shots use a labelled 1.5 m bank-mound proxy. |
| D4 | MED-CHURCH-001 is not merged: the silhouette comparison uses a Godot-only proxy built from its brief's footprint. The 7 m and 6 m wall heights are assumed. |
| D5 | PERSON r002 is a labelled stand-in (appearance pending HILL-PERSON-001). |
| D6 | The roofed default church has no interior floor; the roof-off model carries the floor. |
| D7 | Fence segments carry their −X end post only; `Fence_post_end` closes a run. |
| D8 | Gate leaves hang 0.10 m above ground for swing clearance (R). |

### Open items

- Owner decisions: own-work licence (unselected) and final art review.
- When MED-CHURCH-001 and HILL-RAMPART-001 are merged, recheck demo 4 against the real MED model and redo the bank context.
