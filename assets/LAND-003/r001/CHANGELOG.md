# LAND-003 r001 — CHANGELOG

## r001 (first return)

- **Brief:** `art/briefs/eba-batch1/LAND-003.md` (memory-layer earthworks kit, priority 0c), together with the batch README.
- **Contract:** bronze-bohemia-opus-v2 `COMMON.md` and `RETURN.md`, kit metadata spec 2.0.

### Delivered

- **24 required GLBs:**
  - round barrow ×3, long barrow ×3;
  - ditch segment, corner and entrance gap, each in three states;
  - rampart remnant ×2, hollow way ×2;
  - field balk and ruin mound.
- **6 extra GLBs:** the ditch chain caps `ditch_terminal_{start,end}_{open,silting,silted}`.
- **Shared material and texture:** every GLB uses one material and one 256×256 colour atlas.
- **Anchors:** each GLB carries its anchors and a host terrain mask (`host_mask_xz`) in its glTF extras.
- **Source:** a reproducible Blender generator with a `.blend`, plus independent check scripts and the Godot preview project files.
- **Previews:** Godot 4.5.1 Compatibility GPU previews:
  - the six standard stills;
  - village views at ortho 25 and 16 (with grid and with helpers off);
  - snap tests, contact and culling evidence;
  - the Chleby learning still;
  - a repeated-instance loop;
  - four state GIFs.

### Deviations from the brief

- **Corner and gap naming.** The brief lists `ditch_corner.glb` and `ditch_entrance_gap.glb` "per state". They are delivered as `ditch_corner_{state}.glb` and `ditch_entrance_gap_{state}.glb`.
- **Extra pieces and anchors.**
  - Pieces: `ditch_terminal_start_*` and `ditch_terminal_end_*`.
  - Anchors: `causeway_mid`, `terminal_tip` and `path_floor_mid`, plus `crest_point` on the rampart, balk and ruin.
- **Colour method.** Colour comes from UVs into a shared smooth-field atlas, not from `COLOR_0` vertex colours. In this job's tests, Godot 4.5.1 Compatibility displayed spec-linear `COLOR_0` as if it were sRGB.
- **Demo terrain.** Demos run on a test ridge, not LAND-001. LAND-001 r001 had no GLBs available when this job ran.

### Iterations during the job (from self-review of the Godot renders)

- **Colour pipeline.**
  - Vertex colours were replaced by the atlas because of the colour-space problem above.
  - The palette was darkened and desaturated.
  - Patch edges now fade to the host sward colour.
- **Lighting and readability.**
  - The preview sun was changed to a raking light from screen-left so ditches and low relief read at the village angle.
  - Shadow bias and resolution were raised.
- **Masks, caps and terminals.**
  - Host-mask holes are now computed after chaining.
  - Ditch chains in the demos are capped with terminal pieces.
  - The terminal was split into start and end variants so the inner bank stays on −Z at both ends.
- **Joints.** End noise was flattened to pure extrusion within 1.6 m of every end. Joint normals now match to ≤ 0.08° on straight joints.
- **Contact.**
  - The tops of the balk and rampart were flattened slightly.
  - The ruin `crest_point` moved to a standing spot off the wall-lines.
  - Contact gaps are now −5.9…+24.7 mm.
