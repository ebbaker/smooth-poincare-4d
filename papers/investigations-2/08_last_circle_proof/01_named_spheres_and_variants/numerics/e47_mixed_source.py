#!/usr/bin/env python3
"""Enclose the E47 mixed-source Gram and source pairing.

All binary64 operations are expanded one ulp on each side. Decimal exp
is correctly rounded and is expanded before conversion to binary64.
Only the named radial gates are discretized. Angular polynomials are
integrated exactly, with a uniform bound for each omitted series tail.
"""

from dataclasses import dataclass
from decimal import Decimal, localcontext
from fractions import Fraction as Q
from math import factorial, inf, nextafter, sqrt


def down(value):
    return nextafter(value, -inf)


def up(value):
    return nextafter(value, inf)


@dataclass(frozen=True)
class Interval:
    lo: float
    hi: float

    def __add__(self, other):
        other = box(other)
        return Interval(down(self.lo + other.lo), up(self.hi + other.hi))

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-box(other))

    def __rsub__(self, other):
        return box(other) + (-self)

    def __mul__(self, other):
        other = box(other)
        corners = (self.lo * other.lo, self.lo * other.hi,
                   self.hi * other.lo, self.hi * other.hi)
        return Interval(down(min(corners)), up(max(corners)))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = box(other)
        assert other.lo * other.hi > 0
        return self * Interval(down(1 / other.hi), up(1 / other.lo))

    def __rtruediv__(self, other):
        return box(other) / self

    def square(self):
        corners = (self.lo * self.lo, self.hi * self.hi)
        lo = 0 if self.lo <= 0 <= self.hi else down(min(corners))
        return Interval(lo, up(max(corners)))

    def root(self):
        assert self.lo >= 0
        lower = max(0, down(sqrt(self.lo)))
        upper = up(sqrt(self.hi))
        assert Q(lower)**2 <= Q(self.lo) and Q(self.hi) <= Q(upper)**2
        return Interval(lower, upper)

    def exp(self):
        with localcontext() as ctx:
            ctx.prec = 40
            low = Decimal.from_float(self.lo).exp().next_minus()
            high = Decimal.from_float(self.hi).exp().next_plus()
        return Interval(max(0, down(float(low))), up(float(high)))


def box(lower, upper=None):
    if isinstance(lower, Interval):
        assert upper is None
        return lower
    if upper is None:
        upper = lower
    return Interval(down(float(lower)), up(float(upper)))


ZERO = Interval(0, 0)
ONE = Interval(1, 1)


def step(left, right):
    """Enclose H, H', H'' on an exact-argument interval in [0,1]."""
    assert 0 <= left < right <= 1
    if left >= Q(1, 2):
        h, first, second = step(1 - right, 1 - left)
        return ONE - h, first, -second
    assert right <= Q(1, 2)

    def logit(z):
        return 1 / z - 1 / (1 - z)

    if left == 0:
        y = box(logit(right))
        e = (-y).exp()
        p = (y + 4).square()
        first = e * p
        second = e * (p.square() + 2 * (y + 4) * p)
        return Interval(0, e.hi), Interval(0, first.hi), Interval(-second.hi, second.hi)

    y = box(logit(right), logit(left))
    d = (-y).exp()
    h = d / (ONE + d)
    logistic = d / (ONE + d).square()
    y2 = y.square()
    s = 2 + (4 + y2).root()
    m = y2 + 2 * s
    logit_second = 2 * y * (y2 + 3 * s)
    return h, logistic * m, logistic * ((ONE - 2 * h) * m.square() - logit_second)


def polynomial_product(left, right):
    result = [Q(0)] * (len(left) + len(right) - 1)
    for i, c in enumerate(left):
        for j, d in enumerate(right):
            result[i + j] += c * d
    return result


def angular_coefficients(*polynomials):
    result = [Q(1)]
    for polynomial in polynomials:
        result = polynomial_product(result, polynomial)
    return [box(c / ((k + 2) * (k + 3))) for k, c in enumerate(result)]


def evaluate(coefficients, t):
    # Error for each full angular integral of a product of sin/cos tails.
    result = ZERO
    for coefficient in reversed(coefficients):
        result = coefficient + t * result
    return result + box(Q(-1, 10**9), Q(1, 10**9))


def atan_bounds(z, terms):
    partial = sum((-1)**k * z**(2 * k + 1) / (2 * k + 1) for k in range(terms))
    next_partial = partial + (-1)**terms * z**(2 * terms + 1) / (2 * terms + 1)
    return min(partial, next_partial), max(partial, next_partial)


