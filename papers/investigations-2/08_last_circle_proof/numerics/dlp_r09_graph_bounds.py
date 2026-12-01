"""Exact slack checks for the marked graph and its two independent estimates.

Prepared for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Inputs and the analytic inequalities are in notes/DLP_R09_MATCHED_GRAPH_20261201.md
and reviews/DLP_R09_GRAPH_REPLAY_20261201.md, base 6945e9e9c890.
"""

from fractions import Fraction as Q


def main():
    epsilon = Q(1, 2**60)
    kappa = Q(1, 2**80)
    cutoff_height = 1 / epsilon
    linear_coefficient = 2**80
    ratio = linear_coefficient / cutoff_height
    scale = kappa * epsilon
    min_radius, max_radius = Q(5, 4), Q(19, 4)
    slope = Q(7, 4)
    log_slope = slope / min_radius
    derivative_squared = max_radius**2 + slope**2

    assert (min_radius - Q(1, 16)) > 1
    assert (max_radius + Q(1, 16)) ** 2 < 32
    assert min_radius**2 < 2 < 4 < max_radius**2
    assert derivative_squared < 36
    assert max_radius**4 * derivative_squared < 128**2
    assert 4 * min_radius**2 > 1 + log_slope**2
    assert min_radius**3 * ratio > Q(5, 3) * 37
    assert 36 * (1 + 8 / cutoff_height) < 37

    assert Q(1, 3) - log_slope / 12 > Q(1, 5)
    min_linear_to_cutoff = min_radius * Q(4, 7) * ratio
    assert min_linear_to_cutoff > 2**19
    assert Q(1, 10) - Q(1, 2**14) > Q(1, 16)
    assert min_linear_to_cutoff**2 / 16 > Q(1, 10)
    assert 1 + 3 * max_radius**2 / 2 < 35
    assert 6 * max_radius * (Q(1, 2) + 3 * max_radius**2 / 8) < 300

    remainder_bound = 2**11 / cutoff_height
    reference_norms = 36 * (17 + 5 * ratio) + 30 * (Q(1, 2) + 5 * ratio / 3)
    assert 36 * 35 < 2**11
    assert reference_norms < 2**9 * ratio
    transfer_loss = reference_norms * remainder_bound + remainder_bound**2
    assert transfer_loss < Q(1, 2**19)
    assert Q(1, 10) - transfer_loss > Q(1, 16)
    physical_volume_scale = Q(1, 2**90)
    assert physical_volume_scale**2 == epsilon**3
    assert scale**2 / (16 * 128 * physical_volume_scale) == Q(1, 2**201)

    replay_loss = (210 * 1024 * linear_coefficient + 2**20) / cutoff_height**2
    assert replay_loss < Q(1, 2**22)
    assert Q(1, 4) - replay_loss > Q(1, 16)
    print("Checked graph clearance, Hopf rejection, both transfers and physical rate.")


if __name__ == "__main__":
    main()
