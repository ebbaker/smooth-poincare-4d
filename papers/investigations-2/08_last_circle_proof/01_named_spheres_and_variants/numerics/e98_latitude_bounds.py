#!/usr/bin/env python3
"""Rational constants in the E98 latitude-cutoff replay.

Prepared for Edward B. Baker III, 29 November 2026, OpenAI Codex.
GPT-6.2 Sol/ultra dispatch. Independent serving telemetry unavailable.
The interval input values at radii one and two are from E57.
"""

from fractions import Fraction as Q


PI_LOWER = Q(157, 50)
PI_UPPER = Q(22, 7)
K_LOWER = Q(7, 5)
K_UPPER = Q(3, 2)
PSI_LOWER = Q(153, 125)
PSI_UPPER = Q(7, 5)
B = Q(209, 100)
TUBE_RADIUS = Q(19, 256)
A = Q(1, 100)


def check_profiles():
    assert 1 - Q(69, 100) ** 2 / 2 > Q(2, 3)
    assert 1 - Q(5, 4) ** 2 / 2 + Q(5, 4) ** 4 / 24 < Q(1, 3)
    assert PI_LOWER / 6 > Q(5, 64)
    assert 2 * PI_LOWER / 3 - Q(5, 64) > PI_UPPER / 2
    assert PI_LOWER / 3 - Q(5, 64) > PI_UPPER / 6
    assert PI_UPPER / 3 + Q(5, 64) < 5 * PI_LOWER / 6
    assert Q(1, 2) + TUBE_RADIUS < Q(3, 5)
    exponent = Q(8, 3)
    assert Q(160, 9) / (1 + exponent + exponent**2 / 2) < 5


def check_signed_row():
    b_two_lower = Q("0.04236291") + Q("0.06976409") / 2
    assert b_two_lower > Q(77, 1000)
    assert b_two_lower + Q("0.06976409") > Q(147, 1000)
    assert Q("2.18") ** 2 - 1 < 4
    assert B + B**3 / 4 + B**5 / 48 > Q(14, 3)
    assert 2 * PI_LOWER / (K_UPPER * PSI_UPPER) > Q(29, 10)
    assert 2 * PI_UPPER / (K_LOWER * PSI_LOWER) < 4
    assert 8 * PI_LOWER / 81 > Q(3, 10)
    assert Q(29, 10) * 2 * Q(126, 1000) * Q(14, 3) * Q(3, 10) > 1

    tube_volume_upper = Q(11, 1000)
    assert 8 * PI_UPPER**2 * TUBE_RADIUS**3 / 3 < tube_volume_upper
    tube_spherical = 17 * Q(3, 5) * 12 * tube_volume_upper / (K_LOWER * PSI_LOWER)
    assert tube_spherical < Q(4, 5)
    tube_planar = (
        (2 * Q(3, 5)**2 * 12 + 5 * Q(21, 10) * 46)
        * tube_volume_upper / (K_LOWER * PSI_LOWER)
    )
    outer_planar = 4 * Q(22, 5) * Q(5, 4) * (4 * PI_UPPER / 3)
    assert A * (outer_planar + tube_planar) < 1
    outer_spherical = (
        4 * Q(21, 10) * (Q(1, 4) * 6 + 2 * Q(3, 10) * Q(7, 100)) * (4 * PI_UPPER / 3)
    )
    assert outer_spherical + tube_spherical < 56


def correction_squared_energy_upper(c):
    """Bounds from the actual exterior, pole shell, transition and cap."""
    m_one = 4 * abs(A) + abs(c)
    m_two = 66 * abs(A) + 17 * abs(c)
    exterior = 800 * m_two**2
    cutoff = (m_two + 80 * m_one)**2
    first_exterior = 10 * 1600**2 * (6400 * m_two)**2
    first_cap = 20 * 81 * (1600 * (m_two + m_one))**2
    return exterior + cutoff + first_exterior + first_cap


def check_physical_upper():
    assert 35 + 1 + Q(9, 128) < 40
    assert 2 + 16 * (1 + 2 * 35) < 1200
    assert 64 * PI_UPPER**2 < 640
    assert 12 * PI_UPPER**2 < 120
    assert 8 * PI_UPPER**2 * Q(1, 64) * 5 < 7
    assert 640 + 120 + 7 < 800
    assert PI_UPPER**2 / (2 * 8**4) < 1
    assert PI_UPPER**2 < 10 and 2 * PI_UPPER**2 < 20
    assert Q(3, 2000) > Q(22, 44799)


def check_producer_choice():
    def antiderivative(z):
        return z - z**3 / 3

    spherical_ratio_lower = Q(3, 4) * (
        (antiderivative(Q(2, 3)) - antiderivative(Q(1, 2))) / 2
        + antiderivative(1)
        - antiderivative(Q(2, 3))
    )
    assert spherical_ratio_lower > Q(11, 100)
    assert 8 * 13 * Q(3, 5) * Q(11, 1000) / Q(42, 25) < Q(41, 100)
    assert (2 * 13 + Q(7, 2) * 110) * Q(11, 1000) / Q(42, 25) < 3
    assert 16 * B**2 * Q(93, 100) / 2 < 33
    assert 7 * Q(11, 100) - Q(41, 100) == Q(9, 25)
    assert Q(152, 5) / 2 + Q(41, 100) < 16
    assert -10 * Q(9, 25) + A * 36 == -Q(81, 25)
    assert -10 * 16 - A * 36 > -161
    independent_tube = 8 * Q(3, 5) * 12 * Q(11, 1000) / (K_LOWER * PSI_LOWER)
    assert independent_tube < Q(2, 5)

    assert 10**4 * Q(9, 8) ** 2 * 16 / 4 < 51_000
    energy = 90**2 * 800 + Q(450**2, 800)
    energy += 2000**2 * 32 * 4 + 630**2 * 51_000 * 2
    assert energy < 205_000**2
    assert 205_000 + 5 < 210_000
    assert 210_000**2 == 44_100_000_000
    assert 44 + 2 * correction_squared_energy_upper(-10) < 10**20


if __name__ == "__main__":
    check_profiles()
    check_signed_row()
    check_physical_upper()
    check_producer_choice()
    print("E98 signed-row, physical metric, source and volume comparisons passed.")
    print("E98 checks of E96's fixed signed witness and sharper upper passed.")
