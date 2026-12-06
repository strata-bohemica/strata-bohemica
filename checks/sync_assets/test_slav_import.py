"""SLAV import (SB-142): the manifest and the catalogue hold exactly the v1 selection from the plan, the
house anchors reached the catalogue, the `_loop` clips are named as Godot imports them, the museum licence
is stamped on every imported asset, and the IRONKIT `sheath_hold` adapter matches the asset's own evidence. The
studio's adapters (source/adapters.json) reach the catalogue, so a craft can place a prop through the measured
transform instead of rebuilding it.

Run: python3 -m unittest discover -s checks/sync_assets   (or checks/museum_village/run.sh sync_assets)

EXPECTED is typed by hand from content/research/epochs/plan/early-slavic-plan.md §2.2 (16 packs, 92 GLB).
The byte total is the plan's own figure (65 638 124 B) and the size of the imported files is checked against it,
so a missing or extra file cannot pass.
"""
import json, os, struct, tempfile, unittest

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
MANIFEST = json.load(open(os.path.join(ROOT, 'museum/data/asset_manifest.json')))
CATALOGUE = json.load(open(os.path.join(ROOT, 'museum/data/assets.json')))

# §2.2 of the plan, verbatim: SLAV pack -> the models of the v1 selection.
V1 = {
    'SLAV-HOUSE-001': ['house_297x288', 'house_312x298', 'house_394x366'],
    'SLAV-HOUSE-002': ['house_state_dig', 'house_state_frame', 'house_state_abandoned', 'house_state_refuse', 'house_fill_section'],
    'SLAV-OVEN-001': ['oven_stone_nw', 'oven_stone_ne_step', 'oven_fire_states', 'drying_rack', 'oven_clay_bread', 'person_oven'],
    'SLAV-INTERIOR-001': ['interior_bench_dressing', 'interior_floor', 'interior_props', 'interior_sunk_pot', 'interior_textile_corner'],
    'SLAV-HOUSEWARE-001': ['basket_wicker_set', 'bedding_hides', 'birchbark_box', 'bowl_wooden_set', 'bucket_stave', 'sack_grain', 'shelf_plank', 'trough_wooden_l'],
    'SLAV-PERSON-001': ['person_slav_a', 'person_slav_b', 'person_slav_c', 'person_slav_d'],
    'SLAV-POTTERY-001': ['pot_vase_l', 'pot_vase_m', 'pot_squat_s', 'pot_wide_s', 'pot_sunk_floor', 'cup_small', 'bowl_inturned', 'plate_flat', 'tray_roasting'],
    'SLAV-POTTERY-002': ['person_potting', 'person_firing', 'potting_board', 'firing_hollow', 'drying_row', 'fired_pot', 'clay_lump_set'],
    'SLAV-QUERN-001': ['quern_rotary_slav', 'quern_floor_set', 'quern_worn', 'quern_broken', 'person_grind_floor'],
    'SLAV-PIG-001': ['pig_sow', 'pig_piglet', 'pig_young', 'pig_boar', 'acorn_ground', 'person_herd_pigs'],
    'SLAV-HEN-001': ['hen', 'cock', 'chick', 'hen_roost'],
    'SLAV-FIELD-001': ['rye_mature', 'spelt_mature', 'oats_mature', 'mixed_plot_mature', 'fallow_long_young'],
    'SLAV-WOODLAND-001': ['tree_pine_mature', 'tree_birch_mature', 'scrub_birch_hazel', 'tree_aspen_young', 'woodland_open_patch'],
    'SLAV-HAMLET-001': ['path_segments', 'refuse_hollow', 'spoil_heap_fresh', 'spoil_heap_weathered', 'stone_stack', 'woodpile_oven'],
    'SLAV-BUILD-001': ['build_props', 'person_build_carry', 'person_build_dig', 'person_build_plank', 'person_build_post'],
    'SLAV-IRONKIT-001': ['adze_iron', 'awl_bone_handle', 'axe_shafthole', 'knife_convex', 'knife_small', 'pounder_stone', 'ring_wire_set', 'toolrack_slav', 'whetstone'],
}
V1_BYTES = 65638124
HOUSE_MODELS = ('house_297x288', 'house_312x298', 'house_394x366')
HOUSE_ANCHORS = ('entry', 'entry_inside', 'oven_corner', 'bench_1', 'smoke_vent')
ADAPTER_EVIDENCE = os.path.join(ROOT, 'checks/museum_village/slav_sheath_hold.json')
LICENCE = 'CC BY 4.0 under the museum LICENSE-ASSETS.md'


def manifest_ids():
    return [(e if isinstance(e, str) else e['id']).split('/')[-1] for e in MANIFEST['assets']]


