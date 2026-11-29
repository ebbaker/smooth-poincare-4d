#!/usr/bin/env python3
"""Certified radial cutoffs, interface transfer, and E41 fits with a rim mode."""

from fractions import Fraction as Q

from e33_connected_gram import ONE, STEP, add, deriv, integral, mul, rising, scale, step
from e38_three_mode_response import (
    Interval, certified_gram, pi_interval, sqrt_upper, unit_flux,
)


SMOOTH_WIDTH = Q(1, 2**90)
END_ERROR = Q(1, 10**42)
NARROW = Q(209, 100), Q(53, 25)
TAPER = Q(5, 2), Q(11, 4)
BROAD = NARROW[0], Q(127, 32)


def symmetric_error(radius):
    return Interval(-radius, radius)


def angular_log_mass(order=100):
    """Unnormalized x integral of beta(x) log(1+x)."""
    polynomial = (Q(0),) + tuple(Q((-1)**(j - 1), j) for j in range(1, order + 1))
    interval = [Q(-4, 5), Q(-3, 5), Q(-2, 5), Q(2, 5)]
    total = Q(0)
    for left, right in zip(interval, interval[1:]):
        middle = (left + right) / 2
        first = rising(Q(-4, 5), Q(-3, 5), middle)
        second = add(ONE, scale(rising(Q(-2, 5), Q(2, 5), middle), -1))
        total += integral(mul(mul(first, second), polynomial), left, right)
    r = Q(4, 5)
    log_error = r**(order + 1) / ((order + 1) * (1 - r))
    error = Q(6, 5) * log_error + 20 * SMOOTH_WIDTH
    return Interval(*(Interval(total) + symmetric_error(error)).decimal(19))


def radial_data(bounds, pi2, sqrt2):
    left, right = (r**2 for r in bounds)
    width = right - left
    step_derivative = deriv(STEP)
    derivative_energy = integral(mul(step_derivative, step_derivative), Q(0), Q(1))
    assert derivative_energy == Q(10, 7)
    energy = Interval(8 / width) * pi2 * (
        Interval(derivative_energy) + symmetric_error(640 * SMOOTH_WIDTH)
    )
    if bounds == NARROW:
        assert Q(52, 25) < bounds[0] < bounds[1] < Q(17, 8)
        average_a, average_p = Interval(-1), Interval(0)
    else:
        start, end = Q(17, 8)**2, Q(31, 8)**2
        taper_left, taper_right = (start - left) / width, (end - left) / width
        taper = step(taper_left, taper_right)
        mask = add(ONE, scale(taper, -1))
        radius_squared = (left, width)
        planar_a = scale(mul(radius_squared, mask), Q(1, 4))

        def lap_average(polynomial):
            first = scale(deriv(polynomial), 1 / width)
            laplacian = scale(add(first, mul(radius_squared, scale(deriv(first), 1 / width))), -4)
            value = integral(mul(step_derivative, laplacian), Q(0), Q(1))
            return Interval(value) + symmetric_error(20000 * SMOOTH_WIDTH)

        average_a, average_p = lap_average(planar_a), lap_average(mask)
        u, v = (left - start) / (end - start), (right - start) / (end - start)
        assert Q(4, 25) < u < v < Q(3, 10)
        assert 30 * Q(4, 25)**2 * Q(7, 10)**2 - 128 * SMOOTH_WIDTH > Q(3, 8)
        assert 60 * Q(4, 25) * Q(7, 10) * Q(2, 5) - 1200 * SMOOTH_WIDTH > Q(5, 2)
        ratio = left / (end - start)
        assert -1 + 3 * ratio * Q(3, 8) + ratio**2 * Q(5, 2) > Q(1, 2)

    factor = Interval(4) * pi2 / sqrt2
    north = factor * Interval(Q(13, 40)) * average_a
    south = factor * (Interval(Q(7, 10)) * average_a + angular_log_mass() * average_p)
    return energy, (north, Interval(0), south), (average_a, average_p)


