"""Expand the B47 marked movie, certify the collapse word by word, and evaluate both B46 pullbacks.

Run without arguments for the small receipt. --export streams the complete new marked
presentation and the word image of every generator. The large export is reproducible.
"""
import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys

from m2c_b44_exterior import PlanarDiagram, Presentation, evaluate, inverse
from m2c_e80_replay import INDEX, PALETTE, IDENTITY, digest, indexed_lift, word_image, order


HERE = Path(__file__).resolve().parent
FREEZE = '38dbe870b90396f46b76b1a99b794e5a593a3ce82e551269205f12e8eb0eb4f9'
FIRST_THREE = [['B', 'R', -1], ['A', 'L', -1], ['B', 'L', -1]]


def local_movie(braid):
    """Up-lanes are ordered A then B. On their nested returns the order reverses."""
    lanes = [('A', 'B'), ('A2', 'B2'), ('A3', 'B3')]
    returns = {name: name + 'r' for lane in lanes[1:] for name in lane}
    for lane in lanes[1:]:
        for high in lane:
            yield ['cup', high, returns[high]]
    crossings = []
    for letter in braid:
        i = abs(letter)-1
        left, right = lanes[i:i+2]
        # b crosses c first; take a/c before the disjoint commuting b/d exchange.
        for a, b in [(left[1], right[0]), (left[0], right[0]),
                     (left[1], right[1]), (left[0], right[1])]:
            crossings.append([a, b, 1] if letter > 0 else [b, a, -1])
        lanes[i], lanes[i+1] = right, left
    yield ['crossings', 'paired figure-eight braid', crossings]
    for i, ret in [(2, ('B3r', 'A3r')), (1, ('B2r', 'A2r'))]:
        for high, other in zip(lanes[i][::-1], ret):
            yield ['cap', high, other]
    for name, out in zip(lanes[0], ('A', 'B')):
        yield ['rename', name, out]


def elementary(event):
    if event[0] == 'crossings':
        for crossing in event[2]:
            yield ('crossing', *crossing)
    else:
        yield tuple(event)


def extend_movie(old, braid):
    for event in old:
        if event[:2] != ['crossings', 'station 1']:
            yield False, event
            continue
        assert event[2][:3] == FIRST_THREE and event[2][3] == [0, 'A', 1]
        yield False, ['crossings', 'station 1 before box', event[2][:3]]
        for inside in local_movie(braid):
            yield True, inside
        yield False, ['crossings', 'station 1 after box', event[2][3:]]


def pack(group, movie):
    return {'initial_holes': [group.initial[i] for i in (0, 1)], 'root_meridian': group.meridian,
            'generator_names': group.names, 'movie_relators': group.relators,
            'inverse_product_longitudes': group.fillings, 'movie': movie}


def build(marked, braid):
    """Images take values in free words on old generator names, prior to imposing relators."""
    old, new = Presentation(range(31)), Presentation(range(31))
    diagram = PlanarDiagram(range(31))
    images = {i: [i] for i in range(1, 32)}
    old_relator_rows = []
    local_rows = []
    output_movie = []
    local_cups = {}
    for inside, event in extend_movie(marked['movie'], braid):
        output_movie.append(event)
        if inside and not local_cups:
            a, b = old.current['A'], old.current['B']
            assert (a, b) == (35, 36)
            disk = [b, a]
            # Incoming core lanes 1,2,3 have pair exponents 0,0,1.
            local_cups = {'A2': [-a], 'B2': [-b],
                          'A3': disk + [-a] + inverse(disk),
                          'B3': disk + [-b] + inverse(disk)}
        if event[:2] == ['crossings', 'station 1 after box']:
            assert set(old.current) == set(new.current)
            assert all(evaluate([g], images) == [old.current[t]] for t, g in new.current.items())
        for kind, *args in elementary(event):
            getattr(new, kind)(*args)
            getattr(diagram, kind)(*args)
            if inside:
                if kind == 'cup':
                    images[len(new.names)] = local_cups[args[0]]
                elif kind == 'crossing':
                    images[len(new.names)] = evaluate(new.relators[-1][1:], images)
                if kind in ('crossing', 'cap'):
                    local_rows.append(len(new.relators)-1)
            else:
                getattr(old, kind)(*args)
                if kind in ('cup', 'crossing'):
                    images[len(new.names)] = [len(old.names)]
                if kind in ('crossing', 'cap'):
                    old_relator_rows.append(len(new.relators)-1)
    first_seam = len(new.relators)
    old.finish()
    new.finish()
    diagram.finish()
    old_relator_rows.extend(range(first_seam, len(new.relators)))
    assert pack(old, marked['movie']) == marked
    units = {i: [i] for i in range(1, len(old.names)+1)}
    assert sorted(old_relator_rows + local_rows) == list(range(len(new.relators)))
    for row, old_word in zip(old_relator_rows, old.relators, strict=True):
        assert evaluate(new.relators[row], images) == evaluate(old_word, units)
    assert all(not evaluate(new.relators[row], images) for row in local_rows)
    assert [evaluate(w, images) for w in new.fillings] == [evaluate(w, units) for w in old.fillings]
    # Every old generator occurs as a singleton new-generator image.
    assert set(range(1,len(old.names)+1)) <= {w[0] for w in images.values() if len(w) == 1}
    assert new.meridian == old.meridian == 32 and images[32] == [32]
    return pack(new, output_movie), images, diagram, old_relator_rows, local_rows


