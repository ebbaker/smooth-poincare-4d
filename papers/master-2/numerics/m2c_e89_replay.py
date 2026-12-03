"""E89 replay of the B49 station-four twist and the marked peripheral words."""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path

from m2c_e63_rail_movie import CERT, CHART_HASH, LEDGER_HASH, MARKED_HASH, read_literal, replay
from m2c_e64_peripheral import presentation, reduce_text
from m2c_e85_replay import (CERT_HASH, INVERSE, LIFTS_HASH, MULTIPLY, OLD_PD_HASH, PALETTE,
                            digest, expand, inverse_text, read_export, validation, witness_values, word_color)


HERE = Path(__file__).resolve().parent
FRESH_RESTORED_ASSIGNMENT = 'be30b7c8e4bde59262eb1a5420592010954048528fb8b8fb8a4d5bcdd92781bc'
AXIS_WORD = [1349, 1348]


def insert_station_four(charts, movie):
    band = charts['bands'][3]
    assert (band['station'], band['donor'], band['sign']) == (4, 2, 1)
    assert band['time_ends_over_256'] == [8, 9]
    assert band['foot_xy'] == [2052, 2048] and charts['xy_denominator'] == 32768
    width = Fraction(2) ** charts['ribbon_halfwidth_power_of_two']
    assert width == Fraction(2) ** -64
    den = charts['xy_denominator']
    vertices = [tuple(Fraction(coordinate, den) for coordinate in point) for point in band['vertices_xy']]
    assert len(vertices) - 1 == 183
    assert vertices[:3] == [(0, -2), (0, -1), (-Fraction(1, 2), -1)]
    middle = (8 + Fraction(3, 2 * 183)) / 256
    assert middle == Fraction(977, 31232)
    stationary = {0: (-1, 0), 1: (1, 0), 'L': (-Fraction(1, 16), -2), 'R': (0, -2)}
    stationary.update({row['station'] + 1: tuple(Fraction(coordinate, den) for coordinate in row['foot_xy'])
                       for row in charts['bands']})

    # The first edge has no crossings by the E63 collar comparison. On the
    # second, the bound on log-odds gives 1/3 < H(z) < 2/3 on the splice.
    z = Fraction(31, 64)
    assert 0 < 1 / z - 1 / (1 - z) < Fraction(1, 2)
    radius = Fraction(2) ** -12
    assert all(not -Fraction(1, 3) - radius <= x <= -Fraction(1, 6) + radius
               for x, _ in stationary.values())
    crossings = []
    for rail, offset in [('A', -width), ('B', width)]:
        for low, (x, y) in stationary.items():
            phase = 2 * (offset - x)
            if 0 < phase < 1:
                assert phase < Fraction(1, 3) and y < -1
                crossings.append((phase, [rail, low, -1]))
    prefix = [event for _, event in sorted(crossings)]
    assert prefix == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    run, = [i for i, row in enumerate(movie) if row[:2] == ['crossings', 'station 4']]
    kind, label, events = movie[run]
    assert events[:3] == prefix
    # At quarter and three-quarter phase the successive high rails move right.
    twist = [['A', 'B', 1], ['B', 'A', 1]]
    replacement = [kind, label, events[:3] + twist + events[3:]]
    return movie[:run] + [replacement] + movie[run + 1:]


