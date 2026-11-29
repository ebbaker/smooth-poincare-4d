"""Rational arithmetic for the E54 one-test norm and response bounds."""

from fractions import Fraction as Q
from math import isqrt


A = Q(17, 64)
B = Q(1, 2)
PI_LOWER = Q(157, 50)
PI_UPPER = Q(22, 7)
TARGET = Q(22, 44799)
CEILINGS = (360, 405, 760, 1840, 5105, 15400, 49100)
RESPONSE_MARGINS = tuple(
    Q(n, 1000) for n in (4509, 4483, 4318, 3979, 3346, 2179, 19)
)


def square_root_interval(n):
    denominator = 10**6
    lower_numerator = isqrt(n * denominator**2)
    return Q(lower_numerator, denominator), Q(lower_numerator + 1, denominator)


def exponential_interval(x, order=24):
    term = partial_sum = Q(1)
    for j in range(1, order + 1):
        term *= x / j
        partial_sum += term
    ratio = x / (order + 2)
    assert 0 <= ratio < 1
    remainder = term * x / (order + 1) / (1 - ratio)
    return partial_sum, partial_sum + remainder


def exterior_upper(degree):
    k_lower, k_upper = square_root_interval(degree * (degree + 1))
    s_lower, s_upper = A * k_lower, A * k_upper
    exp_upper = exponential_interval(2 * (1 - A) * k_upper)[1]
    k0_factor = min(Q(1), 1 - 1 / (8 * s_upper) + 9 / (128 * s_lower**2))
    k1_factor = 1 + 3 / (8 * s_lower)
    denominator = (2 * degree + 1) * k_lower * (1 - 1 / (8 * k_lower)) ** 2
    return 8 * PI_UPPER**2 * exp_upper * k0_factor * k1_factor / denominator


def main():
    threshold_lower = PI_LOWER**4 / (4 * TARGET)
    threshold_upper = PI_UPPER**4 / (4 * TARGET)
    for degree, (ceiling, margin) in enumerate(zip(CEILINGS, RESPONSE_MARGINS), 1):
        assert exterior_upper(degree) < ceiling < threshold_lower
        assert PI_LOWER**2 / 2 > margin
        assert TARGET * ceiling < (PI_LOWER**2 / 2 - margin) ** 2
        print(f"degree {degree}: squared norm < {ceiling}, response < -{margin}")

    # The exterior lower bound is increasing for k >= 8. Its value at degree
    # eight controls all larger degrees, as proved in the note.
    k_lower, k_upper = square_root_interval(8 * 9)
    exp_lower = exponential_interval(2 * (1 - A) * k_lower)[0]
    lower_at_eight = (
        8 * PI_LOWER**2 * exp_lower * (1 - 1 / (8 * A * k_lower)) / (17 * k_upper)
    )
    assert lower_at_eight > 125_000

    # The tail from B upward is below 1/16 of the exterior lower bound at A.
    # Its ratio decreases for k >= 8.
    ratio_at_eight = (1 + 3 / (8 * B * 8)) / (
        (1 - Q(1, 8 * 8)) ** 2 * (1 - 1 / (8 * A * 8))
    )
    assert ratio_at_eight < Q(5, 4)
    assert exponential_interval(2 * (B - A) * 8, order=3)[0] > 20
    assert Q(5, 4) / 20 == Q(1, 16)
    assert threshold_upper < 100_000 < Q(15, 16) * 125_000
    print("degrees >= 8: squared norm on the physical annulus > 100000")


if __name__ == "__main__":
    main()
