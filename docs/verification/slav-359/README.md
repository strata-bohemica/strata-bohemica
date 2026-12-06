# Registrace epochy SLAV (SB-359)

Epocha byla hotová a sloučená, ale aplikace ji nenabízela: `periods/index.json` ji neznal, takže
`Loader.load_all("early_slavic")` ji odmítl a `switch_epoch` do ní nešel. Registraci blokovaly tři věci.

## 1. Nevyužitá karta řemesel

`test_epoch.gd` u registrované epochy žádá, aby každou kartu řemesel použila obydlená usedlost. Čtyři karty,
ale `building.json` patřilo `pending` hs-04. Stavitel je teď obsazený: pracuje na rozestavěném domě u jeho
vlastní kotvy `spoil_drop`, spí na podlaze jámy (lože `SLEEP-001/bed_straw` na −0,60 m) a chodí ve čtvrtém
těle `person_slav_d`. `pending` blok zmizel; test `slav_homesteads` má pro hs-04 vlastní blok (rámový dům nemá
lavici `bench_1`, kouřový otvor ani schody rampy, takže obecné kontroly obydlených domů na něj neplatí).

## 2. Text přechodu ze SLAV v manifestu MED

MED je registrovaný od SB-169 a jeho suite žádá text pro každou registrovanou epochu kromě sebe. Doplněn
`high_medieval.json` → `transition.from.early_slavic`: třída F, mezera 720 → 700 let, a **schválené věty MED**
(„Kontinuita osídlení zde není doložena.“ / „Jde o hypotetický skanzen…“), protože text patří cílové epoše.
Suite MED navíc musela rozumět labelu s „n. l.“ (dosud znala jen „př. n. l.“/BCE a nahé roky); `year_tokens`
teď čte i „n. l.“ a „CE“, stejně jako to dělá suite SLAV.

## 3. Registr

`periods/index.json` = `bronze_late, hallstatt_c, early_slavic, high_medieval` (pořadí podle SB-094).
Testy, které dřív tvrdily opak, jsou přepsané: `test_epoch` (přesný seznam), `test_slav_crafts` („epocha je
v registru“), `test_slav_transition` (místo čistého odmítnutí načte epochu a srovná `describe_from_files`
s `Epoch.describe`). `slav_contacts` má nový inventář v1 (stavitel je obydlený, klipy `dig_spade`/`fill_basket`
jsou ve scéně, klipy s kůlem ne) a `build-pole` vadu vysvětluje klipy, ne chybějící usedlost.

## Důsledky, které šly změřit až teď

- **Snímek z úhlu muzea** (SB-144) a **světla v běžící scéně** (SB-145): `docs/verification/slav-144`.
- `tools/screenshot.gd` umí `epoch=ID`, takže jde vyfotit i epochu, která není výchozí.
- Nový `test_slav_lights.gd` (488 assertions): 8 světelných záznamů, nejvíc 5 rozsvícených (vyšší kvalita) /
  4 (nižší), 1 se stínem — v stropu 8 živých světel.

## Jak znovu spustit

```sh
checks/museum_village/run.sh            # celá sada, včetně slav_lights
```
