#!/usr/bin/env python3
"""Certified independent-mode Gram solves for E38 and its shifted E41 bridge."""

from argparse import ArgumentParser
from fractions import Fraction as Q
from math import factorial, isqrt

from e33_connected_gram import (
    ONE, add, arctan_bounds, deriv, falling, integral, mul,
    outward_decimal, planar_grams, rising, scale,
)


def gram_reduced(order, shifted):
    pm, pd, pl = planar_grams()
    plane_indices = (0, 2, 0, 1)
    mode_indices = (0, 1, 2, 2)
    weight = (Q(1), Q(0), Q(-1))
    log_poly = (Q(0),) + tuple(Q((-1)**(k - 1), k)
                              for k in range(1, order + 1))
    endpoints = tuple(map(Q, ("-1", "-4/5", "-3/5", "-2/5",
                              "2/5", "3/5", "3/4", "1")))
    gram = [[Q(0)] * 3 for _ in range(3)]
    for left, right in zip(endpoints, endpoints[1:]):
        m = (left + right) / 2
        alpha = rising(Q(3, 5), Q(3, 4), m)
        beta = mul(rising(Q(-4, 5), Q(-3, 5), m),
                   falling(Q(-2, 5), Q(2, 5), m))
        gamma = mul(rising(Q(-3, 5), Q(-2, 5), m),
                    falling(Q(3, 5), Q(3, 4), m))
        if shifted:
            gamma = add(gamma, mul(beta, add(ONE, scale(beta, -1))))
        sphere = (alpha, gamma, beta, mul(beta, log_poly))
        first = [deriv(a) for a in sphere]
        second = [scale(deriv(mul(weight, a)), -1) for a in first]
        for i, (p, a) in enumerate(zip(plane_indices, mode_indices)):
            for j, (q, b) in enumerate(zip(plane_indices, mode_indices)):
                polynomial = add(
                    scale(mul(sphere[i], sphere[j]), pl[p][q]),
                    add(scale(mul(weight, mul(first[i], first[j])), 2 * pd[p][q]),
                        scale(mul(second[i], second[j]), pm[p][q])),
                )
                gram[a][b] += integral(polynomial, left, right)
    assert all(gram[i][j] == gram[j][i] for i in range(3) for j in range(3))
    return gram


class Interval:
    """Exact-rational closed interval for the Schur solve."""

    def __init__(self, lo, hi=None):
        self.lo = Q(lo)
        self.hi = self.lo if hi is None else Q(hi)
        assert self.lo <= self.hi

    def __add__(self, other):
        return Interval(self.lo + other.lo, self.hi + other.hi)

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + -other

    def __mul__(self, other):
        products = [a * b for a in (self.lo, self.hi)
                    for b in (other.lo, other.hi)]
        return Interval(min(products), max(products))

    def __truediv__(self, other):
        assert other.hi < 0 or other.lo > 0
        return self * Interval(1 / other.hi, 1 / other.lo)

    def square(self):
        lo = 0 if self.lo <= 0 <= self.hi else min(self.lo**2, self.hi**2)
        return Interval(lo, max(self.lo**2, self.hi**2))

    def decimal(self, places):
        return (outward_decimal(self.lo, places),
                outward_decimal(self.hi, places, upper=True))


def pi_interval():
    tan5_lo, tan5_hi = arctan_bounds(5, 20)
    tan239_lo, tan239_hi = arctan_bounds(239, 10)
    lo = Q(314159265358979323846, 10**20)
    hi = Q(314159265358979323847, 10**20)
    assert lo < 16 * tan5_lo - 4 * tan239_hi
    assert 16 * tan5_hi - 4 * tan239_lo < hi
    return Interval(lo, hi)


def unit_flux(pi):
    r = Q(19, 256)

    def partial(order):
        return sum((-1)**k * r**(2 * k + 3) /
                   (factorial(2 * k + 1) * (2 * k + 3))
                   for k in range(order + 1))

    sqrt3 = Interval("1.732050807568877", "1.732050807568878")
    assert sqrt3.lo**2 < 3 < sqrt3.hi**2
    return Interval(16) * sqrt3 * pi.square() * Interval(partial(3), partial(4))


def certified_gram(order, shifted, pi):
    reduced = gram_reduced(order, shifted)
    model = [[Interval(2 * value) * pi.square() for value in row]
             for row in reduced]
    assert all(model[i][i].lo > 0 and model[i][i].hi < 2000**2
               for i in range(3))
    r = Q(4, 5)
    e0 = r**(order + 1) / ((order + 1) * (1 - r))
    e1 = r**order / (1 - r)
    e2 = r**(order - 1) * (order / (1 - r) + r / (1 - r)**2)
    smoothing = Q(2 * 10**13, 2**90)
    errors = [smoothing, smoothing, 26 * (20399 * e0 + 26 * e1 + e2) + smoothing]
    gram = []
    for i, row in enumerate(model):
        entries = []
        for j, numerical in enumerate(row):
            error = 2000 * (errors[i] + errors[j]) + errors[i] * errors[j]
            if {i, j} == {0, 2} or (not shifted and {i, j} == {1, 2}):
                assert numerical.lo >= -error and numerical.hi <= error
                value = Interval(0)  # Exact vanishing proved in E38.
            else:
                value = numerical + Interval(-error, error)
            entries.append(Interval(*value.decimal(8)))
        gram.append(entries)
    return gram


def solve(gram, pi):
    a, c = gram[0][:2]
    d, e = gram[1][1:]
    f = gram[2][2]
    dd = d - e.square() / f
    aa = a - c.square() / dd
    assert f.lo > 0 and dd.lo > 0 and aa.lo > 0
    source = pi.square() / Interval(2)
    north = source / aa
    bridge = -c * north / dd
    south = -e * bridge / f
    gain_north_only = source.square() / a
    gain_over_north = source.square() * c.square() / (a * aa * dd)
    north_bridge_schur = a - c.square() / d
    gain_from_south = (source.square() * c.square() * e.square() /
                       (north_bridge_schur * aa * dd * d * f))
    return ((north, bridge, south), source * north, gain_north_only,
            gain_over_north, gain_from_south)


def sqrt_upper(number, places=22):
    denominator = 10**places
    numerator = isqrt(number.numerator * denominator**2 // number.denominator)
    return Q(numerator + 1, denominator)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--shifted", action="store_true", help="Run E41's shifted bridge")
    config = parser.parse_args()
    pi = pi_interval()
    gram = certified_gram(150, config.shifted, pi)
    for row in gram:
        print(*(entry.decimal(8) for entry in row))
    solution, gain, gain_north_only, gain_over_north, gain_from_south = solve(gram, pi)
    for name, coefficient in zip(("north", "bridge", "south"), solution):
        print(name, coefficient.decimal(25))
    print("gain", gain.decimal(20))
    print("north-only gain", gain_north_only.decimal(20))
    print("gain over north alone", gain_over_north.decimal(24))
    print("gain from allowing south", gain_from_south.decimal(34))
    residual = Interval("21.886") - gain
    end_cutoff_norm = 80 * Q(7, 10**6) * Q(1, 2**160)
    end_cutoff_square_error = 10 * end_cutoff_norm + end_cutoff_norm**2
    print("residual ceiling", outward_decimal(
        residual.hi + end_cutoff_square_error, 17, upper=True))
    flux = solution[2].square() * unit_flux(pi)
    print("center flux", flux.decimal(38))
    upper = (sqrt_upper(residual.hi + end_cutoff_square_error) +
             sqrt_upper(flux.hi))**2
    print("true flux upper bound", outward_decimal(upper, 17, upper=True))
