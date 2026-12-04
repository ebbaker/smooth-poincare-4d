"""Find an order-two B50 restriction with a distinct physical knot longitude."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_e77_literal import HERE
from m2c_e85_replay import INVERSE, MULTIPLY, expand
from m2c_e92_replay import BASE_DIGEST, CORE, FORWARD_EDGE
from m2c_e98_seven import ORBIT_FILE, build_input, check_witness, conjugate, search_seed


REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E99_ODD_PAIR_20261203.md'
FIRST = (1, 4, 0)
FILTER = '''                if (i == 3) {
                    const Color axis = mul[inv[q]][trace.cut[0]];
                    if (!axis || mul[axis][axis]) continue;
                }
'''


def filtered_kernel():
    original = CORE.read_bytes()
    assert sha256(original).hexdigest() == BASE_DIGEST
    source = original.decode()
    assert source.count(FORWARD_EDGE) == source.count("89'900") == 1
    loop_open, edge_line = FORWARD_EDGE.splitlines(keepends=True)
    assert 'constexpr int split = 17;' in source
    return source.replace(FORWARD_EDGE, loop_open + FILTER + edge_line).replace("89'900", "179'900")


def check_axis_marking(marked):
    # These definitions yield a=h q_3 h^-1, b=h q_4^-1 h^-1 on the actual tape.
    rows = marked['movie_relators'][1313:1316]
    assert rows == [[-1347, 1346, 1346, -1346], [-1348, 32, -1099, -32], [-1349, 32, 1347, -32]]
    cups = [i for i, name in enumerate(marked['generator_names'], 1) if name.startswith('cup ')]
    assert (marked['root_meridian'], *cups[3:5]) == (32, 1099, 1346)
    return rows


def checked_witness(marked, framed, row):
    check_witness(marked, framed, row)
    assignment = row['witness']['assignment']
    h, q3, q4 = (assignment[i] for i in (0, 3, 4))
    values = expand(assignment, marked)
    assert values[1348] == conjugate(h, q3) and values[1349] == conjugate(h, INVERSE[q4])
    product = MULTIPLY[INVERSE[q4]][q3]
    assert product and MULTIPLY[product][product] == 0
    record = row['peripheral_literal_check']
    assert record['axis_rank'] == conjugate(h, product)
    assert record['axis_order'] == record['drilling_meridian']['order'] == 2
    assert record['axis_rank'] == record['drilling_meridian']['rank']
    row['order_two_gate'] = {'root_pair': [q3, q4], 'unconjugated_product_rank': product}
    return record['framed_K_longitude_rank'] != record['meridian_rank']


def run():
    marked, framed, tape, receipt = build_input()
    preceding_rows = check_axis_marking(marked)
    representatives = [row['k'] for row in json.loads(ORBIT_FILE.read_bytes())['rows'] if row['h'] == 1]
    original = [seed for k in representatives for seed in ((1, k, 0), (1, 0, k))]
    seeds = [FIRST, *(seed for seed in original if seed != FIRST)]
    assert len(seeds) == len(set(seeds)) == 24
    changed = filtered_kernel()

    attempts = []
    with tempfile.TemporaryDirectory() as work:
        directory = Path(work)
        code, binary = directory / 'e99.cpp', directory / 'e99'
        code.write_text(changed)
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror', code, '-o', binary], check=True)
        for seed in seeds:
            row = search_seed(binary, tape, marked, seed, 180)
            attempts.append(row)
            if 'witness' in row:
                row['different_longitude'] = checked_witness(marked, framed, row)
                if row['different_longitude']:
                    break

    sources = [Path(__file__), CORE, REQUEST, ORBIT_FILE, HERE / 'm2c_e98_seven.py', HERE / 'm2c_e92_replay.py']
    return {
        'base_commit': 'cdedd8e58a0addc51970a9662977857fe6cfced5',
        'turns': 7,
        'source_sha256': {source.name: sha256(source.read_bytes()).hexdigest() for source in sources},
        'filtered_kernel_sha256': sha256(changed.encode()).hexdigest(),
        **receipt,
        'preceding_axis_rows': preceding_rows,
        'bounds': {'kernel_milliseconds': 179_900, 'outer_seconds': 180, 'keys_per_layer_per_endpoint': 1_000_000},
        'seed_order': seeds,
        'attempts': attempts,
        'unvisited_seeds': seeds[len(attempts):],
    }


if __name__ == '__main__':
    print(json.dumps(run(), indent=2))
