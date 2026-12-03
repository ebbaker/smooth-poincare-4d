"""Read the framed attachments in two different two-dot unlink exteriors."""

import json
from collections import Counter
from hashlib import sha256
from pathlib import Path


HERE = Path(__file__).resolve().parent
OWNER = HERE.parents[2] / "investigations-2" / "09_embedded_surface_disproof"
RAW = OWNER / "02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json"
POSITIVE = OWNER / "numerics/e142_trefoil_gate.json"
RIM = HERE / "charts.json"
U, A = (1,), (2,)


def pinned(path, digest):
    data = path.read_bytes()
    assert sha256(data).hexdigest() == digest
    return json.loads(data)


def reduce_word(letters):
    result = []
    for letter in letters:
        if result and result[-1] == -letter:
            result.pop()
        else:
            result.append(letter)
    return tuple(result)


def inverse(word):
    return tuple(-letter for letter in reversed(word))


def conjugate(by, word):
    return reduce_word(by + word + inverse(by))


def cyclic(word):
    word = reduce_word(word)
    while len(word) >= 2 and word[0] == -word[-1]:
        word = word[1:-1]
    return word


def rotations(word):
    return [word[i:] + word[:i] for i in range(len(word))]


def lift_coefficients(word):
    height = 0
    data = Counter()
    for letter in word:
        if abs(letter) == 2:
            height += letter // 2
        else:
            data[height] += letter
    return height, {k: v for k, v in sorted(data.items()) if v}


def chart_words(chart, spectator):
    words = [tuple(map(tuple, row)) for row in chart['component_entries_by_live_slot']]
    signs = dict(zip(chart['crossing_labels'], chart['crossing_signs'], strict=True))
    inward = {visit for row in words for visit in row}
    for c, sign in signs.items():
        assert sign == (1 if ((c, 0) in inward) != ((c, 1) in inward) else -1)

    hit_count = Counter(c for i in (1, spectator) for c, _ in words[i])
    if spectator == 2:
        assert max(hit_count.values()) == 1
        over = {c: factor for i, factor in [(1, U), (2, A)] for c, s in words[i] if s % 2}
    else:
        # Read every retained crossing, with positive meridians x19 = u, x29 = a.
        colors = {19: U, 29: A, 6: conjugate(inverse(A), U), 7: conjugate(inverse(U), A)}
        colors[27] = conjugate(inverse(A), colors[7])
        colors[36] = conjugate(colors[27], colors[6])
        colors[137] = conjugate(A, colors[36])
        assert set(colors) == {c for c, count in hit_count.items() if count == 2}
        over, before = {}, {}
        for i in (0, 1):
            current = next(c for c, slot in reversed(words[i]) if c in colors and not slot % 2)
            for c, slot in words[i]:
                if slot % 2:
                    over[c] = colors[current]
                elif c in colors:
                    before[c], current = colors[current], c
        for c, expected in colors.items():
            by = inverse(over[c]) if signs[c] == 1 else over[c]
            assert conjugate(by, before[c]) == expected

    def read(i, start):
        j = words[i].index(start)
        letters = []
        for c, slot in words[i][j:] + words[i][:j]:
            if not slot % 2 and c in over:
                letters.extend(over[c] if signs[c] == 1 else inverse(over[c]))
        return reduce_word(letters)

    return read(3, (70, 0)), read(5, (141, 1))


def split_cuts(m, lower):
    # Valid in this case because the cyclic length forces disjoint axes.
    core = cyclic(m)
    target = cyclic(inverse(lower))
    gap = len(core) - 1 - len(target)
    assert gap > 0
    if gap % 2:
        return []
    length = gap // 2
    matches = []
    for i, row in enumerate(rotations(core)):
        bridge = row[1:1 + length]
        other = row[1 + length:1 + length + len(target)]
        if row[:1] == U and other in rotations(target) and row[-length:] == inverse(bridge):
            matches.append(dict(offset=i, bridge=bridge, inverse_lower=other))
    return matches


def main():
    raw = pinned(RAW, 'ae12a8c785b4bf6ceec23f87ff7bf2a6b5ff39d7e6639add514b71c2c5600bbd')
    parent = pinned(POSITIVE, '40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027')
    trial = pinned(RIM, 'a0bb3bfdab335193eb799aa2936d037272e81d6bb22067167f14136141c07133')
    charts = {'raw': raw['chart_in_raw_slots_and_inherited_printed_arrows']}
    charts['parent'] = next(row['full_chart'] for row in parent['turns'] if row['core_turn'] == 1)
    charts.update({str(row['core_turn']): row['full_chart'] for row in trial['turns']})
    result = {}
    for spectator in (0, 2):
        by_chart = {}
        for name, chart in charts.items():
            m, lower = chart_words(chart, spectator)
            representative = cyclic(m)
            height, coeff = lift_coefficients(m)
            by_chart[name] = dict(word=m, lower=lower, cyclic=representative, other_exponent=height,
                                  coefficients=coeff, positive=representative.count(1),
                                  negative=representative.count(-1))
        by_chart['factor_cuts'] = split_cuts(*chart_words(charts['raw'], spectator))
        result[f'U{spectator}'] = by_chart
    for name in ('parent', '-1', '1'):
        assert (result['U0'][name]['positive'], result['U0'][name]['negative']) == (3, 2)
        assert result['U0'][name]['other_exponent'] == 0
    for name, counts in [('parent', (2, 1)), ('-1', (1, 0)), ('1', (3, 2))]:
        assert (result['U2'][name]['positive'], result['U2'][name]['negative']) == counts
        assert result['U2'][name]['other_exponent'] == 0
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
