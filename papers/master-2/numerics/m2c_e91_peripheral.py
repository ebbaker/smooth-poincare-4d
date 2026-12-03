"""E91: Trace the framed knot longitude and audit the station-four sleeve.

Run from the repository root with python3 -B. Supply --unit-witness PATH for a
JSON record with an assignment field, or a raw list of 61 palette ranks.
"""

import argparse
from collections import defaultdict
from fractions import Fraction
from hashlib import sha256
from itertools import count
import json
from pathlib import Path
import subprocess
import sys

from m2c_e64_peripheral import inverse_text, presentation, reduce_text
from m2c_e80_replay import (IDENTITY, INDEX, PALETTE, chronological_lift, digest,
                            generated_group, inverse, one_line, order, word_image)


HERE = Path(__file__).resolve().parent
RESTORED = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
AMBIENT = '330cd7699be75f452d2fba048a85c6c27bb176733b61ffd4f72ffdf850cd9504'
PREFIX = [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
CROSSINGS = [['A', 'B', 1], ['B', 'A', 1]]
W4 = [1349, 1348]


def read_json(path):
    return json.loads(path.read_bytes())


def chart_audit():
    chart = read_json(HERE / 'm2c_b43_material.json')
    bands = chart['bands']
    band = bands[3]
    denominator = chart['xy_denominator']
    edges = len(band['vertices_xy']) - 1
    lower, upper = band['time_ends_over_256']
    assert (band['donor'], band['sign']) == (2, 1)
    assert (denominator, edges, lower, upper) == (32768, 183, 8, 9)
    assert band['foot_xy'] == [2052, 2048]
    assert band['vertices_xy'][:3] == [[0, -2 * denominator], [0, -denominator],
                                      [-denominator // 2, -denominator]]
    assert sum(old['sign'] for old in bands[:3]) == -1
    assert sum(old['sign'] for old in bands[3:]) == 0
    middle = (lower + Fraction(3, 2 * edges)) / 256
    assert middle == Fraction(977, 31232)
    return dict(station=4, donor=2, donor_sign=1, edge_count=edges,
                foot_grid=band['foot_xy'], midpage_time=str(middle), ordinary_framings=[0, 2, 0])


def prepare(movie):
    """Track all wires and the signed stem comparisons on oriented ports."""
    ports = count()
    initial = {track: next(ports) for track in range(31)}
    active = initial.copy()
    labels = {track: track + 1 for track in initial}
    names = [f'initial {track}' for track in initial]
    wires = defaultdict(list)
    crossings = []
    root = None

    def join(first, second):
        wires[first].append(second)
        wires[second].append(first)

    for event, first, second in movie:
        if event == 'cup':
            left, right = next(ports), next(ports)
            join(left, right)
            active[first], active[second] = left, right
            names.append(f'cup {first}/{second}')
            labels[first], labels[second] = -len(names), len(names)
            if root is None:
                assert (first, second, len(names)) == ('L', 'R', 32)
                root = (left, right)
        elif event == 'cap':
            join(active.pop(first), active.pop(second))
            del labels[first], labels[second]
        elif event == 'rename':
            active[second] = active.pop(first)
            labels[second] = labels.pop(first)
        else:
            assert event == 'crossings'
            for high, low, power in second:
                hi, ho, li, lo = (next(ports) for _ in range(4))
                join(active[high], hi)
                join(active[low], li)
                join(hi, ho)
                join(li, lo)
                active[high], active[low] = ho, lo
                crossings.append(((hi, ho), (li, lo), power, labels[low]))
                names.append(f'crossing {high}/{low}')
                labels[high] = len(names)
    for track, start in initial.items():
        join(active[track], start)
    assert all(len(adjacent) == 2 for adjacent in wires.values())

    # Start through the cup toward its upward root leg.
    start, current = root
    previous = start
    oriented = {}
    while True:
        edge = (previous, current)
        assert edge not in oriented
        oriented[edge] = len(oriented)
        if current == start:
            break
        (following,) = (vertex for vertex in wires[current] if vertex != previous)
        previous, current = current, following

    def direction(edge):
        return int(edge in oriented) - int(edge[::-1] in oriented)

    read = []
    degree = 0
    for high, low, power, label in crossings:
        sign = direction(high)
        if sign:
            walk_edge = high if sign > 0 else high[::-1]
            read.append((oriented[walk_edge], -sign * power * label))
            degree -= sign * power * direction(low)
    blackboard = [letter for _, letter in sorted(read)]

    relators, fillings, meridian, refilling = presentation(movie, range(31))
    marked = dict(initial_holes=[1, 2], root_meridian=meridian, generator_names=names,
                  movie_relators=relators, inverse_product_longitudes=fillings, movie=movie)
    assert meridian == 32
    correction = [meridian if degree < 0 else -meridian] * abs(degree)
    longitude = correction + blackboard
    tape = ''.join(refilling[g] if g > 0 else inverse_text(refilling[-g]) for g in longitude)
    assert len(tape) == 1687 and sha256(tape.encode()).hexdigest() == AMBIENT
    assert reduce_text(tape) == 'y'
    info = dict(marked_sha256=digest(marked), blackboard_length=len(blackboard),
                blackboard_meridian_degree=degree, framed_length=len(longitude),
                framed_sha256=digest(longitude), filled_longitude='y',
                filling_lengths=list(map(len, fillings)), filling_word_sha256=list(map(digest, fillings)))
    return marked, longitude, info


def audit(marked, longitude, assignment, unit_twist):
    assert len(assignment) == 61
    colors = [PALETTE[index] for index in assignment]
    values = chronological_lift(marked, colors[:30], colors[30:])
    relations = marked['movie_relators'] + marked['inverse_product_longitudes']
    assert all(word_image(row, values) == IDENTITY for row in relations)
    meridian = values[32]
    framed = word_image(longitude, values)
    assert word_image([32] + longitude, values) == word_image(longitude + [32], values)
    axis = word_image(W4, values)
    image_order = len(generated_group(set(values.values())))
    partner = next((index for index, value in values.items()
                    if len(generated_group([meridian, value])) == image_order), None)
    drilling_meridian = inverse(axis) if unit_twist else IDENTITY
    return dict(seed=[assignment[0], *assignment[30:32]], relators=len(relations),
                indexed_lift_sha256=digest([INDEX[values[i]] for i in range(1, len(values) + 1)]),
                image_order=image_order, meridian_partner_generator=partner,
                knot_meridian=one_line(meridian),
                knot_meridian_order=order(meridian), knot_longitude=one_line(framed),
                knot_longitude_order=order(framed),
                drilling_meridian=one_line(drilling_meridian), drilling_longitude=one_line(axis),
                drilling_longitude_rank=INDEX[axis], drilling_longitude_order=order(axis),
                integer_filling_residue=int(unit_twist) % order(axis))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--unit-witness', type=Path, action='append', default=[])
    args = parser.parse_args()
    raw = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export'])
    source = json.loads(raw)['marked']
    restored = prepare(source['movie'])
    assert restored[0] == source and restored[2]['marked_sha256'] == RESTORED

    twist_movie = []
    for event, name, moves in source['movie']:
        if event == 'crossings' and name == 'station 4':
            assert moves[:3] == PREFIX
            moves = moves[:3] + CROSSINGS + moves[3:]
        twist_movie.append([event, name, moves])
    twisted = prepare(twist_movie)
    relators = twisted[0]['movie_relators']
    insertion = next(i for i, row in enumerate(relators) if row[0] == -1350)
    assert relators[insertion:insertion+2] == [[-1350, 1349, 1348, -1349], [-1351, 1350, 1349, -1350]]
    assert [result[2]['blackboard_meridian_degree'] for result in (restored, twisted)] == [-28, -26]

    prior = read_json(HERE / 'm2c_b46_two_lifts.json')
    station_one = read_json(HERE / 'm2c_b48_twist.json')['followup'][-1]
    original_audits = [audit(*restored[:2], record['assignment'], unit_twist=False)
                       for record in (prior, prior['independent_lift'], station_one)]
    assert [record['drilling_longitude_order'] for record in original_audits] == [5, 5, 3]
    unit_audits = []
    for path in args.unit_witness:
        assignment = read_json(path)
        if isinstance(assignment, dict):
            if 'search' in assignment:
                assignment = assignment['search'][-1]
            assignment = assignment['assignment']
        unit_audits.append(audit(*twisted[:2], assignment, unit_twist=True))
    print(json.dumps(dict(chart=chart_audit(), restoration=restored[2], unit_twist=twisted[2],
                          restored_restrictions=original_audits, unit_restrictions=unit_audits), indent=2))


if __name__ == '__main__':
    main()
