# MED-FIELD-001 — changelog

## r001 (draft)

- **Brief:** `art/briefs/medieval-batch1/MED-FIELD-001.md` r001, "Strip furlongs in three courses: rye/wheat, oats/barley, fallow; balks, terrace steps, headlands".
- **First delivery:** 27 GLBs:
  - rye ×5, wheat ×5, oats ×4, barley ×4, fallow ×3;
  - `balk_20m`, `terrace_step_20m_low/high`, `headland_tile`, `field_stone_pile`;
  - extra `strip_snow_overlay`.
- **Materials and textures:** one shared kit atlas pair (`medf_ground.jpg` 2048², `medf_cards.png` 1024²) and 3 materials.
- **Source:** a reproducible generator, a native .blend, independent checks, and Godot 4.5.1 GPU previews for all five demos.

### Iteration during r001 (before delivery)

- Crop cards were first doubleSided cross cards. In Godot, back faces of cull-disabled materials get flipped normals, so the ear tufts rendered as dark smudges. They were replaced by single-sided, outward-facing 3-quad clumps and back-to-back pairs. **The kit now has no doubleSided material.**
- Palettes were retuned after GPU review:
  - warmer ripe canopy;
  - straw-mixed stubble;
  - glaucous (not cyan) green for rye_tall;
  - per-crop wall fringe height, with darker stalks so no black specks show between them.
- The .blend is written without absolute paths or UI state, and no `.blend1` backup is created.

### Deviations from the brief

- **Tile scale:** 12 × 60 m tiles (the brief's game scale) for E strips of about 25–40 × 200–400 m.
- **Villager fixture:** previews use the MED-PERSON-001 r001 villagers (draft PR #229), not PERSON r002, following the medieval batch rule.
- **No doubleSided cards:** the brief allowed them; `double_sided_exceptions` is empty everywhere.
- **Extra model:** `strip_snow_overlay.glb` (not in the brief table).
- **Harvest stand-ins:** stubble states carry a `harvest_standin` node (3 stooks + 6 sheaves) until MED-HARVEST-001.
- **Crop height:** ripe rye canopy is 1.20 m (chest of a 1.70 m villager); ear tips locally reach about 1.5 m.
