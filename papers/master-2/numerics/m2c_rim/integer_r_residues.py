"""B40. Glue the signed five-strand action to the two R exteriors over a prime field."""

from argparse import ArgumentParser
from collections import Counter
from hashlib import sha256
from itertools import product
import json
from pathlib import Path

from drilled_ranks import dimensions, presentation, rank


HERE = Path(__file__).resolve().parent
R_PIN = '541f32ad3784c65f53a1b332c4d1c04b8c9e2b1bddab355f4cc4f0b1e5c6e486'
AFFINE_PIN = '41d92dc583a2386c66cb35e7d4b8c0d77e950c4ef013605124af54371df266ec'
LOCAL = set(range(1814, 1822))
# Order is A, X0, X1, X2, X3. Each tuple follows the physical K arrow.
RUNS = ((1814, 1815, 1816, 1817, 1821, 1820, 1819, 1818),
        (1818, 1814), (1815, 1819), (1820, 1816), (1817, 1821))
SLOTS = ('U0', 'U1', 'R', 'K', 'upper', 'lower')


def pin(name, checksum):
    raw = (HERE / name).read_bytes()
    assert sha256(raw).hexdigest() == checksum
    return json.loads(raw)


def cut_word(word):
    result = []
    i = 0
    while i < len(word):
        if word[i][0] not in LOCAL:
            result.append(word[i])
            i += 1
            continue
        end = i + 1
        while end < len(word) and word[end][0] in LOCAL:
            end += 1
        run = tuple(c for c, _ in word[i:end])
        strand = RUNS.index(run)
        result.append((-10 - strand, 0))
        i = end
    return result


def exterior(chart, kept):
    words = {s: cut_word(chart['component_entries_by_live_slot'][s]) for s in kept}
    counts = Counter(c for w in words.values() for c, _ in w)
    signs = dict(zip(chart['crossing_labels'], chart['crossing_signs'], strict=True))
    owner, over, predecessor, ends = {}, {}, {}, {}
    for s, word in words.items():
        starts = [c for c, slot in word if c < 0 or (counts[c] == 2 and slot % 2 == 0)]
        active = starts[-1] if starts else -100 - s
        owner[active] = s
        for c, slot in word:
            if c < 0:
                strand = -10 - c
                ends[strand] = (c, active) if strand in (1, 3) else (active, c)
                owner[c] = s
                active = c
            elif counts[c] == 2:
                if slot % 2:
                    over[c] = active
                else:
                    predecessor[c], active = active, c
                    owner[c] = s
            if s == 3 and (c, slot) == (10, 0):
                kmark = active
    assert set(ends) == set(range(5)) and over.keys() == predecessor.keys()
    crossing_rows = [(c, predecessor[c], over[c], signs[c]) for c in sorted(over)]
    return owner, crossing_rows, kmark, tuple(ends[j] for j in range(5))


def power_matrix(t, n, p):
    """In column coordinates compute the image of each standard basis input."""
    q = pow(t, -1, p)
    Q = pow(q, n, p)
    columns = []
    for j in range(5):
        a, *b = [int(i == j) for i in range(5)]
        h = b[1] - b[0] + b[3] - b[2]
        new_a = a + (1 - Q) * h
        new_b = [Q * x + (1 - Q) * (a + h) - n * (1 - q) * Q * h for x in b]
        columns.append([v % p for v in [new_a, *new_b]])
    return list(zip(*columns, strict=True))


def sparse(terms, p):
    row = Counter()
    for k, v in terms:
        row[k] += v
    return {k: v % p for k, v in row.items() if v % p}


