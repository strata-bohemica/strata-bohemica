# Nenápadný pozorovatel — verification

Evidence for the floating UI (SB-273–SB-276). All images are screenshots of the running museum; no private paths,
plans or studio material are included.

| File | What it shows |
|---|---|
| `web-1280-en-overview.png` | Web export, 1280×720 at DPR 1: identity, epoch switch, Settings and the floating dock |
| `web-1280-en-settings.png` | Web export: Settings popover with the weather switch and quality |
| `web-1280-en-help.png` | Web export: Help popover with the real camera controls and keyboard shortcuts |
| `web-1280-en-card.png` | Web export: the existing object card in the new theme |
| `web-1280-cs-card.png` | Web export: the same card in Czech after the `C` key |
| `web-1280-en-card-help.png` | Web export: clicking Help closes the open card and opens Help (review fix) |
| `web-390-en-overview.png` | Web export, 390×844 at DPR 2: phone layout (two-row dock, cycling speed, mute only) |
| `web-390-en-settings.png` | Web export, phone: Settings popover and touch targets |
| `web-390-en-card-settings.png` | Web export, phone: tapping Settings closes the open card (review fix) |
| `native-1280-en-detail.png` | Native run, 1280×720: the object viewer above the HUD |
| `native-780-en-overview.png` | Native run, 780×488: two-row dock and the epoch switch on its second row |
| `native-320-cs-overview.png` | Native run, 320×568 Czech: no horizontal overflow, all controls reachable |

## Commands

```sh
# headless suites, pinned Godot 4.5.1, isolated XDG (the run.sh does the isolation)
GODOT=.runs/tools/Godot_v4.5.1-stable_linux.x86_64 checks/museum_village/run.sh

# web export (4.5.1 export templates installed)
godot --headless --path . --export-release "Web" build/web/index.html

# web UI/DPR/touch observation: serve build/web, then use Playwright + Chromium at 1280×720 DPR 1 and 390×844 DPR 2
# (the throw-away Playwright script is not part of the repository; it only read the export and wrote these images)

# web audio after a user gesture (the repository's own check; slider coordinates follow the new dock)
node checks/web_audio/check_output.mjs build/web
```

Results on 2026-11-29: full suite `exit 0` (19 test files, including `observer_layout` 270 assertions, `ui` 1682 assertions and
`guards` 26 assertions); web UI check `ALL PASS` (canvas CSS/backing sizes at DPR 1 and 2, no page or console errors);
web audio check `ALL PASS` (AudioContext running after the first click, ambient, UI tone at 1.0/0.5/0, 12 dB step,
silent at 0, 29/29 buffer sources reached the destination).

The screenshots were taken from the final reviewed commit; the PR body records the exact head SHA.
