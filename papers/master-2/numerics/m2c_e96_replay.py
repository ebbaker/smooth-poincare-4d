"""E96: regenerate the signed station-four presentations and check literal A5 lifts."""

from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path

from m2c_e63_rail_movie import CERT, CHART_HASH, LEDGER_HASH, read_literal, replay
from m2c_e80_replay import IDENTITY, INDEX, PALETTE, chronological_lift, compose, generated_group
from m2c_e80_replay import digest, inverse, one_line, order, word_image
from m2c_e85_replay import CERT_HASH, LIFTS_HASH, expand, inverse_text, read_export
from m2c_e89_replay import framed_longitude
from m2c_e91_peripheral import prepare


HERE = Path(__file__).resolve().parent
FORMAL = HERE.parents[2] / 'formalization/investigations-2/numerics'
REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E96_E98_SEVEN_20261203.md'
CANDIDATES = HERE / 'm2c_e96_candidates.json'
FIRST_ROW = 1317
AXIS = [1349, 1348]
SEVEN_HASHES = (
    'd6b785757382f85fd569fc4e64c98a61bfd1587de244e3fce8038497f550c0fa',
    'b2b41eb7b2dce1686fc6143a635363d24595b1b3f18f4f729b0bdbf9e90927f6',
    'c563486325966bef1bc91b46a81c15d4eb13f344fe14ad1d3591a930acc44fbd',
    '0d8ed197083dbeeb42c1fb7138acb12774ccde669fb9494c13d1ba21800cb0d1',
    '6fa99cdabf1f6b176e4749b2370ed5cfeac0db9c5da4364cc12b121835096b3b',
)


def geometry(chart):
    band = chart['bands'][3]
    denominator = chart['xy_denominator']
    assert (band['station'], band['donor'], band['sign']) == (4, 2, 1)
    assert band['time_ends_over_256'] == [8, 9] and band['foot_xy'] == [2052, 2048]
    assert len(band['vertices_xy']) - 1 == 183 and denominator == 32768
    vertices = [tuple(Fraction(c, denominator) for c in v) for v in band['vertices_xy']]
    assert vertices[:3] == [(0, -2), (0, -1), (Fraction(-1, 2), -1)]
    assert (8 + Fraction(3, 2 * 183)) / 256 == Fraction(977, 31232)
    width = Fraction(2) ** chart['ribbon_halfwidth_power_of_two']
    assert width == Fraction(2) ** -64
    rectangle = chart['split_rectangle']
    fixed = {'L': (Fraction(rectangle['x_over_16'][0], 16), Fraction(rectangle['y'])),
             'R': (Fraction(rectangle['x_over_16'][1], 16), Fraction(rectangle['y'])),
             0: (-1, 0), 1: (1, 0)}
    fixed.update({b['station'] + 1: tuple(Fraction(c, denominator) for c in b['foot_xy'])
                  for b in chart['bands']})
    # The exponent of the H log-odds is bounded by 1/2 in the splice,
    # so 1/3 < H < 2/3 since exp(1/2) < 2.
    low = Fraction(31, 64)
    assert 0 < 1 / low - 1 / (1 - low) < Fraction(1, 2)
    radius = Fraction(2) ** -12
    assert all(not Fraction(-1, 3) - radius <= x <= Fraction(-1, 6) + radius
               for x, _ in fixed.values())
    events = []
    for rail, offset in [('A', -width), ('B', width)]:
        for crossing, (x, y) in fixed.items():
            phase = 2 * (offset - x)
            if 0 < phase < 1:
                assert phase < Fraction(1, 3) and y < -1
                events.append((phase, [rail, crossing, -1]))
    prefix = [event for _, event in sorted(events)]
    assert prefix == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    return prefix


def change_movie(movie, prefix, turns):
    """Read successive abscissa ties and crossing signs from theta = -2 pi n s."""
    index, = [i for i, event in enumerate(movie) if event[:2] == ['crossings', 'station 4']]
    kind, label, events = movie[index]
    assert events[:len(prefix)] == prefix
    local = []
    phase = []
    for k in range(2 * abs(turns)):
        # cos(theta)=0 at odd quarter-turns. For n>0 A is taller
        # at the first tie and crosses right, with both roles alternating.
        exponent = 1 if turns > 0 else -1
        rail = k % 2 if turns > 0 else 1 - k % 2
        local.append(['AB'[rail], 'BA'[rail], exponent])
        phase.append(str(Fraction(2 * k + 1, 4 * abs(turns))))
    splice = len(prefix)
    changed = [kind, label, events[:splice] + local + events[splice:]]
    return movie[:index] + [changed] + movie[index + 1:], local, phase


