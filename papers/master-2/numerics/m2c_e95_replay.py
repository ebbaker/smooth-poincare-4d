"""Repeat the E92 join with equal page colors on the restored fourth rail pair."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

from m2c_b44_exterior import PlanarDiagram, Presentation
from m2c_b46_orbits import freeze
from m2c_b47_band import elementary, pack
from m2c_e77_literal import HERE, read_marked
from m2c_e80_replay import (
    IDENTITY, INDEX, PALETTE, chronological_lift, digest, generated_group, inverse, word_image,
)
from m2c_e90_replay import MARKED_STATION, projected_tape, twist
from m2c_e92_replay import kernel


REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E94_E95_PERIPHERAL_20261203.md'
OWNER = HERE.parents[2] / 'formalization/investigations-2/numerics/M2FC_R16_FIXED_RAILS_20261203.json'
OMITTED = (1, 4, 0)
E92_EDGE_TEST = 'if (i == 3 && q != trace.cut[0]) continue;'
E95_EDGE_TEST = 'if (i == 3 && q != inv[trace.cut[0]]) continue;'


def counterclockwise(old):
    movie = old['movie'].copy()
    kind, name, events = movie[MARKED_STATION]
    assert (kind, name) == ('crossings', 'station 4')
    movie[MARKED_STATION] = [
        kind, name, events[:3] + [['B', 'A', -1], ['A', 'B', -1]] + events[3:],
    ]
    group, diagram = Presentation(range(31)), PlanarDiagram(range(31))
    for entry in movie:
        for operation, *arguments in elementary(entry):
            getattr(group, operation)(*arguments)
            getattr(diagram, operation)(*arguments)
    group.finish()
    diagram.finish()
    return pack(group, movie)


def literal(marked, assignment):
    colors = [PALETTE[i] for i in assignment]
    values = chronological_lift(marked, colors[:30], colors[30:])
    assert values[1348] == values[1349] and values[32] != IDENTITY
    words = marked['movie_relators'] + marked['inverse_product_longitudes']
    assert all(word_image(word, values) == IDENTITY for word in words)
    return {
        'marked_sha256': digest(marked),
        'filled_relators': len(words),
        'rail_rank': INDEX[values[1348]],
        'meridian_rank': INDEX[values[32]],
        'image_order': len(generated_group(set(values.values()))),
        'indexed_lift_sha256': digest([INDEX[values[i]] for i in sorted(values)]),
    }


def run_seed(binary, tape, seed, old, plus):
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
        assert tuple(assignment[i] for i in (0, 30, 31)) == seed
        assert PALETTE[assignment[4]] == inverse(PALETTE[assignment[3]])
        result['witness'] = assignment
        result['readback'] = {key: literal(marked, assignment) for key, marked in
                              [('restored', old), ('unit', plus), ('counterclockwise', counterclockwise(old))]}
    else:
        assert any(line.startswith('frontier ') for line in output)
    return result


def run():
    old = read_marked()
    plus, _ = twist(old)
    tape = projected_tape(old)
    assert sha256(tape).hexdigest() == '6a5ab0b5651e45d6a2e69608fe265877e72051c2dd6a15f32698b424dd1ec0d3'
    frozen_path = HERE / 'm2c_b46_orbits.json'
    frozen = json.loads(frozen_path.read_bytes())
    assert frozen == freeze()
    ks = [entry['k'] for entry in frozen['rows'] if entry['h'] == 1]
    seeds = [seed for k in ks for seed in ((1, 0, k), (1, k, 0)) if seed != OMITTED]
    assert len(seeds) == 23
    owner = json.loads(OWNER.read_bytes())
    assert tuple(owner['seed']) == OMITTED and owner['status'] == 'complete_no_witness'
    assert owner['physical_marked_sha256'] == digest(plus)
    original = kernel()
    assert original.count(E92_EDGE_TEST) == 1
    changed = original.replace(E92_EDGE_TEST, E95_EDGE_TEST)
    result = {
        'checkout': '2bf2fe8f26d5a1c6f4f59510c01b0749fbb32194',
        'request_sha256': sha256(REQUEST.read_bytes()).hexdigest(),
        'restored_marked_sha256': digest(old),
        'unit_filling_marked_sha256': digest(plus),
        'e92_filtered_kernel_sha256': sha256(original.encode()).hexdigest(),
        'e95_filtered_kernel_sha256': sha256(changed.encode()).hexdigest(),
        'e95_launcher_sha256': sha256(Path(__file__).read_bytes()).hexdigest(),
        'orbit_sha256': sha256(frozen_path.read_bytes()).hexdigest(),
        'projected_tape_sha256': sha256(tape).hexdigest(),
        'owner_omitted_sector': {'receipt_sha256': sha256(OWNER.read_bytes()).hexdigest(),
                                 'seed': OMITTED, 'status': owner['status'], 'counts': owner['counts']},
        'bounds': {'seconds_per_seed': 180, 'keys_per_layer_per_endpoint': 1_000_000},
        'seed_order': seeds,
        'attempts': [],
    }
    with tempfile.TemporaryDirectory() as temporary:
        directory = Path(temporary)
        cpp, binary = directory / 'e95.cpp', directory / 'e95'
        cpp.write_text(changed)
        subprocess.run(['c++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Werror', cpp, '-o', binary], check=True)
        for seed in seeds:
            attempt = run_seed(binary, tape, seed, old, plus)
            result['attempts'].append(attempt)
            if attempt['status'] == 'verified_witness':
                break
    result['unvisited_seeds'] = seeds[len(result['attempts']):]
    return result


if __name__ == '__main__':
    print(json.dumps(run(), indent=2))