def main():
    # The integer inequalities also furnish the shell bounds in the note.
    a, b, epsilon = Q(10, 7), Q(16), Q(1, 10**6)
    d0 = (a**-4 - b**-4) / 4
    dmin = d0 - epsilon * (a**-5 + (b - epsilon)**-5)
    cmin, cmax = 1 / (4 * d0), 1 / (4 * dmin)
    amin, amax = (a**-4 - 4 * epsilon * a**-5) * cmin, a**-4 * cmax
    assert Q(416, 100) < cmin < cmax < Q(417, 100)
    assert 0 < amin < amax < Q(1001, 1000)
    r0, ri, ro, r1 = Q(2, 5), Q(1, 2), Q(69, 100), Q(18, 25)
    rs, seed_end = 1 / (a + epsilon), 1 / a
    pi_min, pi_max = Q(314159265358979, 10**14), Q(314159265358980, 10**14)
    atan_5_lo, atan_5_hi = atan_bounds(Q(1, 5), 14)
    atan_239_lo, atan_239_hi = atan_bounds(Q(1, 239), 14)
    assert pi_min < 16 * atan_5_lo - 4 * atan_239_hi
    assert 16 * atan_5_hi - 4 * atan_239_lo < pi_max
    shell_lower = pi_min**2 * (ro**8 - ri**8) / 24
    shell_upper = pi_max**2 * (ro**8 - ri**8) / 24
    sinc_floor = Q(92, 100)
    assert 1 - ro**2 / 6 > sinc_floor
    w_error = amax / (180 * sinc_floor * ri**2)
    leading = cmin / 12 - w_error
    assert leading > 0
    assert shell_lower * sinc_floor * leading**2 > Q(186, 100_000)
    corrected = max(cmax * ro**2 / 72, w_error)
    assert shell_upper * corrected**2 < Q(15, 10**6)

    sinc = [Q((-1)**k, factorial(2 * k + 1)) for k in range(6)]
    cos = [Q((-1)**k, factorial(2 * k)) for k in range(6)]
    num = polynomial_product(sinc, [Q(1), Q(1, 12)])
    num[0] -= 1
    num[1] += Q(1, 12)
    assert (r1**2)**6 / factorial(12) < Q(1, 10**10)
    angular_v = [angular_coefficients(sinc, sinc), angular_coefficients(sinc, cos)]
    angular_s = [angular_coefficients(sinc, num), angular_coefficients(cos, num)]
    angular_g = [angular_coefficients(sinc, sinc, sinc),
                 angular_coefficients(sinc, sinc, cos),
                 angular_coefficients(sinc, cos, cos)]

    pi2 = box(pi_min, pi_max).square()
    c = box(cmin, cmax)
    power_a = box(amin, amax)
    width_i, width_o = ri - r0, r1 - ro
    midpoint_i, midpoint_o = (r0 + ri) / 2, (ro + r1) / 2
    cuts = [r0, midpoint_i, ri, ro, rs, seed_end, midpoint_o, r1]
    subdivisions = [4096, 4096, 2048, 4096, 1, 2048, 4096]
    b_total = ZERO
    g_regions = [ZERO, ZERO, ZERO]
    g_scale = 2 * pi2 * (c / 24).square()
    for lo, hi, count in zip(cuts, cuts[1:], subdivisions):
        b_part, g_part = ZERO, ZERO
        width = (hi - lo) / count
        scale = box(width)
        for k in range(count):
            left, right = lo + k * width, lo + (k + 1) * width
            r = box(left, right)
            t = r.square()
            r7 = r * t * t.square()
            if right <= ri:
                h, first, second = step((left - r0) / width_i, (right - r0) / width_i)
                gate_slope = box(1 / width_i)
            elif left >= ro:
                h, first, second = step((r1 - right) / width_o, (r1 - left) / width_o)
                gate_slope = box(-1 / width_o)
            else:
                assert ri <= left < right <= ro
                h, first, second, gate_slope = ONE, ZERO, ZERO, ONE
            linear = first * gate_slope / r
            head = 2 * h - second * gate_slope.square() - 4 * linear
            shear = -3 * linear
            g0, g1, g2 = [evaluate(f, t) for f in angular_g]
            g_density = head.square() * g0 + 2 * head * shear * g1 + shear.square() * g2
            g_part += r7 * g_density * scale

            if right <= rs:
                v_value = -c / 6
                s_deriv = -2 * power_a / (t * t.square())
            elif left >= seed_end:
                continue
            else:
                assert left == rs and right == seed_end
                v_value = Interval((-c / 6).lo, 0)
                s_max = 4 * c * box(epsilon * a**-5) / t.square()
                s_deriv = Interval((-2 * (s_max + c) / t).lo, 0)
            bv0, bv1 = [evaluate(f, t) for f in angular_v]
            bs0, bs1 = [evaluate(f, t) for f in angular_s]
            b_density = v_value * (head * bv0 + shear * bv1)
            b_density += s_deriv * (head * bs0 + shear * bs1)
            b_part += r7 * b_density * scale
        b_total += b_part
        region = 0 if hi <= ri else 1 if hi <= ro else 2
        g_regions[region] += g_part * g_scale

    b_m = -c * pi2 * b_total / 24
    g_m = sum(g_regions, ZERO)
    amplitude, gain = b_m / g_m, b_m.square() / g_m
    unit_change = g_m - 2 * b_m
    assert Q(83254, 100000) < b_m.lo < b_m.hi < Q(83784, 100000)
    assert Q(793346, 100) < g_m.lo < g_m.hi < Q(805275, 100)
    g_inner, g_shell, g_outer = g_regions
    assert Q(10825, 1000) < g_inner.lo < g_inner.hi < Q(11045, 1000)
    assert Q(2130, 10**6) < g_shell.lo < g_shell.hi < Q(2133, 10**6)
    assert Q(792264, 100) < g_outer.lo < g_outer.hi < Q(804170, 100)
    assert Q(10338, 10**8) < amplitude.lo < amplitude.hi < Q(10561, 10**8)
    assert Q(8607, 10**8) < gain.lo < gain.hi < Q(8849, 10**8)
    assert Q(793179, 100) < unit_change.lo < unit_change.hi < Q(805108, 100)
    optimized_leading = leading - cmax * Q(10561, 10**8) / 12
    assert optimized_leading > 0
    assert shell_lower * sinc_floor * optimized_leading**2 > Q(186, 100_000)
    print(f"b_m={b_m}, G_m={g_m}")
    print(f"G_inner={g_regions[0]}, G_shell={g_regions[1]}, G_outer={g_regions[2]}")
    print(f"lambda={amplitude}, gain={gain}, unit change={unit_change}")


if __name__ == "__main__":
    main()
