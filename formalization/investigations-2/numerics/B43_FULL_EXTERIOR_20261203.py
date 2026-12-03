"""Exact annular bridge movie and peripheral presentation for frozen B43."""

import argparse
from collections import Counter
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[3]
MASTER = ROOT / 'papers/master-2/numerics'
sys.path.insert(0, str(MASTER))
from m2c_b43_saddle import braid, read_charts  # Reuse only the late geometric braid.

HOLES = (0, 1)
LEFT, RIGHT, LOWER, UPPER = 'L', 'R', 'A', 'B'


def ordered(points):
    order = sorted(points, key=lambda track: points[track][0])
    assert len({x for x, y in points.values()}) == len(points)
    return order


def station_crossings(row, fixed, width, denominator):
    """Crossings on the interior strip edges, using 0<=H<=1 as the clock."""
    vertices = [tuple(Fraction(v, denominator) for v in p)
                for p in row['vertices_xy']]
    assert len(vertices) >= 4
    assert vertices[0][0] == vertices[1][0] == 0
    assert vertices[-1][0] == vertices[-2][0] == fixed[row['station'] + 1][0]
    rails = {LOWER: -width, UPPER: width}

    def section(x, y):
        return {**fixed, **{track: (x + offset, y) for track, offset in rails.items()}}

    order = ordered(section(*vertices[1]))
    all_events = []
    for start, end in zip(vertices[1:-2], vertices[2:-1]):
        x0, y0 = start
        dx, dy = end[0] - x0, end[1] - y0
        events = []
        if dx:
            for rail, offset in rails.items():
                for track, (x, y) in fixed.items():
                    phase = (x - x0 - offset) / dx
                    if not 0 < phase < 1:
                        continue
                    height = y0 + dy * phase - y
                    assert height
                    high, low = (rail, track) if height > 0 else (track, rail)
                    power = 1 if (dx > 0) == (height > 0) else -1
                    events.append((phase, x, high, low, power))
        events.sort(key=lambda event: event[:2])
        assert len({event[:2] for event in events}) == len(events)
        for _, _, high, low, power in events:
            a, b = order.index(high), order.index(low)
            assert abs(a - b) == 1 and (a < b) == (power > 0)
            order[a], order[b] = order[b], order[a]
            all_events.append((high, low, power))
        assert order == ordered(section(*end))
    return all_events


def movie(charts):
    rows = charts['bands']
    denominator = charts['xy_denominator']
    width = Fraction(2) ** charts['ribbon_halfwidth_power_of_two']
    sections = {0: (Fraction(-1), Fraction(0)), 1: (Fraction(1), Fraction(0))}
    sections.update({row['station'] + 1: tuple(Fraction(v, denominator)
                                              for v in row['foot_xy'])
                     for row in rows})
    for x, y in sections.values():
        assert y > -1 and abs(x) > width
        assert abs(x + Fraction(1, 16)) > width
    assert min(abs(p[0] - q[0]) for i, p in sections.items()
               for j, q in sections.items() if i < j) > 2 * width
    fixed = {**sections, LEFT: (Fraction(-1, 16), Fraction(-2)),
             RIGHT: (Fraction(0), Fraction(-2))}
    yield ('cup', LEFT, RIGHT)
    for row in rows:
        track = row['station'] + 1
        yield ('rename', RIGHT, LOWER)
        yield ('cup', RIGHT, UPPER)
        events = station_crossings(row, fixed, width, denominator)
        yield ('crossings', f"station {row['station']}", events)
        incoming, outgoing = (UPPER, LOWER) if row['sign'] > 0 else (LOWER, UPPER)
        yield ('cap', track, incoming)
        yield ('rename', outgoing, track)
    yield ('cap', LEFT, RIGHT)
    for slot, events in enumerate(braid(charts), 1):
        yield ('crossings', f'slot {slot}', events)


