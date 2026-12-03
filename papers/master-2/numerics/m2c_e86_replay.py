"""Run E86 on the signed twist, using the E78 suffix and exact first-station transfer."""

from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
import argparse
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b44_exterior import PlanarDiagram, Presentation
from m2c_b47_band import elementary, pack
from m2c_e64_peripheral import presentation
from m2c_e73_joint_frontier import block_action
from m2c_e75_gauge import FAMILIES
from m2c_e77_literal import ACTIVE, HERE, project_station, read_marked, write_tape
from m2c_e80_replay import (
    IDENTITY, INDEX, PALETTE, audit_image, chronological_lift, digest, inverse, order, word_image,
)
from m2c_e78_replay import literal_endpoint


SEEDS = [(1, 0, 2), (1, 0, 1)]
CORE = HERE / 'm2c_e86_join.cpp'
OLD_LIFTS = HERE / 'm2c_b46_two_lifts.json'
REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E85_E87_SIGNED_TWIST_20261203.md'
CHECKOUT = '2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194'


def changed_movie(old):
    movie = old['movie'].copy()
    label, name, events = movie[3]
    assert (label, name) == ('crossings', 'station 1')
    assert events[:4] == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1], [0, 'A', 1]]
    movie[3] = [label, name, events[:3] + [['A', 'B', 1], ['B', 'A', 1]] + events[3:]]
    group, diagram = Presentation(range(31)), PlanarDiagram(range(31))
    for entry in movie:
        for kind, *args in elementary(entry):
            getattr(group, kind)(*args)
            getattr(diagram, kind)(*args)
    group.finish()
    diagram.finish()
    marked = pack(group, movie)
    rows, slopes, meridian, _ = presentation(movie, range(31))
    assert marked['movie_relators'] == rows and marked['inverse_product_longitudes'] == slopes
    assert marked['root_meridian'] == meridian == 32
    assert len(rows) == len(marked['generator_names']) == 16_283
    assert list(map(len, slopes)) == [1494, 193]
    assert rows[3:5] == [[-37, 36, 35, -36], [-38, 37, 36, -37]]
    return marked, diagram.pd


def tape_input(old, marked):
    out = StringIO()
    with redirect_stdout(out):
        write_tape(old)
    tokenized = out.getvalue().encode()
    assert sha256(tokenized).hexdigest() == '6a5ab0b5651e45d6a2e69608fe265877e72051c2dd6a15f32698b424dd1ec0d3'
    assert marked['movie'][:3] == old['movie'][:3] and marked['movie'][4:] == old['movie'][4:]
    late = block_action([entry[2] for entry in marked['movie'][147:]], FAMILIES)
    assert tokenized.endswith(('34\n' + ''.join(f'{a} {b} {s}\n' for a, b, s in late)).encode())
    events = project_station(marked['movie'][3][2], 1)
    first = StringIO()
    print(ACTIVE['A'], ACTIVE['B'], len(events), file=first)
    for event in events:
        print(*event, file=first)
    return tokenized + first.getvalue().encode()


def literal_check(marked, assignment, expected_pass):
    assert len(assignment) == 61 and all(0 <= color < 60 for color in assignment)
    roots, initial = [PALETTE[color] for color in assignment[:30]], [PALETTE[color] for color in assignment[30:]]
    assert roots[0] == roots[-1]
    values = dict(enumerate(initial, 1))
    cups = [i for i, name in enumerate(marked['generator_names'], 1) if name.startswith('cup ')]
    assert cups[0] == 32
    values[32] = roots[0]
    for cup, color in zip(cups[1:], roots[1:], strict=True):
        values[cup] = inverse(color)
    for word in marked['movie_relators']:
        if len(word) == 4:
            target, by, old, undo = word
            assert target < 0 and -target not in values and by == -undo
            values[-target] = word_image((by, old, undo), values)
    assert values == chronological_lift(marked, roots, initial)
    failed = [i for i, word in enumerate(marked['movie_relators'], 1) if word_image(word, values) != IDENTITY]
    slopes = [INDEX[word_image(word, values)] for word in marked['inverse_product_longitudes']]
    assert (not failed and slopes == [0, 0]) == expected_pass
    image = audit_image(values)
    mutation = 37
    modified = values | {mutation: IDENTITY if values[mutation] != IDENTITY else PALETTE[1]}
    mutation_failures = [i for i, word in enumerate(marked['movie_relators'], 1)
                         if word_image(word, modified) != IDENTITY and i not in failed]
    assert mutation_failures and 4 in mutation_failures
    disk = word_image([36, 35], values)
    return {
        'assignment': assignment,
        'indexed_assignment_sha256': digest([INDEX[values[i]] for i in sorted(values)]),
        'movie_relator_count': len(marked['movie_relators']),
        'failed_movie_relators_1_based': failed,
        'inverse_slope_word_lengths': list(map(len, marked['inverse_product_longitudes'])),
        'inverse_slope_values': slopes,
        'disk_longitude_image': {'word': [36, 35], 'color': INDEX[disk], 'order': order(disk)},
        'changed_generator_control': {'generator': mutation, 'new_failures_1_based': mutation_failures},
        'image': image,
    }


