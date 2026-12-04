"""E101 literal readback and peripheral calculation for twelve fourth-circle factors."""

from hashlib import sha256
from itertools import combinations, product
import json

from m2c_e96_replay import AXIS, CERT, CERT_HASH, CHART_HASH, FORMAL, HERE, LEDGER_HASH
from m2c_e96_replay import compose, geometry, inverse_text, lift, power, reconstruct, replay, verify
from m2c_e80_replay import INDEX, PALETTE, digest
from m2c_e63_rail_movie import read_literal


REQUEST = HERE.parent / 'research-progress/handoffs/REQUEST_M2C_E101_MOD_FIVE_PRODUCT_20261203.md'


def sources(read):
    restoration = read(HERE / 'm2c_b46_two_lifts.json')
    station_four = read(HERE / 'm2c_b49_fourth.json')
    e93 = read(HERE / 'm2c_e93_replay.json')['restoration']['witness']
    e96 = read(HERE / 'm2c_e96_replay.json')
    e97 = read(HERE / 'm2c_e97_seven.json')['attempts'][0]['witness']
    e98 = read(HERE / 'm2c_e98_seven.json')['search'][0]['witness']
    e99 = read(HERE / 'm2c_e99_odd_pair.json')['attempts'][-1]['witness']

    earlier = read(FORMAL / 'M2FC_R16_EARLIER_FIBER_20261203.json')['B43_restoration']['witness']
    positive = read(FORMAL / 'M2FC_R16_OTHER_COLORS_20261203.json')['attempts'][-1]
    negative = read(FORMAL / 'M2FC_R16_OPPOSITE_UNIT_20261203.json')
    double = read(FORMAL / 'M2FC_R16_ORDER_FIVE_20261203.json')
    native = {item['label']: item['native'] for item in e96['archived_controls']}
    signed_double = {n: next(row for row in double['outcomes'][str(n)]['attempts'] if 'assignment' in row)
                     for n in (-2, 2)}
    unit = next(row for row in station_four['search'] if 'assignment' in row)
    opposite = next(row for row in negative['attempts'] if 'assignment' in row)
    inputs = [
        ('E93', 0, 2, 2, e93['assignment'], e93['indexed_lift_sha256']),
        ('R09 earlier B43', 0, 2, 0, earlier['assignment'], earlier['indexed_lift_sha256']),
        ('E97', 7, 2, 1, e97['assignment'], e97['expanded_sha256']),
        ('E99', 7, 2, 2, e99['assignment'], e99['indexed_lift_sha256']),
        ('R09 -2', -2, 5, 1, signed_double[-2]['assignment'], signed_double[-2]['literal']['ordered_lift_sha256']),
        ('R09 -1', -1, 5, 0, opposite['assignment'], opposite['literal']['ordered_lift_sha256']),
        ('B46 first', 0, 5, 0, restoration['assignment'], native['B46 first']['lift_sha256']),
        ('B46 second', 0, 5, 1, restoration['independent_lift']['assignment'], native['B46 second']['lift_sha256']),
        ('B49 +1', 1, 5, 1, unit['assignment'], unit['check']['indexed_sha256']),
        ('R09 +1', 1, 5, 0, positive['assignment'], positive['literal']['ordered_lift_sha256']),
        ('R09 +2', 2, 5, 1, signed_double[2]['assignment'], signed_double[2]['literal']['ordered_lift_sha256']),
        ('E98', 7, 5, 0, e98['assignment'], e98['indexed_lift_sha256']),
    ]
    seven = {row['source']: row for row in e96['supplied_on_seven']}
    for name, _, _, _, assignment, expected in inputs:
        if name in seven:
            assert assignment == seven[name]['assignment'] and expected == seven[name]['lift_sha256']
    return inputs, e96['inputs'], double['outcomes']['-2']


def torus_rank(factor, torus, p, q):
    first, second = (('meridian', 'framed_longitude') if torus == 'knot'
                     else ('drilling_meridian', 'disk_longitude'))
    first_value, second_value = (PALETTE[factor[name]['rank']] for name in (first, second))
    assert compose(first_value, second_value) == compose(second_value, first_value)
    return INDEX[compose(power(first_value, p), power(second_value, q))]


def torus_kernel(factors, torus, modulus):
    for factor in factors:
        assert torus_rank(factor, torus, modulus, 0) == torus_rank(factor, torus, 0, modulus) == 0
    images = {}
    for p, q in product(range(modulus), repeat=2):
        image = tuple(torus_rank(factor, torus, p, q) for factor in factors)
        images[p, q] = image
    kernel = [[p, q] for (p, q), image in images.items() if not any(image)]
    return {'period': modulus, 'kernel_representatives': kernel, 'image_size': len(set(images.values()))}


def distinctions(factors):
    result = []
    for a, b in combinations(factors, 2):
        order_a = a['disk_longitude']['order']
        order_b = b['disk_longitude']['order']
        if order_a != order_b:
            torus, p, q = 'drilling', 0, order_a
        elif a['residue'] != b['residue']:
            torus, p, q = 'drilling', 1, a['residue']
        else:
            torus, p, q = 'knot', -a['longitude_exponent'], 1
        ranks = [torus_rank(factor, torus, p, q) for factor in (a, b)]
        assert ranks[0] == 0 and ranks[1] != 0, (a['name'], b['name'], torus, p, q, ranks)
        result.append({'factors': [a['name'], b['name']], 'torus': torus,
                       'exponents_meridian_longitude': [p, q], 'word_ranks': ranks})
    assert len(result) == 66
    return result


