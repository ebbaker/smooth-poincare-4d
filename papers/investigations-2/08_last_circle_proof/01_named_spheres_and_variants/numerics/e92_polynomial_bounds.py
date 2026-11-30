#!/usr/bin/env python3
"""Exact rational comparisons for the E92 polynomial replay.

Prepared for Edward B. Baker III on 29 November 2026 with OpenAI Codex.
Dispatch GPT-6.2 Sol/ultra. Independent serving telemetry was unavailable.
Uses E57's outward integral bounds and E46's source coefficient bound.
"""

from fractions import Fraction as Q
from math import factorial


def check_signed_measurement():
    pi_lower = Q(157, 50)
    pi_upper = Q(22, 7)
    root_two_lower = Q(7, 5)
    root_two_upper = Q(3, 2)
    assert root_two_lower**2 < 2 < root_two_upper**2

    cut = Q(209, 100)
    radius = Q(19, 256)
    q_bound = 2 + radius
    assert q_bound < Q(21, 10)
    assert 1 - radius > Q(9, 10)
    assert 4 + Q(21, 10) ** 2 < 9
    assert 8 * pi_upper**2 * radius**3 / 3 < Q(11, 1000)

    argument = Q(16, 5)
    exp_sum = sum(argument**n / factorial(n) for n in range(17))
    exp_tail = argument**17 / factorial(17) / (1 - argument / 18)
    assert root_two_upper * Q(21, 10) < argument
    assert exp_sum + exp_tail < 27
    psi_lower = Q(153, 125)
    maximum_psi = 8 + Q(14, 4)
    maximum_half_gradient = (40 + root_two_upper * Q(14, 4)) / 2
    assert max(maximum_psi, maximum_half_gradient) / psi_lower < 20
    tube_bound = 3 * 20 * Q(11, 1000)

    psi_upper = Q(7, 5)
    assert 2 * (Q("0.23926093") + Q("0.44474804")) < psi_upper
    assert Q("0.04236291") + Q("0.06976409") / 2 > Q(7, 100)
    assert Q("0.04242064") < Q(43, 1000)
    bessel_argument = cut**2 / 2
    i0_sum = sum(bessel_argument**n / factorial(n) ** 2 for n in range(9))
    i0_tail = bessel_argument**9 / factorial(9) ** 2 / (1 - bessel_argument / 100)
    assert 1 + bessel_argument > 3
    assert i0_sum + i0_tail < 5
    assert 2 * Q(3, 10) * Q(43, 1000) - Q(7, 100) * 3 < -Q(9, 50)
    assert 17 < 8 * pi_lower**2 / (3 * root_two_upper)
    assert 8 * pi_upper**2 / (3 * root_two_lower) < 19
    assert 4 < cut**2 < Q(22, 5)

    # At (a,c)=(-1,0), minus the combined reading is J_b(P)+J_1(P).
    lower = 17 * 4 * Q(9, 50) / psi_upper - tube_bound
    upper = 19 * Q(22, 5) * Q(5, 4) / psi_lower + tube_bound
    assert lower > 8
    assert upper < 100


def check_residual_floor():
    pi_lower = Q(157, 50)
    a_split = Q(3, 16)
    floor = Q(1, 2000)
    sine_lower = Q(679, 1000)
    assert Q(3, 4) - Q(3, 4) ** 3 / 6 > sine_lower
    assert 2 * Q(5, 7) ** 2 > 1

    exterior_energy = pi_lower**2 * Q(3, 20) * sine_lower**3 / 32
    assert exterior_energy * a_split**2 > floor
    mixed_gap = Q(3697, 12000) - a_split * Q(5, 7)
    assert mixed_gap > 0
    volume_moment = Q(91, 100) * pi_lower**2
    volume_moment *= (Q(69, 100) ** 8 - Q(1, 2) ** 8) / 24
    assert mixed_gap**2 * volume_moment > floor
    assert floor > Q(22, 44799)


if __name__ == "__main__":
    check_signed_measurement()
    check_residual_floor()
    print("E92 exact comparisons passed: -100 < J_b+J_1 < -8 at (-1,0).")
    print("E92 exact comparisons passed: e^2 > 1/2000 for all real (a,c).")
