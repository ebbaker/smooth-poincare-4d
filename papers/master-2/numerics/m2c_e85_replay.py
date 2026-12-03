"""E85 literal reconstruction and finite A5 checks for the B48 signed twist."""

import argparse
from fractions import Fraction
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path

from m2c_e63_rail_movie import CERT, CHART_HASH, LEDGER_HASH, MARKED_HASH, read_literal, replay
from m2c_e64_peripheral import diagram_and_tape, inverse_text, presentation, reduce_text


HERE = Path(__file__).resolve().parent
CERT_HASH = 'f898a239259886909d3831361a4fc93c908ac7198e65dd1bf4f3750d26fe5f21'
LIFTS_HASH = '3e1eb0a161cb341a21f5461a8194302de4013a9482d915fdd1de5679dcc86422'
OLD_PD_HASH = 'd8aa2a3fa7b8893ac044f7398b4d941e9885282902cf4a6be4d7629402187c03'
IDENTITY = tuple(range(5))
PALETTE = [p for p in permutations(IDENTITY)
           if sum(p[i] > p[j] for i in IDENTITY for j in range(i + 1, 5)) % 2 == 0]
RANK = {perm: color for color, perm in enumerate(PALETTE)}
MULTIPLY = [[RANK[tuple(p[i] for i in q)] for q in PALETTE] for p in PALETTE]
INVERSE = [RANK[tuple(p.index(i) for i in IDENTITY)] for p in PALETTE]


