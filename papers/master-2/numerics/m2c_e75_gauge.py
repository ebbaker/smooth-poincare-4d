"""E75 independent gauge replay and three-station reverse join on the B45 freeze."""

import argparse
from functools import cache
from hashlib import sha256
from itertools import permutations, product
import json
from pathlib import Path
import subprocess
import sys
from typing import NamedTuple


HERE = Path(__file__).resolve().parent
MARKED = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
PILOT = 'c10904d2e1ce4b676179f95bcbb899b3a537a1b5c2947c094054a2f27c4108df'
MATERIAL = '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
GROUP = [p for p in permutations(range(5))
         if sum(p[i] > p[j] for i in range(5) for j in range(i + 1, 5)) % 2 == 0]
INDEX = {p: i for i, p in enumerate(GROUP)}
MUL = [[INDEX[tuple(a[i] for i in b)] for b in GROUP] for a in GROUP]
INV = [row.index(0) for row in MUL]
AD = [[MUL[MUL[a][b]][INV[a]] for b in range(60)] for a in range(60)]
H, X, Y, U = (INDEX[tuple(map(int, name))] for name in ('01342', '01234', '12340', '01423'))
ROOTS = sorted({row[H] for row in AD})
Y_COLORS = sorted({row[Y] for row in AD})
FAMILIES = [[0], [1], list(range(2, 5)), list(range(5, 31))]


class Effect(NamedTuple):
    required: int
    retained: int
    earlier: int
    later: int
    holes: tuple


class Cut(NamedTuple):
    root: int
    w: int
    m: int
    holes: tuple
    longitudes: tuple
    products: tuple