def inverse_word(word):
    return [-letter for letter in reversed(word)]


def reduce_word(word):
    reduced = []
    for letter in word:
        if reduced and reduced[-1] == -letter:
            reduced.pop()
        else:
            reduced.append(letter)
    return reduced


def check_transfer(marked, local, turns):
    labels = {'A': AXIS[1], 'B': AXIS[0]}
    words = {rail: [label] for rail, label in labels.items()}
    rows = marked['movie_relators'][FIRST_ROW-1:FIRST_ROW-1+len(local)]
    for generator, ((high, low, exponent), row) in enumerate(zip(local, rows, strict=True), 1350):
        by = exponent * labels[low]
        assert row == [-generator, by, labels[high], -by]
        low_word = words[low] if exponent > 0 else inverse_word(words[low])
        words[high] = reduce_word(low_word + words[high] + inverse_word(low_word))
        labels[high] = generator
    power = (AXIS if turns >= 0 else inverse_word(AXIS)) * abs(turns)
    assert words == {rail: reduce_word(power + [letter] + inverse_word(power))
                     for rail, letter in [('A', AXIS[1]), ('B', AXIS[0])]}
    return rows, [labels['A'], labels['B']]


def reconstruct(chart, movie, tape, prefix, turns):
    changed, local, phase = change_movie(movie, prefix, turns)
    summary, marked, pd = read_export(changed, range(31), tape)
    marked_from_ports, longitude, framed = prepare(changed)
    oriented_longitude, peripheral = framed_longitude(marked, chart)
    assert marked == marked_from_ports and longitude == oriented_longitude
    assert framed['blackboard_meridian_degree'] == -28 + 2 * turns
    assert summary['ambient_K_word_length'] == 1687
    assert peripheral['ambient_raw_word_sha256'] == summary['ambient_K_word_sha256']
    inserted, exit_labels = check_transfer(marked, local, turns)
    assert summary['crossings'] == 16220 + 2 * abs(turns) == len(pd)
    assert summary['generators'] == len(marked['generator_names']) == len(pd) + 61
    assert summary['physical_relators'] == summary['generators'] + 2
    assert summary['filling_relator_lengths'] == [1494, 193]
    assert sum(event[0] == 'cap' for event in changed) == 30
    assert marked['root_meridian'] == 32
    summary.update(peripheral, phase_crossings=phase, inserted_relators=inserted,
                   inserted_rows_1based=list(range(FIRST_ROW, FIRST_ROW + len(local))),
                   caps=30, seams=31, axis_word=AXIS, outgoing_pair_labels=exit_labels)
    return summary, marked, longitude


def lift(assignment, marked):
    values = expand(assignment, marked)
    colors = [PALETTE[rank] for rank in assignment]
    movie = chronological_lift(marked, colors[:30], colors[30:])
    assert all(PALETTE[color] == movie[index] for index, color in enumerate(values[1:], 1))
    return movie


def describe(value):
    return {'rank': INDEX[value], 'one_line': one_line(value), 'order': order(value)}


def power(value, exponent):
    result = IDENTITY
    for _ in range(exponent % order(value)):
        result = compose(result, value)
    return result


