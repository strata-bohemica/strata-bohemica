# Epocha 2 — HOUSE-006, Ha C person, iron tools, memory landscape (SB-076–SB-079)

Screenshots of the running museum in epoch 2 (Ha C), taken from the final implementation branch. All are the public
museum; no private studio paths or materials.

| File | What it shows |
|---|---|
| `native-1280-ha-c-overview.png` | Native 1280×720: five Ha C homesteads on HOUSE-006, the older epoch's traces and the two barrows |
| `native-1280-ha-c-card.png` | Native 1280×720: the existing card in Ha C, with the plougher and the iron tools |
| `native-1280-ha-c-barrows.png` | Native close view of the class-F procedural barrows outside the village |
| `web-1280-ha-c-overview.png` | Web export, 1280×720, after the real 30 s epoch transition: HOUSE-006, traces and barrows |
| `web-1280-ha-c-card.png` | Web export: the Ha C card after pressing `1` |

## Evidence

- `checks/museum_village/test_data_epoch2.gd` — **265 assertions**: HOUSE-006 model and anchors, Ha C walkers, all five
  `HAL-IRON-001` tools and their South Bohemian analogy note, the two procedural barrows (irregular grassed dome blended into the terrain, stone kerb, stele) inside the 20 m / 2 m limits, the seven
  abandoned platforms with `HAL-INTERVAL-001` states.
- Full `checks/museum_village/run.sh` on the final head: **exit 0** (all suites).
- Web export: `.pck` 13.5 MB after the new assets (before: 11.2 MB); headed Chromium on the Intel UHD 620 loaded it in
  12.6 s and rendered at **59.7 fps** (1280×720). Headless SwiftShader is not used as a performance result.
- Web Playwright: canvas/CSS sizes at DPR 1 and 2, no page or console errors.

Limits: the Ha C person supplies the generic walk/idle/rest/work clips and clothing; separate ornament meshes are not in
the delivered asset (`HAL-ADORN-001` remains a gap). The craft-specific and sleeping poses keep the existing epoch-1
skins as the documented fallback. The barrows are procedural class-F mounds; the platform states use HAL-INTERVAL-001 (asset geometry R).
Neither is a claim about a burial ground at Březnice.
