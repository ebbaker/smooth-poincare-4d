"""Run the frozen B46 X slice and audit any cut-17 join on the original words."""

from collections import Counter
from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b46_orbits import freeze
from m2c_e75_gauge import (
    AD, FAMILIES, GROUP, HERE, INV, MARKED, MUL, braid, family_products, ordered_product,
)
from m2c_e77_literal import read_marked, write_tape


ORBIT_DIGEST = 'f614228a44298cf94c4de9c0e45cc3ec2a694b46b71a9cd0f0ca87249dc70664'
TAPE_DIGEST = '6a5ab0b5651e45d6a2e69608fe265877e72051c2dd6a15f32698b424dd1ec0d3'
CORE = HERE / 'm2c_e78_reverse.cpp'


def literal_assignment(marked, assignment):
    """Lift to all indexed generators and evaluate every original signed word."""
    assert len(assignment) == 61 and all(0 <= color < 60 for color in assignment)
    roots, initial = assignment[:30], assignment[30:]
    names, relations = marked['generator_names'], marked['movie_relators']
    assert roots[0] == roots[-1] and marked['root_meridian'] == 32
    assert len(relations) == len(names) == 16_281
    assert names[:31] == [f'initial {i}' for i in range(31)]
    assert marked['initial_holes'] == [1, 2]
    values = [None, *initial, *([None] * (len(names) - len(initial)))]
    cups = [i for i, name in enumerate(names, 1) if name.startswith('cup ')]
    assert len(cups) == 30 and cups[0] == 32 and names[31] == 'cup L/R'
    for cup, color in zip(cups, [roots[0], *(INV[q] for q in roots[1:])], strict=True):
        values[cup] = color

    def letter_value(letter):
        color = values[abs(letter)]
        assert color is not None
        return color if letter > 0 else INV[color]

    def word_value(word):
        return ordered_product(map(letter_value, word))

    for relation in relations:
        if len(relation) == 4:
            target = -relation[0]
            assert names[target - 1].startswith('crossing ') and values[target] is None
            assert relation[1] == -relation[3]
            values[target] = word_value(relation[1:])
    assert all(color is not None for color in values[1:])
    failed_movie = [i for i, word in enumerate(relations, 1) if word_value(word) != 0]
    slopes = marked['inverse_product_longitudes']
    assert list(map(len, slopes)) == [1494, 193]
    slope_values = list(map(word_value, slopes))
    colors = set(values[1:])
    image = {0}
    pending = [0]
    for g in pending:
        for by in colors:
            product = MUL[g][by]
            if product not in image:
                pending.append(product)
                image.add(product)
    return {
        'palette_seed': [roots[0], *initial[:2]],
        'assignment': assignment,
        'meridian': {'generator': '+g32', 'index': values[32],
                     'permutation': ''.join(map(str, GROUP[values[32]]))},
        'indexed_lift_sha256': sha256(bytes(values[1:])).hexdigest(),
        'image_order': len(image),
        'movie_relator_count': len(relations),
        'movie_arity_counts': dict(Counter(map(len, relations))),
        'failed_movie_relators_1_based': failed_movie,
        'inverse_slope_word_lengths': list(map(len, slopes)),
        'inverse_slope_values': slope_values,
        'filled_relator_count': len(relations) + len(slopes),
        'filled_relators_pass': len(relations) + slope_values.count(0) - len(failed_movie),
    }


def literal_endpoint(marked, assignment):
    """Read the early endpoint and late action directly on the literal track tape."""
    roots, initial = assignment[:30], assignment[30:]
    colors = dict(enumerate(initial))
    factors = dict.fromkeys(colors, 0)
    caps = iter([roots[0], *(INV[q] for q in roots[1:])])
    tape = marked['movie']
    for kind, *args in tape[:147]:
        if kind == 'cup':
            minus, plus = args
            q = next(caps)
            colors[minus], colors[plus] = INV[q], q
            factors[minus] = factors[plus] = 0
        elif kind == 'cap':
            first, second = args
            assert colors.pop(first) == INV[colors.pop(second)]
            del factors[first], factors[second]
        elif kind == 'rename':
            old, new = args
            colors[new] = colors.pop(old)
            del factors[old]
            factors[new] = 0
        else:
            assert kind == 'crossings'
            for high, low, sign in args[1]:
                by = colors[low] if sign > 0 else INV[colors[low]]
                colors[high] = AD[by][colors[high]]
                factors[high] = MUL[by][factors[high]]
    assert next(caps, None) is None
    before = family_products(colors)
    m = factors[2]
    early_hole_factors = [factors[0], factors[1]]
    crossings = [event for run in tape[147:] for event in run[2]]
    assert len(crossings) == 874
    final, all_factors = braid([colors[i] for i in range(31)], crossings)
    assert final == initial
    reps = {family[0]: index for index, family in enumerate(FAMILIES)}
    block = [(reps[a], reps[b], sign) for a, b, sign in crossings if a in reps and b in reps]
    assert len(block) == 34
    after, late_factors = braid(before, block)
    assert after == family_products(final)
    assert all(all_factors[i] == by for family, by in zip(FAMILIES, late_factors, strict=True)
               for i in family)
    return {
        'pre_braid': before,
        'post_braid': after,
        'early_hole_factors': early_hole_factors,
        'M': m,
        'late_conjugators': late_factors,
        'D1': MUL[late_factors[2]][m],
        'D2': MUL[late_factors[3]][m],
        'early_cut': [roots[-1], *before[:2], *early_hole_factors, *before[2:]],
        'slopes_from_literal_conjugators': [MUL[by][f] for by, f in zip(
            late_factors[:2], early_hole_factors, strict=True)],
    }