def digest(value):
    return sha256(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def insert_twist(charts, movie):
    band = charts['bands'][0]
    assert (band['station'], band['donor'], band['sign']) == (1, 1, -1)
    assert band['time_ends_over_256'] == [2, 3]
    denominator = charts['xy_denominator']
    vertices = [tuple(Fraction(coord, denominator) for coord in point)
                for point in band['vertices_xy']]
    assert len(vertices) - 1 == 159
    assert vertices[1:3] == [(0, -1), (-Fraction(1, 2), -1)]
    width = Fraction(2) ** charts['ribbon_halfwidth_power_of_two']
    assert width == Fraction(2) ** -64
    stationary = {0: (-1, 0), 1: (1, 0), 'L': (-Fraction(1, 16), -2), 'R': (0, -2)}
    stationary.update({row['station'] + 1: tuple(Fraction(coord, denominator)
                                                 for coord in row['foot_xy'])
                       for row in charts['bands']})

    # On the enclosing z-interval, 1/3 < H(z) < 2/3 by the log-odds bound.
    z_min, z_start, z_end, z_max = map(Fraction, ('31/64', '63/128', '65/128', '33/64'))
    assert z_min < z_start < z_end < z_max == 1 - z_min
    assert 0 < 1 / z_min - 1 / (1 - z_min) < Fraction(1, 2)
    radius = Fraction(2) ** -12
    assert all(not -Fraction(1, 3) - radius <= x <= -Fraction(1, 6) + radius
               for x, _ in stationary.values())
    first_edge = []
    for rail, offset in [('A', -width), ('B', width)]:
        for fixed, (x, y) in stationary.items():
            phase = 2 * (offset - x)
            if 0 < phase < 1:
                assert phase < Fraction(1, 3) and y < -1
                first_edge.append((phase, [rail, fixed, -1]))
    prefix = [event for _, event in sorted(first_edge)]
    assert prefix == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    run_number, = [i for i, row in enumerate(movie) if row[:2] == ['crossings', 'station 1']]
    kind, label, events = movie[run_number]
    position = len(prefix)
    assert events[:position] == prefix and events[position:position + 2] == [[0, 'A', 1], [0, 'B', 1]]

    # At quarters of the negative turn, the left rail is high and moves right.
    twist = [['A', 'B', 1], ['B', 'A', 1]]
    changed_run = [kind, label, events[:position] + twist + events[position:]]
    return movie[:run_number] + [changed_run] + movie[run_number + 1:]


def indexed(movie, track_count):
    initial = {track: track + 1 for track in range(track_count)}
    current = initial.copy()
    names = [f'initial {track}' for track in initial]
    relators = []
    hole_factors = {0: [], 1: []}
    root = None

    for kind, *fields in movie:
        if kind == 'cup':
            left, right = fields
            assert left not in current and right not in current
            names.append(f'cup {left}/{right}')
            label = len(names)
            if root is None:
                root = label
            current[left], current[right] = -label, label
        elif kind == 'cap':
            relators.append([current.pop(track) for track in fields])
        elif kind == 'rename':
            old, new = fields
            assert new not in current
            current[new] = current.pop(old)
        else:
            assert kind == 'crossings'
            for high, low, exponent in fields[1]:
                assert exponent in (-1, 1) and high != low
                low_factor = exponent * current[low]
                names.append(f'crossing {high}/{low}')
                new = len(names)
                relators.append([-new, low_factor, current[high], -low_factor])
                current[high] = new
                if high in hole_factors:
                    hole_factors[high].append(low_factor)

    assert current.keys() == initial.keys()
    relators.extend([-start, current[track]] for track, start in initial.items())
    fillings = [list(reversed(factors)) for factors in hole_factors.values()]
    return {'initial_holes': [initial[0], initial[1]], 'root_meridian': root,
            'generator_names': names, 'movie_relators': relators,
            'inverse_product_longitudes': fillings, 'movie': movie}


def read_export(movie, tracks, ledger_word):
    marked = indexed(movie, len(tracks))
    relators, slopes, root, _ = presentation(movie, tracks)
    assert relators == marked['movie_relators']
    assert slopes == marked['inverse_product_longitudes']
    assert root == marked['root_meridian'] == 32
    pd, hole_edges, root_edge, tape, reversed_crossings = diagram_and_tape(movie, tracks)
    assert tape == ledger_word and reduce_text(tape) == 'y'
    counts = {row[1]: len(row[2]) for row in movie if row[0] == 'crossings'}
    summary = {'counts': counts, 'crossings': sum(counts.values()),
               'generators': len(marked['generator_names']), 'closure_and_movie_relators': len(relators),
               'physical_relators': len(relators) + len(slopes), 'positive_K_meridian': root,
               'filling_relator_lengths': list(map(len, slopes)), 'filling_sha256': list(map(digest, slopes)),
               'PD_sha256': digest(pd), 'hole_edge_labels': hole_edges, 'root_cup_edge': root_edge,
               'K_underpasses_against_time': reversed_crossings,
               'marked_sha256': digest(marked), 'ambient_K_word_length': len(tape),
               'ambient_K_word_sha256': sha256(tape.encode()).hexdigest(), 'ambient_K_reduced_word': 'y'}
    return summary, marked, pd


def word_color(word, values):
    color = 0
    for letter in word:
        value = values[abs(letter)]
        color = MULTIPLY[color][value if letter > 0 else INVERSE[value]]
    return color


def checked_colors(colors, size):
    if len(colors) != size or any(type(color) is not int or not 0 <= color < 60 for color in colors):
        raise ValueError(f'expected {size} integer ranks between 0 and 59')
    return colors


def expand(assignment, marked):
    names = marked['generator_names']
    n_initial = sum(name.startswith('initial ') for name in names)
    n_cups = sum(name.startswith('cup ') for name in names)
    checked_colors(assignment, n_initial + n_cups)
    roots = iter(assignment[:n_cups])
    values = [0, *assignment[n_cups:]]
    definitions = {abs(row[0]): row[1:] for row in marked['movie_relators'] if len(row) == 4}
    for g, name in enumerate(names[n_initial:], n_initial + 1):
        if name.startswith('cup '):
            color = next(roots)
            values.append(color if g == marked['root_meridian'] else INVERSE[color])
        else:
            values.append(word_color(definitions[g], values))
    return values


def image_size(generators):
    image = {0}
    pending = [0]
    while pending:
        left = pending.pop()
        for right in generators:
            product = MULTIPLY[left][right]
            if product not in image:
                image.add(product)
                pending.append(product)
    return len(image)


def validation(marked, values):
    residuals = [(index, word_color(word, values))
                 for index, word in enumerate(marked['movie_relators'], 1)]
    seam_start = len(residuals) - 31
    film = [[index, color] for index, color in residuals[:seam_start] if color]
    seams = [[index, color] for index, color in residuals[seam_start:] if color]
    slopes = [word_color(word, values) for word in marked['inverse_product_longitudes']]
    meridian = values[marked['root_meridian']]
    valid = not (film or seams or any(slopes))
    return {'expanded_sha256': digest(values[1:]), 'movie_relators_checked': len(residuals),
            'failed_film_rows_and_colors': film, 'failed_seam_rows_and_colors': seams,
            'inverse_slope_colors': slopes, 'valid': valid, 'detects_meridian': valid and meridian != 0,
            'meridian_rank': meridian, 'meridian_one_line': list(PALETTE[meridian]),
            'image_size': image_size(set(values)) if valid else None}


def witness_values(path, summary, marked):
    record, checksum = read_literal(path)
    for key in ('marked_hash', 'marked_sha256'):
        if key in record and record[key] != summary['marked_sha256']:
            raise ValueError(f'{key} does not match reconstructed marked input')
    if 'followup' in record:
        candidates = [row for row in record['followup'] if 'assignment' in row]
        if len(candidates) != 1:
            raise ValueError('expected one supplied witness in the B48 follow-up')
        record = candidates[0]
    if 'assignment' in record:
        values = expand(record['assignment'], marked)
        if 'generator_colors' in record and record['generator_colors'] != values[1:]:
            raise ValueError('compact and explicit generator assignments disagree')
    elif 'generator_colors' in record:
        values = [0, *checked_colors(record['generator_colors'], summary['generators'])]
    else:
        raise ValueError('expected assignment or generator_colors')
    return values, record.get('assignment'), checksum


def witness_comparison(path, selected, zero, twist):
    summary, marked, _ = selected
    values, assignment, checksum = witness_values(path, summary, marked)
    outcome = {'witness_file_sha256': checksum,
               'seed_h_x_y': [values[g] for g in (marked['root_meridian'], *marked['initial_holes'])],
               **validation(marked, values)}
    if assignment is not None:
        outcome['assignment_sha256'] = digest(assignment)
    if summary == twist[0]:
        outcome['local_generator_colors_35_to_38'] = values[35:39]
        outcome['axis_rank'] = word_color([36, 35], values)
        outcome['positive_local_meridian_ranks'] = [values[35], INVERSE[values[36]]]
        outcome['subgroup_size_from_32_and_11'] = image_size([values[32], values[11]])
        mutated = values.copy()
        mutated[37] = (mutated[37] + 1) % 60
        outcome['perturbed_g37_rank'] = mutated[37]
        outcome['perturbed'] = validation(marked, mutated)
        if assignment is not None:
            restored = expand(assignment, zero[1])
            outcome['restoration'] = validation(zero[1], restored)
            outcome['colors_agree_under_shift_of_downstream_indices'] = (values[:37] + values[39:] == restored)
    return outcome


def run():
    charts, _ = read_literal(HERE / 'm2c_b43_material.json', CHART_HASH)
    certificate, _ = read_literal(CERT, CERT_HASH)
    ledger, _ = read_literal(HERE / 'm2c_b42_split_handle.json', LEDGER_HASH)
    supplied, _ = read_literal(HERE / 'm2c_b46_two_lifts.json', LIFTS_HASH)
    tracks = range(2 + len(charts['bands']))
    assert len(tracks) == 31
    word = []
    for band in charts['bands']:
        donor = ledger['relators'][band['donor'] - 1]
        base = band['basing']
        word.extend([base, donor if band['sign'] > 0 else inverse_text(donor), inverse_text(base)])
    ledger_word = ''.join(word)
    old_movie = replay(charts, certificate, ledger)
    new_movie = insert_twist(charts, old_movie)
    zero = read_export(old_movie, tracks, ledger_word)
    twist = read_export(new_movie, tracks, ledger_word)
    assert zero[0]['marked_sha256'] == MARKED_HASH == supplied['marked_hash']
    assert zero[0]['PD_sha256'] == OLD_PD_HASH
    assert twist[0]['crossings'] == 16222 and twist[0]['generators'] == 16283
    assert twist[0]['physical_relators'] == 16285 and twist[0]['filling_relator_lengths'] == [1494, 193]
    local_rows = twist[1]['movie_relators'][3:7]
    assert local_rows == [[-37, 36, 35, -36], [-38, 37, 36, -37],
                          [-39, 37, 1, -37], [-40, 38, 39, -38]]

    controls = []
    for assignment in (supplied['assignment'], supplied['independent_lift']['assignment']):
        old_colors = expand(assignment, zero[1])
        new_colors = expand(assignment, twist[1])
        control = validation(zero[1], old_colors)
        changed = validation(twist[1], new_colors)
        assert control['detects_meridian'] and control['image_size'] == 60 and not changed['valid']
        p = MULTIPLY[new_colors[36]][new_colors[35]]
        assert new_colors[37:39] == [word_color([36, 35, g, -35, -36], new_colors) for g in (35, 36)]
        assert p != 0 and MULTIPLY[MULTIPLY[p][p]][p] == 0
        controls.append({'assignment_sha256': digest(assignment), 'restoration': control,
                         'same_seeds_and_roots_after_twist': changed, 'local_generator_colors': new_colors[35:39],
                         'encircling_product_rank': p, 'encircling_product_order': 3})
    mutated = expand(supplied['assignment'], twist[1])
    original_value = mutated[37]
    mutated[37] = (original_value + 1) % 60
    failure = validation(twist[1], mutated)['failed_film_rows_and_colors']
    assert failure and failure[0][0] == 4
    return zero, twist, {'zero': zero[0], 'twist': twist[0], 'controls': controls,
                         'input_hashes': {'material': CHART_HASH, 'ledger': LEDGER_HASH,
                                          'certificate': CERT_HASH, 'two_lifts': LIFTS_HASH},
                         'local_movie_relators_rows_4_to_7': local_rows,
                         'perturbed_generator': {'generator': 37, 'old_rank': original_value,
                                                 'new_rank': mutated[37], 'failed_film_rows_and_colors': failure}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', action='store_true', help='emit the complete marked movie, words and PD')
    parser.add_argument('--untwisted', action='store_true', help='select the restored B44 input')
    parser.add_argument('--witness', type=Path, help='validate an A5 witness JSON for the selected input')
    args = parser.parse_args()
    zero, twist, receipt = run()
    selected = zero if args.untwisted else twist
    summary, marked, pd = selected
    if args.witness:
        try:
            receipt['witness'] = witness_comparison(args.witness, selected, zero, twist)
        except ValueError as error:
            parser.error(str(error))
    result = {**summary, 'marked': marked, 'PD': pd, 'receipt': receipt} if args.export else receipt
    print(json.dumps(result, separators=(',', ':') if args.export else None, indent=None if args.export else 2))
    if args.witness and not receipt['witness']['detects_meridian']:
        raise SystemExit(1)


if __name__ == '__main__':
    main()