def framed_longitude(marked, charts):
    """Read the signed low-stem letters on each arc between turn/seam junctions."""
    signs = {0: 1, 1: 1, 'L': -1, 'R': 1, 'A': 1, 'B': -1}
    signs.update({row['station'] + 1: row['sign'] for row in charts['bands']})
    tracks = range(2 + len(charts['bands']))
    starts, ends, letters, directions = [], [], [], []

    def arc(track, junction):
        starts.append(junction)
        ends.append(None)
        letters.append([])
        directions.append(signs[track])
        return len(starts) - 1

    initial = {track: arc(track, track) for track in tracks}
    live = initial.copy()
    labels = {track: track + 1 for track in tracks}
    next_junction = len(tracks)
    generator = len(tracks)
    root_arc = None
    degree = 0
    for kind, *fields in marked['movie']:
        if kind == 'cup':
            left, right = fields
            generator += 1
            live[left], live[right] = arc(left, next_junction), arc(right, next_junction)
            labels[left], labels[right] = -generator, generator
            next_junction += 1
            if root_arc is None:
                assert right == 'R' and generator == marked['root_meridian']
                root_arc = live[right]
        elif kind == 'cap':
            for track in fields:
                ends[live.pop(track)] = next_junction
                labels.pop(track)
            next_junction += 1
        elif kind == 'rename':
            old, new = fields
            assert signs[old] == signs[new]
            live[new] = live.pop(old)
            labels[new] = labels.pop(old)
        else:
            assert kind == 'crossings'
            for high, low, exponent in fields[1]:
                letters[live[high]].append(-exponent * labels[low])
                if high not in (0, 1) and low not in (0, 1):
                    degree -= signs[high] * exponent * signs[low]
                generator += 1
                labels[high] = generator
    assert generator == len(marked['generator_names'])
    for track in initial:
        ends[live[track]] = starts[initial[track]]

    oriented = {}
    for position, (start, end, direction) in enumerate(zip(starts, ends, directions, strict=True)):
        if position in (initial[0], initial[1]):
            assert start == end and direction == 1
            continue
        source, target = (start, end) if direction > 0 else (end, start)
        assert source not in oriented and source != target
        oriented[source] = (position, target)

    word = []
    root = starts[root_arc]
    junction = root
    visited = set()
    while junction not in visited:
        visited.add(junction)
        position, junction = oriented[junction]
        if directions[position] > 0:
            word.extend(letters[position])
        else:
            word.extend(-letter for letter in reversed(letters[position]))
    assert junction == root and len(visited) == len(oriented)

    meridian = marked['root_meridian']
    framing_correction = -degree
    framed = [meridian if framing_correction >= 0 else -meridian] * abs(framing_correction) + word
    _, _, _, refilled = presentation(marked['movie'], tracks)
    ambient = ''.join(refilled[letter] if letter > 0 else inverse_text(refilled[-letter]) for letter in framed)
    repair = {'blackboard_meridional_degree': degree, 'blackboard_word_length': len(word),
              'blackboard_word_sha256': digest(word), 'framing_correction': framing_correction,
              'framed_longitude_word_length': len(framed), 'framed_longitude_word_sha256': digest(framed),
              'ambient_reduction': reduce_text(ambient),
              'ambient_raw_word_sha256': sha256(ambient.encode()).hexdigest()}
    return framed, repair


def permutation_order(rank):
    result = rank
    order = 1
    while result:
        result = MULTIPLY[result][rank]
        order += 1
    return order


def read_colors(marked, framed, values):
    report = validation(marked, values)
    axis = word_color(AXIS_WORD, values)
    longitude = word_color(framed, values)
    meridian = report['meridian_rank']
    report.update({'seed_h_x_y': [meridian, *[values[g] for g in marked['initial_holes']]],
                   'axis_rank': axis, 'axis_order': permutation_order(axis),
                   'axis_one_line': list(PALETTE[axis]),
                   'positive_local_meridian_ranks': [values[AXIS_WORD[1]], INVERSE[values[AXIS_WORD[0]]]],
                   'framed_K_longitude_rank': longitude,
                   'framed_K_longitude_order': permutation_order(longitude),
                   'framed_K_longitude_one_line': list(PALETTE[longitude])})
    if report['valid']:
        assert MULTIPLY[meridian][longitude] == MULTIPLY[longitude][meridian]
    return report


def perturb(marked, framed, values):
    position = 1350
    modified = values.copy()
    modified[position] = (values[position] + 1) % 60
    following = read_colors(marked, framed, modified)
    assert not following['valid']
    return {'generator': position, 'old_rank': values[position], 'new_rank': modified[position], **following}


def read_candidate(path, summary, marked):
    supplied, checksum = read_literal(path)
    if 'search' not in supplied:
        return witness_values(path, summary, marked)
    if supplied.get('marked_sha256') != summary['marked_sha256']:
        raise ValueError('search receipt does not match the selected marked input')
    candidates = [row['assignment'] for row in supplied['search'] if 'assignment' in row]
    if len(candidates) != 1:
        raise ValueError('expected one assignment in the supplied B49 search receipt')
    assignment, = candidates
    return expand(assignment, marked), assignment, checksum


