"""Solve the marked conjugacy equation and certify a shortest detour spelling."""

from collections import Counter
from functools import lru_cache
import json
from pathlib import Path

from dotted_words import U, conjugate, cyclic, inverse, pinned, reduce_word, rotations, split_cuts


HERE = Path(__file__).resolve().parent


def kernel_letters(word):
    height = 0
    factors = []
    for letter in word:
        if abs(letter) == 1:
            height += letter
        else:
            factors.append((height, letter))
    assert height == 0
    return tuple(factors)


def height_word(height):
    return ((1,) if height >= 0 else (-1,)) * abs(height)


def lift(factors):
    return reduce_word(letter for h, x in factors for letter in conjugate(height_word(h), (x,)))


def shortest_spelling(letters):
    """First position is exposed, or pairs with an inverse over a nested interval."""
    @lru_cache(None)
    def solve(i, j):
        if i == j:
            return 0, (), ()
        height, x = letters[i]
        cost, tail, pairs = solve(i + 1, j)
        best = (1 + cost, (((), i),) + tail, pairs)
        for k in range(i + 1, j):
            if letters[k] != (height, -x):
                continue
            left, inside, inner_pairs = solve(i + 1, k)
            right, outside, outer_pairs = solve(k + 1, j)
            if left + right < best[0]:
                terms = tuple(((letters[i],) + stem, site) for stem, site in inside)
                best = left + right, terms + outside, ((i, k),) + inner_pairs + outer_pairs
        return best

    minimum, terms, pairs = solve(0, len(letters))
    factors = []
    for stem, site in terms:
        h, x = letters[site]
        by = reduce_word(lift(stem) + height_word(h))
        while by and abs(by[-1]) == abs(x):
            by = by[:-1]
        factors.append(dict(index=site+1, whisker=by, meridian=x))
    result = reduce_word(c for f in factors for c in conjugate(f['whisker'], (f['meridian'],)))
    assert result == lift(letters) and len(factors) == minimum
    return dict(minimum=minimum, matched_pairs=sorted((i+1,j+1) for i,j in pairs), factors=factors)


def main():
    source = pinned(HERE / 'three_dots.json', '35c2c0e3a0d2238d978b42f91b40c97e42fa55def746e7029c3a1c93d27cd0dd')
    m, lower = (tuple(source['words'][key]) for key in ('M', 'L'))
    assert cyclic(m) == m and cyclic(lower) == lower
    cut, = split_cuts(m, lower)
    prefix = m[:cut['offset']]
    inverse_lower = inverse(lower)
    shift = rotations(inverse_lower).index(cut['inverse_lower'])
    b = reduce_word(prefix + cut['bridge'] + inverse(inverse_lower[:shift]))
    assert b == (-1, 3, 2, -3, 2, -3)
    adjusted = reduce_word(b + lower)
    expected = conjugate(prefix, U)
    for path in (b, adjusted):
        assert reduce_word(m + conjugate(path, lower)) == expected
    letters = kernel_letters(adjusted)
    assert len(letters) == 18 and lift(letters) == adjusted
    costs = Counter((h, abs(x)) for h,x in letters)
    signed = {str(k): sum(1 if x>0 else -1 for h,x in letters if (h,abs(x))==k) for k in costs}
    print(json.dumps(dict(cut=cut, inverse_lower_rotation=shift, basing=b, conjugator=prefix,
                          adjusted_basing=adjusted, slid_word=expected, kernel_letters=letters,
                          signed_by_height=signed, optimal=shortest_spelling(letters)), indent=2))


if __name__ == '__main__':
    main()
