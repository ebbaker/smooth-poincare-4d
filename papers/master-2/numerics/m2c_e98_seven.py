"""E98 cut-17 replay on the B50 +7 station-four filling, on (1,k,0)."""

from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b44_exterior import read_charts
from m2c_b49_fourth import diagram
from m2c_e64_peripheral import presentation
from m2c_e77_literal import HERE, project_station, read_marked
from m2c_e78_replay import literal_endpoint
from m2c_e85_replay import INVERSE, MULTIPLY, PALETTE, expand
from m2c_e89_replay import framed_longitude, permutation_order, read_colors
from m2c_e90_replay import CORE, literal, projected_tape
from m2c_e80_replay import digest


TURNS = 7
AXIS = [1349, 1348]
FIRST_ROW = 1317
REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E96_E98_SEVEN_20261203.md'
ORBIT_FILE = HERE / 'm2c_b46_orbits.json'
HASHES = {
    'marked': 'd6b785757382f85fd569fc4e64c98a61bfd1587de244e3fce8038497f550c0fa',
    'PD': 'b2b41eb7b2dce1686fc6143a635363d24595b1b3f18f4f729b0bdbf9e90927f6',
    'x': 'c563486325966bef1bc91b46a81c15d4eb13f344fe14ad1d3591a930acc44fbd',
    'y': '0d8ed197083dbeeb42c1fb7138acb12774ccde669fb9494c13d1ba21800cb0d1',
    'longitude': '6fa99cdabf1f6b176e4749b2370ed5cfeac0db9c5da4364cc12b121835096b3b',
}


def group_power(color, exponent):
    if exponent < 0:
        color, exponent = INVERSE[color], -exponent
    result = 0
    for _ in range(exponent):
        result = MULTIPLY[result][color]
    return result


def conjugate(by, color):
    return MULTIPLY[MULTIPLY[by][color]][INVERSE[by]]


