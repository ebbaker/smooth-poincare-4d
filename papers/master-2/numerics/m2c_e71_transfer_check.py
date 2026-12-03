"""E71 independent free-word and finite-state replay of the marked root transfer."""

import argparse
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import subprocess
import sys

from m2c_e63_rail_movie import CERT, CHART_HASH, LEDGER_HASH, read_literal, replay


HERE = Path(__file__).resolve().parent
HOLES = (0, 1)
DONORS = tuple(range(2, 31))
IDENTITY = (0, 1, 2, 3, 4)


def word(*parts):
    result = []
    for part in parts:
        for letter in part:
            if len(result) and result[-1] == -letter:
                result.pop()
            else:
                result.append(letter)
    return tuple(result)


def inverse(part):
    return tuple(-letter for letter in reversed(part))


def conjugate(by, value):
    return word(by, value, inverse(by))


def free_action(initial, events):
    current = initial.copy()
    factors = {track: () for track in initial}
    for high, low, power in events:
        by = current[low] if power == 1 else inverse(current[low])
        current[high] = conjugate(by, current[high])
        factors[high] = word(by, factors[high])
    return current, factors


def early_transfers(rows, early):
    transfers = []
    for row, events in zip(rows, early, strict=True):
        clocks = {track: 0 for track in (0, 1, 'L', 'R', 'A', 'B')}
        factors = {track: [] for track in (*HOLES, *DONORS)}
        active_events = []
        for high, low, power in events:
            label = (low, clocks[low], power)  # Donors are never read as low tracks.
            if high in factors:
                factors[high].append(label)
            if high in clocks:
                clocks[high] += 1
                active_events.append((high, label))
        target = row['station'] + 1
        incoming, continuing = ('B', 'A') if row['sign'] == 1 else ('A', 'B')
        earlier = {tuple(factors[track]) for track in DONORS if track < target}
        later = {tuple(factors[track]) for track in DONORS if track > target}
        assert len(earlier) <= 1 and len(later) <= 1
        assert clocks['L'] == clocks['R'] == 0
        transfers.append((active_events, incoming, continuing, clocks, (
            next(iter(earlier), ()), next(iter(later), ()),
            factors[target], factors[0], factors[1],
        )))
    return transfers


def late_transfer(rows, slots):
    groups = [(0,), (1,)]
    for donor in (1, 2):
        strand_rows = sorted((row for row in rows if row['donor'] == donor),
                             key=lambda row: row['foot_xy'][0])
        groups.append(tuple(row['station'] + 1 for row in strand_rows))
    representative = {group[0]: i for i, group in enumerate(groups)}
    event_count = 0
    signed_counts = []
    block_events = []
    strands = {track: (track + 1,) for track in (*HOLES, *DONORS)}
    lumps = {i: tuple(track + 1 for track in reversed(group))
             for i, group in enumerate(groups)}
    for slot in slots:
        events = [(representative[high], representative[low], power)
                  for high, low, power in slot
                  if high in representative and low in representative]
        event_count += len(events)
        signed_counts.append((len(slot), len(events)))
        block_events.extend(events)
        literal_final, literal_factors = free_action(strands, slot)
        block_final, block_factors = free_action(lumps, events)
        for i, group in enumerate(groups):
            for track in group:
                # Compare the conjugating words themselves, not just their action.
                assert literal_factors[track] == block_factors[i], (len(signed_counts), track)
                assert literal_final[track] == conjugate(block_factors[i], strands[track])
            assert block_final[i] == word(*(literal_final[track] for track in reversed(group)))
    assert event_count == 34
    return groups, block_events, signed_counts


def multiply(a, b):
    return tuple(a[i] for i in b)


def invert(permutation):
    return tuple(permutation.index(i) for i in range(5))


def apply_conjugate(by, value):
    return multiply(multiply(by, value), invert(by))


def evaluate(part, values):
    result = IDENTITY
    for letter in part:
        value = values[abs(letter)]
        result = multiply(result, value if letter > 0 else invert(value))
    return result