def source_replays(inputs, slices):
    factors = []
    values_by_name = {}
    for name, index, disk_order, character, assignment, expected in inputs:
        packet = slices[index]
        values = lift(assignment, packet[1])
        observed = verify(index, packet, values)
        assert observed['valid'] and observed['image_size'] == 60 and observed['lift_sha256'] == expected
        assert observed['meridian']['rank'] == 1 and observed['meridian']['order'] == 3
        assert observed['disk_longitude']['order'] == disk_order
        assert torus_rank(observed, 'knot', -character, 1) == 0
        assert torus_rank(observed, 'drilling', 1, index) == 0
        factors.append({'name': name, 'source_index': index, 'residue': index % disk_order,
                        'longitude_exponent': character, 'assignment': assignment,
                        'assignment_sha256': digest(assignment), **observed})
        values_by_name[name] = values
    assert len({factor['assignment_sha256'] for factor in factors}) == 12
    return factors, values_by_name


def residue_replays(factors, values_by_name, slices):
    reports = []
    for n in range(10):
        packet = slices[n]
        slope_images = {factor['name']: torus_rank(factor, 'drilling', 1, n) for factor in factors}
        survives = [factor for factor in factors if slope_images[factor['name']] == 0]
        verified = []
        for factor in survives:
            name, index = factor['name'], factor['source_index']
            values = lift(factor['assignment'], packet[1])
            observed = verify(n, packet, values)
            assert observed['valid'] and observed['image_size'] == 60
            for field in ('meridian', 'framed_longitude', 'disk_longitude', 'drilling_meridian',
                          'incoming_AB', 'outgoing_AB', 'hole_words'):
                assert observed[field] == factor[field], (n, name, field)
            native = values_by_name[name]
            end = max(AXIS)
            source_shift, target_shift = 2 * abs(index), 2 * abs(n)
            assert all(native[g] == values[g] for g in range(1, end + 1))
            assert all(native[g + source_shift] == values[g + target_shift]
                       for g in range(end + 1, len(native) - source_shift + 1))
            verified.append({'factor': name, 'rows_checked': observed['rows_checked'],
                             'lift_sha256': observed['lift_sha256']})
        knot = torus_kernel(survives, 'knot', 3)
        drilling = torus_kernel(survives, 'drilling', 10)
        assert knot['kernel_representatives'] == [[0, 0]] and knot['image_size'] == 9
        assert drilling['kernel_representatives'] == [[p, n * p % 10] for p in range(10)]
        assert drilling['image_size'] == 10
        reports.append({'n_mod_10': n, 'surviving_factors': len(survives),
                        'quotient_order': 60 ** len(survives), 'slope_ranks': slope_images,
                        'literal_readbacks': verified, 'knot_torus': knot, 'drilling_torus': drilling})
    assert [row['surviving_factors'] for row in reports] == [4, 4, 4, 3, 3, 4, 4, 4, 3, 3]
    return reports


def main():
    source_hashes = {REQUEST.name: sha256(REQUEST.read_bytes()).hexdigest()}

    def read(path, expected=None):
        contents, checksum = read_literal(path, expected)
        source_hashes[path.name] = checksum
        return contents

    inputs, e96_inputs, negative_double = sources(read)
    chart = read(HERE / 'm2c_b43_material.json', CHART_HASH)
    ledger = read(HERE / 'm2c_b42_split_handle.json', LEDGER_HASH)
    cert = read(CERT, CERT_HASH)
    tape = ''
    for band in chart['bands']:
        donor = ledger['relators'][band['donor'] - 1]
        base = band['basing']
        tape += base + (donor if band['sign'] > 0 else inverse_text(donor)) + inverse_text(base)
    movie = replay(chart, cert, ledger)
    prefix = geometry(chart)
    slices = {n: reconstruct(chart, movie, tape, prefix, n) for n in range(-2, 10)}
    for index, input_receipt in e96_inputs.items():
        assert slices[int(index)][0] == input_receipt
    summary, marked, longitude = slices[-2]
    assert summary['marked_sha256'] == negative_double['marked_sha256']
    assert summary['PD_sha256'] == negative_double['PD_sha256']
    assert digest(longitude) == negative_double['framed_word_sha256']
    assert digest(marked['movie_relators'] + marked['inverse_product_longitudes']) == negative_double['filled_sha256']

    factors, values = source_replays(inputs, slices)
    inequivalent = distinctions(factors)
    knot = torus_kernel(factors, 'knot', 3)
    drilling = torus_kernel(factors, 'drilling', 10)
    assert knot['kernel_representatives'] == drilling['kernel_representatives'] == [[0, 0]]
    assert (knot['image_size'], drilling['image_size']) == (9, 100)
    residues = residue_replays(factors, values, slices)
    print(json.dumps({'source_sha256': source_hashes,
                      'marked_input_sha256': {n: packet[0]['marked_sha256'] for n, packet in slices.items()},
                      'factors': factors, 'pairwise_distinctions': inequivalent,
                      'full_product_order': 60 ** len(factors), 'knot_torus': knot,
                      'drilling_torus': drilling, 'residues': residues}, indent=2))


if __name__ == '__main__':
    main()