def run(paths, restored):
    charts, _ = read_literal(HERE / 'm2c_b43_material.json', CHART_HASH)
    ledger, _ = read_literal(HERE / 'm2c_b42_split_handle.json', LEDGER_HASH)
    cert, _ = read_literal(CERT, CERT_HASH)
    b46, _ = read_literal(HERE / 'm2c_b46_two_lifts.json', LIFTS_HASH)
    b48, b48_hash = read_literal(HERE / 'm2c_b48_twist.json')
    fresh = b48['followup'][-1]['assignment']
    assert digest(fresh) == FRESH_RESTORED_ASSIGNMENT
    word = []
    for band in charts['bands']:
        donor = ledger['relators'][band['donor'] - 1]
        base = band['basing']
        word.extend([base, donor if band['sign'] > 0 else inverse_text(donor), inverse_text(base)])
    tracks = range(2 + len(charts['bands']))
    old_movie = replay(charts, cert, ledger)
    changed_movie = insert_station_four(charts, old_movie)
    old_summary, old_marked, old_pd = read_export(old_movie, tracks, ''.join(word))
    new_summary, new_marked, new_pd = read_export(changed_movie, tracks, ''.join(word))
    assert old_summary['marked_sha256'] == MARKED_HASH == b46['marked_hash']
    assert old_summary['PD_sha256'] == OLD_PD_HASH
    old_framed, old_peripheral = framed_longitude(old_marked, charts)
    new_framed, new_peripheral = framed_longitude(new_marked, charts)
    for summary, peripheral in [(old_summary, old_peripheral), (new_summary, new_peripheral)]:
        assert peripheral['ambient_reduction'] == summary['ambient_K_reduced_word'] == 'y'
        assert peripheral['ambient_raw_word_sha256'] == summary['ambient_K_word_sha256']
    assert new_summary['crossings'] == 16222 and new_summary['generators'] == 16283
    assert new_summary['physical_relators'] == 16285 and new_summary['filling_relator_lengths'] == [1494, 193]
    rows = new_marked['movie_relators']
    start = rows.index([-1350, 1349, 1348, -1349])
    assert rows[start + 1] == [-1351, 1350, 1349, -1350]

    controls = []
    for assignment in (b46['assignment'], b46['independent_lift']['assignment'], fresh):
        before = read_colors(old_marked, old_framed, expand(assignment, old_marked))
        after = read_colors(new_marked, new_framed, expand(assignment, new_marked))
        assert before['detects_meridian'] and before['image_size'] == 60 and not after['valid']
        controls.append({'assignment_sha256': digest(assignment), 'restoration': before,
                         'carried_inputs_on_twist': after})
    fault = perturb(new_marked, new_framed, expand(fresh, new_marked))
    assert fault['failed_film_rows_and_colors'][0][0] == start + 1
    assert fault['failed_film_rows_and_colors'] != controls[-1]['carried_inputs_on_twist']['failed_film_rows_and_colors']

    selection = ((old_summary, old_marked, old_pd, old_framed) if restored else
                 (new_summary, new_marked, new_pd, new_framed))
    summary, marked, _, framed = selection
    witnesses = []
    for path in paths:
        values, assignment, checksum = read_candidate(path, summary, marked)
        outcome = {'file_sha256': checksum, 'assignment_sha256': digest(assignment) if assignment is not None else None,
                   **read_colors(marked, framed, values)}
        if not restored:
            if outcome['valid']:
                outcome['fault'] = perturb(marked, framed, values)
            if assignment is not None:
                outcome['same_inputs_on_restoration'] = read_colors(old_marked, old_framed, expand(assignment, old_marked))
        witnesses.append(outcome)
    return selection, {'zero': {**old_summary, **old_peripheral}, 'twist': {**new_summary, **new_peripheral},
                       'input_hashes': {'material': CHART_HASH, 'ledger': LEDGER_HASH, 'certificate': CERT_HASH,
                                        'b46_two_lifts': LIFTS_HASH, 'b48_fresh_control': b48_hash},
                       'axis_word': AXIS_WORD, 'first_twist_row': start + 1, 'twist_rows': rows[start:start + 2],
                       'controls': controls, 'fault': fault, 'witnesses': witnesses}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', action='store_true', help='emit the complete marked input and peripheral words')
    parser.add_argument('--untwisted', action='store_true', help='select the restored B44 input')
    parser.add_argument('--witness', action='append', type=Path, default=[], help='check an A5 assignment JSON')
    args = parser.parse_args()
    if len(args.witness) > 3:
        parser.error('E89 accepts at most three supplied witnesses')
    try:
        selected, receipt = run(args.witness, args.untwisted)
    except ValueError as error:
        parser.error(str(error))
    summary, marked, pd, framed = selected
    result = {**summary, 'marked': marked, 'PD': pd, 'framed_K_longitude': framed,
              'receipt': receipt} if args.export else receipt
    print(json.dumps(result, separators=(',', ':') if args.export else None, indent=None if args.export else 2))
    if not all(item['detects_meridian'] for item in receipt['witnesses']):
        raise SystemExit(1)


if __name__ == '__main__':
    main()
