# Epocha SLAV — styky v sestavené scéně a známé vady (SB-147)

Evidence pro kartu `team/museum-kanban/tasks/SB-147.md`, větev `data/sb-146-153-slav-cards`.
Karta žádá, aby každá vada z podkladu C (SB-080), která se týká klipu použitého ve v1, měla číslo
před a po v mm, nebo aby byl klip vyloučen s důvodem; a aby těla zůstala bajtově shodná.

## Co je ve v1 sestavené scéně

Inventář se čte z dat, ne z karty (`checks/museum_village/test_slav_contacts.gd`, `inventory()`):

| Usedlost | Stav | Řemeslo | Co scéna staví |
|---|---|---|---|
| hs-01 | obydlená | `grinding` | žernov, hrnčířská nádoba, slepice, kohout |
| hs-02 | obydlená | `pottery` | potting board, hlína, sušící řada, výpalová jáma, ovce |
| hs-03 | obydlená | `pig_herding` | prasata, žaludová plocha, pasák |
| hs-04 | `pending` | `building` | jen `house_state_frame` (lidé a řemeslo přijdou po SB-146) |

Z toho plyne 35 modelů a 22 klipů. **Žádný model SLAV-OVEN-001, SLAV-INTERIOR-001, SLAV-IRONKIT-001 ani
SLAV-BUILD-001 v sestavené scéně není** — a to je hlavní zjištění passu: čtyři z pěti vad z C se v1
netýkají proto, že se jejich klip v sestavené scéně nepřehrává.

## Vady z C a jejich čísla

| Vada (C) | Stav | Číslo před | Číslo po | Důvod |
|---|---|---|---|---|
| pec × `oven_corner` (SLAV-OVEN-001) | vyloučeno | −23,55 mm do podlahy jámy; strop +11,92 mm; bližší stěna +36,69 mm | adaptér +24 mm zdvihu → +0,45 mm nad podlahou | karta `oven` není připojená k obydlené usedlosti (hs-01 má v rohu jen světlo ohniště), takže se pec ve scéně nestaví. Číslo je předpoklad pro toho, kdo kartu připojí. |
| interiér × `bench_1` (SLAV-INTERIOR-001) | vyloučeno | sedací souprava leží na lavici (překryv 50 mm, přesah 55 mm), 669,99 mm nad podlahou jámy; její `sit_1` je 1 172,79 mm a `sleep_1` 206,52 mm od `bench_1` | beze změny | žádná usedlost interiér nepoužívá; souprava je kreslená v souřadnicích domu a kotvy má vlastní, takže `bench_1` nepotřebuje. |
| kleknutí SLAV-POTTERY-002 (tmavé skvrny) | měřeno | 0 pronikajících vrcholů, 0,00 mm (12 vzorků přes 4 klekové klipy) | 0 / 0,00 mm | není to styk: sukně do těla nevstupuje. Tmavé skvrny jsou stínový limit nezměněného skinovaného těla (jeho vlastní `CHECKS.md` to vede jako vizuální limit); tělo musí zůstat bajtově shodné, takže adaptér nepřipadá v úvahu a klip zůstává — je to hlavní ukázka epochy. |
| pochva × rukáv (SLAV-IRONKIT-001) | vyloučeno | 51,03 mm | 0,00 mm (adaptér `sheath_hold` v assetu) | nůž ve v1 nikdo nenosí a **import `person_attachment` nepřenáší** — v `museum/data/assets.json` není u žádného SLAV těla, takže adaptér zatím muzeum vůbec nemá k dispozici. |
| tělo × kůl (SLAV-BUILD-001) | vyloučeno | 20–80 mm (2–8 cm) | — | hs-04 je `pending`; i po připojení karty by klip s kůlem (`post_raise_a/b`, `post_ram_b`, `basket_*`, `tamp`) zůstal mimo blok `building` (ten používá `dig_spade`, `fill_basket`). |

Čísla jsou v `checks/museum_village/slav_contacts.json`; test je přeměří a spadne, když se jedno z nich
posune (`_near`, tolerance 0,05 mm) nebo když se změní inventář v1.

## Metoda

- Krabice: AABB vlastních mesh uzlů modelu z importovaného GLB.
- Postava: CPU skinning importovaného meshe kostrou (`Skeleton3D.get_bone_global_pose * Skin.get_bind_pose`,
  vazby mapované podle jména kosti — importer nechává `Skin.get_bind_bone` na −1), vzorkováno přes klip.
- Pronikání: vrchol oděvu je v těle, když leží do 30 mm od trojúhelníku těla a za jeho vnější normálou;
  hloubka je vzdálenost k nejbližšímu bodu.
- Vše headless, bez rendereru; snímky proto tato karta nedodává (karta je žádá jako důkaz — místo nich
  jsou čísla a reprodukovatelný test; vizuální posouzení zůstává na review).

## Bajtová parita těla

Test porovnává SHA-256 sedmi sdílených těl (`person_slav_a–d`, `person_potting`, `person_grind_floor`,
`person_herd_pigs`) se zaznamenanými hodnotami. Pass žádné tělo neupravil.

## Co zbývá (mimo tuto kartu)

- Připojit kartu `oven` k obydlené usedlosti (SB-146) a použít při tom změřený zdvih +24 mm.
- Přenést `person_attachment` (adaptér `sheath_hold`) do `tools/sync_assets.py`, až se nůž objeví ve scéně.
- Vizuální posouzení tmavých skvrn na kleku (review, ne test).

## Jak znovu spustit

```sh
checks/museum_village/run.sh slav_contacts
```
