"""Outward integer arithmetic for the fixed DEC-E28 angular test."""

from dataclasses import dataclass
from fractions import Fraction as Q
from math import factorial, isqrt


SCALE = 10**32
ORDERS = (3, 4, 5, 6)
A = Q(17, 64)
B = Q(9, 32)
PI_LO = Q(157, 50)
PI_HI = Q(22, 7)
TARGET = Q(22, 44799)
PANELS = 6 * 512


def ceil_div(numerator, denominator):
    return -(-numerator // denominator)


@dataclass(frozen=True)
class Interval:
    lo: int
    hi: int

    @staticmethod
    def of(value):
        if isinstance(value, Interval):
            return value
        scaled = Q(value) * SCALE
        return Interval(
            scaled.numerator // scaled.denominator,
            ceil_div(scaled.numerator, scaled.denominator),
        )

    def __add__(self, other):
        other = self.of(other)
        return Interval(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-self.of(other))

    def __mul__(self, other):
        other = self.of(other)
        products = (
            self.lo * other.lo,
            self.lo * other.hi,
            self.hi * other.lo,
            self.hi * other.hi,
        )
        return Interval(min(products) // SCALE, ceil_div(max(products), SCALE))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = self.of(other)
        assert other.lo > 0
        reciprocal = Interval(SCALE**2 // other.hi, ceil_div(SCALE**2, other.lo))
        return self * reciprocal

    def padded(self, below, above):
        return Interval(self.lo - self.of(below).hi, self.hi + self.of(above).hi)

    def inside(self, lo, hi):
        return Q(lo) < Q(self.lo, SCALE) <= Q(self.hi, SCALE) < Q(hi)


def exp_nonnegative(value):
    assert value.lo >= 0
    halvings = 0
    while value.hi > SCALE:
        value /= 2
        halvings += 1
    term = partial = Interval.of(1)
    for degree in range(1, 25):
        term = term * value / degree
        partial += term
    partial = partial.padded(0, Q(2, factorial(25)))
    for _ in range(halvings):
        partial *= partial
    return partial


def cosh_nodes():
    one = Interval.of(1)
    for node in range(PANELS + 1):
        exp_t = exp_nonnegative(Interval.of(Q(node, 512)))
        yield (exp_t + one / exp_t) / 2


def bessel_pair(argument, nodes):
    # The DLMF integrands are exp(-x cosh t) times 1 or cosh t.
    one = Interval.of(1)
    totals = [Interval.of(0), Interval.of(0)]
    for index, cosh_t in enumerate(nodes):
        weight = 1 if index in (0, PANELS) else 4 if index % 2 else 2
        weighted = weight * (one / exp_nonnegative(argument * cosh_t))
        totals[0] += weighted
        totals[1] += weighted * cosh_t
    result = []
    for total, derivative_bound in zip(totals, (75, 1500)):
        error = Q(6 * derivative_bound, 180 * 512**4)
        tail = Q(1, 10**14)
        result.append((total / (3 * 512)).padded(error, error + tail))
    return result


def radial_values(radius, k, nodes):
    values = bessel_pair(k * radius, nodes)
    for order in range(1, 6):
        values.append(values[order - 1] + Q(2 * order, radius) * values[order] / k)
    return values


def negative_derivative(values, order, radius, k):
    return k * values[order - 1] + Q(order, radius) * values[order]


def determinant(rows):
    a, b, c = rows[0]
    d, e, f = rows[1]
    g, h, i = rows[2]
    return a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)


def jet_kernel(values, k):
    columns = []
    for order in ORDERS:
        v = values[order]
        d = negative_derivative(values, order, 2, k)
        sign = (-1) ** order
        columns.append((sign * v, -sign * d, sign * ((2 + Q(order**2, 2)) * v + d)))
    rows = list(zip(*columns))
    minors = [
        (-1) ** j * determinant([row[:j] + row[j + 1 :] for row in rows])
        for j in range(len(ORDERS))
    ]
    assert minors[0].inside("0.7515", "0.7516")
    return [Interval.of(1)] + [minor / minors[0] for minor in minors[1:]]


def main():
    k_lower = isqrt(2 * SCALE**2)
    k = Interval(k_lower, k_lower + 1)
    assert Q(k.lo, SCALE) * A > Q(3, 8)
    assert Q(k.hi, SCALE) < Q(3, 2)
    assert Q(16, 3) * Q(3, 8) ** 37 < Q(1, 10**14)
    nodes = tuple(cosh_nodes())
    assert Q(nodes[-1].lo, SCALE) > 100
    at_a, at_one, at_two = (radial_values(r, k, nodes) for r in (A, 1, 2))
    for label, values, bounds in (
        ("a", at_a, (("1.16974770", "1.16974774"), ("2.35463935", "2.35463940"))),
        ("1", at_one, (("0.23914219", "0.23914224"), ("0.31419759", "0.31419764"))),
        ("2", at_two, (("0.04239175", "0.04239180"), ("0.04937988", "0.04937994"))),
    ):
        for order, (lo, hi) in enumerate(bounds):
            assert values[order].inside(lo, hi)
            print(f"K{order}(k*{label}) in ({lo}, {hi})")

    coefficients = jet_kernel(at_two, k)
    for order, coefficient, bounds in zip(
        ORDERS[1:],
        coefficients[1:],
        (("1.0262", "1.0263"), ("0.2879", "0.2880"), ("0.0228", "0.0229")),
    ):
        assert coefficient.inside(*bounds)
        print(f"c{order} in ({bounds[0]}, {bounds[1]})")
    pole = 2 * sum((-1) ** m * c * at_one[m] for m, c in zip(ORDERS, coefficients))
    assert pole.inside("1.741", "1.747")
    print("pivot minor in (0.7515, 0.7516); Phi(0) in (1.741, 1.747)")

    cross = sum(c * at_one[m] for m, c in zip(ORDERS, coefficients))
    assert cross.inside(0, 50)
    assert at_a[6].inside(1_350_000, 1_360_000)
    collar_radial = 1_350_000 * (A / B) ** 6 * (1 - Q(3, 2) * (B - A))
    assert Q(228, 10_000) * collar_radial - 100 > 20_000
    norm_lower = (
        4 * PI_LO**2 / (3 * Q(7, 4)**2)
        * (1 + 18 / B**2) * A * (B - A) * 20_000**2
    )
    assert norm_lower > 1_500_000_000

    # Orthogonality gives the one-hole energy. Triangle enlarges this by four.
    pi = Interval(Interval.of(PI_LO).lo, Interval.of(PI_HI).hi)
    one_hole_energy = (pi * A / 2) * sum(
        c * c * at_a[m] * negative_derivative(at_a, m, A, k)
        for m, c in zip(ORDERS, coefficients)
    )
    triangle_upper = (16 * pi / 3) * one_hole_energy / (pole * pole)
    assert triangle_upper.inside(59_000_000_000, 60_000_000_000)
    assert PI_LO**4 / (4 * 60_000_000_000) > Q("4e-10")
    assert PI_HI**4 / (4 * 1_500_000_000) < Q("1.7e-8") < TARGET
    assert PI_HI**4 / (4 * TARGET) < 50_000
    print("actual norm squared > 1.5e9; exterior triangle upper formula in (5.9e10, 6e10)")
    print("exact norm residual floor in (4e-10, 1.7e-8), below 22/44799")


if __name__ == "__main__":
    main()