def verify(index, inputs, values):
    summary, marked, longitude = inputs
    movie_rows = marked['movie_relators']
    failed = [[i, INDEX[color]] for i, row in enumerate(movie_rows, 1)
              if (color := word_image(row, values)) != IDENTITY]
    holes = [word_image(word, values) for word in marked['inverse_product_longitudes']]
    valid = not failed and holes == [IDENTITY, IDENTITY]
    meridian = values[32]
    framed_image = word_image(longitude, values)
    axis = word_image(AXIS, values)
    drill_meridian = power(axis, -index)
    incoming = [values[AXIS[1]], values[AXIS[0]]]
    outgoing = [values[i] for i in summary['outgoing_pair_labels']]
    if valid:
        assert compose(meridian, framed_image) == compose(framed_image, meridian)
        assert outgoing == [compose(compose(power(axis, index), color), drill_meridian) for color in incoming]
        assert compose(drill_meridian, power(axis, index)) == IDENTITY
    return {'seed': [INDEX[values[i]] for i in (32, 1, 2)], 'valid': valid,
            'film_failures': [[i, c] for i, c in failed if i <= len(movie_rows) - 31],
            'seam_failures': [[i, c] for i, c in failed if i > len(movie_rows) - 31],
            'rows_checked': len(movie_rows) + len(holes), 'hole_words': list(map(describe, holes)),
            'meridian': describe(meridian), 'framed_longitude': describe(framed_image),
            'disk_longitude': describe(axis), 'drilling_meridian': describe(drill_meridian),
            'incoming_AB': [INDEX[p] for p in incoming], 'outgoing_AB': [INDEX[p] for p in outgoing],
            'image_size': len(generated_group(set(values.values()))) if valid else None,
            'lift_sha256': digest([INDEX[values[i]] for i in range(1, len(values) + 1)])}


def saved_controls(records):
    b46, b48, b49, e89, e93, earlier, other, minus, _ = records
    return [
        ('B46 first', 0, b46['assignment'], e89['controls'][0]['restoration']['expanded_sha256']),
        ('B46 second', 0, b46['independent_lift']['assignment'], e89['controls'][1]['restoration']['expanded_sha256']),
        ('B48 follow-up on B43', 0, b48['followup'][-1]['assignment'],
         e89['controls'][2]['restoration']['expanded_sha256']),
        ('E93 on B43', 0, e93['restoration']['witness']['assignment'],
         e93['restoration']['witness']['indexed_lift_sha256']),
        ('R09 earlier B43 fiber', 0, earlier['B43_restoration']['witness']['assignment'],
         earlier['B43_restoration']['witness']['indexed_lift_sha256']),
        ('B49 positive unit', 1, b49['search'][-1]['assignment'], b49['search'][-1]['check']['indexed_sha256']),
        ('R09 positive unit', 1, other['attempts'][-1]['assignment'],
         other['attempts'][-1]['literal']['ordered_lift_sha256']),
        ('R09 opposite unit', -1, minus['attempts'][-1]['assignment'],
         minus['attempts'][-1]['literal']['ordered_lift_sha256']),
    ]


def check_digests(slices, e89, minus, double):
    for index, label in [(0, 'zero'), (1, 'twist')]:
        observed = slices[index][0]
        for field in ('marked_sha256', 'PD_sha256', 'filling_sha256', 'framed_longitude_word_sha256'):
            assert observed[field] == e89[label][field]
    negative = slices[-1][0]
    assert negative['marked_sha256'] == minus['marked_sha256']
    assert negative['PD_sha256'] == minus['PD_sha256']
    assert negative['filling_sha256'] == minus['slope_sha256']
    assert negative['framed_longitude_word_sha256'] == minus['framed_longitude_sha256']
    assert digest(slices[-1][1]['movie_relators'] + slices[-1][1]['inverse_product_longitudes']) == minus['filled_relator_sha256']
    positive_double = slices[2][0]
    for field in ('marked_sha256', 'PD_sha256'):
        assert positive_double[field] == double[field]
    assert positive_double['framed_longitude_word_sha256'] == double['framed_word_sha256']
    seven = slices[7][0]
    assert (seven['marked_sha256'], seven['PD_sha256'], *seven['filling_sha256'],
            seven['framed_longitude_word_sha256']) == SEVEN_HASHES


