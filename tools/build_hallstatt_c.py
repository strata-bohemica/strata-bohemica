#!/usr/bin/env python3
"""Build village data for Hallstatt C (epoch 2).
Uses the shared terrain from breznice.json, selecting 5 dispersed houses (1 from each cluster + 1)
on existing level platforms, keeping unused platforms as former platforms (F),
and filtering/generating the path network and trees.
"""
import json, os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, 'museum/data/villages')

b_village = json.load(open(os.path.join(DATA, 'breznice.json')))

# 5 chosen houses: 1 (cluster A, Oráč), 4 (cluster B, Koželuh), 5 (cluster B, Tkadlena), 7 (cluster C, Kuchařka), 11 (cluster D, Hrnčířka)
CHOSEN_IDS = {1, 4, 5, 7, 11}

# Map to new ids 1..5
ID_MAP = {1: 1, 4: 2, 5: 3, 7: 4, 11: 5}

out_houses = []
abandoned_platforms = []

for h in b_village['houses']:
    hid = h['id']
    if hid in CHOSEN_IDS:
        new_h = dict(h)
        new_h['id'] = ID_MAP[hid]
        new_h['orig_house_id'] = hid
        out_houses.append(new_h)
    else:
        abandoned_platforms.append({
            'pos': h['pos'],
            'y': h['y'],
            'orig_house_id': hid,
            'note': 'Zaniklá plošina z pozdní doby bronzové (třída F)'
        })

# Crafts for the 5 houses in Ha C
# 1: ploughing (Orba - rádlo)
# 2: woodworking (Tesař - železná sekera/dláto)
# 3: weaving (Tkadlena)
# 4: grinding (Mlynářka - sedlový žernov)
# 5: pottery (Hrnčířka - ruční tvarování, tuhování)
CRAFT_MAP = {
    1: {'craft': 'plough', 'label': 'Oráč'},
    2: {'craft': 'wood', 'label': 'Tesař'},
    3: {'craft': 'weave', 'label': 'Tkadlena'},
    4: {'craft': 'grind', 'label': 'Mlynářka'},
    5: {'craft': 'pot', 'label': 'Hrnčířka'}
}

for h in out_houses:
    c = CRAFT_MAP[h['id']]
    h['craft'] = c['craft']
    h['label'] = c['label']

# Reuse sites (for ploughing)
sites = {}
for hid_str, s in b_village.get('sites', {}).items():
    if int(hid_str) == 1:
        sites['1'] = s

village = dict(
    id='hallstatt_c',
    schema=1,
    disc_radius_m=b_village['disc_radius_m'],
    note='Epocha 2 (Ha C, halštatská mohylová kultura, jižní Čechy). Hypotetická rekonstrukce vesnice (F) na sdíleném terénu Březnice. 5 usedlostí (F) na vybraných plošinách, ostatní plošiny zachovány jako stopy v terénu (F).',
    houses=out_houses,
    abandoned_platforms=abandoned_platforms,
    paths=b_village['paths'],
    fields=b_village['fields'],
    stream=b_village['stream'],
    clay_pit=b_village['clay_pit'],
    water_access=b_village['water_access'],
    sites=sites,
    trees=b_village['trees']
)

out_file = os.path.join(DATA, 'hallstatt_c.json')
json.dump(village, open(out_file, 'w'), indent=2, ensure_ascii=False)
print(f"Wrote {out_file} with {len(out_houses)} houses and {len(abandoned_platforms)} abandoned platforms.")
