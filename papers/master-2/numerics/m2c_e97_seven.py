"""E97 cut-17 search on the positive seventh filling at station four."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b46_orbits import freeze
from m2c_b49_fourth import diagram, read_charts
from m2c_e64_peripheral import presentation
from m2c_e75_gauge import AD
from m2c_e77_literal import project_station, read_marked
from m2c_e78_replay import literal_endpoint
from m2c_e80_replay import (
    HERE, IDENTITY, INDEX, PALETTE, chronological_lift, digest, order, word_image,
)
from m2c_e85_replay import expand
from m2c_e89_replay import framed_longitude, read_colors
from m2c_e90_replay import AXIS, CORE, projected_tape
from m2c_e92_replay import BASE_DIGEST


REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E96_E98_SEVEN_20261203.md'
ORBITS = HERE / 'm2c_b46_orbits.json'
BASE = 'cdedd8e58a0addc51970a9662977857fe6cfced5'
TURNS = 7
STATUS = {0: 'exhausted', 1: 'state_limit', 2: 'time_limit', 3: 'verified_witness'}
EXPECTED_HASHES = {
    'marked': 'd6b785757382f85fd569fc4e64c98a61bfd1587de244e3fce8038497f550c0fa',
    'PD': 'b2b41eb7b2dce1686fc6143a635363d24595b1b3f18f4f729b0bdbf9e90927f6',
    'hole_x': 'c563486325966bef1bc91b46a81c15d4eb13f344fe14ad1d3591a930acc44fbd',
    'hole_y': '0d8ed197083dbeeb42c1fb7138acb12774ccde669fb9494c13d1ba21800cb0d1',
    'framed_longitude': '6fa99cdabf1f6b176e4749b2370ed5cfeac0db9c5da4364cc12b121835096b3b',
}


def station_audit(old, marked):
    """Locate the exact change in both the indexed and projected signed tapes."""
    old_stations = [entry[2] for entry in old['movie'][3:145:5]]
    stations = [entry[2] for entry in marked['movie'][3:145:5]]
    assert len(stations) == len(old_stations) == 29
    assert stations[:3] == old_stations[:3] and stations[4:] == old_stations[4:]
    insertion = [['A', 'B', 1], ['B', 'A', 1]] * TURNS
    assert old_stations[3][:3] == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    assert stations[3] == old_stations[3][:3] + insertion + old_stations[3][3:]
    before, after = [project_station(tape, 4) for tape in (old_stations[3], stations[3])]
    assert after == before[:3] + [(4, 5, 1), (5, 4, 1)] * TURNS + before[3:]

    rows = marked['movie_relators']
    a, b = reversed(AXIS)
    indexed_run = []
    for new_a in range(1350, 1350 + 2 * TURNS, 2):
        new_b = new_a + 1
        indexed_run.extend([[-new_a, b, a, -b], [-new_b, new_a, b, -new_a]])
        a, b = new_a, new_b
    assert rows[1316:1330] == indexed_run
    return {
        'source_rows_1_based': [1317, 1330],
        'indexed_run': indexed_run,
        'old_projected_crossings': len(before),
        'new_projected_crossings': len(after),
        'entering_rails': list(reversed(AXIS)),
        'departing_rails': [a, b],
    }


def signed_lift(marked, framed, assignment):
    """Read the literal indexed equations and independently trace the movie."""
    ranks = expand(assignment, marked)
    colors = [PALETTE[rank] for rank in assignment]
    traced = chronological_lift(marked, colors[:30], colors[30:])
    assert ranks[1:] == [INDEX[traced[i]] for i in range(1, len(traced) + 1)]
    report = read_colors(marked, framed, ranks)
    assert report['detects_meridian'] and report['image_size'] == 60
    assert report['inverse_slope_colors'] == [0, 0]
    assert len(traced) == report['movie_relators_checked'] == 16_295
    assert report['expanded_sha256'] == digest(ranks[1:])
    axis = word_image(AXIS, traced)
    inverse_power = word_image([-g for g in reversed(AXIS)] * TURNS, traced)
    assert word_image([-g for g in reversed(AXIS)] * TURNS + AXIS * TURNS, traced) == IDENTITY
    assert report['axis_rank'] == INDEX[axis]
    assert report['axis_order'] == order(axis)
    return {
        'assignment': assignment,
        'assignment_sha256': digest(assignment),
        'filled_rows_checked': report['movie_relators_checked'] + 2,
        'positive_meridian_word': [marked['root_meridian']],
        'meridian_order': order(traced[marked['root_meridian']]),
        'drilling_longitude_word': AXIS,
        'drilling_meridian': {
            'word_as_power_of_W': -TURNS,
            'rank': INDEX[inverse_power],
            'one_line': list(inverse_power),
            'order': order(inverse_power),
        },
        **report,
    }


def search_sector(binary, tape, marked, framed, seed):
    try:
        raw = subprocess.check_output([binary, *map(str, seed)], input=tape, timeout=180)
    except subprocess.TimeoutExpired as timeout:
        return {'seed': seed, 'status': 'outer_time_limit',
                'transcript': (timeout.stdout or b'').decode().splitlines()}

    transcript = raw.decode().splitlines()
    summary, = [row.split() for row in transcript if row.startswith('seed ')]
    assert list(map(int, summary[1:4])) == seed
    counts = dict(zip(summary[4::2], map(int, summary[5::2]), strict=True))
    assert max(counts['peak_forward'], counts['peak_reverse']) <= 1_000_000
    status = STATUS[counts['limit']]
    result = {'seed': seed, 'status': status, 'counts': counts, 'transcript': transcript}
    if status in ('exhausted', 'verified_witness'):
        root, hole = [len({action[rank] for action in AD}) for rank in (seed[0], seed[2])]
        assert counts['station_inputs'] == 29 * root**2 * hole
        assert counts['completed'] == counts['eligible'] + counts['rejected']
    if status == 'exhausted':
        assert counts['completed'] == counts['rows'] and counts['joined_rows'] == 0
    elif status == 'verified_witness':
        trace, = [row.split()[1:] for row in transcript if row.startswith('witness ')]
        assignment = list(map(int, trace))
        result['witness'] = signed_lift(marked, framed, assignment)
        assert result['witness']['seed_h_x_y'] == seed and counts['joined_rows'] == 1
        result['literal_endpoint'] = literal_endpoint(marked, assignment)
        assert result['literal_endpoint']['slopes_from_literal_conjugators'] == [0, 0]
    else:
        assert any(row.startswith('frontier ') for row in transcript)
    return result


def run():
    charts = read_charts()
    marked, pd = diagram(charts, TURNS)
    # The transfer reader consumes the JSON-list form of the marked export.
    marked = json.loads(json.dumps(marked))
    audit = station_audit(read_marked(), marked)
    rows, holes, meridian, _ = presentation(marked['movie'], range(31))
    assert rows == marked['movie_relators'] and holes == marked['inverse_product_longitudes']
    assert meridian == marked['root_meridian'] == 32
    framed, framing = framed_longitude(marked, charts)
    hashes = dict(zip(EXPECTED_HASHES, map(digest, [marked, pd.pd, *holes, framed]), strict=True))
    assert hashes == EXPECTED_HASHES
    assert list(map(len, holes)) == [1494, 193]
    assert framing['framing_correction'] == 14 and framing['ambient_reduction'] == 'y'
    tape = projected_tape(marked)

    orbit_file = ORBITS.read_bytes()
    orbits = json.loads(orbit_file)
    assert orbits == freeze()
    ks = [row['k'] for row in orbits['rows'] if row['h'] == 1]
    assert len(ks) == 12 and 4 in ks
    seeds = [[1, 0, k] for k in [4, *[k for k in ks if k != 4]]]
    kernel = CORE.read_bytes()
    assert sha256(kernel).hexdigest() == BASE_DIGEST
    assert kernel.count(b"89'900") == 1
    kernel = kernel.replace(b"89'900", b"179'900")

    attempts = []
    with tempfile.TemporaryDirectory() as temporary:
        work = Path(temporary)
        source, binary = work / 'e97.cpp', work / 'e97'
        source.write_bytes(kernel)
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror',
                        source, '-o', binary], check=True)
        for seed in seeds:
            attempt = search_sector(binary, tape, marked, framed, seed)
            attempts.append(attempt)
            if attempt['status'] == 'verified_witness':
                break
    crossing_count = sum(len(row[2]) for row in marked['movie'] if row[0] == 'crossings')
    assert crossing_count == 16_234 and len(rows) == 16_295
    return {
        'checkout': BASE,
        'request_sha256': sha256(REQUEST.read_bytes()).hexdigest(),
        'orbit_sha256': sha256(orbit_file).hexdigest(),
        'kernel_sha256': BASE_DIGEST,
        'changed_deadline_kernel_sha256': sha256(kernel).hexdigest(),
        'hashes': hashes,
        'crossings': crossing_count,
        'caps': sum(row[0] == 'cap' for row in marked['movie']),
        'seams': len(rows) - crossing_count - sum(row[0] == 'cap' for row in marked['movie']),
        'generators': len(marked['generator_names']),
        'hole_word_lengths': list(map(len, holes)),
        'framing': framing,
        'station_four': audit,
        'projected_tape_sha256': sha256(tape).hexdigest(),
        'bounds': {'seconds_per_seed': 180, 'keys_per_layer_per_endpoint': 1_000_000},
        'frozen_seed_order': seeds,
        'attempts': attempts,
        'unvisited_seeds': seeds[len(attempts):],
    }


if __name__ == '__main__':
    print(json.dumps(run(), indent=2))
