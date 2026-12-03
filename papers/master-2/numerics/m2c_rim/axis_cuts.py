"""Check the turn graph supplied by complete rotated attachment words."""

import json
from pathlib import Path

from whitehead import LETTERS, cyclic_word, inverse, substitute, type_two_images, type_two_moves
from dotted_words import conjugate, cyclic, pinned, reduce_word, rotations


HERE = Path(__file__).resolve().parent


def turns(linear):
    return {tuple(sorted((left, -right))) for left, right in zip(linear, linear[1:])}


def connected(edges, omit=None):
    vertices = set(LETTERS) - {omit}
    reached = {min(vertices)}
    while True:
        adjacent = {v for edge in edges if omit not in edge and reached.intersection(edge) for v in edge}
        if adjacent.issubset(reached):
            return reached == vertices
        reached.update(adjacent)


def cut_graphs(m, lower):
    passing, failing = [], []
    for i in range(len(m)):
        m_turns = turns(m[i:] + m[:i])
        for j in range(len(lower)):
            combined = m_turns | turns(lower[j:] + lower[:j])
            if connected(combined) and all(connected(combined, omit=v) for v in LETTERS):
                passing.append((i, j))
            else:
                failing.append((i, j))
    result = dict(total=len(passing) + len(failing), biconnected=len(passing), other=len(failing))
    if failing:
        i, j = failing[0]
        edges = turns(m[i:] + m[:i]) | turns(lower[j:] + lower[:j])
        result.update(first_failed_cuts=[i, j], failed_edges=sorted(edges),
                      disconnected=not connected(edges), failing_deletions=[v for v in LETTERS if not connected(edges, omit=v)])
    return result


def main():
    source = pinned(HERE / 'three_dots.json', '35c2c0e3a0d2238d978b42f91b40c97e42fa55def746e7029c3a1c93d27cd0dd')
    pair = tuple(cyclic_word(source['words'][name]) for name in ('M', 'L'))
    moves = tuple(type_two_moves())
    stages = []
    forward = {x: (x,) for x in (1, 2, 3)}
    backward = forward.copy()
    while True:
        stage = dict(words=pair, lengths=list(map(len, pair)), graphs=cut_graphs(*pair))
        stages.append(stage)
        best, length = None, sum(map(len, pair))
        for multiplier, mask, side, images in moves:
            trial = tuple(cyclic_word(substitute(w, images)) for w in pair)
            if sum(map(len, trial)) < length:
                best, length = (trial, multiplier, mask, side, images), sum(map(len, trial))
        if best is None:
            break
        pair, multiplier, mask, side, images = best
        reverse = type_two_images(-multiplier, (set(side) - {multiplier}) | {-multiplier})
        forward = {x: substitute(w, images) for x, w in forward.items()}
        backward = {x: substitute(w, backward) for x, w in reverse.items()}
        stage['map_to_next'] = dict(multiplier=multiplier, mask=mask)

    m, lower = (tuple(source['words'][key]) for key in ('M', 'L'))
    transformed = [substitute(w, forward) for w in (m, lower)]
    stems = []
    for w in transformed:
        i = (len(w) - 1) // 2
        assert len(w) % 2 == 1 and w[:i] == inverse(w[i+1:])
        stems.append(w[:i])
    b = substitute(reduce_word(stems[0] + inverse(stems[1])), backward)
    word = reduce_word(m + conjugate(b, lower))
    control = cyclic_word(substitute(word, forward))
    assert len(control) == 2 and abs(control[0]) != abs(control[1])
    projections = {str(v): cyclic_word(x for x in word if abs(x) != v) for v in (2, 3)}
    # Powers of L are fixed by the U1-height. The two individual spectator
    # exponents leave only j=0,-2 for a two-gate exact-meridian basing.
    chosen = reduce_word(b + lower)
    two_gates = []
    for j in (0, -2):
        core = cyclic(reduce_word(inverse(m) * (-j) + chosen))
        bridge_length, remainder = divmod(len(core) - 2, 2)
        assert not remainder and bridge_length > 0
        old_dot = 2 if j == 0 else -2
        candidates = []
        for i, row in enumerate(rotations(core)):
            if row[0] == old_dot:
                opposite = row[bridge_length + 1]
                match = row[-bridge_length:] == inverse(row[1:bridge_length + 1])
                candidates.append(dict(position=i+1, opposite=opposite, inverse_tail=match,
                                       passes=opposite == -3 and match))
        assert sum(c['passes'] for c in candidates) == (1 if j == 0 else 0)
        two_gates.append(dict(j=j, cyclic_length=len(core), bridge_length=bridge_length, cuts=candidates))
    print(json.dumps(dict(stages=stages, two_gate_class=two_gates, primitive_control=dict(
        based_b=b, original_slid_word=word, transformed_cyclic=control,
        projected_cyclic_by_deleted_letter=projections)), indent=2))


if __name__ == '__main__':
    main()
