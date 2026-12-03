"""Compare the physical-copy receipts with E34/R32 and isolate the U0 control."""

import json

import checkerboard as e34
from drilled_ranks import SLOTS, dimensions, presentation
from physical_freeze import HERE, digest, pin
from outgoing_chart import canonical_chart, remove, signs_of, words_from


FREEZES = {
    'R': '541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486',
    'U0': '8995a9ba1d6b34d629480e7da98fd63c522402c811deeea2dfa60838c93a31bc',
}
E43 = '520f37fae157876d93b45e4a70a864463a704b69714e24c3138fc5678b1ad795'
E44 = '41d92dc583a2386c66cb35e7d4b8c0d77e950c4ef013605124af54371df266ec'


def determinant_pair(chart, slots):
    words = e34.cycles(chart, e34.COMPONENTS)
    determinants = []
    for retained in (slots, [s for s in slots if s != 1]):
        labels, sectors, colors = e34.regions(words, [SLOTS[s] for s in retained])
        boards = []
        for shade in (0, 1):
            _, matrix, _ = e34.goeritz(labels, sectors, colors, shade)
            boards.append(e34.eliminate(matrix)[1])
        assert boards[0] == boards[1]
        determinants.append(boards[0])
    return determinants


def check_characters(chart, slots, tests):
    actual = presentation(chart, slots)
    model = presentation(chart, [s for s in slots if s != 1])
    for test in tests.values():
        prime = test['prime']
        char = {s: test['character'][SLOTS[s]] for s in slots}
        for group, extend, reference in ((actual, False, 'actual'), (model, True, 'centralizing')):
            result = dimensions(group, char, prime, local_model=extend)
            assert result['dimension'] == test[reference]['nullity']
            assert result['rank'] == test[reference]['rank']
    return len(tests)


def main():
    boards = pin(HERE / 'physical_determinants.json', E43)
    characters = pin(HERE / 'physical_characters.json', E44)
    old = e34.read(HERE / 'outgoing_chart.json')
    results = {}
    for name, freeze_hash in FREEZES.items():
        carrier = pin(HERE / ('physical_' + name + '_freeze.json'), freeze_hash)
        slots = (1, 2, 3) if name == 'R' else (0, 1, 3)
        results[name] = {}
        for key, case in carrier['cases'].items():
            chart = case['full_chart']
            expected = boards['trials'][name]['cases'][key]
            assert digest(chart) == expected['full_chart_sha256'] == case['full_chart_sha256']
            de = determinant_pair(chart, slots)
            assert de == [expected['d'], expected['e']]
            tests = characters['released_tests'][name]['cases'][key]
            assert tests['full_chart_sha256'] == digest(chart)
            n = check_characters(chart, slots, tests['tests'])
            pair = determinant_pair(chart, (1, 3))
            assert pair == [6, 3]
            lower = {c for c, _ in chart['component_entries_by_live_slot'][5]}
            hits = []
            for station in carrier['stations']:
                guide_labels = {c for lane in station['walks'] for c, _ in lane}
                hits.append(sorted(guide_labels & lower))
            assert hits == [[], []]
            assert all(row['old_edge'] != carrier['stationary'] for row in carrier['edge_subdivisions'])
            results[name][key] = dict(drilled_deleted=de, affine_ranks_replayed=n, neither=pair,
                                      whisker_crossings_on_stationary_lower=hits)
            if name == 'U0':
                later = {label for walk in carrier['stations'][1]['walks'] for label, _ in walk}
                first = remove(words_from(chart['component_entries_by_live_slot']), later)
                first_chart = canonical_chart(first, signs_of(first))
                de_first = determinant_pair(first_chart, slots)
                assert de_first == de
                results[name][key]['first_stage_only'] = de_first
        if name == 'U0':
            past = old['stations'][0]['gate_paths']
            new = carrier['stations'][0]['gate_paths']
            assert past[:-1] == new[:-2] and len(past[:-1]) == 9
            results[name]['terminal_comparison'] = dict(
                common_initial_gate_records=len(past)-1, old_terminal_portals=past[-1]['portal_darts'],
                approach_to_copy=new[-2]['portal_darts'], copy_to_cap=new[-1]['portal_darts'])
    print(json.dumps(dict(freezes=FREEZES, E43=E43, E44=E44, results=results), indent=2))


if __name__ == '__main__':
    main()
