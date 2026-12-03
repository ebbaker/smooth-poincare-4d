"""Independent cut-17 reverse replay for the physical station-four unit filling."""

import argparse
from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b44_exterior import PlanarDiagram, Presentation
from m2c_b47_band import elementary, pack
from m2c_e64_peripheral import presentation
from m2c_e73_joint_frontier import block_action
from m2c_e75_gauge import FAMILIES
from m2c_e77_literal import HERE, project_station, read_marked, write_tape
from m2c_e78_replay import literal_endpoint
from m2c_e80_replay import (
    IDENTITY, INDEX, PALETTE, audit_image, chronological_lift, digest, inverse, order, word_image,
)


CORE = HERE / 'm2c_e78_reverse.cpp'
REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E89_E91_FOURTH_TWIST_20261203.md'
MARKED_STATION = 18
AXIS = [1349, 1348]
CHANGED_GENERATOR = 1350
SEEDS = [(1, 2, 0), (1, 0, 2)]


def twist(old):
    movie = old['movie'].copy()
    kind, name, events = movie[MARKED_STATION]
    assert (kind, name) == ('crossings', 'station 4')
    assert events[:3] == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    movie[MARKED_STATION] = [
        kind, name, events[:3] + [['A', 'B', 1], ['B', 'A', 1]] + events[3:],
    ]
    group, diagram = Presentation(range(31)), PlanarDiagram(range(31))
    for entry in movie:
        for operation, *arguments in elementary(entry):
            getattr(group, operation)(*arguments)
            getattr(diagram, operation)(*arguments)
    group.finish()
    diagram.finish()
    marked = pack(group, movie)
    rows, physical_slopes, meridian, _ = presentation(movie, range(31))
    assert marked['movie_relators'] == rows and marked['inverse_product_longitudes'] == physical_slopes
    assert meridian == marked['root_meridian'] == 32
    assert len(rows) == len(marked['generator_names']) == 16_283
    assert list(map(len, physical_slopes)) == [1494, 193]
    assert rows[1316:1318] == [[-1350, 1349, 1348, -1349], [-1351, 1350, 1349, -1350]]
    return marked, diagram.pd


def projected_tape(marked):
    result = StringIO()
    with redirect_stdout(result):
        write_tape(marked)
    tape = result.getvalue().encode()
    late = block_action([entry[2] for entry in marked['movie'][147:]], FAMILIES)
    assert tape.endswith(('34\n' + ''.join(f'{a} {b} {s}\n' for a, b, s in late)).encode())
    return tape


def literal(marked, colors, expected_pass):
    assert len(colors) == 61 and all(0 <= color < 60 for color in colors)
    roots = [PALETTE[color] for color in colors[:30]]
    initial = [PALETTE[color] for color in colors[30:]]
    assert roots[0] == roots[-1]
    values = dict(enumerate(initial, 1))
    cups = [i for i, name in enumerate(marked['generator_names'], 1) if name.startswith('cup ')]
    assert cups[0] == 32
    values[32] = roots[0]
    for cup, value in zip(cups[1:], roots[1:], strict=True):
        values[cup] = inverse(value)
    for word in marked['movie_relators']:
        if len(word) == 4:
            target, by, old, undo = word
            assert target < 0 and -target not in values and by == -undo
            values[-target] = word_image((by, old, undo), values)
    assert values == chronological_lift(marked, roots, initial)
    rows = marked['movie_relators']
    slopes = marked['inverse_product_longitudes']
    failed = [i for i, word in enumerate(rows, 1) if word_image(word, values) != IDENTITY]
    slope_colors = [INDEX[word_image(word, values)] for word in slopes]
    assert (not failed and slope_colors == [0, 0]) == expected_pass
    longitude = word_image(AXIS, values)
    report = {
        'seed': [colors[i] for i in (0, 30, 31)],
        'assignment': colors,
        'indexed_lift_sha256': digest([INDEX[values[i]] for i in sorted(values)]),
        'movie_relators': len(rows),
        'failed_movie_relators_1_based': failed,
        'slope_colors': slope_colors,
        'image': audit_image(values),
        'drilling_longitude': {'word': AXIS, 'rank': INDEX[longitude], 'order': order(longitude)},
    }
    if len(rows) == 16_283:
        original = values[CHANGED_GENERATOR]
        perturbed = values | {CHANGED_GENERATOR: IDENTITY if original != IDENTITY else PALETTE[1]}
        added = [i for i, word in enumerate(rows, 1)
                 if i not in failed and word_image(word, perturbed) != IDENTITY]
        assert 1317 in added
        report['mutation'] = {'generator': CHANGED_GENERATOR, 'additional_failed_rows_1_based': added}
    return report


