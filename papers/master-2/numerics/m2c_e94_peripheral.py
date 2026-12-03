"""Read the three supplied station-four lifts and their peripheral images."""

from collections import deque
from itertools import product
import json
import subprocess
import sys

from m2c_e80_replay import IDENTITY, PALETTE, chronological_lift, compose, one_line, word_image
from m2c_e91_peripheral import CROSSINGS, HERE, PREFIX, W4, audit, prepare, read_json


FORMAL = HERE.parents[2] / 'formalization' / 'investigations-2' / 'numerics'


def pair_multiply(first, second):
    return tuple(compose(a, b) for a, b in zip(first, second, strict=True))


def closure(generators):
    neutral = (IDENTITY, IDENTITY)
    reached = {neutral}
    pending = deque([neutral])
    while pending:
        element = pending.popleft()
        for generator in generators:
            neighbor = pair_multiply(element, generator)
            if neighbor not in reached:
                reached.add(neighbor)
                pending.append(neighbor)
    return reached


def evaluate_pair(word, values):
    return tuple(word_image(word, table) for table in values)


def main():
    raw = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export'])
    old = json.loads(raw)['marked']
    restored, restored_longitude, old_info = prepare(old['movie'])
    assert restored == old
    movie = []
    for event, name, moves in old['movie']:
        if event == 'crossings' and name == 'station 4':
            assert moves[:3] == PREFIX
            moves = moves[:3] + CROSSINGS + moves[3:]
        movie.append([event, name, moves])
    unit, unit_longitude, unit_info = prepare(movie)

    lead = read_json(HERE / 'm2c_b49_fourth.json')
    owner = read_json(FORMAL / 'M2FC_R16_OTHER_COLORS_20261203.json')
    audit_record = read_json(FORMAL / 'M2FC_R16_MATERIAL_20261203.json')
    added = read_json(HERE / 'm2c_e93_replay.json')['restoration']['witness']
    assert lead['marked_sha256'] == owner['marked_sha256'] == unit_info['marked_sha256']
    assert audit_record['slices']['1']['framed_word_sha256'] == unit_info['framed_sha256']
    assignments = [lead['search'][-1]['assignment'], owner['attempts'][-1]['assignment']]
    unit_receipts = [audit(unit, unit_longitude, a, unit_twist=True) for a in assignments]
    restored_receipt = audit(restored, restored_longitude, added['assignment'], unit_twist=False)
    assert [row['image_order'] for row in unit_receipts + [restored_receipt]] == [60] * 3
    assert restored_receipt['indexed_lift_sha256'] == added['indexed_lift_sha256']
    assert unit_receipts[0]['indexed_lift_sha256'] == lead['search'][-1]['check']['indexed_sha256']
    owner_readback = audit_record['supplied_candidates'][-1]
    assert unit_receipts[1]['indexed_lift_sha256'] == owner_readback['positive_test']['ordered_lift_sha256']
    assert unit_receipts[1]['knot_longitude'] == owner_readback['positive_test']['knot_longitude'] == '01234'
    wrong_sign = owner_readback['negative_signed_control']
    assert wrong_sign['knot_longitude'] == '01423' and wrong_sign['inverse_product_longitudes'] == [27, 38]

    values = []
    for assignment in assignments:
        colors = [PALETTE[index] for index in assignment]
        values.append(chronological_lift(unit, colors[:30], colors[30:]))
    pairs = [1, 2, 6, 8, 32]
    generators = [evaluate_pair([index], values) for index in pairs]
    subgroup = closure(generators)
    assert subgroup == set(product(PALETTE, repeat=2))
    meridian = evaluate_pair([32], values)
    longitude = evaluate_pair(unit_longitude, values)
    torus = closure([meridian, longitude])
    assert len(torus) == 9
    lattice = [(p, q) for p, q in product(range(3), repeat=2)
               if evaluate_pair([32] * p + unit_longitude * q, values) == (IDENTITY, IDENTITY)]
    assert lattice == [(0, 0)]
    drilling = evaluate_pair(W4, values)
    assert len(closure([drilling])) == 5

    period = 30
    covered = [n for n in range(period) if n % 2 == 0 or n % 3 == 0 or n % 5 in (0, 1)]
    outside = sorted(set(range(period)) - set(covered))
    print(json.dumps(dict(
        unit_marked=unit_info['marked_sha256'], unit_framed=unit_info['framed_sha256'],
        restored_marked=old_info['marked_sha256'], restored_framed=old_info['framed_sha256'],
        unit_witnesses=unit_receipts, added_restored_witness=restored_receipt,
        product_generators={index: list(map(one_line, pair)) for index, pair in zip(pairs, generators)},
        product_order=len(subgroup), knot_torus_order=len(torus), knot_mu=list(map(one_line, meridian)),
        knot_lambda=list(map(one_line, longitude)), knot_torus_kernel_basis=[[3, 0], [0, 3]],
        drilling_torus_order=5, drilling_lambda=list(map(one_line, drilling)),
        joint_integer_period=5, joint_integer_residue=1, known_union_period=period,
        known_union_residues=covered, outside_known_union=outside), indent=2))


if __name__ == '__main__':
    main()
