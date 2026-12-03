"""E82 literal station-one splice and two saved B46 lifts, 3 December 2026."""

import argparse
from fractions import Fraction
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import subprocess
import sys

from m2c_e64_peripheral import diagram_and_tape, presentation as peripheral_presentation, reduce_text


HERE = Path(__file__).resolve().parent
MATERIAL_SHA = '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
FREEZE_SHA = '38dbe870b90396f46b76b1a99b794e5a593a3ce82e551269205f12e8eb0eb4f9'
LIFTS_SHA = '3e1eb0a161cb341a21f5461a8194302de4013a9482d915fdd1de5679dcc86422'
IDENTITY = tuple(range(5))
PALETTE = [p for p in permutations(IDENTITY)
           if sum(p[i] > p[j] for i in IDENTITY for j in range(i + 1, 5)) % 2 == 0]
RANK = {p: i for i, p in enumerate(PALETTE)}


def digest(value):
    return sha256(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def read_fixed(name, expected):
    raw = (HERE / name).read_bytes()
    assert sha256(raw).hexdigest() == expected, name
    return json.loads(raw)


def locate_splice(freeze, charts, movie):
    """Recover the three old events before the selected crossing-free interval."""
    assert freeze['station'] == freeze['edge_zero_based'] == 1
    band = charts['bands'][0]
    den = charts['xy_denominator']
    assert len(band['vertices_xy']) - 1 == freeze['edge_count'] == 159
    assert band['time_ends_over_256'] == [2, 3]
    assert band['station'] == band['donor'] == 1 and band['sign'] == -1
    vertices = [tuple(Fraction(v, den) for v in p) for p in band['vertices_xy']]
    start, end = vertices[1:3]
    assert [list(start), list(end)] == freeze['center_segment_xy']
    assert start == (0, -1) and end == (-Fraction(1, 2), -1)
    first, last = map(Fraction, freeze['edge_parameter_interval'])
    assert first == 1 - last and first < Fraction(1, 2)
    # With H(z)=1/(1+exp(1/z-1/(1-z))), |the exponent| < 1/2
    # here, and exp(q) < 1/(1-q) < 2 for 0<q<1/2.
    assert 0 < 1 / first - 1 / (1 - first) < Fraction(1, 2)
    fixed = {0: (-1, 0), 1: (1, 0), 'L': (-Fraction(1, 16), -2), 'R': (0, -2)}
    fixed.update({r['station'] + 1: tuple(Fraction(v, den) for v in r['foot_xy'])
                  for r in charts['bands']})
    x_min, x_max = -Fraction(1, 3) - Fraction(1, 4096), -Fraction(1, 6) + Fraction(1, 4096)
    assert all(not x_min <= position[0] <= x_max for position in fixed.values())
    assert fixed[0][0] < x_min < x_max < fixed['L'][0]
    width = Fraction(2) ** charts['ribbon_halfwidth_power_of_two']
    assert freeze['old_halfwidth'] == '2^-64' and width == Fraction(2) ** -64
    before = []
    for rail, offset in [('A', -width), ('B', width)]:
        for track, (x, y) in fixed.items():
            phase = (x - start[0] - offset) / (end[0] - start[0])
            if 0 < phase < 1:
                assert phase < Fraction(1, 3) and y < start[1]
                before.append((phase, [rail, track, -1]))
    prefix = [event for _, event in sorted(before)]
    assert prefix == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    first_run = next(i for i, event in enumerate(movie) if event[:2] == ['crossings', 'station 1'])
    old_events = movie[first_run][2]
    assert old_events[:len(prefix)] == prefix
    assert old_events[len(prefix):len(prefix) + 2] == [[0, 'A', 1], [0, 'B', 1]]
    interval = [str((2 + (1 + z) / 159) / 256) for z in (first, last)]
    return first_run, len(prefix), interval


def doubled_braid(macro_braid):
    """Use linearly exchanging cores and increasing X at the middle tie."""
    def rail(lane, side):
        return side if lane == 1 else f'{side}{lane}'

    def returned(lane, side):
        return f'{side}{lane}r'

    events = []
    order = ['A', 'B']
    for lane in (2, 3):
        for side in ('A', 'B'):
            left, right = rail(lane, side), returned(lane, side)
            events.append(['cup', left, right])
            at = 2 * (lane - 1) + (side == 'B')
            order[at:at] = [left, right]
    bottom = order.copy()
    assert bottom == ['A', 'B', 'A2', 'B2', 'A3', 'B3', 'B3r', 'A3r', 'B2r', 'A2r']
    macro_orders = [bottom[:6]]
    for macro, signed_slot in enumerate(macro_braid, 1):
        at = 2 * (abs(signed_slot) - 1)
        a, b, c, d = order[at:at + 4]
        power = 1 if signed_slot > 0 else -1
        steps = []
        for left, right in [(b, c), (a, c), (b, d), (a, d)]:
            index = order.index(left)
            assert order[index + 1] == right
            high, low = (left, right) if power > 0 else (right, left)
            steps.append([high, low, power])
            order[index:index + 2] = [right, left]
        assert order[at:at + 4] == [c, d, a, b]
        events.append(['crossings', f'station 1 cable {macro}', steps])
        macro_orders.append(order[:6])
    for lane in (3, 2):
        for side in ('B', 'A'):
            right = returned(lane, side)
            index = order.index(right)
            left = order[index - 1]
            assert left.startswith(side) and not left.endswith('r')
            events.append(['cap', left, right])
            del order[index - 1:index + 1]
    assert order == ['A3', 'B3']
    events.extend([['rename', 'A3', 'A'], ['rename', 'B3', 'B']])
    return events, macro_orders


def replace_interval(movie, run, start, local):
    if not local:
        return movie
    label, events = movie[run][1:]
    return (movie[:run] + [['crossings', label + ' before splice', events[:start]]]
            + local + [['crossings', label + ' after splice', events[start:]]] + movie[run + 1:])


def presentation(movie, track_count):
    names = [f'initial {i}' for i in range(track_count)]
    initial = dict(enumerate(range(1, track_count + 1)))
    active = initial.copy()
    relators, definitions, cups = [], [], []
    holes = [[], []]

    def fresh(name, recipe):
        names.append(name)
        definitions.append(recipe)
        return len(names)

    for kind, *args in movie:
        if kind == 'cup':
            left, right = args
            assert left not in active and right not in active
            g = fresh(f'cup {left}/{right}', None)
            cups.append(g)
            active[left], active[right] = -g, g
        elif kind == 'cap':
            relators.append([active.pop(track) for track in args])
        elif kind == 'rename':
            old, new = args
            assert new not in active
            active[new] = active.pop(old)
        else:
            assert kind == 'crossings'
            for high, low, power in args[1]:
                conjugator = power * active[low]
                definition = [conjugator, active[high], -conjugator]
                g = fresh(f'crossing {high}/{low}', definition)
                relators.append([-g, *definition])
                active[high] = g
                if high in (0, 1):
                    holes[high].append(conjugator)
    assert active.keys() == initial.keys()
    relators.extend([-g, active[track]] for track, g in initial.items())
    return ({'initial_holes': [1, 2], 'root_meridian': cups[0], 'generator_names': names,
             'movie_relators': relators, 'inverse_product_longitudes': [w[::-1] for w in holes],
             'movie': movie}, definitions, cups)


def inverse_word(word):
    return [-g for g in reversed(word)]


def reduce_under(word, values):
    reduced = []
    for letter in word:
        image = values[abs(letter)]
        for term in image if letter > 0 else inverse_word(image):
            if reduced and reduced[-1] == -term:
                reduced.pop()
            else:
                reduced.append(term)
    return reduced


def collapse(tied, recipes, old, first_new, local_count, splice, incoming, outgoing):
    a, b = incoming
    p = [b, a]
    cup_words = [[-a], [-b], p + [-a] + inverse_word(p), p + [-b] + inverse_word(p)]
    after = first_new + local_count
    values = {i: [i] for i in range(1, first_new)}
    values.update(zip(range(first_new, first_new + 4), cup_words, strict=True))
    for g in range(first_new + 4, after):
        values[g] = reduce_under(recipes[g - 32], values)
    for g in range(after, len(tied['generator_names']) + 1):
        values[g] = [g - local_count]
    assert [values[g] for g in outgoing] == [[a], [b]]
    tied_rows = tied['movie_relators']
    assert all(not reduce_under(row, values) for row in tied_rows[splice:splice + local_count])
    old_values = {i: [i] for i in range(1, len(old['generator_names']) + 1)}
    for new_row, old_row in zip(tied_rows[:splice] + tied_rows[splice + local_count:],
                                old['movie_relators'], strict=True):
        assert reduce_under(new_row, values) == reduce_under(old_row, old_values)
    for new_slope, old_slope in zip(tied['inverse_product_longitudes'],
                                    old['inverse_product_longitudes'], strict=True):
        assert reduce_under(new_slope, values) == reduce_under(old_slope, old_values)
    assert values[32] == [32]
    assert set(old_values) <= {word[0] for word in values.values() if len(word) == 1}
    return cup_words, values


def product(p, q):
    return tuple(p[i] for i in q)


def inverse_perm(p):
    return tuple(p.index(i) for i in IDENTITY)


def perm_word(word, values):
    result = IDENTITY
    for letter in word:
        color = values[abs(letter)]
        result = product(result, color if letter > 0 else inverse_perm(color))
    return result


def lift(marked, definitions, cups, assignment, local_words):
    roots = iter(PALETTE[i] for i in assignment[:30])
    values = {g: PALETTE[i] for g, i in enumerate(assignment[30:], 1)}
    assert len(assignment) == 61 and sorted(values) == list(range(1, 32))
    for g, word in enumerate(definitions, 32):
        if word is not None:
            values[g] = perm_word(word, values)
        elif g in local_words:
            values[g] = perm_word(local_words[g], values)
        else:
            assert g in cups
            value = next(roots)
            values[g] = value if g == 32 else inverse_perm(value)
    assert next(roots, None) is None
    assert all(perm_word(word, values) == IDENTITY for word in marked['movie_relators'])
    filled = [RANK[perm_word(word, values)] for word in marked['inverse_product_longitudes']]
    assert filled == [0, 0]
    image = {IDENTITY}
    pending = [IDENTITY]
    # These two old values are observed to generate the whole image.
    while pending:
        current = pending.pop()
        for g in (32, 4):
            candidate = product(current, values[g])
            if candidate not in image:
                image.add(candidate)
                pending.append(candidate)
    assert image == set(PALETTE) and values[32] == (0, 1, 3, 4, 2)
    report = {'assignment_sha256': digest(assignment), 'lift_sha256': digest(list(map(RANK.get, values.values()))),
              'movie_relators': len(marked['movie_relators']), 'failed_movie_relators': 0,
              'hole_values': filled, 'image_size': len(image), 'surjective_generators': [32, 4],
              'meridian_one_line': ''.join(map(str, values[32]))}
    return values, report


def stats(marked, cups, diagram):
    relators = marked['movie_relators']
    return {'marked_sha256': digest(marked), 'PD_sha256': digest(diagram[0]),
            'crossings': sum(len(word) == 4 for word in relators),
            'cups': len(cups), 'seam_relators': 31,
            'caps': sum(len(word) == 2 for word in relators) - 31,
            'generators': len(marked['generator_names']), 'movie_relators': len(relators),
            'physical_relators': len(relators) + 2, 'positive_K_meridian': marked['root_meridian'],
            'hole_word_lengths': list(map(len, marked['inverse_product_longitudes'])),
            'hole_word_sha256': list(map(digest, marked['inverse_product_longitudes'])),
            'ambient_K_word_sha256': sha256(diagram[3].encode()).hexdigest(),
            'ambient_K_word_length': len(diagram[3]), 'ambient_K_reduced_word': reduce_text(diagram[3])}


def run():
    charts = read_fixed('m2c_b43_material.json', MATERIAL_SHA)
    freeze = read_fixed('m2c_b47_freeze.json', FREEZE_SHA)
    supplied = read_fixed('m2c_b46_two_lifts.json', LIFTS_SHA)
    assert freeze['material_sha256'] == MATERIAL_SHA
    generator = HERE / 'm2c_b44_exterior.py'
    baseline = json.loads(subprocess.check_output([sys.executable, '-B', generator, '--export']))
    movie = baseline['marked']['movie']
    tracks = 2 + len(charts['bands'])
    assert tracks == 31
    run_number, splice, interval = locate_splice(freeze, charts, movie)
    zero, old_recipes, zero_cups = presentation(replace_interval(movie, run_number, splice, []), tracks)
    assert zero == baseline['marked']
    assert digest(zero) == freeze['old_marked_sha256'] == supplied['marked_hash']
    zero_pd = diagram_and_tape(zero['movie'], range(tracks))
    assert zero_pd[0] == baseline['PD']
    local, orders = doubled_braid(freeze['macro_braid'])
    tied, tied_recipes, tied_cups = presentation(replace_interval(movie, run_number, splice, local), tracks)
    rows, slopes, meridian, _ = peripheral_presentation(tied['movie'], range(tracks))
    assert (rows, slopes, meridian) == (
        tied['movie_relators'], tied['inverse_product_longitudes'], tied['root_meridian'])
    tied_pd = diagram_and_tape(tied['movie'], range(tracks))
    assert tied_pd[3] == zero_pd[3] and reduce_text(tied_pd[3]) == 'y' and len(tied_pd[3]) == 1687
    incoming = [35, 36]
    first_new = 34 + splice
    inserted = len(tied_recipes) - len(old_recipes)
    assert first_new == 37 and inserted == 20
    assert zero['generator_names'][34:36] == ['crossing A/L', 'crossing B/L']
    assert tied_cups[2:6] == [37, 38, 39, 40]
    downstream = splice + inserted
    next_two_rows = tied['movie_relators'][downstream:downstream + 2]
    assert [row[2] for row in next_two_rows] == [1, 57]
    outgoing = [row[1] for row in next_two_rows]
    cup_words, collapse_values = collapse(tied, tied_recipes, zero, first_new, inserted,
                                         splice, incoming, outgoing)
    for a, b in zip(tied_cups[:2] + tied_cups[6:], zero_cups, strict=True):
        assert collapse_values[a] == [b]
    local_words = dict(zip(tied_cups[2:6], cup_words, strict=True))
    reports = []
    for assignment in [supplied['assignment'], supplied['independent_lift']['assignment']]:
        old_values, old_report = lift(zero, old_recipes, zero_cups, assignment, {})
        new_values, new_report = lift(tied, tied_recipes, tied_cups, assignment, local_words)
        assert all(new_values[g] == perm_word(word, old_values) for g, word in collapse_values.items())
        reports.append({'zero': old_report, 'tied': new_report,
                        'local_generator_colors': [RANK[new_values[g]] for g in range(first_new, first_new + inserted)],
                        'incoming_colors': [RANK[new_values[g]] for g in incoming],
                        'outgoing_colors': [RANK[new_values[g]] for g in outgoing],
                        'encircling_product_color': RANK[perm_word(incoming[::-1], new_values)]})
    return ({'zero': stats(zero, zero_cups, zero_pd), 'tied': stats(tied, tied_cups, tied_pd),
             'input_hashes': {'material': MATERIAL_SHA, 'freeze': FREEZE_SHA, 'two_lifts': LIFTS_SHA},
             'splice': {'station': 1, 'after_station_crossings': splice, 'time_interval': interval,
                        'incoming': incoming, 'outgoing': outgoing, 'events': local,
                        'active_orders': orders, 'cup_images_in_old': cup_words,
                        'local_generator_images_in_old': [collapse_values[g] for g in range(first_new, first_new + inserted)],
                        'local_movie_relators': tied['movie_relators'][splice:downstream],
                        'next_two_old_rows': zero['movie_relators'][splice:splice + 2],
                        'next_two_new_rows': next_two_rows,
                        'old_hole_word_tails': [w[-8:] for w in zero['inverse_product_longitudes']],
                        'new_hole_word_tails': [w[-8:] for w in tied['inverse_product_longitudes']]},
             'lifts': reports}, zero, tied)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', action='store_true', help='emit both complete marked presentations')
    args = parser.parse_args()
    receipt, old, new = run()
    print(json.dumps({'receipt': receipt, 'zero': old, 'tied': new} if args.export else receipt,
                     indent=None if args.export else 2))
