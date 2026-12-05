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

- Výchozí sada: `sync_assets core epoch transition data data_epoch2 ene_village ene_homesteads ene_crafts ene_exhibits terrain boundary view plough_team observer_layout ui guards sound ambient camera object_view weather lighting sky`.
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
