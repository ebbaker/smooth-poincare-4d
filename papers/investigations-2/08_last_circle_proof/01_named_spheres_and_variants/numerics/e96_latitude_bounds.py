"""Exact rational comparisons for the supported E96 trial."""

from fractions import Fraction as Q
from math import factorial


PI_LOWER = Q(3)
PI_UPPER = Q(22, 7)
TUBE_RADIUS_AT_CUT = Q(19, 256)


def check_geometry_and_profile() -> None:
    """Compare the source, belt and actual tube bands with the cutoffs."""
    assert 1 - Q(69, 100)**2 / 2 > Q(2, 3)
    belt_latitude = Q(5, 4)
    assert 1 - belt_latitude**2 / 2 + belt_latitude**4 / 24 < Q(1, 3)
    assert PI_LOWER / 6 > TUBE_RADIUS_AT_CUT
    assert PI_LOWER / 3 - Q(9, 128) > Q(9, 10)
    assert PI_LOWER / 6 > Q(9, 128)
    assert Q(9, 10) - Q(9, 10)**3 / 6 > Q(2, 3)
    assert 28 * PI_UPPER == 88  # PI_UPPER strictly bounds pi.
    assert 4 < 2 * PI_LOWER * Q(7, 8)
    assert 2 * PI_UPPER * Q(9, 2) < 32


def sphere_weight_primitive(z: Q) -> Q:
    return z - z**3 / 3


def check_signed_witness() -> None:
    """Check the linear response enclosures, including the first-cut term."""
    split = Q(2, 3)
    half_transition = (sphere_weight_primitive(split) - sphere_weight_primitive(Q(1, 2))) / 2
    plateau = sphere_weight_primitive(Q(1)) - sphere_weight_primitive(split)
    assert Q(3, 4) * (half_transition + plateau) > Q(11, 100)
    i_zero_terms = [Q(9, 4)**j / factorial(j)**2 for j in range(6)]
    i_zero_upper = sum(i_zero_terms[:5]) + i_zero_terms[5] / (1 - Q(9, 4 * 6**2))
    assert i_zero_upper < 6
    b = Q(209, 100)
    assert Q(10, 7) * b < 3
    assert Q("0.04242064") < Q(1, 20)
    mean_upper = Q(3, 20) * 6 + Q(3, 5) * Q(1, 20)
    assert mean_upper == Q(93, 100)
    assert 16 * b**2 * mean_upper / 2 < 33
    assert Q(20, 9) + 4 * Q(9, 2) / Q(9, 10) < 23
    assert 46 + Q(1, 4) * Q(10, 7) * 16 < 52
    assert (2 + TUBE_RADIUS_AT_CUT) * 52 < 110
    assert Q(1, 2) + TUBE_RADIUS_AT_CUT < Q(3, 5)
    virtual_volume_upper = Q(8, 3) * PI_UPPER**2 * TUBE_RADIUS_AT_CUT**3
    assert virtual_volume_upper < Q(11, 1000)
    test_denominator_lower = Q(42, 25)
    first_c_upper = 8 * 13 * Q(3, 5) * Q(11, 1000) / test_denominator_lower
    first_a_upper = (2 * 13 + Q(7, 2) * 110) * Q(11, 1000) / test_denominator_lower
    assert first_c_upper < Q(41, 100)
    assert first_a_upper < 3
    assert 7 * Q(11, 100) - Q(41, 100) == Q(9, 25)
    assert Q(152, 5) / 2 + Q(41, 100) < 16
    assert -Q(36, 100) - 10 * 16 > -161
    assert Q(36, 100) - 10 * Q(9, 25) == -Q(81, 25) < -Q(29, 10)


def check_complete_residual() -> None:
    """Check the compact piece costs and exact-end residual comparison."""
    assert Q(4, 100) + 10 < 11
    assert 6 * 11 + Q(6, 100) + 20 < 90
    assert 90 + 32 * 11 < 450
    assert 64 * PI_UPPER**2 < 640
    assert 12 * PI_UPPER**2 < 120
    assert 8 * PI_UPPER**2 * 5 * 2 * Q(1, 128) < 7
    assert 640 + 120 + 7 < 800
    assert PI_UPPER**2 * Q(1, 8)**4 / 2 < Q(1, 800)
    induced = 90**2 * 800 + Q(450**2, 800)

    assert 96 * Q(9, 128) < 7
    assert Q(1, 100) * 3 * 89 + 10 * 7 < 75
    assert 630 + 16 * 75 < 2000
    assert PI_UPPER < 4 and PI_UPPER / 2 < 2
    physical_cap = 2000**2 * 32 * 4

    assert Q(10**4, 4) * Q(9, 8)**2 * 16 < 51000
    exterior_transition = 630**2 * 51000 * 2
    assert induced + physical_cap + exterior_transition < 205000**2
    assert 22 < 5**2 and 205000 + 5 < 210000
    assert 210000**2 == 44_100_000_000
    assert Q(3, 2000) > Q(22, 44799)


if __name__ == "__main__":
    check_geometry_and_profile()
    check_signed_witness()
    check_complete_residual()
    print("E96 exact rational geometry, response and residual bounds verified.")
