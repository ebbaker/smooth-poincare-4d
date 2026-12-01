#!/usr/bin/env python3
"""Replay the outward-rounded squared norm bound for the 319-mode kernel."""

from fractions import Fraction
from math import comb, factorial


def main():
    scale = 10**6
    pi_lower = Fraction(157, 50)
    # Machin's identity and alternating arctangent bounds.
    assert pi_lower < 16 * (Fraction(1, 5) - Fraction(1, 375)) - Fraction(4, 239)
    weight_coefficients = [
        Fraction(comb(2 * k, k), (k + 1) * factorial(k) ** 2)
        for k in range(9)
    ]
    rounded_total = 0
    for degree in range(1, 320):
        spectral_term = Fraction(degree * (degree + 1), 256)
        weight_lower = sum(
            coefficient * spectral_term**k
            for k, coefficient in enumerate(weight_coefficients)
        )
        summand_upper = 16 * (2 * degree + 1) / (pi_lower**2 * weight_lower)
        numerator = scale * summand_upper.numerator
        denominator = summand_upper.denominator
        rounded_total += (numerator + denominator - 1) // denominator

    assert rounded_total == 445_142_476
    assert Fraction(rounded_total, scale) < Fraction(211, 10) ** 2
    assert Fraction(211, 10) * 1_415_000_000 == 29_856_500_000
    print(f"C_*^2 < {rounded_total}/{scale} < (211/10)^2")
    print("Outer error radius < 29856500000")


if __name__ == "__main__":
    main()