def finite_action(initial, events):
    current = initial.copy()
    factors = {track: IDENTITY for track in initial}
    for high, low, power in events:
        by = current[low] if power == 1 else invert(current[low])
        factors[high] = multiply(by, factors[high])
        current[high] = apply_conjugate(by, current[high])
    return current, factors


def station_effect(transfer, h, p, q, x, y):
    active, incoming, continuing, clocks, tapes = transfer
    current = {0: (0, x), 1: (0, y), 'L': (0, invert(h)),
               'A': (0, p), 'R': (0, q), 'B': (0, invert(q))}
    labels = {(track, 0): color for track, (clock, color) in current.items()}

    def signed(label):
        low, when, power = label
        value = labels[low, when]
        return value if power == 1 else invert(value)

    for high, label in active:
        old_clock, old_color = current[high]
        new_color = apply_conjugate(signed(label), old_color)
        current[high] = (old_clock + 1, new_color)
        labels[high, old_clock + 1] = new_color

    products = []
    for tape in tapes:
        total = IDENTITY
        for label in tape:
            total = multiply(signed(label), total)
        products.append(total)
    earlier, later, target, dx, dy = products
    required = apply_conjugate(invert(target), invert(labels[incoming, clocks[incoming]]))
    return earlier, later, required, labels[continuing, clocks[continuing]], dx, dy


def early_state(roots, initial_holes, transfers, circuits=None):
    h = roots[0]
    x, y = initial_holes
    d_early = {}
    outputs = {}
    past_future, past_earlier = IDENTITY, IDENTITY
    hole_products = [IDENTITY, IDENTITY]
    for i, (p, q) in enumerate(zip(roots, roots[1:])):
        track = i + 2
        result = station_effect(transfers[i], h, p, q, x, y)
        if circuits is not None:
            a, b, c, d, dx, dy = evaluate_circuit(circuits[i], (h, p, q, x, y))
            assert result == (c, d, a, b, dx, dy)
        earlier, later, required, carry, dx, dy = result
        d_early[track] = apply_conjugate(invert(past_future), required)
        past_earlier = multiply(earlier, past_earlier)
        past_future = multiply(later, past_future)
        outputs[track] = apply_conjugate(invert(past_earlier), carry)
        x, y = apply_conjugate(dx, x), apply_conjugate(dy, y)
        hole_products = [multiply(dx, hole_products[0]), multiply(dy, hole_products[1])]
    return d_early, outputs, (x, y), hole_products, past_earlier, past_future


def finite_transfer(roots, initial_holes, transfers, groups, block_events, circuits=None):
    d_early, outputs, (x, y), hole_products, past_earlier, _ = early_state(
        roots, initial_holes, transfers, circuits,
    )
    pre_late = {0: x, 1: y}
    pre_late.update({track: apply_conjugate(past_earlier, value)
                     for track, value in outputs.items()})
    totals = {i: IDENTITY for i in range(4)}
    for i, group in enumerate(groups):
        for track in reversed(group):
            totals[i] = multiply(totals[i], pre_late[track])
    _, final_factors = finite_action(totals, block_events)
    family_guesses = [multiply(final_factors[i], past_earlier) for i in (2, 3)]
    final_donors = {j: apply_conjugate(family_guesses[i], outputs[j])
                    for i, group in enumerate(groups[2:]) for j in group}
    combined_holes = [multiply(final_factors[i], hole_products[i]) for i in HOLES]
    return d_early, pre_late, final_donors, combined_holes, family_guesses


def read_circuits(compiler, exported, block):
    receipt = subprocess.check_output([sys.executable, '-B', compiler], input=exported)
    lines = iter(receipt.splitlines())
    for _ in range(63):  # Multiplication table and three seeds.
        next(lines)
    circuits = []
    for _ in range(29):
        operations = [tuple(map(int, next(lines).split())) for _ in range(int(next(lines)))]
        outputs = tuple(map(int, next(lines).split()))
        assert len(outputs) == 6
        circuits.append((operations, outputs))
    assert int(next(lines)) == len(block)
    assert [tuple(map(int, line.split())) for line in lines] == block
    return circuits


