#!/usr/bin/env python3
"""Build the Eneolithic village data (SB-205): plateau, 9 houses, palisade, fields, paths, trees.

usage: python3 tools/build_ene_village.py
Outputs museum/data/villages/eneolithic.json and eneolithic-terrain.json (production data, F).
"""
import json, math, os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, 'museum/data/villages')
base = json.load(open(os.path.join(DATA, 'breznice-terrain.json')))
old = json.load(open(os.path.join(DATA, 'breznice.json')))
furrows = json.load(open(os.path.join(DATA, 'breznice-furrows.json')))
n, step, x0, z0 = base['size'], base['step_m'], base['x0'], base['z0']
H = [h / 100.0 for h in base['heights_cm']]
CX, CZ, TOP_R, BANK = 8.0, 16.0, 18.0, 4.0
def at(x, z):
    c = max(0, min(n - 1, int(round((x - x0) / step))))
    r = max(0, min(n - 1, int(round((z0 - z) / step))))
    return H[r * n + c]
BH = at(CX, CZ)
# variant B: flat top r=18, smootherstep bank 18-22
H2 = H[:]
for r in range(n):
    z = z0 - r * step
    for c in range(n):
        x = x0 + c * step
        d = math.hypot(x - CX, z - CZ)
        i = r * n + c
        if d <= TOP_R:
            H2[i] = BH
        elif d < TOP_R + BANK:
            f = 1.0 - (d - TOP_R) / BANK
            f = f * f * (3.0 - 2.0 * f)
            H2[i] = H[i] * (1.0 - f) + BH * f
H = H2
houses = [
    (1, 'acropolis', 'plough', 'Oráč', CX, CZ, 0.0, 'E', True),
    (2, 'acropolis', 'pottery', 'Hrnčířka', CX - 8, CZ - 6, 90.0, 'S', True),
    (3, 'acropolis', 'stone', 'Kameník', CX + 8, CZ - 6, -90.0, 'S', True),
    (4, 'acropolis', 'herd', 'Pastýř', CX - 8, CZ + 8, 180.0, 'E', True),
    (5, 'acropolis', 'surface', 'Povrchový dům', CX + 8, CZ + 8, 0.0, 'N', False),
    (6, 'outer', 'field', 'Pole', CX - 40, CZ, 90.0, 'E', False),
    (7, 'outer', 'field', 'Úhor', CX - 34, CZ + 20, 90.0, 'E', False),
    (8, 'farmstead', 'herd', 'Samota', CX, CZ - 61, 0.0, 'E', True),
]
# flatten a pad under every structure, then read its height
def idx(c, r): return r * n + c
def pad(x, z, r_flat, r_edge):
    for r in range(n):
        zz = z0 - r * step
        for c in range(n):
            xx = x0 + c * step
            d = math.hypot(xx - x, zz - z)
            if d >= r_edge:
                continue
            if d <= r_flat:
                H[idx(c, r)] = BH
            else:
                f = 1.0 - (d - r_flat) / (r_edge - r_flat)
                f = f * f * (3.0 - 2.0 * f)
                H[idx(c, r)] = H[idx(c, r)] * (1.0 - f) + BH * f
for h in houses:
    pad(h[4], h[5], 4.5, 7.0)
# outer/farmstead pads level at their own local height, not the acropolis top
for h in houses:
    if h[1] == 'acropolis':
        continue
    x, z = h[4], h[5]
    local = at(x, z)
    for r in range(n):
        zz = z0 - r * step
        for c in range(n):
            xx = x0 + c * step
            d = math.hypot(xx - x, zz - z)
            if d <= 4.5:
                H[idx(c, r)] = local
            elif d < 7.0:
                f = 1.0 - (d - 4.5) / 2.5
                f = f * f * (3.0 - 2.0 * f)
                H[idx(c, r)] = H[idx(c, r)] * (1.0 - f) + local * f
# palisade segments: 12 chords, corridor gate at south, postern at east
palisade = []
R = TOP_R
for k in range(12):
    a = math.radians(k * 30.0 + 15.0)
    px, pz = CX + R * math.cos(a), CZ + R * math.sin(a)
    kind = 'palisade_10m'
    label = ''
    if k == 9:      # south segment -> corridor gate
        kind = 'gate_corridor_12m'; label = 'gate'
    if k == 2:      # east segment -> postern
        kind = 'postern'; label = 'postern'
    palisade.append({'x': round(px, 2), 'z': round(pz, 2), 'yaw_deg': round(math.degrees(a) + 90.0, 1),
                     'length_m': 9.4, 'kind': kind, 'label': label})
village_houses = []
for hid, cluster, craft, label, x, z, yaw, door, occupied in houses:
    y = at(x, z)
    village_houses.append({'id': hid, 'cluster': cluster, 'craft': craft, 'label': label,
                           'pos': [round(x, 2), round(z, 2)], 'y': round(y, 2),
                           'yaw_deg': yaw, 'door': door, 'orig_house_id': hid, 'occupied': occupied})
abandoned = [{'pos': [round(CX - 32.0, 2), round(CZ - 24.0, 2)], 'orig_house_id': 9,
              'note': 'F: fourth outer platform, left unoccupied (S2/S4).', 'state': 'grassed'}]