class Presentation:
    def __init__(self, tracks):
        self.names = []
        self.relators = []
        self.current = {track: self.generator(f'initial {track}') for track in tracks}
        self.initial = self.current.copy()
        self.hole_conjugators = {track: [] for track in HOLES}
        self.meridian = None

    def generator(self, name):
        self.names.append(name)
        return len(self.names)

    def cup(self, first, second):
        assert first not in self.current and second not in self.current
        g = self.generator(f'cup {first}/{second}')
        if self.meridian is None:
            self.meridian = g
        self.current[first], self.current[second] = -g, g

    def cap(self, first, second):
        self.relators.append([self.current.pop(first), self.current.pop(second)])

    def rename(self, old, new):
        assert new not in self.current
        self.current[new] = self.current.pop(old)

    def crossing(self, high, low, power):
        old = self.current[high]
        by = power * self.current[low]
        new = self.generator(f'crossing {high}/{low}')
        self.relators.append([-new, by, old, -by])
        self.current[high] = new
        if high in HOLES:
            self.hole_conjugators[high].append(by)

    def finish(self):
        assert self.current.keys() == self.initial.keys()
        self.relators.extend([-g, self.current[track]] for track, g in self.initial.items())
        self.fillings = [list(reversed(self.hole_conjugators[track])) for track in HOLES]
        # Filling K must recover the ambient free group, by elementary assignments.
        zeros = {abs(self.initial[track]) for track in self.initial if track not in HOLES}
        zeros.update(index for index, name in enumerate(self.names, 1)
                     if name.startswith('cup'))
        for relation in self.relators:
            if len(relation) == 4:
                if abs(relation[2]) in zeros:
                    zeros.add(abs(relation[0]))
        assert self.meridian in zeros
        control = [self.initial[0], self.initial[1]]
        images = {g: [g] for g in control}
        images.update({g: [] for g in zeros})
        for relation in self.relators:
            if len(relation) == 4:
                assert abs(relation[1]) in images and abs(relation[2]) in images
                images[abs(relation[0])] = evaluate(relation[1:], images)
        assert len(images) == len(self.names)
        assert all(not evaluate(relation, images) for relation in self.relators + self.fillings)


def evaluate(word, images):
    result = []
    for letter in word:
        image = images[abs(letter)]
        if letter < 0:
            image = (-g for g in reversed(image))
        for g in image:
            if result and result[-1] == -g:
                result.pop()
            else:
                result.append(g)
    return result


def inverse(word):
    return [-letter for letter in reversed(word)]


def compare_saddle(charts, crossing_runs):
    """Specialize every root label to h and compare the resulting band relations."""
    letters = {'x': 1, 'X': -1, 'y': 2, 'Y': -2}
    h = 3
    initial = {0: [1], 1: [2], **{track: [track + 2] for track in range(2, 31)}}
    names = {generator: [generator] for generator in range(1, 33)}
    for row, events in zip(charts['bands'], crossing_runs):
        target = row['station'] + 1
        current = {**initial, LEFT: [-h], RIGHT: [h], LOWER: [h], UPPER: [-h]}
        conjugators = {0: [], 1: [], target: []}
        for high, low, power in events:
            by = current[low] if power > 0 else inverse(current[low])
            current[high] = evaluate(by + current[high] + inverse(by), names)
            if high in conjugators:
                conjugators[high] = evaluate(by + conjugators[high], names)
        base = [letters[letter] for letter in row['basing']]
        c = evaluate(inverse(base) + [h] + base, names)
        expected = c if row['sign'] > 0 else inverse(c)
        incoming, outgoing = (UPPER, LOWER) if row['sign'] > 0 else (LOWER, UPPER)
        assert not conjugators[0] and not conjugators[1]
        assert conjugators[target] == c
        assert current[target] == evaluate(c + initial[target] + inverse(c), names)
        assert current[incoming] == inverse(expected) and current[outgoing] == expected
        assert current[LEFT] == [-h] and current[RIGHT] == [h]
        assert all(current[track] == value for track, value in initial.items() if track != target)


class PlanarDiagram:
    def __init__(self, tracks):
        self.parents = []
        self.crossings = []
        self.current = {track: self.edge() for track in tracks}
        self.initial = self.current.copy()

    def edge(self):
        edge = len(self.parents)
        self.parents.append(edge)
        return edge

    def root(self, edge):
        while self.parents[edge] != edge:
            edge = self.parents[edge]
        return edge

    def join(self, edge, other):
        self.parents[self.root(other)] = self.root(edge)

    def cup(self, first, second):
        self.current[first] = self.current[second] = self.edge()

    def cap(self, first, second):
        self.join(self.current.pop(first), self.current.pop(second))

    def rename(self, old, new):
        self.current[new] = self.current.pop(old)

    def crossing(self, high, low, power):
        hi, lo = self.current[high], self.current[low]
        ho, out = self.edge(), self.edge()
        self.current[high], self.current[low] = ho, out
        self.crossings.append((hi, lo, ho, out) if power > 0 else (hi, out, ho, lo))

    def finish(self):
        for track in self.initial:
            self.join(self.initial[track], self.current[track])
        labels = {}
        self.pd = [[labels.setdefault(self.root(edge), len(labels)) for edge in row]
                   for row in self.crossings]
        assert set(Counter(edge for row in self.pd for edge in row).values()) == {2}
        self.hole_edge_labels = [labels[self.root(self.initial[track])] for track in HOLES]