def evaluate_circuit(circuit, colors):
    operations, outputs = circuit
    values = [IDENTITY, *colors]

    def read(i):
        return values[i] if i >= 0 else invert(values[-i])

    for left, right in operations:
        values.append(multiply(read(left), read(right)))
    return [read(i) for i in outputs]


def literal_relator_result(marked, roots, initial):
    values = {i + 1: value for i, value in initial.items()}
    root_index = 0
    for i, name in enumerate(marked['generator_names'], 1):
        if name.startswith('cup'):
            values[i] = roots[0] if root_index == 0 else invert(roots[root_index])
            root_index += 1
    assert root_index == 30
    failures = []
    for i, relation in enumerate(marked['movie_relators']):
        if len(relation) == 4:
            values[-relation[0]] = evaluate(relation[1:], values)
        elif evaluate(relation, values) != IDENTITY:
            failures.append(i)
    fills = [evaluate(relation, values) for relation in marked['inverse_product_longitudes']]
    assert len(values) == len(marked['generator_names'])
    return failures, fills


def a5():
    return [p for p in permutations(range(5))
            if sum(p[j] > p[i] for i in range(5) for j in range(i)) % 2 == 0]


def spot_checks(rows, transfers, groups, block_events, tape, marked, circuits):
    group = a5()
    tested = []
    for seed in (('01342', '01234', '12340'), ('01342', '12340', '01234'),
                 ('02143', '01342', '12340')):
        h, x, y = [tuple(map(int, value)) for value in seed]
        orbit = sorted({apply_conjugate(by, h) for by in group})
        for stride in (0, 1, 7):
            start = orbit.index(h)
            roots = [orbit[(start + stride * i) % len(orbit)] for i in range(29)] + [h]
            initial_donors, pre_late, final_donors, fills, guesses = finite_transfer(
                roots, (x, y), transfers, groups, block_events, circuits,
            )
            initial = {0: x, 1: y, **initial_donors}
            current = initial.copy()
            hole_products = [IDENTITY, IDENTITY]
            for row, events, p, q in zip(rows, tape[:29], roots[:-1], roots[1:], strict=True):
                target = row['station'] + 1
                incoming, continuing = ('B', 'A') if row['sign'] == 1 else ('A', 'B')
                current.update({'L': invert(h), 'A': p, 'R': q, 'B': invert(q)})
                current, factors = finite_action(current, events)
                assert current[target] == invert(current[incoming])
                current[target] = current[continuing]
                for track in ('L', 'R', 'A', 'B'):
                    del current[track]
                hole_products = [multiply(factors[i], hole_products[i]) for i in HOLES]
            assert current == pre_late
            final, factors = finite_action(current, [event for run in tape[29:] for event in run])
            assert all(final[j] == color for j, color in final_donors.items())
            assert all(multiply(factors[i], hole_products[i]) == fills[i] for i in HOLES)
            failures, literal_fills = literal_relator_result(marked, roots, initial)
            assert failures == [len(marked['movie_relators']) - 31 + i for i in range(31)
                                if final[i] != initial[i]]
            assert literal_fills == fills
            tested.append({'seed': seed, 'stride': stride, 'failed_closures': len(failures),
                           'failed_fillings': sum(f != IDENTITY for f in fills),
                           'guessed_endpoint_factors': [''.join(map(str, d)) for d in guesses]})
    return tested


