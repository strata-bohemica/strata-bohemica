# Epocha SLAV — přechod z předchozí epochy (SB-148)

Evidence pro kartu `team/museum-kanban/tasks/SB-148.md`, větev `data/sb-146-153-slav-cards`.
Karta žádá přechodovou scénu (zánik starých domů, zarůstání, první výkop) z existujících stavů, text
třídy F cs/en, čistý a monotónní `transition_state` s krajními body rovnými stavům epoch, nikoho
při práci, změřený výkon a kontrolu stylu u případných GLB z MIG-INTERVAL-001.

## Co je hotové

- `museum/data/periods/early_slavic.json` má `transition` třídy F s textem pro každého předchůdce, ze
  kterého se do epochy dá přijít: `bronze_late`, `hallstatt_c` a `high_medieval` (registr
  `periods/index.json` po SB-169).
- `checks/museum_village/test_slav_transition.gd` (v `run.sh` jako `slav_transition`): data, text,
  přechod z obou skutečných předchozích světů, mutanty a měření.
- Mechanismus je beze změny `museum/core/epoch.gd` (SB-073): staré domy klesají (`decay`), nové rostou
  (`build`), zem zarůstá a je zase mýcena (`regrow`/`clearing`), nikdo nepracuje.

## Text a roky

| Z | Mezera (labely) | Text tvrdí | Klíčové věty (cs / en) |
|---|---|---|---|
| `bronze_late` (kolem 1100 př. n. l.) | 1700 let | „zhruba 1700 let“ | „Kontinuita osídlení zde není doložena.“ / „No continuity of settlement is attested here.“ |
| `hallstatt_c` (kolem 650 př. n. l.) | 1250 → 1300 let | „zhruba 1300 let“ | „O tehdejších rodinách nic nevíme.“ / „We know nothing about the families of that time.“ |
| `high_medieval` (kolem 1320) | 720 → 700 let | „zhruba 700 let; cesta zpět v čase je naše volba, ne nález“ | příchod z pozdější epochy zpět v čase: text uvádí interval, ne směr |
| všechny tři | — | — | „Vesnice je naše složená rekonstrukce podle Kolínska, terén je z muzea a jde o hypotetický skanzen složený z existujících modelů (F), ne o tvrzení o skutečném osídlení Březnice.“ / „The village is our composed reconstruction after the Kolín region and the terrain is the museum's: this is a hypothetical open-air museum assembled from existing models (F), not a claim of actual settlement at Březnice.“ |

Mezera se zaokrouhluje na celé stovky (stejné pravidlo jako u MED v SB-176), proto 1250 → 1300 a 720 → 700.
Přepínač epoch je obousměrný, takže se mezera bere jako absolutní rozdíl labelů: příchod z MED do SLAV jde
zpět v čase a text to říká („cesta zpět v čase je naše volba, ne nález“), místo aby uváděl zápornou délku.
Text nikde netvrdí kontinuitu osídlení ani rodiny (T2, T3): test to vynucuje tak, že o každém
z témat smí být právě jedna věta a musí to být věta schválená v `REQUIRED_CLAIMS`.

## Výkon (změřeno testem)

| Co | Hodnota |
|---|---|
| 201 kroků `transition_state` (bronze_late → SLAV) | 6,4 ms, tj. 0,032 ms na krok ≈ 0,2 % snímku při 60 Hz |
| načtení dat vesnice a terénu SLAV | 2,7 ms |
| velikost dat | `early_slavic.json` 14 354 B, `early_slavic-terrain.json` 196 511 B |

Test měří a vypisuje tyto hodnoty při každém běhu a hlídá strop 2 s na 201 kroků.

## Co karta žádá a co je vyloučeno s důvodem

- **LAND-002 a MIG-INTERVAL-001 (3,71 MB) se neimportují.** Přechod v muzeu zánik a zarůstání
  nezobrazuje modely: staré domy se potápějí (`VillageView.show_house`) a vrstva návratu/zarůstání
  patří SB-079 (v `switch_epoch` je to výslovně poznamenané). Import by na obrazovce nic nezměnil a
  přidal jen data; kdyby se vrstva coveru stavěla, je to samostatná karta s vlastní kontrolou stylu
  (vlastní atlas březových listů u MIG-INTERVAL-001, 2 FAILED v C). Kritérium karty „GLB projdou
  kontrolou, nebo jsou vyloučeny s důvodem“ je tím splněné vyloučením.
- **Registrace v `periods/index.json` zůstává otevřená.** MED je od SB-169 registrovaný, a proto SLAV
  nese text i pro něj; až se SLAV zaregistruje, bude muset manifest MED dostat text ze SLAV (jeho suite
  dnes žádá text pro každou registrovanou epochu kromě sebe) — do té doby ho test registru odmítá a to
  je záměr, ne opomenutí. Test registru (`test_epoch.gd`) u každé
  registrované epochy žádá, aby každá karta řemesel z `museum/data/crafts/<epocha>/` byla použita
  obydlenou usedlostí. Epocha SLAV má po SB-146 follow-up čtyři karty a obydlené tři usedlosti:
  `building.json` patří `pending` hs-04 (karta `oven` zanikla, pec je součástí hs-01 a její zařízení je
  nálezová karta `slav-corner-oven`). Registrace by navíc vyžadovala text přechodu
  ze SLAV v manifestu MED (MED by pak měl nového předchůdce). Do té doby `Loader.load_all("early_slavic")`
  epochu odmítne jedinou jasnou chybou (test to hlídá) a `switch_epoch("early_slavic")` není dostupný —
  přechod je tedy hotový jako data a funkce, ne jako cesta v aplikaci. Rozhodnutí je na manažerovi.

## Mutanty (důkaz, že test má zuby)

Test spadne na: `class R`, prázdné `from`, chybějící `en`, prázdné `en`, chybějící `text`; dále na
špatnou délku mezery, chybějící tvrzení o kontinuitě, o rodinách i o hypotetickém skanzenu, na
převrácené tvrzení, na „osídlení pokračovalo“ s nesouvisejícím disclaimerem, na číslo mezery jako
letopočet, na zápornou délku, na délku s érou, na slovo začínající jednotkou, na dvě délky v textu,
na letopočet jen končící rokem z labelu, na špatnou éru a na kvalifikátor přidaný k tvrzení.

## Dluh vědomě převzatý

Textové soudce (`sentences`, `numbers_in`, `gap_problem`, `claim_problem`) jsou zkopírované z
`test_high_medieval_transition.gd` (SB-176) a jen přizpůsobené SLAV — stejně jako to dělá MED.
Souhrn plánů (`PLAN-OVERVIEW.md`, §4.2) pro to navrhuje společné `checks/museum_village/text_claims.gd`;
generalizace patří samostatné kartě, ne této.

## Jak znovu spustit

```sh
checks/museum_village/run.sh slav_transition
```
