# Epocha SLAV — vesnice z úhlu muzea a světla v běžící scéně (SB-144, SB-145)

Dvě kritéria, která při uzavření karet SB-144 a SB-145 chyběla, protože epocha nebyla v registru
a aplikace ji nenabídla. SB-359 ji zaregistroval, takže je šlo pořídit.

## Snímky

`museum-angle.png` — přehled vesnice v pohledu muzea, 13:12, epocha „kolem 600 n. l.“ vybraná v pruhu epoch
(vidět všechny čtyři epochy registru). Tři obydlené zahloubené domy, rozestavěný dům stavitele vpravo nahoře,
tři prohlubně po starších domech, pole s plodinami, smíšený les a cesty.

`cutaway-hs-01-oven.png` — řez usedlostí hs-01 v 18:00: mlynářka u rotačního žernovu a v rohu kamenná pec
s klenbou, kterou SB-358 umístil na kotvu `oven_corner` se zdvihem +24 mm. Karta vpravo je domácnostní karta
řemesla (mletí), pec má vlastní nálezovou kartu `slav-corner-oven`.

Oba snímky vyrobil tentýž nástroj a týž běh:

```sh
GODOT --path . --windowed --resolution 960x540 -s res://tools/screenshot.gd -- OUTDIR \
  epoch=early_slavic 0.55 0.75@1@c
```

`tools/screenshot.gd` dostal token `epoch=ID` (okamžitý přechod do epochy), protože do té doby uměl jen
výchozí epochu. Snímky jsou z pracovního stromu na `origin/main` @ `14517e1` + změny SB-359; po sloučení
je lze kdykoli zopakovat stejným příkazem.

## Světla v běžící scéně (SB-145)

`checks/museum_village/test_slav_lights.gd` staví registrovanou epochu přes `Loader` a počítá světla
stejnou mašinerií jako bronzová vesnice (`LightView`, `Lighting.QUALITY`):

| Co | Hodnota |
|---|---|
| světelné záznamy | 8 (ohniště + světlo ve dveřích na usedlost, žádné řemeslné ohně) |
| nejvíc rozsvícených za den, vyšší kvalita | 5 |
| nejvíc rozsvícených za den, nižší kvalita | 4 |
| nejvíc se stínem | 1 |
| strop karty a projektu | ≤ 8 živých |

Test prochází 48 vzorky dne ze dvou kamer (přehled a dvůr), takže rozpočet platí pro celý den, ne pro
jeden okamžik. Čísla se vypisují při každém běhu (`slav_lights:` řádek).
