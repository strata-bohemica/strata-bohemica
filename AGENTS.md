# Strata Bohemica: agent guide

Godot 4.5.1 (GL Compatibility) open-air museum of Bohemian prehistory: Late Bronze Age Březnice u Bechyně, ~1150–1000 BCE, 12 homesteads. Planning and backlog live in a private studio repo; this repo holds results only. No private paths, tokens or internal task text here.

## Layout
- `museum/`: Godot code (`core/` time and state, `view/` 3D scene, `ui/`, `app/` entry); JSON in `data/` (crafts, homesteads, periods, villages, i18n). See `museum/README.md`.
- `assets/`: glTF models. Textures extracted on import, git-ignored.
- `research/`: verified notes cited by craft cards.
- `checks/museum_village/`: headless tests.
- `site/`: three.js diorama; `export_presets.cfg` + `.github/workflows/pages.yml`: web build and deploy.
- `docs/brand/`: brand assets.

## Build and test
Godot 4.5.1 stable (standard). Set `GODOT` to the binary, or put `godot` on PATH.

```sh
checks/museum_village/run.sh            # all: sync_assets core epoch transition data data_epoch2 terrain boundary view plough_team observer_layout ui guards sound ambient camera object_view weather lighting sky
checks/museum_village/run.sh data ui    # selected
```

Run before every PR and read the output (a missing engine fails silently). New behaviour: add a test and show it fails when the guarded code is broken.

## Rules
- Village state is a pure function of time. Keep it that way.
- Every reconstruction has an evidence class and cites sources. Do not change E/R/F labels unless the cited source was read. Every `research/*.md` path cited in data must exist (tested).
- Content is JSON data; UI text in `museum/data/i18n/{en,cs}.json` (both languages).
- One writer per worktree; small PRs with `Summary / Evidence / Merge Danger` body. The agent merges when the PR is done: CI green, review done, no open blockers.
- Licences: code MIT; models, textures, animations, renders, research CC BY 4.0; name and logo reserved. New third-party material goes in `THIRD_PARTY.md`.
- Web export is single-threaded; keep transfer small (WebP textures, mipmaps off). Read the Pages workflow before merging.

## Output economy
- Short replies. No closing summary, no restating the task.
- No code, diffs or file contents in replies. Edit files with tools.
- Edit with a short, unique `old_string`. No whole-file rewrites, no Python `replace` scripts.
- Bound command output (`grep -n`, `head`, `tail`, `sed -n 'a,bp'`, `-q`). Do not read whole files unless needed.
- Tests: run quietly; report PASS/FAIL counts and failing names; on failure, only the relevant error line.
- Task end: max 3 lines: changed paths, test result, open items.

## Agent skills

### Issue tracker

Local markdown: issues as files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default labels: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` and `docs/adr/` at repo root. See `docs/agents/domain.md`.