def companion_extension(new, pullback, images):
    """Test the formal owner's four raw colors on this same fixed outside coloring."""
    values = pullback.copy()
    values.update(zip(range(37, 41), (PALETTE[i] for i in (9, 4, 9, 7)), strict=True))
    for expected, word in enumerate(new['movie_relators'][3:19], 41):
        assert -word[0] == expected
        values[expected] = word_image(word[1:], values)
    words = new['movie_relators'] + new['inverse_product_longitudes']
    assert all(word_image(word, values) == IDENTITY for word in words)
    assert (values[46], values[48]) == (values[35], values[36])
    commutator = [36, 35, -38, -37, -35, -36, 37, 38]
    assert evaluate(commutator, images) == []
    separator = word_image(commutator, values)
    assert separator == (0, 2, 1, 4, 3)
    return {'cup_indices': [9, 4, 9, 7], 'filled_relations': len(words),
            'separating_commutator': list(separator),
            'lift_sha256': digest([INDEX[values[i]] for i in range(1, len(values) + 1)])}


def color_receipt(old, new, images, assignment):
    base = indexed_lift(old, [PALETTE[i] for i in assignment[:30]],
                        [PALETTE[i] for i in assignment[30:]])
    lift = {i: word_image(w, base) for i, w in images.items()}
    old_words = old['movie_relators'] + old['inverse_product_longitudes']
    assert all(word_image(w, base) == IDENTITY for w in old_words)
    words = new['movie_relators'] + new['inverse_product_longitudes']
    assert all(word_image(w, lift) == IDENTITY for w in words)
    assert INDEX[lift[32]] == 1 and INDEX[lift[4]] == 15
    corrupted = lift.copy()
    corrupted[41] = IDENTITY if lift[41] != IDENTITY else PALETTE[1]
    failures = [i for i, w in enumerate(words,1) if word_image(w, corrupted) != IDENTITY]
    assert failures
    axis = word_image([36,35], base)
    return {'seed': [INDEX[lift[i]] for i in (32,1,2)], 'meridian': list(lift[32]),
            'axis_index': INDEX[axis], 'axis_one_line': list(axis), 'axis_order': order(axis),
            'incoming_rails': [INDEX[base[i]] for i in (35,36)],
            'new_cup_generator_colors': [INDEX[lift[i]] for i in range(37,41)],
            'all_movie': len(new['movie_relators']), 'slopes': [INDEX[word_image(w, lift)] for w in words[-2:]],
            'lift_sha256': digest([INDEX[lift[i]] for i in range(1,len(lift)+1)]),
            'corrupted_g41_failed_relators': failures,
            'extra_companion_extension': companion_extension(new, lift, images)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', action='store_true')
    args = parser.parse_args()
    raw = (HERE / 'm2c_b47_freeze.json').read_bytes()
    assert sha256(raw).hexdigest() == FREEZE
    spec = json.loads(raw)
    old = json.loads(subprocess.check_output([sys.executable, '-B', HERE / 'm2c_b44_exterior.py',
                                             '--export']))['marked']
    assert digest(old) == spec['old_marked_sha256']
    new, images, diagram, old_rows, local_rows = build(old, spec['macro_braid'])
    image_list = [images[i] for i in range(1,len(images)+1)]
    if args.export:
        print(json.dumps({'marked': new, 'PD': diagram.pd, 'new_to_old': image_list},
                         separators=(',', ':')))
        return
    witnesses = json.loads((HERE / 'm2c_b46_two_lifts.json').read_text())
    report = {'freeze_sha256': FREEZE, 'old_marked_sha256': digest(old),
              'new_marked_sha256': digest(new), 'PD_sha256': digest(diagram.pd),
              'new_to_old_sha256': digest(image_list), 'hole_edges': diagram.hole_edge_labels,
              'generators': len(new['generator_names']), 'crossings': len(diagram.pd),
              'relator_arities': dict(Counter(map(len,new['movie_relators']))),
              'old_movie_rows_matched': len(old_rows), 'new_local_rows_freely_trivial': len(local_rows),
              'original_slope_lengths': list(map(len, new['inverse_product_longitudes'])),
              'total_filled_relators': len(new['movie_relators'])+2,
              'witnesses': [color_receipt(old, new, images, item['assignment'])
                            for item in [witnesses, witnesses['independent_lift']]]}
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
