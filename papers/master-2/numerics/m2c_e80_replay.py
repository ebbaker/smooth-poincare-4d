"""Audit one B46 lift using literal movie events, indexed words and permutations."""

import argparse
from collections import Counter, deque
from hashlib import sha256
from itertools import permutations
import json
from pathlib import Path
import subprocess
import sys


HERE = Path(__file__).resolve().parent
MARKED = 'dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82'
FROZEN = 'f614228a44298cf94c4de9c0e45cc3ec2a694b46b71a9cd0f0ca87249dc70664'
IDENTITY = tuple(range(5))
PALETTE = [p for p in permutations(IDENTITY)
           if sum(p[i] > p[j] for i in IDENTITY for j in range(i + 1, 5)) % 2 == 0]
INDEX = {p: i for i, p in enumerate(PALETTE)}
Y_UNFILLED = [
    1, 1, 1, 1, 51, 1, 7, 39, 15, 1, 51, 49, 24, 2, 5, 49, 52, 10, 2, 49,
    5, 39, 2, 37, 24, 2, 52, 9, 19, 1,
    16, 0, 6, 15, 6, 2, 1, 28, 10, 37, 6, 2, 6, 49, 4, 7, 40, 6, 10, 10,
    37, 5, 22, 28, 40, 6, 19, 10, 9, 19, 9,
]


def compose(p, q):
    return tuple(p[i] for i in q)


def inverse(p):
    return tuple(p.index(i) for i in IDENTITY)


def order(p):
    result, n = p, 1
    while result != IDENTITY:
        result = compose(result, p)
        n += 1
    return n


def digest(data):
    return sha256(json.dumps(data, separators=(',', ':'), sort_keys=True).encode()).hexdigest()


def letter_image(letter, values):
    return values[letter] if letter > 0 else inverse(values[-letter])


def word_image(word, values):
    result = IDENTITY
    for letter in word:
        result = compose(result, letter_image(letter, values))
    return result


def indexed_lift(marked, roots, sections):
    names = marked['generator_names']
    cups = [i for i, name in enumerate(names, 1) if name.startswith('cup ')]
    assert cups[0] == 32 and len(cups) == len(roots) == 30
    assert names[31] == 'cup L/R' and all(names[i - 1] == 'cup R/B' for i in cups[1:])
    values = dict(enumerate(sections, 1))
    values[cups[0]] = roots[0]
    values.update((i, inverse(q)) for i, q in zip(cups[1:], roots[1:], strict=True))
    for relator in marked['movie_relators']:
        if len(relator) == 4:
            target, by, old, undo = relator
            assert target < 0 and -target not in values and by == -undo
            assert names[-target - 1].startswith('crossing ')
            values[-target] = word_image((by, old, undo), values)
    assert set(values) == set(range(1, 16_282))
    return values


def chronological_lift(marked, roots, sections):
    """Track the literal ordered movie without the compressed station or block words."""
    names = [f'initial {i}' for i in range(31)]
    initial = dict(enumerate(range(1, 32)))
    active = initial.copy()
    values = dict(enumerate(sections, 1))
    relations = []
    slopes = {0: [], 1: []}
    root_colors = iter(roots)
    for event, *args in marked['movie']:
        if event == 'cup':
            left, right = args
            assert left not in active and right not in active
            names.append(f'cup {left}/{right}')
            raw = len(names)
            q = next(root_colors)
            values[raw] = q if (left, right) == ('L', 'R') else inverse(q)
            active[left], active[right] = -raw, raw
        elif event == 'cap':
            left, right = args
            relations.append([active.pop(left), active.pop(right)])
        elif event == 'rename':
            old, new = args
            assert new not in active
            active[new] = active.pop(old)
        else:
            assert event == 'crossings'
            _, crossings = args
            for high, low, sign in crossings:
                names.append(f'crossing {high}/{low}')
                raw, by, old = len(names), sign * active[low], active[high]
                conjugator, prior = letter_image(by, values), letter_image(old, values)
                values[raw] = compose(compose(conjugator, prior), inverse(conjugator))
                relations.append([-raw, by, old, -by])
                active[high] = raw
                if high in slopes:
                    slopes[high].append(by)
    assert next(root_colors, None) is None and set(active) == set(initial)
    relations.extend([-initial[i], active[i]] for i in range(31))
    assert names == marked['generator_names'] and relations == marked['movie_relators']
    assert [slopes[i][::-1] for i in range(2)] == marked['inverse_product_longitudes']
    return values