def local_transfer(old, marked):
    old_movie, movie = old['movie'], marked['movie']
    station, = [i for i, row in enumerate(movie) if row[:2] == ['crossings', 'station 4']]
    assert old_movie[:station] == movie[:station] and old_movie[station + 1:] == movie[station + 1:]
    old_events = old_movie[station][2]
    events = movie[station][2]
    prefix = [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    block = [['A', 'B', 1], ['B', 'A', 1]] * TURNS
    assert events == prefix + block + old_events[3:] and old_events[:3] == prefix
    old_projected = project_station(old_events, 4)
    new_projected = project_station(events, 4)
    projected_block = [(4, 5, 1), (5, 4, 1)] * TURNS
    assert new_projected == old_projected[:3] + projected_block + old_projected[3:]

    inserted_rows = []
    live = {'A': AXIS[1], 'B': AXIS[0]}
    for generator, (high, low, sign) in enumerate(block, max(AXIS) + 1):
        by = sign * live[low]
        inserted_rows.append([-generator, by, live[high], -by])
        live[high] = generator
    last_row = FIRST_ROW + len(block) - 1
    assert marked['movie_relators'][FIRST_ROW - 1:last_row] == inserted_rows

    # The two ordered conjugations preserve ba and act by Ad_(ba) on both rails.
    for a, b in product(range(len(PALETTE)), repeat=2):
        colors = {'A': a, 'B': b}
        axis = MULTIPLY[b][a]
        for high, low, sign in block:
            by = colors[low] if sign > 0 else INVERSE[colors[low]]
            colors[high] = conjugate(by, colors[high])
        power = group_power(axis, TURNS)
        assert (colors['A'], colors['B']) == (conjugate(power, a), conjugate(power, b))
        assert MULTIPLY[colors['B']][colors['A']] == axis
    return {
        'incoming_A_B': [AXIS[1], AXIS[0]],
        'outgoing_A_B': [live['A'], live['B']],
        'inserted_row_range_1_based': [FIRST_ROW, last_row],
        'inserted_rows': inserted_rows,
        'incoming_pairs_checked': len(PALETTE) ** 2,
        'projected_station_four_crossings': [len(old_projected), len(new_projected)],
    }


def check_witness(marked, framed, result):
    witness = result['witness']
    values = expand(witness['assignment'], marked)
    details = read_colors(marked, framed, values)
    assert details['expanded_sha256'] == witness['indexed_lift_sha256']
    assert details['detects_meridian'] and details['image_size'] == 60
    assert details['seed_h_x_y'] == list(result['seed'])
    assert details['movie_relators_checked'] == 16_295
    assert details['inverse_slope_colors'] == witness['slope_colors'] == [0, 0]
    assert details['axis_rank'] == witness['drilling_longitude']['rank']
    assert details['axis_order'] == witness['drilling_longitude']['order']
    axis = details['axis_rank']
    mu = group_power(axis, -TURNS)
    assert MULTIPLY[mu][group_power(axis, TURNS)] == 0
    details.update({
        'filled_relators_checked': 16_297,
        'meridian_order': permutation_order(details['meridian_rank']),
        'drilling_meridian': {'rank': mu, 'order': permutation_order(mu), 'one_line': PALETTE[mu]},
        'drilling_slope_rank': MULTIPLY[mu][group_power(axis, TURNS)],
        'descent_residue': TURNS % details['axis_order'],
        'descent_modulus': details['axis_order'],
    })
    assert details['meridian_order'] == 3
    assert details['framed_K_longitude_rank'] in (0, 1, group_power(1, -1))
    result['peripheral_literal_check'] = details


def search_seed(binary, tape, marked, seed, timeout):
    try:
        output = subprocess.check_output([binary, *map(str, seed)], input=tape, timeout=timeout)
    except subprocess.TimeoutExpired as error:
        return {'seed': seed, 'status': 'outer_time_limit',
                'transcript': (error.stdout or b'').decode().splitlines()}
    lines = output.decode().splitlines()
    summary, = (line.split() for line in lines if line.startswith('seed '))
    assert tuple(map(int, summary[1:4])) == seed
    counts = dict(zip(summary[4::2], map(int, summary[5::2]), strict=True))
    status = {0: 'complete_no_witness', 1: 'state_limit', 2: 'time_limit', 3: 'verified_witness'}
    result = {'seed': seed, 'counts': counts, 'status': status[counts['limit']], 'transcript': lines}
    assert counts['peak_forward'] <= 1_000_000 and counts['peak_reverse'] <= 1_000_000
    if counts['limit'] in (0, 3):
        h, x, y = (len({conjugate(by, c) for by in range(len(PALETTE))}) for c in seed)
        assert counts['station_inputs'] == 29 * h * h * x * y
        assert counts['completed'] == counts['eligible'] + counts['rejected']
    if counts['limit'] == 0:
        assert counts['completed'] == counts['rows'] and counts['joined_rows'] == 0
    elif counts['limit'] == 3:
        trace, = (line.split()[1:] for line in lines if line.startswith('witness '))
        assignment = list(map(int, trace))
        result['witness'] = literal(marked, assignment, True)
        result['endpoint'] = literal_endpoint(marked, assignment)
        assert result['witness']['seed'] == list(seed)
        assert result['endpoint']['slopes_from_literal_conjugators'] == [0, 0]
    else:
        assert any(line.startswith('frontier ') for line in lines)
    return result


def build_input():
    charts = read_charts()
    old = read_marked()
    marked, pd = diagram(charts, TURNS)
    marked = json.loads(json.dumps(marked))
    counts = Counter(map(len, marked['movie_relators']))
    assert counts == {4: 16_234, 2: 61} and len(pd.pd) == 16_234
    assert len(marked['generator_names']) == len(marked['movie_relators']) == 16_295
    relators, holes, meridian, _ = presentation(marked['movie'], range(31))
    assert relators == marked['movie_relators'] and holes == marked['inverse_product_longitudes']
    assert meridian == marked['root_meridian'] == 32 and list(map(len, holes)) == [1494, 193]
    framed, framing = framed_longitude(marked, charts)
    assert framing['framing_correction'] == 14 and len(framed) == 14_561
    assert framing['ambient_reduction'] == 'y'
    hashes = dict(zip(HASHES, map(digest, (marked, pd.pd, *holes, framed)), strict=True))
    assert hashes == HASHES
    transfer = local_transfer(old, marked)
    tape = projected_tape(marked)
    return marked, framed, tape, {
        'compact_JSON_sha256': hashes,
        'restored_marked_sha256': digest(old),
        'projected_tape_sha256': sha256(tape).hexdigest(),
        'physical_row_counts': {'crossings': counts[4], 'caps': 30, 'seams': 31, 'hole_words': 2},
        'hole_word_lengths': list(map(len, holes)),
        'framing': framing,
        'local_transfer': transfer,
    }


def run():
    marked, framed, tape, receipt = build_input()
    representatives = [row['k'] for row in json.loads(ORBIT_FILE.read_bytes())['rows'] if row['h'] == 1]
    assert len(representatives) == len(set(representatives)) == 12 and 4 in representatives
    order = [4, *(k for k in representatives if k != 4)]
    results = []
    with tempfile.TemporaryDirectory() as work:
        binary = Path(work) / 'cut17'
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror', CORE, '-o', binary], check=True)
        for k in order:
            seed = (1, k, 0)
            result = search_seed(binary, tape, marked, seed, 90)
            results.append(result)
            if 'witness' in result:
                check_witness(marked, framed, result)
                break
    sources = [Path(__file__), REQUEST, ORBIT_FILE, CORE, *(HERE / name for name in (
        'm2c_b43_material.json', 'm2c_b49_fourth.py', 'm2c_e64_peripheral.py',
        'm2c_e73_joint_frontier.py', 'm2c_e77_literal.py', 'm2c_e78_replay.py',
        'm2c_e80_replay.py', 'm2c_e85_replay.py', 'm2c_e89_replay.py', 'm2c_e90_replay.py',
    ))]
    return {
        'base_commit': 'cdedd8e58a0addc51970a9662977857fe6cfced5',
        'turns': TURNS,
        'source_sha256': {source.name: sha256(source.read_bytes()).hexdigest() for source in sources},
        **receipt,
        'bounds': {'kernel_milliseconds': 89_900, 'outer_seconds': 90, 'keys_per_layer_per_endpoint': 1_000_000},
        'ordered_seeds': [[1, k, 0] for k in order],
        'search': results,
    }


if __name__ == '__main__':
    print(json.dumps(run(), indent=2))
