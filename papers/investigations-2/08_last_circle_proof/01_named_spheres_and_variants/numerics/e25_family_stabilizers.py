"""NSV-E25: finite cyclic-probe certificate for both integer whisker rays."""

from itertools import product

from e09_commutator_family import invert_word, reduced
from e13_first_survivor import (
    INVERSE_NORMALIZATION,
    NORMALIZATION,
    cyclically_reduced,
    exponent_row,
    gaps,
    substitute,
)
from e22_integer_whiskers import A, T, Z, middle_word


PROBES = ("xx", "XX", "xyx", "xYx", "XyX", "XYX", "xy", "yx", "yy", "YY")


def cyclic_counts(word):
    wrapped = word + word[:max(map(len, PROBES)) - 1]
    return {
        probe: sum(wrapped.startswith(probe, i) for i in range(len(word)))
        for probe in PROBES
    }


def statistics(counts):
    zero = counts["xx"] + counts["XX"]
    nonzero = sum(counts[probe] for probe in ("xyx", "xYx", "XyX", "XYX"))
    return zero, nonzero, counts["xx"] - counts["XX"], counts["xy"] - counts["yx"]


def is_rotation(left, right):
    return len(left) == len(right) and left in right + right


def normalized(j):
    return cyclically_reduced(substitute(middle_word(j), NORMALIZATION))


def check_individual(word, expected):
    assert exponent_row(word) == (0, 1)
    counts = cyclic_counts(word)
    assert counts["yy"] == counts["YY"] == 0
    assert (len(word), *statistics(counts)) == expected
    zero, nonzero, _, _ = statistics(counts)
    data = tuple(gaps(word))
    assert max(abs(m) for _, m, _ in data) <= 1
    assert zero == sum(s == t and m == 0 for s, m, t in data)
    assert nonzero == sum(s == t and m != 0 for s, m, t in data)
    assert zero > nonzero
    for x_image, y_image in product("xX", "yY"):
        image = substitute(word, (x_image, y_image))
        target = word if y_image == "y" else invert_word(word)
        assert is_rotation(image, target) == (x_image == "x" and y_image == "y")


def check_ray(sign, core, alpha, tau):
    period = core if sign == 1 else invert_word(core)
    backward = invert_word(period)
    u = reduced(backward + alpha + period)
    v = reduced(period + tau + backward)
    assert (len(u), len(period), len(v), len(backward)) == (
        98, 21, 101 if sign == 1 else 63, 21,
    )
    assert min(map(len, (u, period, v, backward))) >= max(map(len, PROBES))
    # All possible junctions for n >= 3, including each repeated block.
    junctions = ((u, period), (period, period), (period, v),
                 (v, backward), (backward, backward), (backward, u))
    first_pair, second_pair = ("xy", "YX") if sign == 1 else ("YX", "xy")
    assert tuple(left[-1] + right[0] for left, right in junctions) == (
        first_pair, first_pair, first_pair, second_pair, second_pair, second_pair,
    )
    for left, right in junctions:
        assert left[-1].swapcase() != right[0]

    base = u + period + v + backward
    base_counts = cyclic_counts(base)
    forward_counts, backward_counts = cyclic_counts(period), cyclic_counts(backward)
    increment = {probe: forward_counts[probe] + backward_counts[probe] for probe in PROBES}
    # Every probe meets at most one junction. Each extra pair of full copies adds
    # the cyclic tally of the two periods, with all boundary contributions fixed.
    assert base_counts["yy"] == base_counts["YY"] == increment["yy"] == increment["YY"] == 0
    assert statistics(increment) == (18, 0, 0, 0)
    end_constant = (115, 65, 11) if sign == 1 else (77, 51, 7)
    length_constant, zero_constant, nonzero = end_constant
    assert (len(base), *statistics(base_counts)) == (
        length_constant + 42 * 3, zero_constant + 18 * 3, nonzero, 3, 6,
    )

    for n in range(1, 6):
        literal = normalized(sign * n)
        expected = length_constant + 42 * n, zero_constant + 18 * n, nonzero, 3, 6
        check_individual(literal, expected)
        if n >= 3:
            assembled = u + period * (n - 2) + v + backward * (n - 2)
            assert is_rotation(literal, assembled)
            assert cyclic_counts(assembled) == {
                probe: base_counts[probe] + (n - 3) * increment[probe] for probe in PROBES
            }

    print(f"sign {sign:+}: U={u}; V={v}")
    print(f"  length {length_constant}+42n; same-sign gaps {zero_constant}+18n and {nonzero}; "
          "sign imbalances 3 and 6")


def main():
    assert tuple(substitute(image, INVERSE_NORMALIZATION) for image in NORMALIZATION) == ("x", "y")
    assert tuple(substitute(image, NORMALIZATION) for image in INVERSE_NORMALIZATION) == ("x", "y")
    assert exponent_row(A) == (0, 0) and exponent_row(T) == (-1, 6)
    conjugator, core = "XXX", "yXXYxxxxyXXYxxxxyXXYx"
    assert substitute(Z, NORMALIZATION) == conjugator + core + invert_word(conjugator)
    assert cyclically_reduced(reduced(core)) == core
    alpha, tau = (reduced(invert_word(conjugator) + substitute(word, NORMALIZATION) + conjugator)
                  for word in (A, T))
    print(f"P={conjugator}; D={core}; alpha={alpha}; tau={tau}")
    check_individual(normalized(0), (117, 67, 9, 5, 5))
    print("j=0: length 117; same-sign gaps 67 and 9; sign imbalances 5 and 5")
    for sign in (1, -1):
        check_ray(sign, core, alpha, tau)


if __name__ == "__main__":
    main()