def replay():
    charts = read_charts()
    tracks = range(2 + len(charts['bands']))
    group = Presentation(tracks)
    diagram = PlanarDiagram(tracks)
    crossing_counts = {}
    movies = list(movie(charts))
    for kind, *arguments in movies:
        if kind == 'crossings':
            label, events = arguments
            crossing_counts[label] = len(events)
            for high, low, power in events:
                group.crossing(high, low, power)
                diagram.crossing(high, low, power)
        else:
            getattr(group, kind)(*arguments)
            getattr(diagram, kind)(*arguments)
    group.finish()
    diagram.finish()
    crossing_runs = [entry[2] for entry in movies if entry[0] == 'crossings']
    compare_saddle(charts, crossing_runs[:len(charts['bands'])])
    return group, diagram, crossing_counts, movies


def snappy_diagnostic(diagram):
    """Optional package check of peripheral component indices and filling homology."""
    from importlib.metadata import version

    import snappy  # Registers the Spherogram exterior constructor.
    from spherogram import Link

    link = Link(diagram.pd, check_planarity=False)
    assert len(link.link_components) == 3
    holes = []
    for edge in diagram.hole_edge_labels:
        component, = {link.crossings[i].strand_components[j]
                      for i, row in enumerate(diagram.pd) for j, mark in enumerate(row)
                      if mark == edge}
        holes.append(component)
    knot, = set(range(3)).difference(holes)
    linking = link.linking_matrix()
    assert linking[holes[0]][knot] == linking[holes[0]][holes[1]] == 0
    assert abs(linking[holes[1]][knot]) == 1
    # Basic moves only delete crossings. A surviving crossing object and
    # opposite-pair parity keep the same physical branch after reorientation.
    before = {(crossing, side): crossing.strand_components[side]
              for crossing in link.crossings for side in (0, 1)}
    link.simplify('basic')
    recovered = {index: set() for index in range(3)}
    for crossing in link.crossings:
        for side in (0, 1):
            recovered[before[crossing, side]].add(crossing.strand_components[side])
    transported = {}
    for original, candidates in recovered.items():
        current, = candidates
        transported[original] = current
    assert set(transported.values()) == set(range(3))
    final_linking = link.linking_matrix()
    assert [[final_linking[transported[i]][transported[j]] for j in range(3)]
            for i in range(3)] == linking
    holes = [transported[i] for i in holes]
    knot = transported[knot]
    exterior = link.exterior()
    assert exterior.num_cusps() == 3
    unfilled_homology = str(exterior.homology())
    for index in holes:
        exterior.dehn_fill((0, 1), index)
    return {'versions': {'snappy': snappy.__version__, 'spherogram': version('spherogram')},
            'hole_cusp_indices': holes, 'knot_cusp_index': knot,
            'component_transport': transported, 'original_linking_matrix': linking,
            'basic_crossings': len(link.crossings),
            'tetrahedra_with_fillings': exterior.num_tetrahedra(),
            'unfilled_homology': unfilled_homology, 'filled_homology': str(exterior.homology()),
            'filled_numerical_solution_type': exterior.solution_type()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', action='store_true', help='include the full input PD and relators')
    parser.add_argument('--snappy-diagnostic', action='store_true', help='run a finite package check')
    args = parser.parse_args()
    group, diagram, counts, _ = replay()
    digest = hashlib.sha256(json.dumps(diagram.pd, separators=(',', ':')).encode()).hexdigest()
    result = {'counts': counts, 'crossings': sum(counts.values()),
              'generators': len(group.names), 'closure_and_movie_relators': len(group.relators),
              'filling_relator_lengths': list(map(len, group.fillings)),
              'positive_K_meridian': group.meridian, 'PD_sha256': digest,
              'hole_edge_labels': diagram.hole_edge_labels,
              'stations_compared_with_equal_root_specialization': 29}
    if args.export:
        result.update({'generator_names': group.names, 'relators': group.relators,
                       'inverse_filling_longitudes': group.fillings, 'PD': diagram.pd})
    if args.snappy_diagnostic:
        result['auxiliary_diagnostic'] = snappy_diagnostic(diagram)
    print(json.dumps(result, indent=None if args.export else 2))


if __name__ == '__main__':
    main()
