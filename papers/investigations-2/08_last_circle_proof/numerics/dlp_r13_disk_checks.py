"""Exact constants for the extended disk, its three returns and material disk.

Prepared for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Base 6945e9e9c890. The geometric and physical-time inputs are in the DLP R13
and R15 notes. This checks arithmetic, including the full cutoff tail bound.
"""

from fractions import Fraction as Q


def critical_polynomial(x):
    return 12 * x**3 - 3 * x**2 - 8 * x + 1


def radial_height(radius, cosine):
    return (1 - radius**2) * (1 - 3 * radius**2 + radius * cosine)


def integrated_radial_drive(u):
    return u * (1 - u) ** 2


def main():
    p_over_a = Q(1, 128)
    bulk_weight_error = Q(1, 64) + 3 * p_over_a
    assert bulk_weight_error == Q(5, 128)
    assert bulk_weight_error + Q(1, 64) < Q(1, 16)
    assert Q(9, 64) < Q(1, 4)
    assert (1 - Q(1, 8)) / Q(1, 8) > Q(5, 3)

    tail_start, tail_end = Q(1), Q(9, 4)
    tail_bound = integrated_radial_drive(tail_end)
    assert integrated_radial_drive(tail_start) == 0
    assert tail_bound == Q(225, 64)
    largest_wall_correction = 2 * tail_bound / Q(3, 2) ** 2
    assert largest_wall_correction == Q(25, 8)
    assert p_over_a * (1 + largest_wall_correction / 64) < 1

    endpoints = (
        (Q(-4, 5), Q(-3, 4), Q(-83, 125), Q(1, 4)),
        (Q(0), Q(1, 8), Q(1), Q(-3, 128)),
        (Q(7, 8), Q(9, 10), Q(-33, 128), Q(59, 500)),
    )
    for left, right, left_value, right_value in endpoints:
        assert critical_polynomial(left) == left_value
        assert critical_polynomial(right) == right_value
        assert left_value * right_value < 0
    assert 1 - 3 * Q(1, 6) ** 2 + Q(1, 6) == Q(13, 12)

    inner_radius, outer_radius = Q(1, 4), Q(3, 5)
    assert radial_height(inner_radius, -1) == Q(135, 256) > Q(1, 2)
    assert radial_height(outer_radius, 1) == Q(208, 625) < Q(1, 2)
    cubic_part = -inner_radius * (8 - 12 * outer_radius**2)
    angular_part = max(abs(1 - 3 * r**2) for r in (inner_radius, outer_radius))
    assert cubic_part + angular_part == Q(-43, 400)
    assert 2 * Q(13, 12) - Q(1, 2) == Q(5, 3)
    assert p_over_a * (1 + Q(5, 3) / 64) < 1
    assert 1 / (Q(3, 2) * p_over_a) - 2 == Q(250, 3)

    print("Checked the signed-moment slack, cutoff integral and three root intervals.")
    print("Checked the moving disk's radial bounds, action slack and folding threshold.")


if __name__ == "__main__":
    main()
