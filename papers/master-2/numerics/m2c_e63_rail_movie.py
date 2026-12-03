"""Independent E63 reconstruction of the signed B44 geometric event tape."""

from fractions import Fraction
from hashlib import sha256
from itertools import combinations, pairwise
import json
from pathlib import Path
import subprocess
import sys


HERE = Path(__file__).resolve().parent
CERT = HERE.parent.parent / 'investigations-2/05_certificates/numerics/e06_handles.json'
CHART_HASH = '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
LEDGER_HASH = '0fb5da6ebdfa081d436e9ae04f3fdb31cd882c62f0afea15d187d914b9de5a96'
EXPORT_HASH = '3d35cb4cc77c5f16cda5078bf95ed1ed33dd04b56bb534929bc10697f5072f77'
MARKED_HASH = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'


def sign(x):
    return (x > 0) - (x < 0)


def sign_radical(constant, coefficient, square):
    if constant * coefficient >= 0:
        return sign(constant or coefficient)
    return sign(constant) * sign(constant**2 - coefficient**2 * square)


def x_order(coordinates):
    assert len(set(coordinates.values())) == len(coordinates)
    return sorted(coordinates, key=coordinates.__getitem__)


def exchange(order, before_left, before_right, left_is_high):
    index = order.index(before_left)
    assert order[index + 1] == before_right
    order[index:index + 2] = [before_right, before_left]
    if left_is_high:
        return [before_left, before_right, 1]
    return [before_right, before_left, -1]


def rail_run(row, stationary, width, den):
    point = [tuple(Fraction(n, den) for n in p) for p in row['vertices_xy']]
    target = row['station'] + 1
    foot_x, foot_y = stationary[target]
    assert point[0] == stationary['R']
    assert point[1][0] == point[0][0] == 0 and point[0][1] < point[1][1]
    assert point[-1] == (foot_x, foot_y)
    assert point[-2][0] == foot_x and point[-2][1] < foot_y

    def track_positions(x):
        return {**{i: p[0] for i, p in stationary.items()},
                'A': x - width, 'B': x + width}

    # These orders include the flat horizontal passage between the two feet.
    # In the end-edge interiors X interpolates monotonically within each gap.
    order = x_order(track_positions(point[1][0]))
    root_at = order.index('R')
    assert order[root_at - 1:root_at + 2] == ['A', 'R', 'B']
    tape = []
    for (x0, y0), (x1, y1) in pairwise(point[1:-1]):
        interior = []
        for rail, offset in [('A', -width), ('B', width)]:
            start = x0 + offset
            stop = x1 + offset
            left, right = sorted((start, stop))
            for track, (fixed_x, fixed_y) in stationary.items():
                if not left < fixed_x < right:
                    continue
                phase = (fixed_x - start) / (stop - start)
                rail_y = y0 + phase * (y1 - y0)
                assert rail_y != fixed_y
                before = (rail, track) if start < stop else (track, rail)
                high = rail if rail_y > fixed_y else track
                interior.append(((phase, fixed_x), before, high))
        assert len({item[0] for item in interior}) == len(interior)
        for _, before, high in sorted(interior):
            tape.append(exchange(order, *before, before[0] == high))
        assert order == x_order(track_positions(x1))

    donor_at = order.index(target)
    assert order[donor_at - 1:donor_at + 2] == ['A', target, 'B']
    # A rail arrives at T - sign*u. The rail at T - width caps,
    # and the rail at T + width joins the upper retained section.
    cap_rail, through_rail = sorted(
        ('A', 'B'), key=lambda rail: -row['sign'] * (-1 if rail == 'A' else 1)
    )
    order.remove(target)
    order.remove(cap_rail)
    order[order.index(through_rail)] = target
    assert order == x_order({i: p[0] for i, p in stationary.items()})
    return tape, cap_rail, through_rail


def slot_run(stationary, slot_specs):
    # The two stationary hole cores receive the zero velocity pair.
    x = {i: p[0] for i, p in stationary.items()}
    order = x_order(x)
    initial = order.copy()
    tape = []
    for half in (1, -1):
        candidates = []
        for i, j in combinations(x, 2):
            mi, ni = slot_specs[i]
            mj, nj = slot_specs[j]
            if mi == mj:
                continue
            d = (x[j] - x[i]) / (mi - mj)
            if not 0 < d < 2:
                continue
            # Just before this equality, sign(Delta X) = -sign(Delta m * half).
            before = (i, j) if (mi - mj) * half > 0 else (j, i)
            height = sign_radical(stationary[i][1] - stationary[j][1],
                                  half * (ni - nj), d * (2 - d))
            assert height
            high = i if height > 0 else j
            candidates.append(((half * d, x[i] + mi * d), before, high))
        assert len({item[0] for item in candidates}) == len(candidates)
        for _, before, high in sorted(candidates):
            tape.append(exchange(order, *before, before[0] == high))
        end_d = 2 if half == 1 else 0
        assert order == x_order({i: x[i] + end_d * slot_specs[i][0] for i in x})
    assert order == initial
    return tape


