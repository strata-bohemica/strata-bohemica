# Strata Bohemica: agent guide

Godot 4.5.1 (GL Compatibility) digital open-air museum of Bohemian prehistory and history: in each epoch, craftspeople work at their own homesteads through the day. Epochs are listed in `museum/data/periods/index.json` (which epochs the switch offers; their order and the start epoch come from each manifest's `year`); epochs still being built are listed in its `draft` list (shown with an "in progress" label, never the default); manifests not listed at all are not shown. Planning and backlog live in a private studio repo; this repo holds results only. No private paths, tokens or internal task text here.

## Layout
- `museum/`: Godot code (`core/` time and state, `view/` 3D scene, `ui/`, `app/` entry); JSON in `data/` (periods, crafts and homesteads per epoch, villages, i18n, assets). See `museum/README.md`.
- `assets/`: glTF models. Textures extracted on import, git-ignored.
- `research/`: verified notes cited by craft cards.
- `checks/museum_village/`: headless tests; `docs/TESTING.md` explains the runner and CI.
- `site/`: three.js diorama; `export_presets.cfg` + `.github/workflows/pages.yml`: web build and deploy.
- `docs/brand/`: brand assets.

## Build and test
Godot 4.5.1 stable (standard). Set `GODOT` to the binary, or put `godot` on PATH.

```sh
checks/museum_village/run.sh            # all tests (the list is in run.sh)
checks/museum_village/run.sh data ui    # selected
```

Run before every PR and read the output (a missing engine fails silently). New behaviour: add a test and show it fails when the guarded code is broken.

## Rules
- Village state is a pure function of time. Keep it that way.
- Every reconstruction has an evidence class and cites sources. Do not change E/R/F labels unless the cited source was read. Every `research/*.md` path cited in data must exist (tested).
- Content is JSON data; UI text in `museum/data/i18n/{en,cs}.json` (both languages).
- One writer per worktree; small PRs with `Summary / Evidence / Merge Danger` body.
- **Merge:** the agent merges its own PR once an independent review passed at the PR's head SHA, CI is green and no blocker is open (`gh pr merge N --squash --match-head-commit <sha>`).
- Licences: code MIT; models, textures, animations, renders, research CC BY 4.0; name and logo reserved. New third-party material goes in `THIRD_PARTY.md`.
- Web export is single-threaded; keep transfer small (WebP textures, mipmaps off). Read the Pages workflow before merging.

## Domain
Use the terms in `GLOSSARY.md`. There is no issue tracker in this repo: the backlog is private, so put the spec of a change in its PR body.
