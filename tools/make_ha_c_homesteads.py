import json, os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, 'museum/data')
SRC = os.path.join(DATA, 'homesteads/bronze_late')
DST = os.path.join(DATA, 'homesteads/hallstatt_c')
os.makedirs(DST, exist_ok=True)

# 1: ploughing (from hs-01)
# 2: woodworking (from hs-06)
# 3: weaving (from hs-05)
# 4: grinding (from hs-03)
# 5: pottery (from hs-11)

mapping = [
    (1, 'hs-01', 'ploughing', {'cs': 'Oráč', 'en': 'The plougher'}, True),
    (2, 'hs-06', 'woodworking', {'cs': 'Tesař', 'en': 'The carpenter'}, False),
    (3, 'hs-05', 'weaving', {'cs': 'Tkadlena', 'en': 'The weaver'}, False),
    (4, 'hs-03', 'grinding', {'cs': 'Mlynářka', 'en': 'The grinder'}, False),
    (5, 'hs-11', 'pottery', {'cs': 'Hrnčířka', 'en': 'The potter'}, False)
]

for new_id, src_file, craft, name, has_site in mapping:
    src_path = os.path.join(SRC, f'{src_file}.json')
    data = json.load(open(src_path))
    data['id'] = f'hs-{new_id:02d}'
    data['craft'] = craft
    data['name'] = name
    data['note'] = f"Epocha 2 (Ha C). Usedlost hs-{new_id:02d} ({craft}). Pozice v domě a rozvržení jsou F (naše volba). Jména usedlostí a denní posun jsou F."
    if not has_site and 'site' in data:
        del data['site']
    dst_path = os.path.join(DST, f'hs-{new_id:02d}.json')
    json.dump(data, open(dst_path, 'w'), indent=2, ensure_ascii=False)
    print(f"Created {dst_path}")
