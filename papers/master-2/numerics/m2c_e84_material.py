"""Check the B47 disk position, old signed word and two old disk images."""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

from m2c_e80_replay import digest, literal_audit, one_line, order, word_image


HERE = Path(__file__).resolve().parent


def read(name):
    return json.loads((HERE / name).read_bytes())


def inverse(word):
    return word[::-1].swapcase()


def reduce_word(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return ''.join(stack)


def main():
    freeze = read('m2c_b47_freeze.json')
    material = (HERE / 'm2c_b43_material.json').read_bytes()
    assert sha256(material).hexdigest() == freeze['material_sha256']
    charts = json.loads(material)
    bands = charts['bands']
    first = bands[0]
    grid = charts['xy_denominator']
    b = Fraction(2) ** charts['ribbon_halfwidth_power_of_two']
    assert (first['station'], first['donor'], first['sign']) == (1, 1, -1)
    assert len(first['vertices_xy']) - 1 == freeze['edge_count'] == 159
    assert first['vertices_xy'][:3] == [[0, -2 * grid], [0, -grid], [-grid // 2, -grid]]
    assert first['time_ends_over_256'] == [2, 3] and first['foot_xy'] == [1, 0]

    phases = [2 * b, Fraction(1, 8) - 2 * b, Fraction(1, 8) + 2 * b]
    radius = Fraction(1, 4096)
    z0, z1 = map(Fraction, freeze['edge_parameter_interval'])
    # At each endpoint |logit(H)| < 1/2, with exp(1/2) < 2.
    assert z1 == 1 - z0 and 1 / z0 - 1 / z1 < Fraction(1, 2)
    assert 0 < phases[0] < phases[1] < phases[2] < Fraction(1, 3)
    t0, t1 = [(2 + (1 + z) / 159) / 256 for z in (z0, z1)]
    assert Fraction(2, 256) < t0 < t1 < Fraction(3, 256)
    assert -1 < -Fraction(1, 3) - radius < -Fraction(1, 6) + radius < -Fraction(1, 16)

    ledger = read('m2c_b42_split_handle.json')
    donor_words = ledger['relators']
    tape = []
    framings = []
    used_signs = [0, 0]
    framing = 0
    for row in bands:
        donor, sign, basing = row['donor'] - 1, row['sign'], row['basing']
        relator = donor_words[donor]
        tape.append(basing + (relator if sign == 1 else inverse(relator)) + inverse(basing))
        framing -= 2 * sign * used_signs[1 - donor]
        framings.append(framing)
        used_signs[donor] += sign
    tape = ''.join(tape)
    assert len(tape) == 1687 and reduce_word(tape) == 'y'
    assert used_signs == [-1, 0] and framings[-1] == 0

    marked = json.loads(subprocess.check_output([
        sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export',
    ]))['marked']
    assert digest(marked) == freeze['old_marked_sha256']
    assert marked['movie'][3][2][:3] == [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]
    assert marked['movie_relators'][:3] == [
        [-34, 33, 33, -33], [-35, 32, 32, -32], [-36, 32, 34, -32],
    ]
    lifts = read('m2c_b46_two_lifts.json')
    results = []
    for colors in (lifts['assignment'], lifts['independent_lift']['assignment']):
        receipt, images = literal_audit(marked, colors)
        disk = word_image([36, 35], images)
        assert disk == word_image([32, 33], images) and one_line(disk) == '04132'
        assert receipt['failed_physical_relators'] == 0 and order(disk) == 3
        results.append({'lift_sha256': receipt['lift_sha256'],
                        'meridian': one_line(images[32]), 'disk': one_line(disk),
                        'A': one_line(images[35]), 'B': one_line(images[36])})

    print(json.dumps({'crossing_phases': list(map(str, phases)),
                      'splice_times': list(map(str, (t0, t1))),
                      'tape_sha256': sha256(tape.encode()).hexdigest(),
                      'tape_counts': Counter(tape), 'framings': framings,
                      'disk_word': [36, 35], 'lifts': results}, indent=2))


if __name__ == '__main__':
    main()
