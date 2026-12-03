"""Frozen reverse join on the restored station-four drilling-torus quotient."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b46_orbits import freeze
from m2c_e77_literal import HERE, read_marked
from m2c_e80_replay import digest
from m2c_e90_replay import AXIS, literal, projected_tape, twist


CORE = HERE / 'm2c_e78_reverse.cpp'
REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E92_FOURTH_COMMON_20261203.md'
BASE_DIGEST = '4d679271827112de2be4453bcca7c30e5c47344f8f9ae031ada7e2ee2170ea66'
FORWARD_EDGE = '''            for (Color q : graph.roots.values) {
                auto &edge = graph.get(i, local_of(trace.cut), q);'''
FILTERED_EDGE = '''            for (Color q : graph.roots.values) {
                if (i == 3 && q != trace.cut[0]) continue;
                auto &edge = graph.get(i, local_of(trace.cut), q);'''


def kernel():
    raw = CORE.read_bytes()
    assert sha256(raw).hexdigest() == BASE_DIGEST
    source = raw.decode()
    assert source.count(FORWARD_EDGE) == source.count("89'900") == 1
    changes = source.replace(FORWARD_EDGE, FILTERED_EDGE).replace("89'900", "179'900")
    assert 'constexpr int split = 17;' in changes
    return changes


def run_seed(binary, tape, seed, marked, twisted):
    try:
        output = subprocess.check_output([binary, *map(str, seed)], input=tape, timeout=180).decode().splitlines()
    except subprocess.TimeoutExpired as timeout:
        return {'seed': seed, 'status': 'outer_time_limit',
                'transcript': (timeout.stdout or b'').decode().splitlines()}
    summary, = [line.split() for line in output if line.startswith('seed ')]
    assert tuple(map(int, summary[1:4])) == seed
    counts = dict(zip(summary[4::2], map(int, summary[5::2]), strict=True))
    assert counts['peak_forward'] <= 10**6 and counts['peak_reverse'] <= 10**6
    status = {0: 'complete_no_witness', 1: 'state_limit', 2: 'time_limit', 3: 'verified_witness'}
    result = {'seed': seed, 'status': status[counts['limit']], 'counts': counts, 'transcript': output}
    if counts['limit'] == 0:
        assert counts['rows'] == counts['completed'] == counts['eligible'] + counts['rejected']
    elif counts['limit'] == 3:
        row, = [line.split()[1:] for line in output if line.startswith('witness ')]
        assignment = list(map(int, row))
        assert assignment[3] == assignment[4]
        result['restored'] = literal(marked, assignment, True)
        result['twisted'] = literal(twisted, assignment, True)
        assert result['restored']['drilling_longitude']['rank'] == result['twisted']['drilling_longitude']['rank'] == 0
        assert result['restored']['seed'] == list(seed)
    else:
        assert any(line.startswith('frontier ') for line in output)
    return result


def run():
    marked = read_marked()
    new, _ = twist(marked)
    axis_rows = marked['movie_relators'][1313:1316]
    assert axis_rows == [
        [-1347, 1346, 1346, -1346],
        [-1348, 32, -1099, -32],
        [-1349, 32, 1347, -32],
    ]
    cups = [i for i, name in enumerate(marked['generator_names'], 1) if name.startswith('cup ')]
    assert (marked['root_meridian'], *cups[3:5]) == (32, 1099, 1346)
    tape = projected_tape(marked)
    assert sha256(tape).hexdigest() == '6a5ab0b5651e45d6a2e69608fe265877e72051c2dd6a15f32698b424dd1ec0d3'
    orbit_path = HERE / 'm2c_b46_orbits.json'
    orbits = json.loads(orbit_path.read_bytes())
    assert orbits == freeze()
    k_values = [row['k'] for row in orbits['rows'] if row['h'] == 1]
    assert len(k_values) == 12 and 2 in k_values
    seeds = [seed for k in k_values if k != 2 for seed in ((1, 0, k), (1, k, 0))]
    controls = [(1, 2, 0), (1, 0, 2)]
    source = kernel()
    result = {
        'checkout': '2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194',
        'request_sha256': sha256(REQUEST.read_bytes()).hexdigest(),
        'restored_marked_sha256': digest(marked),
        'unit_twist_marked_sha256': digest(new),
        'quotient_sha256': digest(marked['movie_relators'] + marked['inverse_product_longitudes'] + [AXIS]),
        'base_kernel_sha256': BASE_DIGEST,
        'filtered_kernel_sha256': sha256(source.encode()).hexdigest(),
        'orbit_sha256': sha256(orbit_path.read_bytes()).hexdigest(),
        'tape_sha256': sha256(tape).hexdigest(),
        'disk_word': AXIS,
        'preceding_crossing_rows_1_based': [1314, 1315, 1316],
        'preceding_crossing_words': axis_rows,
        'launcher_sha256': sha256(Path(__file__).read_bytes()).hexdigest(),
        'bounds': {'seconds_per_seed': 180, 'keys_per_layer_per_endpoint': 1_000_000},
        'frozen_seed_order': seeds,
        'attempts': [],
    }
    with tempfile.TemporaryDirectory() as temporary:
        directory = Path(temporary)
        cpp, binary = directory / 'e92.cpp', directory / 'e92'
        cpp.write_text(source)
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror', cpp, '-o', binary], check=True)
        result['k2_controls'] = [run_seed(binary, tape, seed, marked, new) for seed in controls]
        assert all(control['status'] == 'complete_no_witness' for control in result['k2_controls'])
        for seed in seeds:
            attempt = run_seed(binary, tape, seed, marked, new)
            result['attempts'].append(attempt)
            if attempt['status'] == 'verified_witness':
                break
    result['unvisited_seeds'] = seeds[len(result['attempts']):]
    return result


if __name__ == '__main__':
    print(json.dumps(run(), indent=2))
