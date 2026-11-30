"""Exact rational comparisons for E90. See the note for the analytic estimates."""

from fractions import Fraction as Q
from math import factorial


def check_witness() -> None:
    """Check the finite enclosure for the signed cut reading at (0, -1/2)."""
    intermediate_radius = Q(209, 100)
    tube_radius = Q(19, 256)
    pi_upper = Q(22, 7)

    # E57 lower and upper values for B(2) = f(2) + w(2)/2.
    b_two_lower = Q("0.04236291") + Q("0.06976409") / 2
    b_two_upper = Q("0.04242064") + Q("0.06990345") / 2
    assert b_two_lower > Q(77, 1000)
    assert b_two_upper + Q("0.054") * (Q("2.18") - 1) < Q(3, 20)
    assert 2 * (Q("0.23926093") + Q("0.44474804")) < Q(7, 5)
    assert Q(153, 125) > Q(6, 5)  # E79 lower bound for psi(0).

    # Positive Bessel series and the first derivative bound at b.
    assert intermediate_radius + intermediate_radius**3 / 4 > 4
    assert Q(10, 7) * intermediate_radius < 3
    i_one_terms = [Q(9, 4)**j / (factorial(j) * factorial(j + 1)) for j in range(6)]
    i_one_tail = i_one_terms[5] / (1 - Q(9, 4 * 6 * 7))
    i_one_upper = Q(3, 2) * (sum(i_one_terms[:5]) + i_one_tail)
    assert i_one_upper < 4
    assert Q(1, 4) / (1 - Q(1, 6)) == Q(3, 10)
    assert Q("0.06990345") < Q(7, 100)

    # Outer reading at unit spherical coefficient.
    assert 8 * pi_upper**2 / (3 * Q(7, 5) * Q(6, 5)) < 16
    assert 16 * Q(5, 7) * 2 * Q(77, 1000) * 4 > 7
    regular_upper = Q(3, 20) * 3 * 4
    decaying_upper = 2 * Q(3, 10) * intermediate_radius * Q(7, 100)
    outer_upper = 16 * (regular_upper + decaying_upper)
    assert outer_upper < Q(152, 5)

    # First-tube model support, norm and volume.
    assert 1 - tube_radius > Q(9, 10)
    assert Q(10, 7) * (2 + tube_radius) < 3
    assert pi_upper / (2 * Q(63, 100)) < 4
    assert 2 + Q(20, 9) / Q(9, 10) < Q(9, 2)
    assert 8 * pi_upper**2 * tube_radius**3 / 3 < Q(11, 1000)
    assert Q(5, 4) * 13 * Q(11, 1000) < Q(1, 5)
    assert -(Q(152, 5) + Q(1, 5)) / 2 > -Q(31, 2)
    assert -(7 - Q(1, 5)) / 2 == -Q(17, 5) < -Q(29, 10)


def check_residual() -> None:
    """Check the threshold comparison on each of the two product regions."""
    assert 1 - Q(7, 10) > Q(17, 64)
    assert Q(31, 30) - Q(5, 64) > Q(9, 10)
    assert Q(3, 4) - Q(3, 4)**3 / 6 > Q(2, 3)
    free_region_lower = (
        2 * Q(31, 10)**2 * Q(1, 10)**2 * Q(7, 10)**4 / 4 * Q(3, 20) * Q(2, 3)**3
    )
    assert Q(2, 3) - 8 * Q(101, 100) / 160 == Q(3697, 6000)
    assert -Q(3697, 6000) + Q(3, 20) < -Q(23, 50)
    assert 1 - Q(69, 100)**2 / 6 > Q(91, 100)
    source_region_lower = (
        Q(23, 100)**2 * Q(91, 100) * Q(9, 24) * (Q(69, 100)**8 - Q(1, 2)**8)
    )
    assert min(free_region_lower, source_region_lower) > Q(1, 2000) > Q(22, 44799)


if __name__ == "__main__":
    check_witness()
    check_residual()
    print("E90 exact rational bounds verified.")
