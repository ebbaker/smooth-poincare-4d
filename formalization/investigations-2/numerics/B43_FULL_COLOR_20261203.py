"""A5 colors of the frozen outgoing B43 relations with one exceptional cup.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
This exact finite computation keeps the full closure and filling relations.
For each position from 1 through 28, the search varies its right-going cup
color through the class of meridian 32 and fixes the other right-going cup
colors to that meridian. The added cups have inverse raw generator signs.
NumPy batches integer lookups.
"""

import argparse
from functools import cache
from hashlib import sha256
from itertools import product
import json

import numpy as np

from B43_FULL_EXTERIOR_20261203 import (
    LEFT, LOWER, RIGHT, UPPER, read_charts, replay,
)
from m2c_b43_saddle import a5_tables


class ColorTables:
    def __init__(self):
        self.elements, mult, inv, conj, self.representatives = a5_tables()
        self.mult = np.array(mult, dtype=np.uint8)
        self.inv = np.array(inv, dtype=np.uint8)
        self.conj = np.array(conj, dtype=np.uint8)

    def word(self, word, values):
        result = 0
        for letter in word:
            by = values[abs(letter)]
            result = self.mult[result, self.inv[by] if letter < 0 else by]
        return result

    def conjugacy_class(self, h):
        return sorted(set(map(int, self.conj[:, h])))

    @cache
    def hole_orbits(self, h):
        """Conjugate both holes by the centralizer of the fixed root color."""
        centralizer = np.flatnonzero(self.conj[:, h] == h)
        unused = set(product(range(60), repeat=2))
        rows = []
        while unused:
            x, y = min(unused)
            orbit = set(zip(map(int, self.conj[centralizer, x]), map(int, self.conj[centralizer, y])))
            unused.difference_update(orbit)
            rows.append((x, y, len(orbit)))
        assert sum(row[2] for row in rows) == 3600
        return rows

    def cap_color(self, row, x, y, h):
        letters = {'x': 1, 'X': -1, 'y': 2, 'Y': -2}
        by = self.word([letters[key] for key in row['basing']], {1: x, 2: y})
        oriented_root = h if row['sign'] > 0 else self.inv[h]
        return self.conj[self.inv[by], oriented_root]

    def station(self, events, x, y, h, previous, fresh):
        # The checked event order never uses a donor as the low strand.
        # Each donor label therefore remains a conjugate of its own input
        # by a word in the six known strand labels. This straight-line
        # evaluation avoids expanding those free words.
        colors = {0: x, 1: y, LEFT: self.inv[h], RIGHT: fresh,
                  LOWER: previous, UPPER: self.inv[fresh]}
        factors = [0] * 31
        for high, low, power in events:
            by = colors[low] if power > 0 else self.inv[colors[low]]
            if isinstance(high, int):
                factors[high] = self.mult[by, factors[high]]
            if high in colors:
                colors[high] = self.conj[by, colors[high]]
        return {0: factors[0], 1: factors[1], LOWER: colors[LOWER], UPPER: colors[UPPER]}, factors

    def raw_test(self, presentation, initial, cups):
        next_cup = iter(cups)
        gens = [0]
        for name in presentation.names:
            if name.startswith('initial '):
                gens.append(int(initial[len(gens) - 1]))
            elif name.startswith('cup '):
                gens.append(int(next(next_cup)))
            else:
                gens.append(None)
        assert next(next_cup, None) is None
        assert gens[32] == cups[0]

        def term(letter):
            g = gens[abs(letter)]
            return int(self.inv[g]) if letter < 0 else g

        def word_value(relation):
            value = 0
            for letter in relation:
                value = int(self.mult[value, term(letter)])
            return value

        caps = []
        closure = []
        for i, relation in enumerate(presentation.relators):
            if len(relation) == 4:
                assert relation[0] < 0
                gens[-relation[0]] = word_value(relation[1:])
                assert word_value(relation) == 0
            elif i < len(presentation.relators) - 31:
                caps.append(word_value(relation) == 0)
            else:
                closure.append(word_value(relation) == 0)
        assert len(caps) == 30 and len(closure) == 31 and None not in gens
        return all(caps), closure, [word_value(word) == 0 for word in presentation.fillings]

    def enumerate_one_exception(self, presentation, bands, stations, braid, h, exceptional):
        orbit = self.conjugacy_class(h)
        assert int(self.inv[h]) in orbit
        rows = [(x, y, count, e) for x, y, count in self.hole_orbits(h) for e in orbit]
        x, y, weights, alternate = np.array(rows, dtype=np.uint8).T
        first, second = exceptional, exceptional + 1

        change1, by1 = self.station(stations[0], x, y, h, h, alternate)
        x1, y1 = self.conj[change1[0], x], self.conj[change1[1], y]
        change2, by2 = self.station(stations[1], x1, y1, h, alternate, h)
        x2, y2 = self.conj[change2[0], x1], self.conj[change2[1], y1]
        fills = [self.mult[change2[hole], change1[hole]] for hole in (0, 1)]

        # The equal-cup stations specialize as checked by replay(). Undo
        # the exceptional-station conjugators to solve each donor cap.
        initial = [x, y]
        late = [x2, y2]
        for row in bands:
            station = row['station']
            track = station + 1
            incoming, outgoing = (UPPER, LOWER) if row['sign'] > 0 else (LOWER, UPPER)
            if station < first:
                start = self.cap_color(row, x, y, h)
                end = self.conj[by2[track], self.conj[by1[track], start]]
            elif station == first:
                start = self.conj[self.inv[by1[track]], self.inv[change1[incoming]]]
                end = self.conj[by2[track], change1[outgoing]]
            elif station == second:
                before_second = self.conj[self.inv[by2[track]], self.inv[change2[incoming]]]
                start = self.conj[self.inv[by1[track]], before_second]
                end = change2[outgoing]
            else:
                end = self.cap_color(row, x2, y2, h)
                before_second = self.conj[self.inv[by2[track]], end]
                start = self.conj[self.inv[by1[track]], before_second]
            initial.append(np.broadcast_to(start, x.shape))
            late.append(np.broadcast_to(end, x.shape))

        for high, low, power in braid:
            by = late[low] if power > 0 else self.inv[late[low]]
            late[high] = self.conj[by, late[high]]
            if high in (0, 1):
                fills[high] = self.mult[by, fills[high]]

        match = [a == b for a, b in zip(initial, late)]
        closed = np.logical_and.reduce(match)
        filled = [value == 0 for value in fills]
        equal = alternate == h
        candidates = np.flatnonzero(closed & filled[0] & filled[1])
        probes = set(np.flatnonzero(closed & equal)[:1].tolist())
        for mask in (equal, ~equal):
            sample = np.flatnonzero(mask)
            if sample.size:
                probes.add(int(sample[len(sample) // 2]))
        for i in sorted(probes):
            cups = [h] + [int(self.inv[h])] * 29
            cups[exceptional] = int(self.inv[alternate[i]])
            expected = True, [bool(row[i]) for row in match], [bool(row[i]) for row in filled]
            actual = self.raw_test(presentation, [row[i] for row in initial], cups)
            assert actual == expected, (h, i, actual, expected)
        divergent = {}
        centralizer = np.flatnonzero(self.conj[:, h] == h)
        for i in np.flatnonzero(closed & ~equal):
            for g in centralizer:
                labels = tuple(int(self.conj[g, row[i]]) for row in initial)
                new_root = int(self.conj[g, alternate[i]])
                expected = True, [True] * 31, [bool(row[i]) for row in filled]
                assert divergent.setdefault((labels, new_root), expected) == expected
        assert len(divergent) == weights[closed & ~equal].sum()
        for (labels, new_root), expected in divergent.items():
            cups = [h] + [int(self.inv[h])] * 29
            cups[exceptional] = int(self.inv[new_root])
            assert self.raw_test(presentation, labels, cups) == expected

        def counts(mask):
            return {'cap_consistent': int(weights[mask].sum()),
                    'closed': int(weights[mask & closed].sum()),
                    'closed_and_x_filled': int(weights[mask & closed & filled[0]].sum()),
                    'closed_and_y_filled': int(weights[mask & closed & filled[1]].sum()),
                    'closed_and_both_filled': int(weights[mask & closed & filled[0] & filled[1]].sum())}

        out = {'meridian': self.elements[h], 'free_cup': exceptional,
               'equal_cup': counts(equal), 'different_cup': counts(~equal),
               'raw_relator_probes': len(probes),
               'divergent_closed_raw_checks': len(divergent)}
        if h and len(candidates):
            i = int(candidates[0])
            out['witness'] = {'initial': [self.elements[row[i]] for row in initial],
                              'exceptional_cup': self.elements[alternate[i]]}
        return out


def main():
    positions = range(1, 29)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cup', type=int, choices=positions, action='append',
                        help='run only this exceptional cup, repeatable')
    args = parser.parse_args()
    presentation, _, _, movies = replay()
    assert presentation.meridian == 32 and len(presentation.names) == 16281
    assert len(presentation.relators) == 16281 and list(map(len, presentation.fillings)) == [1494, 193]
    rows = read_charts()['bands']
    runs = {entry[1]: entry[2] for entry in movies if entry[0] == 'crossings'}
    known_tracks = {0, 1, LEFT, RIGHT, LOWER, UPPER}
    assert all(low in known_tracks and high not in (LEFT, RIGHT)
               for station in range(1, 30)
               for high, low, _ in runs[f'station {station}'])
    late_braid = [crossing for slot in range(1, 8) for crossing in runs[f'slot {slot}']]
    table = ColorTables()
    records = []
    for cup in positions if args.cup is None else sorted(set(args.cup)):
        stations = [runs[f'station {j}'] for j in (cup, cup + 1)]
        case = [table.enumerate_one_exception(presentation, rows, stations, late_braid, h, cup)
                for h in table.representatives]
        assert [row['equal_cup']['closed'] for row in case] == [3600, 9, 20, 25, 25]
        assert [row['equal_cup']['closed_and_both_filled'] for row in case] == [3600, 0, 0, 0, 0]
        records.extend(case)
    payload = [presentation.meridian, presentation.relators, presentation.fillings]
    digest = sha256(json.dumps(payload, separators=(',', ':')).encode()).hexdigest()
    assert digest == '9c280fa7f6d787e5cba8a0374661fe5e736e229747468334c684ad711b3aafdb'
    print(json.dumps({'presentation_sha256': digest, 'records': records}, indent=2))


if __name__ == '__main__':
    main()