def compress(data, char, p, centralizing):
    owner, crossings, kmark, ends = data
    boundary = {col for pair in ends for col in pair}
    rows = []
    for c, before, over, sign in crossings:
        t, u = char[owner[c]], char[owner[over]]
        values = (u, -1, 1 - t) if sign == 1 else (1, -u, t - 1)
        rows.append(sparse(zip((c, before, over), values, strict=True), p))
    if centralizing:
        rows.append(sparse(((kmark, 1 - char[1]), (-500, char[3] - 1)), p))
    pivots = {}
    retained = []
    for row in sorted(rows, key=len):
        while row:
            candidates = row.keys() - boundary
            if not candidates:
                retained.append(row)
                break
            k = max(candidates)
            if k not in pivots:
                scale = pow(row[k], -1, p)
                pivots[k] = {v: a * scale % p for v, a in row.items()}
                break
            scale = row[k]
            row = sparse([*row.items(), *((v, -scale*a) for v, a in pivots[k].items())], p)
    return ends, len(owner) + int(centralizing) - len(pivots), retained


def glue(compact, matrix, p):
    ends, variables, outside_rows = compact
    rows = [r.copy() for r in outside_rows]
    for (_, out), coeffs in zip(ends, matrix, strict=True):
        terms = [(out, 1)]
        terms.extend((start, -v) for (start, _), v in zip(ends, coeffs, strict=True))
        rows.append(sparse(terms, p))
    return variables - rank(rows, p)


def both(compact, t, n, p):
    matrix = power_matrix(t, n, p)
    return tuple(glue(data, matrix, p) for data in compact)


def compact_pair(exteriors, char, p):
    return [compress(e, char, p, i == 1) for i, e in enumerate(exteriors)]


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--short-cover', action='store_true',
                        help='replay the seven named triples in the master proof')
    args = parser.parse_args()
    freeze = pin('physical_R_freeze.json', R_PIN)
    baseline = pin('physical_characters.json', AFFINE_PIN)['released_tests']['R']['cases']
    charts = {n: freeze['cases'][key]['full_chart'] for n, key in
              ((0, 'control'), (1, 'plus'), (-1, 'minus'))}
    orders = ((1, 2, 3), (2, 3))
    exteriors = [exterior(charts[0], s) for s in orders]
    for chart in charts.values():
        assert exteriors == [exterior(chart, s) for s in orders]
    controls = {}
    for n, key in ((0, 'control'), (1, 'plus'), (-1, 'minus')):
        controls[n] = []
        for row in baseline[key]['tests'].values():
            p = row['prime']
            char = {s: row['character'][SLOTS[s]] for s in orders[0]}
            result = both(compact_pair(exteriors, char, p), char[3], n, p)
            assert list(result) == [row[k]['nullity'] for k in ('actual', 'centralizing')]
            controls[n].append(result)

    p, period = 7, 42
    remaining = set(range(period))
    witnesses = []
    triples = [(2, 4, 2), *product(range(1, p), repeat=3)]
    if args.short_cover:
        triples = [(2, 4, 2), (3, 6, 2), (6, 6, 3), (2, 2, 2),
                   (2, 3, 3), (3, 4, 5), (2, 2, 6)]
    for values in dict.fromkeys(triples):
        if not remaining:
            break
        char = dict(zip(orders[0], values, strict=True))
        compact = compact_pair(exteriors, char, p)
        # Check the absolute gluing with the intact frozen crossing systems, also
        # for each new multiplier choice, before testing other powers.
        for n, chart in charts.items():
            reference = tuple(dimensions(presentation(chart, s), char, p, local_model=(i == 1))['dimension']
                              for i, s in enumerate(orders))
            assert both(compact, char[3], n, p) == reference
        identity = [tuple(int(i == j) for j in range(5)) for i in range(5)]
        assert power_matrix(char[3], period, p) == identity
        separated = {}
        for n in sorted(remaining):
            actual, model = both(compact, char[3], n, p)
            if actual != model:
                separated[n] = (actual, model)
        if separated:
            witnesses.append(dict(multipliers=values, new_classes=separated))
            remaining.difference_update(separated)
    result = dict(task='SP4-M2C B40', freeze_sha256=R_PIN, affine_sha256=AFFINE_PIN,
                  exterior=[dict(cuts=e[3], Kmark=e[2], variables=len(e[0]), rows=len(e[1])) for e in exteriors],
                  controls=controls, field=p, period=period, witnesses=witnesses, remaining=sorted(remaining))
    assert not remaining, f"Unseparated classes modulo {period}: {sorted(remaining)}"
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