def read_inputs(receipt):
    exported = json.loads(subprocess.check_output(
        [sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export']))
    marked = exported['marked']
    assert sha256(json.dumps(marked, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == MARKED
    material = (HERE / 'm2c_b43_material.json').read_bytes()
    assert sha256(material).hexdigest() == MATERIAL
    raw = receipt.read_bytes()
    assert sha256(raw).hexdigest() == PILOT
    return marked, json.loads(material), {line.split()[0]: line.split()[1:]
                                           for line in raw.decode().splitlines()
                                           if not line.startswith('control ')}, [
        list(map(int, line.split()[1:])) for line in raw.decode().splitlines()
        if line.startswith('control ')
    ]


def ordered_product(colors):
    total = 0
    for color in colors:
        total = MUL[total][color]
    return total


def braid(labels, events):
    labels = labels.copy()
    factors = [0] * len(labels)
    for high, low, sign in events:
        by = labels[low] if sign > 0 else INV[labels[low]]
        labels[high] = AD[by][labels[high]]
        factors[high] = MUL[by][factors[high]]
    return labels, factors


def family_products(labels):
    return [ordered_product(labels[t] for t in reversed(family)) for family in FAMILIES]


class Movie:
    def __init__(self, marked, material):
        self.marked = marked
        self.tape = marked['movie']
        self.station_events = [run[2] for run in self.tape[3:145:5]]
        self.partners = [run[2] for run in self.tape[4:145:5]]
        self.slots = [run[2] for run in self.tape[147:]]
        self.section_order = sorted([0, 1, *range(2, 31)], key=lambda track:
                                    -32768 if track == 0 else
                                    32768 if track == 1 else material['bands'][track-2]['foot_xy'][0])
        assert material['xy_denominator'] == 32768
        assert self.section_order == [0, *range(2, 31), 1]
        assert len(self.station_events) == len(self.partners) == 29
        representatives = {family[0]: i for i, family in enumerate(FAMILIES)}
        self.late = [(representatives[high], representatives[low], sign)
                     for run in self.slots for high, low, sign in run
                     if high in representatives and low in representatives]
        assert sum(map(len, self.slots)) == 874 and len(self.late) == 34

    @cache
    def effect(self, i, p, q, holes):
        labels = {0: holes[0], 1: holes[1], 'L': INV[H], 'R': q, 'A': p, 'B': INV[q]}
        left = [0] * 31
        for high, low, sign in self.station_events[i-1]:
            by = labels[low] if sign > 0 else INV[labels[low]]
            if isinstance(high, int):
                left[high] = MUL[by][left[high]]
            if high in labels:
                labels[high] = AD[by][labels[high]]
        assert labels['L'] == INV[H] and labels['R'] == q
        target = i + 1
        earlier, = set(left[2:target]) or {0}
        later, = set(left[target+1:]) or {0}
        dead = self.partners[i-1]
        live = 'B' if dead == 'A' else 'A'
        return Effect(AD[INV[left[target]]][INV[labels[dead]]], labels[live],
                      earlier, later, tuple(left[:2]))

    def early(self, roots):
        """Cap replay with reconstructed donor colors and gauge checks for all guesses."""
        m, p = 0, 0
        holes, longitudes, normalized = (X, Y), (0, 0), [0, 0]
        initial = [X, Y]
        guesses = [set(range(60)), set(range(60))]
        cuts = []
        for i, (r, q) in enumerate(zip(roots, roots[1:]), 1):
            a, b, c, d, steps = self.effect(i, r, q, holes)
            family = int(i > 3)
            next_m, next_p = MUL[c][m], MUL[d][p]
            entry, normalized_donor = AD[INV[p]][a], AD[INV[next_m]][b]
            initial.append(entry)
            for guess in range(60):
                w = MUL[MUL[p][guess]][INV[m]]
                next_w = MUL[MUL[d][w]][INV[c]]
                assert next_w == MUL[MUL[next_p][guess]][INV[next_m]]
                seam = a == AD[MUL[w][INV[c]]][b]
                assert seam == (AD[d][a] == AD[next_w][b])
                assert seam == (entry == AD[guess][normalized_donor])
                if not seam:
                    guesses[family].discard(guess)
            normalized[family] = MUL[normalized_donor][normalized[family]]
            holes = tuple(AD[by][old] for by, old in zip(steps, holes, strict=True))
            longitudes = tuple(MUL[by][old] for by, old in zip(steps, longitudes, strict=True))
            m, p = next_m, next_p
            assert m == MUL[q][INV[roots[1]]]
            if i < 29:
                assert p == MUL[INV[holes[1]]][Y]
            cuts.append((m, p, holes, longitudes, tuple(normalized)))
        return initial, cuts, guesses

    def literal(self, roots, initial):
        """Replay all crossings with physical order and all indexed marked words."""
        labels = dict(enumerate(initial))
        order = self.section_order.copy()
        boundary_word = ordered_product(labels[t] for t in reversed(order))
        cups = [H, *(INV[q] for q in roots[1:])]
        cup_index = iter(cups)
        before_late = late_factors = None
        literal_factors = [0, 0]
        for kind, *args in self.tape:
            if kind == 'rename':
                old, new = args
                labels[new] = labels.pop(old)
                order[order.index(old)] = new
            elif kind == 'cup':
                left, right = args
                at = 1 if left == 'L' else order.index('A') + 1
                order[at:at] = [left, right]
                color = next(cup_index)
                labels[left], labels[right] = INV[color], color
            elif kind == 'cap':
                left, right = args
                assert abs(order.index(left) - order.index(right)) == 1
                assert labels.pop(left) == INV[labels.pop(right)]
                order.remove(left)
                order.remove(right)
            else:
                description, events = args
                if description == 'slot 1':
                    assert order == self.section_order
                    before_late = [labels[t] for t in range(31)]
                    late_factors = [0] * 31
                for high, low, sign in events:
                    hi, lo = order.index(high), order.index(low)
                    assert lo - hi == sign
                    left_color, right_color = labels[order[min(hi, lo)]], labels[order[max(hi, lo)]]
                    by = labels[low] if sign > 0 else INV[labels[low]]
                    labels[high] = AD[by][labels[high]]
                    order[hi], order[lo] = order[lo], order[hi]
                    assert MUL[right_color][left_color] == MUL[labels[order[max(hi, lo)]]][labels[order[min(hi, lo)]]]
                    if late_factors is not None:
                        late_factors[high] = MUL[by][late_factors[high]]
                    if high in (0, 1):
                        literal_factors[high] = MUL[by][literal_factors[high]]
            assert ordered_product(labels[t] for t in reversed(order)) == boundary_word
        final = [labels[t] for t in range(31)]
        assert order == self.section_order and before_late is not None
        totals, factors = braid(family_products(before_late), self.late)
        for family, factor in zip(FAMILIES, factors, strict=True):
            assert all(late_factors[t] == factor for t in family)
        assert totals == family_products(final)
        seams = [i for i in range(31) if final[i] != initial[i]]
        assert literal_relators(self.marked, initial, cups) == (seams, literal_factors)
        return before_late, seams, literal_factors, factors

    def forward(self, i, state, q):
        a, b, c, d, steps = self.effect(i, state.root, q, state.holes)
        new_w = MUL[MUL[d][state.w]][INV[c]]
        if AD[d][a] != AD[new_w][b]:
            return None
        first, second = (AD[c][color] for color in state.products)
        return Cut(q, new_w, MUL[c][state.m],
                   tuple(AD[by][old] for by, old in zip(steps, state.holes, strict=True)),
                   tuple(MUL[by][old] for by, old in zip(steps, state.longitudes, strict=True)),
                   (first, MUL[b][second]))

    def reverse(self, i, end):
        for p, y in product(ROOTS, Y_COLORS):
            holes = (X, y)
            a, b, c, d, steps = self.effect(i, p, end.root, holes)
            if AD[steps[1]][y] != end.holes[1] or AD[d][a] != AD[end.w][b]:
                continue
            previous = Cut(
                p, MUL[MUL[INV[d]][end.w]][c], MUL[INV[c]][end.m], holes,
                tuple(MUL[INV[by]][old] for by, old in zip(steps, end.longitudes, strict=True)),
                (AD[INV[c]][end.products[0]], AD[INV[c]][MUL[INV[b]][end.products[1]]]),
            )
            assert self.forward(i, previous, end.root) == end
            yield previous


def literal_relators(marked, initial, cups):
    values = [0, *initial, cups[0]]
    remaining_cups = iter(cups[1:])

    def term(letter):
        return values[letter] if letter > 0 else INV[values[-letter]]

    relations = marked['movie_relators']
    for relator in relations:
        if len(relator) == 4:
            target, by, old, _ = relator
            while len(values) < -target:
                assert marked['generator_names'][len(values)-1] == 'cup R/B'
                values.append(next(remaining_cups))
            assert len(values) == -target
            values.append(AD[term(by)][term(old)])
    assert len(values) == len(marked['generator_names']) + 1 == 16282
    assert len(relations) == 16281
    assert all(ordered_product(map(term, r)) == 0 for r in relations[:-31])
    seams = [i for i, r in enumerate(relations[-31:]) if ordered_product(map(term, r)) != 0]
    slopes = [ordered_product(map(term, r)) for r in marked['inverse_product_longitudes']]
    return seams, slopes


def endpoint_rows(movie, d1):
    inverse_late = [(high, low, -sign) for high, low, sign in reversed(movie.late)]
    rows = []
    for v in range(60):
        end = [X, Y, U, v]
        before, _ = braid(end, inverse_late)
        final, factors = braid(before, movie.late)
        assert final == end
        m = MUL[INV[factors[2]]][d1]
        rows.append({'V': v, 'D2': MUL[factors[3]][m], 'before': before,
                     'early_factors': [INV[f] for f in factors[:2]],
                     'M': m, 'normalized': [AD[INV[m]][b] for b in before[2:]]})
    return rows


def check_product_identification(movie):
    """Verify the literal local products on all fixed-seed family-two inputs."""
    assert [a for a in range(60) if all(MUL[a][b] == MUL[b][a] for b in range(60))] == [0]
    count = 0
    for i in range(4, 30):
        for p, q, y in product(ROOTS, (H,) if i == 29 else ROOTS, Y_COLORS):
            a, b, c, d, steps = movie.effect(i, p, q, (X, y))
            y_after = AD[steps[1]][y]
            virtual_d = MUL[INV[y_after]][y]
            assert c == MUL[q][INV[p]]
            assert d == (0 if i == 29 else virtual_d)
            assert MUL[virtual_d][a] == MUL[b][c]
            count += 1
    assert count == 120240
    return count


def check_controls(movie, controls):
    output = []
    for control in controls:
        d1, d2, closed_x, closed_y, fx, fy = control[:6]
        roots, initial = control[6:36], control[36:]
        rebuilt, cuts, guesses = movie.early(roots)
        assert rebuilt == initial
        before, seams, slopes, late = movie.literal(roots, initial)
        m, p, holes, longitudes, normalized = cuts[-1]
        assert family_products(before) == [*holes, *(AD[m][b] for b in normalized)]
        assert [MUL[late[k]][m] for k in (2, 3)] == [d1, d2]
        assert (0 not in seams, 1 not in seams) == (bool(closed_x), bool(closed_y))
        assert slopes == [fx, fy] == [MUL[by][old] for by, old in zip(late, longitudes)]
        output.append({'allowed_guess_sets': [sorted(g) for g in guesses],
                       'late_actual_guesses': [d1, d2], 'failed_seams': len(seams),
                       'slopes': slopes, 'terminal_P': p})
    assert [line['failed_seams'] for line in output] == [30, 4, 27]
    return output


def check_frontier(movie, receipt):
    root_prefix = list(map(int, receipt['frontier_root_prefix']))
    station, d1, d2, next_q = map(int, receipt['frontier_station'][::2])
    assert len(root_prefix) == station == 27 and d1 == 0 and d2 == 40 and next_q == H
    assert root_prefix[:4] == [H] * 4
    _, cuts, guesses = movie.early(root_prefix)
    assert d1 in guesses[0] and d2 in guesses[1]
    m, p, holes, longitudes, normalized = cuts[-1]
    assert [m, p, *holes, *longitudes, *normalized] == list(map(int, receipt['frontier_state'][-8:]))
    start = Cut(root_prefix[-1], MUL[MUL[p][d2]][INV[m]], m, holes,
                longitudes, tuple(AD[m][b] for b in normalized))
    m3, p3, *_ = cuts[2]
    boundary = {'P3': p3, 'M3': m3, 'W3_family1': MUL[MUL[p3][d1]][INV[m3]],
                'W3_family2': MUL[MUL[p3][d2]][INV[m3]]}
    endpoints = endpoint_rows(movie, d1)
    rows = [row for row in endpoints if row['D2'] == d2]
    forced_final_m = MUL[H][INV[root_prefix[1]]]
    matching_m = [row for row in endpoints if row['M'] == forced_final_m]
    assert [row['V'] for row in matching_m] == [18]
    assert matching_m[0]['D2'] == 20 and all(row['M'] != forced_final_m for row in rows)
    states = [(start, ())]
    forward_counts = []
    for i in range(27, 30):
        next_states = []
        for state, path in states:
            for q in ((H,) if i == 29 else ROOTS):
                nxt = movie.forward(i, state, q)
                if nxt is not None:
                    next_states.append((nxt, (*path, q)))
        forward_counts.append(len(next_states))
        states = next_states
    for state, path in states:
        initial, endcuts, allowed = movie.early([*root_prefix, *path])
        m, p, holes, longitudes, normalized = endcuts[-1]
        assert d1 in allowed[0] and d2 in allowed[1]
        assert state == Cut(H, MUL[MUL[p][d2]][INV[m]], m, holes,
                            longitudes, tuple(AD[m][b] for b in normalized))
        movie.literal([*root_prefix, *path], initial)
    for row in rows:
        x, y, first, second = row['before']
        assert x == X and y in Y_COLORS and AD[row['early_factors'][1]][Y] == y
        end_states = {Cut(H, w, row['M'], (x, y), tuple(row['early_factors']),
                          (first, second)) for w in range(60)}
        row['forward_matches'] = sum(state in end_states for state, _ in states)
        row['reverse_counts'] = []
        for i in range(29, 26, -1):
            end_states = {previous for end in end_states for previous in movie.reverse(i, end)}
            row['reverse_counts'].append(len(end_states))
        row['reverse_cut26_match'] = start in end_states
        assert row['reverse_cut26_match'] == bool(row['forward_matches'])
    return {'family_switch': boundary, 'frontier_W26': start.w, 'suffix_forward_counts': forward_counts,
            'forced_terminal_M': forced_final_m, 'joint_rows': rows,
            'endpoint_rows_with_forced_M': matching_m}


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument('receipt', type=Path, help='Original E70 bounded pilot stdout')
    marked, material, receipt, controls = read_inputs(args.parse_args().receipt)
    movie = Movie(marked, material)
    print(json.dumps({'controls': check_controls(movie, controls),
                      'frontier': check_frontier(movie, receipt),
                      'family_two_local_product_checks': check_product_identification(movie)}, indent=2))


if __name__ == '__main__':
    main()