def audit_receipt(path, transfers, groups, block, marked):
    group = a5()
    controls = []
    frontier = None
    first_closure = len(marked['movie_relators']) - 31
    for line in path.read_text().splitlines():
        fields = line.split()
        if not fields:
            continue
        if fields[0] == 'control':
            values = list(map(int, fields[1:]))
            assert len(values) == 67
            d1, d2, cx, cy, fx, fy = values[:6]
            roots = [group[i] for i in values[6:36]]
            initial = {i: group[value] for i, value in enumerate(values[36:])}
            required, _, final_donors, fills, guesses = finite_transfer(
                roots, (initial[0], initial[1]), transfers, groups, block,
            )
            assert all(required[i] == initial[i] for i in DONORS)
            assert guesses == [group[d1], group[d2]] and fills == [group[fx], group[fy]]
            failures, literal_fills = literal_relator_result(marked, roots, initial)
            expected = [i for i, matches in zip(HOLES, (cx, cy), strict=True) if not matches]
            expected.extend(i for i in DONORS if final_donors[i] != initial[i])
            assert failures == [first_closure + i for i in expected] and literal_fills == fills
            controls.append({'failed_closures': expected, 'hole_slopes': [fx, fy]})
        elif fields[0] == 'frontier_station':
            frontier = {name: int(value) for name, value in zip(
                ('station', 'd1', 'd2', 'next_q'), fields[1::2], strict=True
            )}
        elif fields[0] == 'frontier_root_prefix':
            frontier['root_prefix'] = list(map(int, fields[1:]))
        elif fields[0] == 'frontier_state':
            frontier['state'] = list(map(int, fields[-8:]))
        elif fields[0] == 'summary':
            # Header is followed by h, x, y, orbit size, flags and counters.
            seed = [group[i] for i in map(int, fields[-11:-8])]
            if frontier is not None:
                h, x, y = seed
                roots = [group[i] for i in frontier['root_prefix']]
                assert len(roots) == frontier['station'] and roots[0] == h
                assert group[frontier['next_q']] in {apply_conjugate(by, h) for by in group}
                required, outputs, holes, hole_factors, earlier, future = early_state(
                    roots, (x, y), transfers,
                )
                products = []
                for family, tracks in enumerate(groups[2:], 1):
                    product = IDENTITY
                    for track in reversed(tracks):
                        if track not in outputs:
                            continue
                        guess = group[frontier[f'd{family}']]
                        assert required[track] == apply_conjugate(guess, outputs[track])
                        product = multiply(product, outputs[track])
                    products.append(product)
                assert [earlier, future, *holes, *hole_factors, *products] == [
                    group[i] for i in frontier['state']
                ]
                frontier['verified'] = True
    assert controls
    return {'controls': controls, 'frontier': frontier}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', type=Path, help='Compare E70 station circuit evaluations')
    parser.add_argument('--pilot', type=Path, help='Verify the controls in an E70 pilot receipt')
    args = parser.parse_args()
    charts, _ = read_literal(HERE / 'm2c_b43_material.json', CHART_HASH)
    ledger, _ = read_literal(HERE / 'm2c_b42_split_handle.json', LEDGER_HASH)
    cert, _ = read_literal(CERT)
    movie = replay(charts, cert, ledger)
    tape = [step[2] for step in movie if step[0] == 'crossings']
    rows = charts['bands']
    transfers = early_transfers(rows, tape[:29])
    groups, block, counts = late_transfer(rows, tape[29:])
    exporter = HERE / 'm2c_b44_exterior.py'
    raw_export = subprocess.check_output([sys.executable, '-B', exporter, '--export'])
    exported = json.loads(raw_export)
    marked = exported['marked']
    assert movie == marked['movie']
    circuits = read_circuits(args.compiler, raw_export, block) if args.compiler else None
    print(json.dumps({
        'stations': len(transfers),
        'transfer_sha256': sha256(json.dumps(transfers, separators=(',', ':')).encode()).hexdigest(),
        'slot_sizes': counts,
        'spot_checks': spot_checks(rows, transfers, groups, block, tape, marked, circuits),
        'pilot_controls': audit_receipt(args.pilot, transfers, groups, block, marked)
        if args.pilot else None,
    }, indent=2))


if __name__ == '__main__':
    main()
