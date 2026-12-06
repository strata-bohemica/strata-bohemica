"""Eneolithic import: the manifest holds exactly the selected models, and imported anchors match the asset.json they came from.

Run: python3 -m unittest discover -s checks/sync_assets   (or checks/museum_village/run.sh sync_assets)

EXPECTED is typed by hand (asset id -> model count, plus the names for the partial selections). Adding or dropping a model
in museum/data/asset_manifest.json fails the first test until this list is changed on purpose.
"""
import json, os, unittest

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
MANIFEST = json.load(open(os.path.join(ROOT, 'museum/data/asset_manifest.json')))
CATALOGUE = json.load(open(os.path.join(ROOT, 'museum/data/assets.json')))

# Whole assets (every model of the newest revision) are given as a count only.
EXPECTED_WHOLE = {'ENE-TOOLKIT-001': 27, 'ENE-TEXTILE-001': 9, 'ENE-ADORN-001': 7, 'ANIMAL-003': 3, 'PERSON-VAR-001': 2, 'WATERCARRY-001': 1}
EXPECTED_PARTIAL = {
    'ENE-HOUSE-001': ['sunken_4x4', 'sunken_4x4_roofoff', 'sunken_2room', 'sunken_2room_roofoff', 'sunken_rockcut', 'sunken_rockcut_roofoff'],
    'ENE-HOUSE-002': ['surface_5x4', 'surface_5x4_roofoff'],
    'ENE-PIT-001': ['oven_dome_cold', 'oven_dome_use', 'oven_dome_collapsed', 'claypit_fresh', 'claypit_old', 'silo_open', 'silo_sealed', 'silo_emptied'],
    'ENE-PALISADE-001': ['palisade_10m', 'palisade_corner', 'palisade_curve_15deg', 'palisade_10m_halfbuilt', 'gate_corridor_12m', 'postern',
                         'ditch_10m_finished', 'ditch_10m_unfinished', 'ditch_causeway'],
    'ENE-SETTLE-001': ['midden_small', 'path_steep_10m'],
    'ENE-FIELD-001': ['balk_10m', 'plot_10m_ploughed_cross', 'plot_10m_sown', 'plot_10m_stubble', 'fallow_10m_grazed', 'turf_breaking_10m'],
    'ENE-POTTERY-001': ['amphora_plain', 'bowl_funnel_rim', 'bowl_inturned_rim', 'cup_bernburg', 'cup_raised_handle', 'jug_lunata_large',
                        'jug_lunata_small', 'jug_strap', 'storage_roughened_large', 'storage_roughened_medium', 'ladle_clay', 'spoon_clay', 'sherds_pile'],
    'ENE-PERSON-001': ['person_ene_a', 'person_ene_b', 'person_ene_c'],
    'ENE-HUNT-001': ['person_butcher', 'person_pole_carry', 'deer_carcass_pole', 'boar_carcass', 'meat_rack'],
    'ENE-WORKSHOP-001': ['stone_spot_idle', 'stone_spot_working', 'debris_spilite'],
    'ENE-HERD-001': ['pigpen_hurdle', 'person_herd', 'herd_props'],
    'ENE-FIRING-001': ['firing_props', 'oven_loaded', 'sherd_band_states', 'person_firing'],
    'ENE-INTERVAL-001': ['ene_interval_longhouse_states', 'ene_interval_ditch_states', 'ene_interval_terrace_hollows'],
    'FENCE-001': ['pen_demo', 'gate_hurdle_closed', 'gate_hurdle_open'],
    'LAND-003': ['barrow_long_fresh', 'barrow_long_grassed', 'barrow_long_eroded', 'ditch_corner_open', 'ditch_corner_silting', 'ditch_corner_silted',
                 'ditch_entrance_gap_open', 'ditch_entrance_gap_silting', 'ditch_entrance_gap_silted', 'ditch_segment_open', 'ditch_segment_silting',
                 'ditch_segment_silted', 'ditch_terminal_end_open', 'ditch_terminal_end_silting', 'ditch_terminal_end_silted', 'ditch_terminal_start_open',
                 'ditch_terminal_start_silting', 'ditch_terminal_start_silted', 'rampart_remnant_low', 'rampart_remnant_overgrown', 'hollow_way_fresh',
                 'hollow_way_old', 'field_balk'],
    'NEO-WOODLAND-001': ['oak_open_grown_summer', 'oak_open_grown_winter', 'ash_tree', 'elm_tree', 'hazel_edge_clump'],
    'HAL-FIELD-001': ['tree_lopped_ash', 'tree_lopped_elm', 'tree_lopped_lime'],
}
IMPORTED = sorted(set(EXPECTED_WHOLE) | set(EXPECTED_PARTIAL))
POSITION_KEYS = ('translation', 'position_m', 'position', 'pos')
CHECKED = ('entry', 'entry_inside', 'base_center')   # plus every oven_*
TOLERANCE_M = 0.001