def run_seed(executable, tape, seed, marked, slopes=(0, 0)):
    proc = subprocess.run([executable, *map(str, (*seed, *slopes))], input=tape,
                          stdout=subprocess.PIPE, check=True, timeout=90)
    output = proc.stdout.decode().splitlines()
    summaries = [line.split()[1:] for line in output if line.startswith('seed ')]
    assert len(summaries) == 1 and tuple(map(int, summaries[0][:3])) == seed
    fields = summaries[0][3:]
    stats = dict(zip(fields[::2], map(int, fields[1::2]), strict=True))
    result = {'seed': seed, 'counts': stats, 'status': {
        0: 'complete', 1: 'state_limit', 2: 'time_limit', 3: 'verified_join',
    }[stats['limit']]}
    for line in output:
        kind, *values = line.split()
        if kind == 'frontier':
            i, v, phase, cut, reason = values
            result['last_row'] = {'prefix_1_based': int(i), 'V': int(v), 'phase': phase,
                                  'cut': int(cut), 'stop_code': int(reason)}
        elif kind == 'frontier_row':
            q1, q2, q3, d1, u, m, d2, *cut = map(int, values)
            result['last_row'].update({'opening_roots': [q1, q2, q3], 'D1': d1, 'U': u,
                                       'M': m, 'D2': d2, 'early_cut': cut})
        elif kind == 'witness':
            trace = list(map(int, values))
            result['literal'] = literal_assignment(marked, trace)
            result['endpoint'] = literal_endpoint(marked, trace)
        else:
            assert kind == 'seed'
    assert stats['peak_forward'] <= 10**6 and stats['peak_reverse'] <= 10**6
    if not stats['limit']:
        assert stats['completed'] == stats['rows'] == stats['eligible'] + stats['rejected']
    if stats['limit'] == 3:
        witness, endpoint, row = (result[k] for k in ('literal', 'endpoint', 'last_row'))
        assert tuple(witness['palette_seed']) == seed
        assert witness['assignment'][1:4] == row['opening_roots']
        assert not witness['failed_movie_relators_1_based']
        assert tuple(witness['inverse_slope_values']) == slopes
        assert endpoint['slopes_from_literal_conjugators'] == list(slopes)
        assert all(endpoint[k] == row[k] for k in ('D1', 'M', 'D2', 'early_cut'))
        assert endpoint['post_braid'][2:] == [row['U'], row['V']]
    return result


def main():
    orbit_file = (HERE / 'm2c_b46_orbits.json').read_bytes()
    assert sha256(orbit_file).hexdigest() == ORBIT_DIGEST
    orbits = json.loads(orbit_file)
    assert orbits == freeze()
    marked = read_marked()
    projected = StringIO()
    with redirect_stdout(projected):
        write_tape(marked)
    tape = projected.getvalue().encode()
    assert sha256(tape).hexdigest() == TAPE_DIGEST
    fresh = [row for row in orbits['rows'] if not row['B45']]
    assert len(fresh) == 36
    b45 = json.loads((HERE / 'm2c_b45_replay.json').read_text())
    known_unfilled = literal_assignment(marked, b45['unfilled_control']['colors'])
    assert known_unfilled['palette_seed'] == [1, 0, 1]
    assert not known_unfilled['failed_movie_relators_1_based']
    assert known_unfilled['inverse_slope_values'] == [0, 2]
    source_names = [CORE.name, Path(__file__).name, 'm2c_e77_literal.py', 'm2c_e75_gauge.py',
                    'm2c_b44_exterior.py', 'm2c_b46_orbits.py', 'm2c_b45_replay.json']
    report = {'marked_sha256': MARKED, 'orbit_sha256': ORBIT_DIGEST, 'tape_sha256': TAPE_DIGEST,
              'source_sha256': {name: sha256((HERE / name).read_bytes()).hexdigest()
                                for name in source_names},
              'side': 'X', 'join_cut': 17, 'limits': {'seconds_per_seed': 90,
                                                    'distinct_states_per_layer_per_endpoint': 10**6},
              'known_unfilled_control': known_unfilled, 'fresh_orbits': []}
    with tempfile.TemporaryDirectory() as work:
        binary = Path(work) / 'e78'
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror',
                        CORE, '-o', binary], check=True)
        report['unfilled_control_join'] = run_seed(binary, tape, (1, 0, 1), marked, (0, 2))
        assert report['unfilled_control_join']['status'] == 'verified_join'
        for position, orbit in enumerate(fresh, 1):
            run = run_seed(binary, tape, (orbit['h'], 0, orbit['k']), marked)
            report['fresh_orbits'].append({'position_1_based': position, 'orbit': orbit, **run})
            if run['status'] == 'verified_join':
                break
    report['not_visited'] = fresh[len(report['fresh_orbits']):]
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
