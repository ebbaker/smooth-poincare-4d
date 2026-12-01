"""Replay the one-point DLP-E01b bracket determinant with integer jets."""

from itertools import permutations
from math import prod


LAMBDA = 2**80
POINT = (0, 0, 1, 0)
PRIME = 101
DIMENSION = len(POINT)
ZERO = (0,) * DIMENSION


class Jet:
    """Monomial coefficients in a displacement from POINT, through degree three."""

    def __init__(self, coefficients):
        self.coefficients = coefficients

    @staticmethod
    def coerce(value):
        if isinstance(value, Jet):
            return value
        return Jet({ZERO: value})

    def __add__(self, other):
        coefficients = self.coefficients.copy()
        for power, value in self.coerce(other).coefficients.items():
            coefficients[power] = coefficients.get(power, 0) + value
        return Jet(coefficients)

    __radd__ = __add__

    def __neg__(self):
        return Jet({power: -value for power, value in self.coefficients.items()})

    def __sub__(self, other):
        return self + (-self.coerce(other))

    def __rsub__(self, other):
        return self.coerce(other) + (-self)

    def __mul__(self, other):
        coefficients = {}
        for left, a in self.coefficients.items():
            for right, b in self.coerce(other).coefficients.items():
                power = tuple(i + j for i, j in zip(left, right))
                if sum(power) <= 3:
                    coefficients[power] = coefficients.get(power, 0) + a * b
        return Jet(coefficients)

    __rmul__ = __mul__

    def derivative(self, axis):
        return Jet({
            tuple(power[i] - (i == axis) for i in range(DIMENSION)): power[axis] * value
            for power, value in self.coefficients.items()
            if power[axis]
        })

    def constant(self):
        return self.coefficients.get(ZERO, 0)


def bracket(first, second):
    return tuple(
        sum(first[k] * b.derivative(k) - second[k] * a.derivative(k)
            for k in range(DIMENSION))
        for a, b in zip(first, second)
    )


def determinant(columns):
    total = 0
    for order in permutations(range(DIMENSION)):
        inversions = sum(order[i] > order[j] for i in range(DIMENSION) for j in range(i + 1, DIMENSION))
        total += (-1)**inversions * prod(column[row] for column, row in zip(columns, order))
    return total


def certificate():
    axes = range(DIMENSION)
    x, y, u, v = [
        Jet({ZERO: value, tuple(int(i == j) for j in axes): 1})
        for i, value in enumerate(POINT)
    ]
    f = x*x + y*y - u*u - v*v - 1
    r = -(LAMBDA + x)*v - y*u
    s = (LAMBDA - x)*u + y*v
    a = ((0, -f, -r, s), (f, 0, s, r), (r, -s, 0, -f), (-s, -r, f, 0))
    norm_square = f*f + r*r + s*s

    # Only second jets of the scaled Nijenhuis fields enter the brackets.
    # In particular one differentiation of the cubic jet of S suffices.
    b = [
        [[2 * norm_square * Jet.coerce(entry).derivative(k) - norm_square.derivative(k) * entry
          for entry in row] for row in a]
        for k in axes
    ]

    def scaled_nijenhuis(i, j):
        return tuple(
            sum(a[k][i]*b[k][l][j] - a[k][j]*b[k][l][i]
                + a[l][k]*(b[j][k][i] - b[i][k][j]) for k in axes)
            for l in axes
        )

    first = scaled_nijenhuis(0, 1)
    second = scaled_nijenhuis(0, 2)
    third = bracket(first, second)
    fourth = bracket(first, third)
    columns = tuple(tuple(entry.constant() for entry in field) for field in (first, second, third, fourth))
    residue_columns = tuple(tuple(entry % PRIME for entry in column) for column in columns)
    s0 = norm_square.constant()
    return s0 % PRIME, 2*s0*s0 % PRIME, residue_columns, determinant(columns) % PRIME


if __name__ == "__main__":
    s, multiplier, columns, det = certificate()
    assert s == 91 and multiplier == 99
    assert columns == ((0, 29, 0, 68), (23, 0, 64, 0), (0, 55, 0, 89), (43, 0, 99, 0))
    assert det == 75
    print(f"point={POINT}, lambda={LAMBDA}, modulus={PRIME}")
    print(f"S={s}, 2 S^2={multiplier}, columns={columns}, determinant={det} (mod {PRIME})")