def raw_position(a):
    if isinstance(a, list) and len(a) == 3:
        return a
    if isinstance(a, dict):
        for k in POSITION_KEYS:
            if isinstance(a.get(k), list) and len(a[k]) == 3:
                return a[k]
    return None


def manifest_ids():
    return [(e if isinstance(e, str) else e['id']).split('/')[-1] for e in MANIFEST['assets']]


class EneImport(unittest.TestCase):
    def test_manifest_holds_exactly_the_selection(self):
        for aid in IMPORTED:
            with self.subTest(asset=aid):
                self.assertEqual(manifest_ids().count(aid), 1)
                self.assertIn(aid, CATALOGUE)
                got = sorted(CATALOGUE[aid]['models'])
                if aid in EXPECTED_PARTIAL:
                    self.assertEqual(got, sorted(EXPECTED_PARTIAL[aid]))
                else:
                    self.assertEqual(len(got), EXPECTED_WHOLE[aid], got)
        ene = [a for a in manifest_ids() if a.startswith('ENE-')]
        self.assertEqual(sorted(ene), sorted(a for a in IMPORTED if a.startswith('ENE-')), 'an ENE asset outside the selection')
        self.assertEqual(sum(len(CATALOGUE[a]["models"]) for a in ene), 110)

    def test_every_model_file_is_present(self):
        for aid in IMPORTED:
            for stem, m in CATALOGUE[aid]['models'].items():
                with self.subTest(model=aid + '/' + stem):
                    self.assertTrue(os.path.isfile(os.path.join(ROOT, 'assets', m['file'])))
                    self.assertTrue(os.path.isfile(os.path.join(ROOT, 'assets', m['file'] + '.import')))

    def test_entry_oven_and_base_anchors_match_asset_json(self):
        compared = 0
        for aid in IMPORTED:
            rev = CATALOGUE[aid]['rev']
            src = json.load(open(os.path.join(ROOT, 'assets', aid, rev, 'asset.json')))
            for m in src['models']:
                stem = os.path.basename(m.get('file') or m.get('path')).split('.glb')[0]
                if stem not in CATALOGUE[aid]['models']:
                    continue
                raw = m.get('anchors')
                if not isinstance(raw, dict):
                    continue
                for name, a in raw.items():
                    if name not in CHECKED and not name.startswith('oven_'):
                        continue
                    want = raw_position(a)
                    if want is None:
                        continue
                    with self.subTest(anchor='%s/%s/%s' % (aid, stem, name)):
                        got = CATALOGUE[aid]['models'][stem]['anchors'][name]['translation']
                        for g, w in zip(got, want):
                            self.assertLessEqual(abs(g - w), TOLERANCE_M)
                        compared += 1
        self.assertGreaterEqual(compared, 30, 'no anchors compared: the check is not looking at anything')


if __name__ == '__main__':
    unittest.main()
