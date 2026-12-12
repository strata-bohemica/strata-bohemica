The default headless run and CI target the public Late Bronze Mini release. Use `checks/museum_village/run.sh --all` for the archived multi-epoch registry and full suite.

Each Pages build captures three 1280 × 720 views of the exported Mini in Chromium. Open the **mini-visual-review** artifact on the workflow run to inspect the riverbank, field entrance and nighttime grass. The images use fixed camera positions and simulation times for comparison across runs. They are retained for 14 days.


# Jak spustit kontroly muzea

## Co je potřeba

- Godot 4.5.1 stable. Kontroly běží headless, bez okna.
- Cesta k enginu: proměnná `GODOT`, jinak `.runs/tools/Godot_v4.5.1-stable_linux.x86_64`
  v repozitáři, jinak `godot` v `PATH`.

## Lokální spuštění

```sh
checks/museum_village/run.sh            # všechny kontroly
checks/museum_village/run.sh data ui    # vybrané kontroly
```

- Výchozí sada je seznam `tests` v `run.sh`.
- Každá kontrola je soubor `checks/museum_village/test_<jméno>.gd`.
- Skript nejdřív dvakrát spustí import projektu (první průchod rozbalí textury
  modelů, druhý je použije ve scénách), pak spustí každou kontrolu s limitem 120 s.
- Uživatelské adresáře Godotu jsou dočasné a po doběhu se smažou.
- Při selhání kontroly skript vypíše `exit N from test_<jméno>`
  na chybový výstup a skončí nenulovým kódem.

## Kontroly v CI

- `museum-tests` (`.github/workflows/checks.yml`): v kontejneru
  `barichello/godot-ci:4.5.1` spustí celé `checks/museum_village/run.sh`. Běží na
  každém pull requestu (bez filtru cest, je to povinná kontrola) a na push do `main`
  jen při změně cest `museum/`, `checks/`, `tools/`, `assets/`, `research/`,
  `project.godot` nebo `.github/workflows/checks.yml`; jde spustit i ručně
  (`workflow_dispatch`).
- `build` (`.github/workflows/pages.yml`): webový export Godotu ("Web"). Na pull
  requestech se jen sestaví, a to jen při změně cest webového buildu; nasazuje se
  pouze mimo pull requesty.
- Podle komentáře ve `pages.yml` je pro `main` povinná jen kontrola `museum-tests`.