def glb_animation_names(path):
    b = open(path, 'rb').read()
    n = struct.unpack('<I', b[12:16])[0]
    return [a.get('name') for a in json.loads(b[20:20 + n]).get('animations', [])]


class SlavImport(unittest.TestCase):
    def test_manifest_holds_exactly_the_v1_selection(self):
        slav = [aid for aid in manifest_ids() if aid.startswith('SLAV-')]
        self.assertEqual(sorted(slav), sorted(V1), 'a SLAV pack outside the v1 selection')
        for aid, models in V1.items():
            with self.subTest(asset=aid):
                self.assertEqual(manifest_ids().count(aid), 1)
                self.assertIn(aid, CATALOGUE)
                self.assertEqual(sorted(CATALOGUE[aid]['models']), sorted(models))
        self.assertEqual(sum(len(m) for m in V1.values()), 92)
        self.assertEqual(sum(len(CATALOGUE[a]['models']) for a in V1), 92)

    def test_the_92_files_sum_to_the_planned_bytes(self):
        total, count = 0, 0
        for aid in V1:
            for stem, m in CATALOGUE[aid]['models'].items():
                with self.subTest(model=aid + '/' + stem):
                    path = os.path.join(ROOT, 'assets', m['file'])
                    self.assertTrue(os.path.isfile(path), path)
                    self.assertTrue(os.path.isfile(path + '.import'), path + '.import')
                    total += os.path.getsize(path)
                    count += 1
        self.assertEqual(count, 92)
        self.assertEqual(total, V1_BYTES, 'the imported GLB bytes are not the planned 65 638 124 B')

    def test_house_anchors_reach_the_catalogue(self):
        for stem in HOUSE_MODELS:
            with self.subTest(model=stem):
                anchors = CATALOGUE['SLAV-HOUSE-001']['models'][stem]['anchors']
                for name in HOUSE_ANCHORS:
                    self.assertIn(name, anchors)
                    a = anchors[name]
                    self.assertEqual(a['frame'], 'model')
                    self.assertNotIn('parent', a)
                    self.assertEqual(len(a['translation']), 3)
                    self.assertIn('yaw_deg', a)
                # the pit floor is a real value, not a zero placeholder
                self.assertAlmostEqual(anchors['entry_inside']['translation'][1], -0.6, places=6)

    def test_house_anchors_match_the_imported_asset_json(self):
        src = json.load(open(os.path.join(ROOT, 'assets/SLAV-HOUSE-001/r001/asset.json')))
        for m in src['models']:
            stem = os.path.basename(m['file']).replace('.glb', '')
            if stem not in HOUSE_MODELS:
                continue
            with self.subTest(model=stem):
                for name in HOUSE_ANCHORS:
                    raw = m['anchors'][name]
                    got = CATALOGUE['SLAV-HOUSE-001']['models'][stem]['anchors'][name]['translation']
                    for g, w in zip(got, raw['position_m']):
                        self.assertAlmostEqual(g, float(w), places=6)

    def test_loop_clips_are_named_as_godot_imports_them(self):
        # Godot 4.5.1 trims a trailing _loop from the animation name and turns the clip's loop on.
        for aid in V1:
            for stem, m in CATALOGUE[aid]['models'].items():
                for name in m['animations']:
                    with self.subTest(model=aid + '/' + stem, clip=name):
                        self.assertFalse(name.endswith('_loop') or name.endswith('-loop'), name)
        dig = CATALOGUE['SLAV-BUILD-001']['models']['person_build_dig']
        self.assertIn('dig_spade', dig['animations'])
        self.assertNotIn('dig_spade_loop', dig['animations'])
        raw = glb_animation_names(os.path.join(ROOT, 'assets', dig['file']))
        self.assertIn('dig_spade_loop', raw, 'the source GLB no longer carries the _loop suffix: the check is vacuous')
        carry = CATALOGUE['SLAV-BUILD-001']['models']['person_build_carry']
        self.assertIn('tamp', carry['animations'])

    def test_museum_licence_is_stamped_on_every_imported_asset(self):
        for aid in V1:
            with self.subTest(asset=aid):
                aj = json.load(open(os.path.join(ROOT, 'assets', aid, 'r001', 'asset.json')))
                self.assertTrue(str(aj.get('own_work_license', '')).startswith(LICENCE), aj.get('own_work_license'))
                prov = open(os.path.join(ROOT, 'assets', aid, 'r001', 'PROVENANCE.md')).read()
                self.assertIn('## Museum use (SB-142)', prov)
                self.assertIn('CC BY 4.0', prov)
                self.assertIn('LICENSE-ASSETS.md', prov)

    def test_sheath_hold_adapter_is_imported_and_matches_its_evidence(self):
        aj = json.load(open(os.path.join(ROOT, 'assets/SLAV-IRONKIT-001/r001/asset.json')))
        attachment = aj['person_attachment']['knife_at_belt']
        self.assertEqual(attachment['node_name'], 'sheath_hold')
        self.assertEqual(attachment['parent'].split()[0], 'belt_side.R')
        self.assertEqual(len(attachment['translation']), 3)
        self.assertEqual(len(attachment['rotation_xyzw']), 4)
        anchors = CATALOGUE['SLAV-IRONKIT-001']['models']['knife_convex']['anchors']
        self.assertIn('belt_hook', anchors)
        self.assertIn('grip', anchors)
        ev = json.load(open(ADAPTER_EVIDENCE))
        self.assertEqual(ev['asset'], 'SLAV-IRONKIT-001/knife_convex')
        self.assertAlmostEqual(ev['before']['worst_crossing_mm'], 51.03, places=2)
        self.assertEqual(ev['after']['worst_crossing_mm'], 0.0)
        self.assertLessEqual(ev['after']['min_vertex_clearance_mm'], 2.70)


    def test_catalogue_carries_the_studio_adapters(self):
        """The catalogue's adapters are the asset's own person_attachment, normalised: parent node, node name,
        translation and basis. The imported asset.json keeps the studio's prose parent; the catalogue's
        parent_node is the Godot node name (belt_side.R -> belt_side_R)."""
        aj = json.load(open(os.path.join(ROOT, 'assets/SLAV-IRONKIT-001/r001/asset.json')))
        adapters = CATALOGUE['SLAV-IRONKIT-001'].get('adapters', {})
        self.assertEqual(sorted(adapters), ['belt', 'knife_hold'])
        belt = adapters['belt']
        src = aj['person_attachment']['knife_at_belt']
        self.assertEqual(belt['parent_node'], 'belt_side_R')
        self.assertEqual(belt['node_name'], 'sheath_hold')
        self.assertEqual(belt['translation'], [round(float(v), 5) for v in src['translation']])
        for got, want in zip(belt['basis_columns'], src['basis_columns']):
            for g, w in zip(got, want):
                self.assertAlmostEqual(g, w, places=5)
        hand = adapters['knife_hold']
        src_hand = aj['person_attachment']['knife_in_hand']
        self.assertEqual(hand['parent_node'], 'hand_R')
        self.assertEqual(hand['node_name'], 'knife_hold')
        self.assertEqual(hand['translation'], [round(float(v), 5) for v in src_hand['translation']])
        # the axis pair became an orthonormal basis whose Y is the tip axis
        y = hand['basis_columns'][1]
        tip = src_hand['axis_y_towards_tip']
        n = sum(v * v for v in tip) ** 0.5        # the studio's axis is written rounded, not unit length
        for g, w in zip(y, tip):
            self.assertAlmostEqual(g, w / n, places=6)

    def test_adapters_of_normalises_a_fixture(self):
        """The tool's own reader: a basis is taken as given, an axis pair becomes one, and an entry without a
        translation or a node name is skipped."""
        import importlib.util
        src = open(os.path.join(ROOT, 'tools/sync_assets.py')).read()
        start = src.index('def adapters_of(')
        end = src.index('def newest(')
        ns = {'json': json, 'os': os}
        exec(src[start:end], ns)
        with tempfile.TemporaryDirectory() as tmp:
            os.makedirs(os.path.join(tmp, 'source'))
            json.dump({
                'note': 'ignored',
                'belt': {'parent': 'belt_side.R (SLAV-PERSON-001 node)', 'node_name': 'sheath_hold',
                         'translation': [0.5, 0.0, -0.25], 'basis_columns': [[1, 0, 0], [0, 1, 0], [0, 0, 1]]},
                'hand': {'parent': 'hand.R (bone)', 'node_name': 'knife_hold', 'translation': [0.0, 0.1, 0.0],
                         'axis_y_towards_tip': [0.0, 0.0, -1.0], 'axis_z_towards_edge': [1.0, 0.0, 0.0]},
                'broken': {'parent': 'x', 'node_name': 'y'},
            }, open(os.path.join(tmp, 'source', 'adapters.json'), 'w'))
            got = ns['adapters_of'](tmp)
        self.assertEqual(sorted(got), ['belt', 'hand'])
        self.assertEqual(got['belt']['parent_node'], 'belt_side_R')
        self.assertEqual(got['belt']['translation'], [0.5, 0.0, -0.25])
        self.assertEqual(got['hand']['parent_node'], 'hand_R')
        self.assertEqual([round(v, 6) for v in got['hand']['basis_columns'][1]], [0.0, 0.0, -1.0])
        self.assertEqual(ns['adapters_of'](os.path.join(ROOT, 'museum/data')), {})


if __name__ == '__main__':
    unittest.main()