def literal_audit(marked, colors):
    assert len(colors) == 61 and all(0 <= c < len(PALETTE) for c in colors)
    roots = [PALETTE[i] for i in colors[:30]]
    sections = [PALETTE[i] for i in colors[30:]]
    values = indexed_lift(marked, roots, sections)
    assert values == chronological_lift(marked, roots, sections)
    movie = marked['movie_relators']
    slopes = marked['inverse_product_longitudes']
    assert len(movie) == 16_281 and list(map(len, slopes)) == [1494, 193]
    failed = [i for i, word in enumerate(movie, 1) if word_image(word, values) != IDENTITY]
    longitudes = [INDEX[word_image(word, values)] for word in slopes]
    lift = [INDEX[values[i]] for i in range(1, len(values) + 1)]
    report = {'seed': [lift[31], *lift[:2]], 'generators': len(values),
              'checked_movie_relators': len(movie), 'failed_movie_relators_1based': failed,
              'inverse_product_longitudes': longitudes,
              'checked_physical_relators': len(movie + slopes),
              'failed_physical_relators': len(failed) + sum(color != 0 for color in longitudes),
              'lift_sha256': digest(lift)}
    return report, values


def generated_group(generators):
    # A finite monoid generated by permutations is already the generated group.
    seen = {IDENTITY}
    pending = deque([IDENTITY])
    while pending:
        vertex = pending.popleft()
        for generator in generators:
            candidate = compose(vertex, generator)
            if candidate not in seen:
                seen.add(candidate)
                pending.append(candidate)
    return seen


def one_line(p):
    return ''.join(map(str, p))


def audit_image(values):
    image = generated_group(set(values.values()))
    assert image == set(PALETTE) and len(image) == 60
    h = values[32]
    generator = next(i for i in range(1, len(values) + 1)
                     if generated_group((h, values[i])) == image)
    return {'positive_meridian': '+g32', 'meridian_one_line': one_line(h),
            'meridian_order': order(h), 'image': 'A5', 'image_order': len(image),
            'generator_pair': [32, generator], 'generator_pair_one_line': [one_line(h), one_line(values[generator])],
            'image_element_orders': dict(sorted(Counter(map(order, image)).items()))}


def candidate_trace(path):
    if path is None:
        return json.loads((HERE / 'm2c_e80_replay.json').read_text())['witness']['colors']
    records = map(json.loads, path.read_text().splitlines())
    witness, = (r['witness'] for r in records if r.get('seed') == [1, 0, 2] and 'witness' in r)
    return witness


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--direct-receipt', type=Path)
    colors = candidate_trace(parser.parse_args().direct_receipt)
    raw = subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py', '--export'])
    marked = json.loads(raw)['marked']
    assert digest(marked) == MARKED
    assert marked['initial_holes'] == [1, 2] and marked['root_meridian'] == 32
    frozen = (HERE / 'm2c_b46_orbits.json').read_bytes()
    assert sha256(frozen).hexdigest() == FROZEN
    assert json.loads(frozen)['sides']['Y'] == ['h', 'k', 0]

    witness, values = literal_audit(marked, colors)
    assert witness['seed'] == [1, 0, 2] and witness['failed_physical_relators'] == 0
    image = audit_image(values)
    assert image['meridian_order'] == 3
    y_before_filling, _ = literal_audit(marked, Y_UNFILLED)
    assert y_before_filling['seed'] == [1, 16, 0]
    assert not y_before_filling['failed_movie_relators_1based']
    assert y_before_filling['inverse_product_longitudes'] == [48, 53]
    b45 = json.loads((HERE / 'm2c_b45_replay.json').read_text())['unfilled_control']
    x_before_filling, _ = literal_audit(marked, b45['colors'])
    assert x_before_filling['seed'] == [1, 0, 1]
    assert not x_before_filling['failed_movie_relators_1based']
    assert x_before_filling['inverse_product_longitudes'] == [0, 2]
    mutated = colors.copy()
    mutated[1] = INDEX[inverse(PALETTE[mutated[1]])]
    mutation, _ = literal_audit(marked, mutated)
    assert mutation['failed_movie_relators_1based']
    identity, _ = literal_audit(marked, [0] * 61)
    assert identity['failed_physical_relators'] == 0

    report = {'marked_sha256': MARKED, 'frozen_orbit_list_sha256': FROZEN,
              'fresh_y_orbits_started': 0, 'fresh_y_orbits_completed': 0,
              'witness': {'colors': colors, **witness, **image},
              'controls': {'E77_Y_unfilled': y_before_filling, 'B45_X_unfilled': x_before_filling,
                           'witness_with_second_positive_root_inverted': mutation,
                           'all_identity': identity}}
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