# y for the abandoned platform
ax, az = abandoned[0]['pos']
pad(ax, az, 4.5, 7.0)
abandoned[0]['y'] = round(at(ax, az), 2)
# fields: 3 patches around the outer/farmstead cluster
fields = []
for fx, fz, w, l in [(CX - 52, CZ + 2, 24, 18), (CX - 48, CZ - 24, 22, 22), (CX + 20, CZ - 40, 20, 16)]:
    fields.append([[round(fx, 1), round(fz, 1)], [round(fx + w, 1), round(fz, 1)],
                   [round(fx + w, 1), round(fz + l, 1)], [round(fx, 1), round(fz + l, 1)]])
paths = [
    {'points': [[round(CX, 1), round(CZ - R - 2, 1)], [round(CX - 6, 1), round(CZ - 26, 1)],
                [round(CX - 22, 1), round(CZ - 34, 1)], [round(CX - 44, 1), round(CZ - 30, 1)]], 'kind': 'gate_to_farmstead'},
    {'points': [[round(CX + R + 2, 1), round(CZ, 1)], [round(CX + 24, 1), round(CZ - 6, 1)],
                [round(CX + 26, 1), round(CZ - 24, 1)]], 'kind': 'postern_to_water'},
]
trees = []
for i, tr in enumerate(old['trees'][:28]):
    trees.append({'kind': tr['kind'], 'pos': tr['pos'], 'yaw_deg': tr['yaw_deg'], 'scale': tr['scale']})
barrows = [
    {'pos': [round(CX + 34.0, 1), round(CZ + 34.0, 1)], 'yaw_deg': 30.0, 'diameter_m': 12.0,
     'height_m': 1.2, 'note': 'F: long-barrow memory at the plateau edge, eroded (F).'},
    {'pos': [round(CX - 36.0, 1), round(CZ + 36.0, 1)], 'yaw_deg': 75.0, 'diameter_m': 9.0,
     'height_m': 0.9, 'note': 'F: round barrow memory, grassed (F).'},
]
# SB-211: the interval layer, what stands on the ground from the earlier occupation of the spur while the village stands.
# One state of each ENE-INTERVAL-001 model, chosen after its decay (the GLB keeps the states as mutually exclusive
# nodes; drawing one state keeps the layer small). The long-barrow, ditch-of-the-enclosure and spur states of
# ENE-INTERVAL-001 are replaced: the barrows are procedural (SB-079), the palisade ditch is ENE-PALISADE-001.
memory_objects = [
    {'ref': 'ENE-INTERVAL-001/ene_interval_longhouse_states', 'state': 'mounds',
     'pos': [-24.0, -36.0], 'y': round(at(-24.0, -36.0), 2), 'yaw_deg': 176.0, 'scale': 1.0, 'class': 'F',
     'note': 'F: a long house of the older occupation decayed into mounds (model R, memory layer F). (F)'},
    {'ref': 'ENE-INTERVAL-001/ene_interval_ditch_states', 'state': 'ditch_silted',
     'pos': [28.0, -28.0], 'y': round(at(28.0, -28.0), 2), 'yaw_deg': 0.0, 'scale': 1.0, 'class': 'F',
     'note': 'F: a ditch of an older enclosure, silted up (model R, memory layer F). (F)'},
    {'ref': 'ENE-INTERVAL-001/ene_interval_terrace_hollows', 'state': 'baden_hollows',
     'pos': [48.0, -8.0], 'y': round(at(48.0, -8.0), 2), 'yaw_deg': 0.0, 'scale': 1.0, 'class': 'F',
     'note': 'F: terrace hollows of the older fields, overgrown (model R, memory layer F). (F)'},
]
village = {
    'id': 'eneolithic', 'schema': old['schema'], 'disc_radius_m': old['disc_radius_m'],
    'note': 'F: hypothetical Eneolithic (Řivnáč) spur village on the museum terrain; 9 structures, 5 occupied, 4 outer/abandoned. Variant B plateau (SB-202), 52.7 m from the stream.',
    'memory_class': 'F', 'memory_note': 'F: long and round barrows at the edge and the interval layer of ENE-INTERVAL-001 (long-house mounds, silted ditch, terrace hollows) are a memory layer, not a settlement claim.',
    'houses': village_houses, 'abandoned_platforms': abandoned, 'palisade': palisade,
    'paths': paths, 'fields': fields, 'stream': old['stream'], 'clay_pit': old.get('clay_pit', []),
    'water_access': old.get('water_access', []), 'sites': {}, 'trees': trees, 'barrows': barrows,
    'memory_objects': memory_objects,
}
terrain = {'id': 'eneolithic', 'schema': base['schema'], 'size': n, 'step_m': step, 'x0': x0, 'z0': z0,
           'heights_cm': [int(round(h * 100.0)) for h in H],
           'note': 'F: Březnice height field with a flat 18 m spur top at (8, 16), smootherstep bank to 22 m (SB-202 variant B), and level house pads.'}
json.dump(village, open(os.path.join(DATA, 'eneolithic.json'), 'w'), ensure_ascii=False, indent=2)
json.dump(terrain, open(os.path.join(DATA, 'eneolithic-terrain.json'), 'w'), ensure_ascii=False, indent=2)
# keep furrows count in sync with the 3 fields: copy breznice furrows as the ENE record
json.dump(furrows, open(os.path.join(DATA, 'eneolithic-furrows.json'), 'w'), ensure_ascii=False, indent=2)
print('wrote eneolithic.json / eneolithic-terrain.json / eneolithic-furrows.json')