def replay(charts, cert, ledger):
    den = charts['xy_denominator']
    width = Fraction(2) ** charts['ribbon_halfwidth_power_of_two']
    root = charts['split_rectangle']
    bands = charts['bands']
    slots = [handle['slots'] for handle in cert['two_handles']]
    assert [''.join(axis if sense == 1 else axis.upper() for axis, sense, *_ in word)
            for word in slots] == ledger['relators']
    section_xy = {0: (Fraction(-1), Fraction(0)), 1: (Fraction(1), Fraction(0))}
    for row in bands:
        j = row['station']
        delta_x, delta_y = charts['front_offsets_xy'][row['donor'] - 1]
        assert row['foot_xy'] == [delta_x + j, delta_y]
        section_xy[j + 1] = tuple(Fraction(n, den) for n in row['foot_xy'])
    root_y = Fraction(root['y'])
    stationary = {**section_xy,
                  'L': (Fraction(root['x_over_16'][0], 16), root_y),
                  'R': (Fraction(root['x_over_16'][1], 16), root_y)}
    clear_x = sorted(p[0] for p in stationary.values())
    assert all(right - left > 2 * width for left, right in pairwise(clear_x))

    movie = [['cup', 'L', 'R']]
    last_end = Fraction(root['time_over_256'][0], 256)
    for j, row in enumerate(bands, 1):
        assert row['station'] == j and row['sign'] in (-1, 1)
        assert row['time_ends_over_256'] == [2*j, 2*j + 1]
        start, end = (Fraction(n, 256) for n in row['time_ends_over_256'])
        assert last_end < start - 2 * width
        # H'(z) <= 8, so either side-vector time correction is strictly dominated.
        assert (end - start) / (len(row['vertices_xy']) - 1) > 8 * width
        assert 0 < start - 2 * width < end + 2 * width < Fraction(1, 4)
        last_end = end + 2 * width
        events, cap, through = rail_run(row, stationary, width, den)
        track = j + 1
        movie.extend([['rename', 'R', 'A'], ['cup', 'R', 'B'],
                      ['crossings', f'station {j}', events],
                      ['cap', track, cap], ['rename', through, track]])
    assert last_end < Fraction(root['time_over_256'][1], 256) < Fraction(1, 4)
    movie.append(['cap', 'L', 'R'])

    for k in range(7):
        specifications = {0: (0, 0), 1: (0, 0)}
        for row in bands:
            axis, sense, _, _ = slots[row['donor'] - 1][k]
            m = 1 if axis == 'y' else -1
            specifications[row['station'] + 1] = (m, -m * sense)
        movie.append(['crossings', f'slot {k + 1}', slot_run(section_xy, specifications)])
    return movie


def read_literal(path, expected=None):
    raw = path.read_bytes()
    digest = sha256(raw).hexdigest()
    if expected is not None:
        assert digest == expected, (path, digest)
    return json.loads(raw), digest


def main():
    charts, _ = read_literal(HERE / 'm2c_b43_material.json', CHART_HASH)
    ledger, _ = read_literal(HERE / 'm2c_b42_split_handle.json', LEDGER_HASH)
    cert, cert_hash = read_literal(CERT)
    movie = replay(charts, cert, ledger)

    # Compare with the frozen exporter only after reconstructing the entire tape.
    exporter = HERE / 'm2c_b44_exterior.py'
    assert sha256(exporter.read_bytes()).hexdigest() == EXPORT_HASH
    exported = json.loads(subprocess.check_output([sys.executable, '-B', exporter, '--export']))
    assert exported['marked_sha256'] == MARKED_HASH
    for event_number, (actual, expected) in enumerate(zip(movie, exported['marked']['movie'], strict=True), 1):
        if actual == expected:
            continue
        if actual[:2] == expected[:2] and actual[0] == 'crossings':
            for crossing_number, events in enumerate(zip(actual[2], expected[2]), 1):
                if events[0] != events[1]:
                    raise AssertionError((actual[1], crossing_number, *events))
            raise AssertionError((actual[1], len(actual[2]), len(expected[2])))
        raise AssertionError((event_number, actual, expected))

    by_run = {step[1]: len(step[2]) for step in movie if step[0] == 'crossings'}
    print(json.dumps({'cert_sha256': cert_hash,
                      'movie_sha256': sha256(json.dumps(movie, separators=(',', ':')).encode()).hexdigest(),
                      'movie_entries': len(movie), 'crossings': sum(by_run.values()),
                      'by_run': by_run}, indent=2))


if __name__ == '__main__':
    main()