def solve(gram, energy, coupling, source, rim_amplitude):
    """Solve in the given scalar span, with free or prescribed rim amplitude."""
    n = gram[0][0]
    first, last = coupling[0], coupling[-1]
    if len(gram) == 1:
        def inverse(a, b):
            return (a / n,)
    else:
        c, d, e, f = gram[0][1], gram[1][1], gram[1][2], gram[2][2]
        dd = d - e.square() / f
        nn = n - c.square() / dd
        assert min(f.lo, dd.lo, nn.lo) > 0

        def inverse(a, b):
            z_n = (a + c * e * b / (dd * f)) / nn
            z_b = (-c * z_n - e * b / f) / dd
            return z_n, z_b, (b - e * z_b) / f

    if rim_amplitude is None:
        base = inverse(source, Interval(0))
        response = inverse(first, last)
        schur = energy - first * response[0]
        numerator = first * base[0]
        if len(gram) > 1:
            schur = schur - last * response[-1]
            numerator = numerator + last * base[-1]
        assert schur.lo > 0
        rim_amplitude = numerator / schur

    source_n = source + rim_amplitude * first
    source_s = rim_amplitude * last
    coefficients = inverse(source_n, source_s)
    gain = source_n * coefficients[0] - rim_amplitude.square() * energy
    if len(gram) > 1:
        gain = gain + source_s * coefficients[-1]
    return (coefficients, rim_amplitude, gain)


def show_fit(label, fit, period, flux_coefficient):
    coefficients, amplitude, gain = fit
    print(label)
    print("  scalar coefficients:", *(c.decimal(21) for c in coefficients))
    print("  rim amplitude:", amplitude.decimal(20))
    print("  interface period:", (-period * amplitude).decimal(16))
    print("  gain relative to B11:", gain.decimal(19))
    ceiling = Q(21886, 1000) - gain.lo
    if len(coefficients) == 1:
        print("  true flux upper bound:", Interval(ceiling).decimal(17)[1])
    else:
        center_flux = flux_coefficient * coefficients[-1].square()
        print("  center flux:", center_flux.decimal(30))
        true_flux = (sqrt_upper(center_flux.hi) + sqrt_upper(ceiling))**2
        print("  true flux upper bound:", Interval(true_flux).decimal(17)[1])


def main():
    pi = pi_interval()
    pi2 = pi.square()
    sqrt2 = Interval("1.41421356237309504880", "1.41421356237309504881")
    assert sqrt2.lo**2 < 2 < sqrt2.hi**2
    period = Interval(4) * sqrt2 * pi2
    exact_transfer = Interval(1) / (Interval(8) * sqrt2)
    source = pi2 / Interval(2) + symmetric_error(END_ERROR)
    gram = certified_gram(150, True, pi)
    gram[0][0] = gram[0][0] + symmetric_error(END_ERROR)
    volume_cap = Interval(Q(127, 2)) * pi2
    target = Q(22, 44799)
    deficit_allowance = Q(14, 25)
    assert volume_cap.hi * target < deficit_allowance**2
    necessary_lambda = (pi2 / Interval(2) + symmetric_error(deficit_allowance)) / period
    assert Q(3, 40) < necessary_lambda.lo < necessary_lambda.hi < Q(1, 10)
    assert all(
        row[i].lo - sum(max(abs(v.lo), abs(v.hi)) for j, v in enumerate(row) if j != i)
        > 12000 for i, row in enumerate(gram)
    )

    for name, bounds, sign in (("narrow", NARROW, -1), ("taper", TAPER, 1)):
        energy, coupling, means = radial_data(bounds, pi2, sqrt2)
        print(name, "radial means:", *(v.decimal(13) for v in means))
        print("  ASD energy:", energy.decimal(13))
        print("  couplings:", *(v.decimal(12) for v in coupling))
        assert max(abs(coupling[0].hi), abs(coupling[0].lo)) < 31
        assert max(abs(coupling[2].hi), abs(coupling[2].lo)) < 50
        assert 85 < energy.lo and source.hi < 5
        assert 85 * Q(3, 40)**2 - ((5 + Q(31, 10))**2 + 5**2) / 12000 > Q(46, 100) > target
        print("  rim-only energy increment at exact period:", (energy / Interval(128)).decimal(13))

        for label, sub_gram, sub_coupling in (
            ("  north/rim", [[gram[0][0]]], coupling[:1]),
            ("  E41/rim", gram, coupling),
        ):
            fit = solve(sub_gram, energy, sub_coupling, source, None)
            assert (Interval(sign) * fit[1]).lo > 0
            assert fit[2].lo > 0
            if len(sub_coupling) > 1:
                assert fit[0][-1].lo > 0
            show_fit(label, fit, period, unit_flux(pi))
            forced = solve(sub_gram, energy, sub_coupling, source, exact_transfer)
            assert forced[2].hi < 0
            print("  best energy increment at exact period:", (-forced[2]).decimal(13))

    a, b = BROAD
    assert TAPER[1] < b < 4 - Q(1, 64)
    broad_bare = Interval(8 / (b**2 - a**2)) * pi2 / Interval(128)
    broad_cost = broad_bare * Interval(1, Q(100, 99))
    print("broad rim-only energy increment at exact period:", broad_cost.decimal(13))


if __name__ == "__main__":
    main()