def run_seed(binary, tape, marked, seed):
    output = subprocess.check_output([binary, *map(str, seed)], input=tape, timeout=90).decode().splitlines()
    result = {'seed': seed, 'transcript': output}
    summary, = [line.split() for line in output if line.startswith('seed ')]
    assert tuple(map(int, summary[1:4])) == seed
    statistics = dict(zip(summary[4::2], map(int, summary[5::2]), strict=True))
    assert statistics['peak_forward'] <= 1_000_000 and statistics['peak_reverse'] <= 1_000_000
    if statistics['limit'] in (0, 3):
        assert statistics['station_inputs'] == 232_000
    result['counts'] = statistics
    if statistics['limit'] == 0:
        assert statistics['completed'] == statistics['rows'] == statistics['eligible'] + statistics['rejected']
        assert statistics['joined_rows'] == 0
    elif statistics['limit'] == 3:
        trace, = [line.split() for line in output if line.startswith('witness ')]
        colors = list(map(int, trace[1:]))
        result['witness'] = literal(marked, colors, True)
        result['endpoint'] = literal_endpoint(marked, colors)
        assert result['witness']['seed'] == list(seed)
        assert result['endpoint']['slopes_from_literal_conjugators'] == [0, 0]
    else:
        assert statistics['limit'] in (1, 2) and any(line.startswith('frontier ') for line in output)
    return result


def run(lead_receipt):
    old = read_marked()
    marked, pd = twist(old)
    old_tape, new_tape = projected_tape(old), projected_tape(marked)
    assert sha256(old_tape).hexdigest() == '6a5ab0b5651e45d6a2e69608fe265877e72051c2dd6a15f32698b424dd1ec0d3'
    old_stations = [entry[2] for entry in old['movie'][3:145:5]]
    new_stations = [entry[2] for entry in marked['movie'][3:145:5]]
    assert old_stations[:3] == new_stations[:3] and old_stations[4:] == new_stations[4:]
    old_fourth = project_station(old_stations[3], 4)
    new_fourth = project_station(new_stations[3], 4)
    assert new_fourth == old_fourth[:3] + [(4, 5, 1), (5, 4, 1)] + old_fourth[3:]
    lifts = json.loads((HERE / 'm2c_b46_two_lifts.json').read_bytes())
    lead = json.loads((HERE / 'm2c_b48_twist.json').read_bytes())
    frozen = [lifts['assignment'], lifts['independent_lift']['assignment'], lead['followup'][-1]['assignment']]
    controls = [literal(old, assignment, True) for assignment in frozen]
    changed_controls = [literal(marked, assignment, False) for assignment in frozen]
    assert [row['drilling_longitude']['order'] for row in controls] == [5, 5, 3]
    result = {
        'checkout': '2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194',
        'request_sha256': sha256(REQUEST.read_bytes()).hexdigest(),
        'old_marked_sha256': digest(old),
        'marked_sha256': digest(marked),
        'PD_sha256': sha256(json.dumps(pd, separators=(',', ':')).encode()).hexdigest(),
        'old_projected_station_fourth_crossings': len(old_fourth),
        'new_projected_station_fourth_crossings': len(new_fourth),
        'new_tape_sha256': sha256(new_tape).hexdigest(),
        'slope_word_sha256': [digest(word) for word in marked['inverse_product_longitudes']],
        'bounds': {'seconds': 90, 'keys_per_layer_per_endpoint': 1_000_000},
        'source_sha256': {name: sha256((HERE / name).read_bytes()).hexdigest() for name in
                          ('m2c_e90_replay.py', 'm2c_e78_reverse.cpp', 'm2c_e77_literal.py',
                           'm2c_e64_peripheral.py', 'm2c_e73_joint_frontier.py',
                           'm2c_b46_two_lifts.json', 'm2c_b48_twist.json')},
        'restoration_literal_controls': controls,
        'inherited_assignments_on_twist': changed_controls,
    }
    with tempfile.TemporaryDirectory() as temporary:
        binary = Path(temporary) / 'join'
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror', CORE, '-o', binary], check=True)
        result['changed_search'] = [run_seed(binary, new_tape, marked, seed) for seed in SEEDS]
        result['restoration_search_controls'] = [run_seed(binary, old_tape, old, seed) for seed in SEEDS]
        assert all('witness' in row for row in result['restoration_search_controls'])
    if lead_receipt:
        supplied = json.loads(lead_receipt.read_bytes())
        for name in ('marked_sha256', 'PD_sha256'):
            assert supplied[name] == result[name]
        assert supplied['hole_word_sha256'] == result['slope_word_sha256']
        candidate = supplied['search'][-1]
        readback = literal(marked, candidate['assignment'], True)
        assert readback['seed'] == candidate['seed'] == [1, 0, 4]
        result['supplied_witness_readback'] = readback
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lead-receipt', type=Path, help='read the separately supplied B49 witness')
    arguments = parser.parse_args()
    print(json.dumps(run(arguments.lead_receipt), indent=2))