def main():
    files = [HERE / f'm2c_{name}.json' for name in
             ('b46_two_lifts', 'b48_twist', 'b49_fourth', 'e89_replay', 'e93_replay')]
    files.extend(FORMAL / f'M2FC_R16_{name}_20261203.json' for name in
                 ('EARLIER_FIBER', 'OTHER_COLORS', 'OPPOSITE_UNIT', 'ORDER_FIVE'))
    raw = [read_literal(path) for path in files]
    records = [record for record, _ in raw]
    assert raw[0][1] == LIFTS_HASH
    chart, _ = read_literal(HERE / 'm2c_b43_material.json', CHART_HASH)
    ledger, _ = read_literal(HERE / 'm2c_b42_split_handle.json', LEDGER_HASH)
    cert, _ = read_literal(CERT, CERT_HASH)
    request_hash = sha256(REQUEST.read_bytes()).hexdigest()
    original = replay(chart, cert, ledger)
    tape = ''
    for band in chart['bands']:
        donor = ledger['relators'][band['donor'] - 1]
        base = band['basing']
        tape += base + (donor if band['sign'] > 0 else inverse_text(donor)) + inverse_text(base)
    prefix = geometry(chart)
    slices = {n: reconstruct(chart, original, tape, prefix, n) for n in (0, 1, -1, 2, 7)}
    double = records[-1]['outcomes']['2']
    check_digests(slices, records[3], records[-2], double)
    seven = slices[7]
    results = []
    for label, index, assignment, saved_hash in saved_controls(records):
        native = verify(index, slices[index], lift(assignment, slices[index][1]))
        seven_check = verify(7, seven, lift(assignment, seven[1]))
        assert native['valid'] and native['image_size'] == 60 and native['lift_sha256'] == saved_hash
        assert native['meridian']['order'] == 3 and not seven_check['valid']
        fixed_residual = power(PALETTE[native['disk_longitude']['rank']], 7 - index)
        assert fixed_residual != IDENTITY
        results.append({'label': label, 'native_index': index, 'assignment_sha256': digest(assignment),
                        'native': native, 'reexpanded_on_seven': seven_check,
                        'seventh_slope_in_native_restriction': describe(fixed_residual)})
    baseline = double['attempts'][0]
    recorded, recorded_checksum = read_literal(CANDIDATES)
    paths = [(files[-1].name, baseline['assignment'], raw[-1][1])]
    paths.extend((label, assignment, recorded_checksum) for label, assignment in recorded.items())
    assert len(paths) == 4
    submitted = []
    seven_values = []
    for label, assignment, checksum in paths:
        values = lift(assignment, seven[1])
        checked = verify(7, seven, values)
        assert checked['valid'] and checked['meridian']['order'] == 3, (label, checked)
        assert (checked['seed'][1] == 0) != (checked['seed'][2] == 0)
        submitted.append({'source': label, 'source_sha256': checksum, 'assignment': assignment,
                          'assignment_sha256': digest(assignment), **checked})
        seven_values.append(values)

    native_double_values = lift(baseline['assignment'], slices[2][1])
    native_double = verify(2, slices[2], native_double_values)
    assert native_double['valid'] and native_double['image_size'] == 60
    assert native_double['lift_sha256'] == baseline['literal']['ordered_lift_sha256']
    assert native_double['disk_longitude']['order'] == 5
    for field in ('hole_words', 'meridian', 'framed_longitude', 'disk_longitude', 'drilling_meridian', 'outgoing_AB'):
        assert submitted[0][field] == native_double[field]
    assert all(native_double_values[g] == seven_values[0][g] for g in range(1, 1354))
    assert all(native_double_values[g] == seven_values[0][g + 10]
               for g in range(1354, len(native_double_values) + 1))
    fault_index = 1
    fault = seven_values[fault_index].copy()
    old = INDEX[fault[1350]]
    fault[1350] = PALETTE[(old + 1) % 60]
    broken = verify(7, seven, fault)
    assert not broken['valid'] and broken['film_failures'][0][0] == FIRST_ROW
    report = {'source_sha256': {name: value for name, value in
                               [(REQUEST.name, request_hash), (CANDIDATES.name, recorded_checksum),
                                (CERT.name, CERT_HASH),
                                ('m2c_b43_material.json', CHART_HASH), ('m2c_b42_split_handle.json', LEDGER_HASH)]
                               + [(path.name, checksum) for path, (_, checksum) in zip(files, raw, strict=True)]},
              'inputs': {n: packet[0] for n, packet in slices.items()},
              'archived_controls': results, 'supplied_on_seven': submitted,
              'archived_positive_double': native_double, 'double_and_seven_outside_equal': True,
              'changed_generator': {'candidate': fault_index, 'generator': 1350, 'old_rank': old,
                                    'new_rank': INDEX[fault[1350]], **broken}}
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
