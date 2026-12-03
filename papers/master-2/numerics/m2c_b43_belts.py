"""Replay the upper ray intersections directly from the B43 strip charts."""
from collections import Counter
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent


def inverse(word):
    return word[::-1].swapcase()


def reduce_letters(word):
    stack = []
    for letter in word:
        if stack and stack[-1] == letter.swapcase():
            stack.pop()
        else:
            stack.append(letter)
    return ''.join(stack)


def replay():
    raw = (HERE / 'm2c_b43_material.json').read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    assert digest == '124f44695686b8b9b6c2e92feb3ef8dddc3b1c0657232188e95b18f1cd0c67a1'
    charts = json.loads(raw)
    ledger = json.loads((HERE / 'm2c_b42_split_handle.json').read_bytes())
    grid = charts['xy_denominator']
    rails = Counter()
    donor_hits = [Counter(), Counter()]
    tape = []
    for row in charts['bands']:
        vertices = row['vertices_xy']
        whisker = []
        for (x, y), (xx, yy) in zip(vertices, vertices[1:]):
            if y != grid or yy != grid:
                continue
            for wall, letter in ((-grid, 'x'), (grid, 'y')):
                if min(x, xx) < wall < max(x, xx):
                    whisker.append(letter if xx < x else letter.upper())
        path = ''.join(whisker)
        assert path == row['basing']
        rails.update(path)
        index = row['donor'] - 1
        donor = ledger['relators'][index]
        if row['sign'] < 0:
            donor = inverse(donor)
        donor_hits[index].update(donor)
        tape.append(path + donor + inverse(path))
    word = ''.join(tape)
    assert reduce_letters(word) == 'y' and reduce_letters(inverse(word)) == 'Y'
    assert Counter(word) == {'y':97, 'Y':96, 'x':747, 'X':747}
    return {'charts_sha256':digest, 'stations':len(tape), 'outgoing_rails':dict(rails),
            'oriented_donor_slots':[dict(c) for c in donor_hits],
            'raw_length':len(word), 'reduced_word':reduce_letters(word),
            'upper_y_ray':{'positive':word.count('y'), 'negative':word.count('Y'),
                           'total':word.lower().count('y')}}


if __name__ == '__main__':
    print(json.dumps(replay(),indent=2))
