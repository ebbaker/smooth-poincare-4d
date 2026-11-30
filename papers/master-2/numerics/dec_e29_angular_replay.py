"""Independent outward arithmetic for the fixed DEC-E28 multipoles."""

from dataclasses import dataclass
from decimal import Context, Decimal, ROUND_CEILING, ROUND_FLOOR
from fractions import Fraction
from itertools import permutations


DOWN = Context(prec=40, rounding=ROUND_FLOOR)
UP = Context(prec=40, rounding=ROUND_CEILING)
NEAREST = Context(prec=40)
ORDERS = (3, 4, 5, 6)
WEIGHTS = (41, 216, 27, 272, 27, 216, 41)
MESH = 32


@dataclass(frozen=True)
class Bounds:
    lower: Decimal
    upper: Decimal

    @staticmethod
    def exact(value):
        if isinstance(value, Bounds):
            return value
        endpoint = Decimal(value)
        return Bounds(endpoint, endpoint)

    def __add__(self, other):
        other = self.exact(other)
        return Bounds(DOWN.add(self.lower, other.lower), UP.add(self.upper, other.upper))

    __radd__ = __add__

    def __neg__(self):
        return Bounds(self.upper.copy_negate(), self.lower.copy_negate())

    def __mul__(self, other):
        other = self.exact(other)
        pairs = [(x, y) for x in (self.lower, self.upper) for y in (other.lower, other.upper)]
        return Bounds(min(DOWN.multiply(*p) for p in pairs), max(UP.multiply(*p) for p in pairs))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = self.exact(other)
        assert other.lower > 0
        return self * Bounds(DOWN.divide(1, other.upper), UP.divide(1, other.lower))

    def exp(self):
        return Bounds(
            DOWN.next_minus(NEAREST.exp(self.lower)),
            UP.next_plus(NEAREST.exp(self.upper)),
        )

    def check(self, label, lower, upper):
        assert Decimal(lower) < self.lower <= self.upper < Decimal(upper), (label, self)
        print(f"{label} in ({lower}, {upper})")


def moment_bounds(argument, nodes):
    # The rule has exact degree seven. Cauchy's estimate on radius 1/2
    # gives M=2 for both integrands and truncation after degree seven.
    truncation = Bounds.exact(24) / (MESH**7 * (MESH - 1))
    tail = Bounds.exact("1e-14")
    values = [((-(argument * u)).exp(), u) for u in nodes]
    total = [Bounds.exact(0), Bounds.exact(0)]
    for start in range(0, 36 * MESH, 6):
        for weight, (exponential, u) in zip(WEIGHTS, values[start : start + 7]):
            total[0] += weight * exponential
            total[1] += weight * exponential * u
    padding = Bounds(truncation.upper.copy_negate(), (truncation + tail).upper)
    return [entry / (840 * MESH) + padding for entry in total]


def radial_values(radius, k, nodes):
    argument = k * radius
    assert argument.lower > Decimal("0.375")
    values = moment_bounds(argument, nodes)
    for m in range(1, 8):
        values.append(values[m - 1] + 2 * m * values[m] / argument)
    return values


def minor(rows):
    total = Bounds.exact(0)
    for p in permutations(range(3)):
        inversions = sum(p[i] > p[j] for i in range(3) for j in range(i + 1, 3))
        total += (-1) ** inversions * rows[0][p[0]] * rows[1][p[1]] * rows[2][p[2]]
    return total


def main():
    for degree in range(8):
        moment = sum(w * Fraction(j, 6) ** degree for j, w in enumerate(WEIGHTS))
        assert moment == Fraction(840, degree + 1)
    assert Fraction(16, 3) * Fraction(3, 8) ** 37 < Fraction(1, 10**14)
    k = Bounds(
        Decimal("1.41421356237309504880168872420969807856"),
        Decimal("1.41421356237309504880168872420969807857"),
    )
    assert Fraction(k.lower) ** 2 < 2 < Fraction(k.upper) ** 2
    a = Decimal("0.265625")
    b = Fraction(9, 32)
    exp_nodes = [(Bounds.exact(j) / (6 * MESH)).exp() for j in range(36 * MESH + 1)]
    nodes = [(entry + Bounds.exact(1) / entry) / 2 for entry in exp_nodes]
    assert nodes[-1].lower > 100
    at_a, at_one, at_two = [radial_values(r, k, nodes) for r in (a, 1, 2)]
    columns = [
        (
            (-1) ** m * at_two[m],
            (-1) ** (m + 1) * k * (at_two[m - 1] + at_two[m + 1]) / 2,
            (-1) ** m * (at_two[m - 2] + at_two[m + 2]),
        )
        for m in ORDERS
    ]
    rows = tuple(zip(*columns))
    cofactors = [(-1) ** j * minor([row[:j] + row[j + 1 :] for row in rows]) for j in range(4)]
    cofactors[0].check("leading cofactor", "0.7515", "0.7516")
    coefficients = [Bounds.exact(1)] + [c / cofactors[0] for c in cofactors[1:]]
    coefficient_bounds = (("1.0262", "1.0263"), ("0.2879", "0.2880"), ("0.0228", "0.0229"))
    for m, c, (low, high) in zip(ORDERS[1:], coefficients[1:], coefficient_bounds):
        c.check(f"c{m}", low, high)
    pole = 2 * sum((-1) ** m * c * at_one[m] for m, c in zip(ORDERS, coefficients))
    pole.check("Phi(0)", "1.741", "1.747")
    sum(c * at_one[m] for m, c in zip(ORDERS, coefficients)).check("cross sum", "0", "50")
    at_a[6].check("B6(a)", "1350000", "1360000")

    pi_lower, pi_upper = Fraction(157, 50), Fraction(22, 7)
    pi = Bounds(DOWN.divide(157, 50), UP.divide(22, 7))
    boundary_terms = sum(
        c * c * at_a[m] * k * (at_a[m - 1] + at_a[m + 1]) / 2
        for m, c in zip(ORDERS, coefficients)
    )
    triangle = (8 * pi * pi * a / 3) * boundary_terms / (pole * pole)
    triangle.check("triangle expression", "59000000000", "60000000000")

    a = Fraction(a)
    annulus_amplitude = Fraction("0.0228") * 1_350_000 * (a / b) ** 6 * (
        1 - Fraction(3, 2) * (b - a)
    ) - 100
    assert annulus_amplitude > 20_000
    angular_energy = (1 + 18 / b**2) * a * (b - a) * 20_000**2
    annulus_norm = 4 * pi_lower**2 * angular_energy / (3 * Fraction(7, 4)**2)
    assert annulus_norm > 1_500_000_000
    assert pi_lower**4 / (4 * 60_000_000_000) > Fraction("4e-10")
    assert pi_upper**4 / (4 * 1_500_000_000) < Fraction("1.7e-8") < Fraction(22, 44799)
    print("physical norm squared > 1.5e9; exact-norm quotient in (4e-10, 1.7e-8)")


if __name__ == "__main__":
    main()