def read_pairs(tokens):
    return dict(zip(tokens[::2], map(int, tokens[1::2]), strict=True))


def run_seed(binary, tape, marked, seed):
    output = subprocess.check_output([binary, *map(str, seed)], input=tape, timeout=180).decode()
    report = {'seed': seed}
    for line in output.splitlines():
        key, *args = line.split()
        report[key] = (literal_check(marked, list(map(int, args)), True) if key == 'witness'
                       else args if key == 'frontier' else read_pairs(args))
    counts = report['counts']
    assert counts['peak_forward'] <= 1_000_000 and counts['peak_reverse'] <= 1_000_000
    if counts['limit'] == 0:
        assert counts['completed'] == counts['rows'] and 'witness' not in report
    if 'witness' in report:
        assert counts['limit'] == 3
        colors = report['witness']['assignment']
        assert tuple(colors[i] for i in [0, 30, 31]) == seed
        endpoint = literal_endpoint(marked, colors)
        assert all(endpoint[k] == report['join'][k] for k in ('D1', 'M', 'D2'))
        assert endpoint['post_braid'][2:] == [report['join'][k] for k in ('U', 'V')]
        assert endpoint['slopes_from_literal_conjugators'] == [0, 0]
        report['literal_endpoint'] = endpoint
    return report


def run(readback):
    old = read_marked()
    marked, pd = changed_movie(old)
    changed_tape = tape_input(old, marked)
    old_tape = tape_input(old, old)
    lifts = json.loads(OLD_LIFTS.read_bytes())
    inherited = [lifts['assignment'], lifts['independent_lift']['assignment']]
    report = {
        'checkout': CHECKOUT,
        'request_sha256': sha256(REQUEST.read_bytes()).hexdigest(),
        'old_marked_sha256': digest(old),
        'marked_sha256': digest(marked),
        'PD_sha256': sha256(json.dumps(pd, separators=(',', ':')).encode()).hexdigest(),
        'changed_tape_sha256': sha256(changed_tape).hexdigest(),
        'two_lifts_sha256': sha256(OLD_LIFTS.read_bytes()).hexdigest(),
        'old_literal_controls': [literal_check(old, colors, True) for colors in inherited],
        'inherited_assignments_on_twist': [literal_check(marked, colors, False) for colors in inherited],
        'limits': {'seconds_per_seed': 180, 'distinct_states_per_layer_per_endpoint': 1_000_000},
        'source_sha256': {name: sha256((HERE / name).read_bytes()).hexdigest() for name in
                          ('m2c_e86_join.cpp', 'm2c_e86_replay.py', 'm2c_e78_reverse.cpp',
                           'm2c_e73_joint_frontier.py', 'm2c_e77_literal.py', 'm2c_e80_replay.py',
                           'm2c_e64_peripheral.py')},
        'changed_seeds': [],
    }
    with tempfile.TemporaryDirectory() as temporary:
        binary = Path(temporary) / 'join'
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror', CORE, '-o', binary], check=True)
        report['old_search_control'] = run_seed(binary, old_tape, old, SEEDS[0])
        assert 'witness' in report['old_search_control']
        for seed in SEEDS:
            result = run_seed(binary, changed_tape, marked, seed)
            report['changed_seeds'].append(result)
            if 'witness' in result or result['counts']['limit']:
                break
    if readback:
        source = readback.read_bytes()
        supplied = json.loads(source)
        assert supplied['marked_sha256'] == report['marked_sha256']
        candidate = supplied['followup'][-1]
        colors = candidate['assignment']
        assert [colors[0], colors[30], colors[31]] == candidate['seed'] == [1, 2, 0]
        report['supplied_witness_readback'] = {
            'source_sha256': sha256(source).hexdigest(),
            'seed': candidate['seed'],
            **literal_check(marked, colors, True),
        }
    return report


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--readback', type=Path, help='verify the separately supplied B48 candidate')
    arguments = parser.parse_args()
    print(json.dumps(run(arguments.readback), indent=2))
