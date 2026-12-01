#!/usr/bin/env python3
"""Blind R18 replay with truncated polynomial jets over one prime field."""

from dataclasses import dataclass
from fractions import Fraction
from itertools import permutations


PRIME = 1009
IMAGINARY = 469  # 469**2 = -1 modulo PRIME.
JET_ORDER = 4
ZERO = (0, 0, 0, 0)


def residue(value):
    value = Fraction(value)
    return value.numerator * pow(value.denominator, -1, PRIME) % PRIME


class Jet:
    """Unnormalized monomial coefficients in the coordinate increments."""

    def __init__(self, coefficients):
        if isinstance(coefficients, int):
            coefficients = {ZERO: coefficients}
        self.coefficients = {idx: v % PRIME for idx, v in coefficients.items() if v % PRIME}

    @property
    def value(self):
        return self.coefficients.get(ZERO, 0)

    def __add__(self, other):
        if isinstance(other, int):
            other = Jet(other)
        combined = self.coefficients.copy()
        for idx, v in other.coefficients.items():
            combined[idx] = combined.get(idx, 0) + v
        return Jet(combined)

    __radd__ = __add__

    def __neg__(self):
        return Jet({idx: -v for idx, v in self.coefficients.items()})

    def __sub__(self, other):
        return self + -other

    def __rsub__(self, other):
        return -self + other

    def __mul__(self, other):
        if isinstance(other, int):
            return Jet({idx: other * v for idx, v in self.coefficients.items()})
        product = {}
        for left, a in self.coefficients.items():
            for right, b in other.coefficients.items():
                idx = tuple(x + y for x, y in zip(left, right))
                if sum(idx) <= JET_ORDER:
                    product[idx] = product.get(idx, 0) + a * b
        return Jet(product)

    __rmul__ = __mul__

    def diff(self, direction):
        result = {}
        for idx, v in self.coefficients.items():
            if idx[direction]:
                smaller = list(idx)
                smaller[direction] -= 1
                result[tuple(smaller)] = v * idx[direction]
        return Jet(result)


def dot(left, right):
    return sum(a * b for a, b in zip(left, right))


def directional(vector, jet):
    return dot(vector, (jet.diff(axis) for axis in range(4)))


def expand_power(jet, exponent, constant):
    """Expand jet**exponent with the given nonzero constant branch."""
    delta = jet * pow(jet.value, -1, PRIME) - 1
    term = Jet(1)
    result = term
    binomial = 1
    for degree in range(1, JET_ORDER + 1):
        binomial *= Fraction(exponent - degree + 1) / degree
        term *= delta
        result += residue(binomial) * term
    return constant * result


@dataclass
class Operator:
    vector: tuple
    coefficient: tuple  # Coordinates in (identity, I, J, K), with IJ=K.

    def bracket(self, other):
        a, b = self.coefficient, other.coefficient
        cross = (Jet(0),) + tuple(
            2 * (a[j] * b[k] - a[k] * b[j]) for j, k in ((2, 3), (3, 1), (1, 2))
        )
        return Operator(
            tuple(directional(self.vector, y) - directional(other.vector, x)
                  for x, y in zip(self.vector, other.vector)),
            tuple(directional(self.vector, y) - directional(other.vector, x) + z
                  for x, y, z in zip(a, b, cross)),
        )


def root_operators(point, projection_axes):
    scale = pow(2, -200, PRIME)
    gerig_lambda = pow(2, 80, PRIME)
    coordinates = []
    for axis, coordinate in enumerate(point):
        increment = tuple(int(j == axis) for j in range(4))
        coordinates.append(Jet({ZERO: residue(coordinate), increment: 1}))
    x, y, u, v = coordinates
    f = x*x + y*y - u*u - v*v - 1
    r = -(gerig_lambda + x) * v - y*u
    s = (gerig_lambda - x) * u + y*v
    squared_norm = f*f + r*r + s*s
    if point == (0, 0, 0, 0):
        root = 1
    else:
        raise ValueError('Check the positive-branch specialization at any additional point.')
    assert squared_norm.value and root**2 % PRIME == squared_norm.value
    sqrt_norm = expand_power(squared_norm, Fraction(1, 2), root)
    inverse_norm = expand_power(squared_norm, -1, pow(squared_norm.value, -1, PRIME))
    # Differentiate the raw polynomial before truncating in this instance.
    conformal_gradient = [residue(Fraction(1, 4)) * squared_norm.diff(i) * inverse_norm
                          for i in range(4)]
    quarter = residue(Fraction(1, 4))
    lambda_third = residue(Fraction(1, 3)) * gerig_lambda
    a = quarter * (x*x + y*y - u*u - v*v - 2)
    b = -(lambda_third + quarter * x) * v - quarter * y*u
    c = (lambda_third - quarter * x) * u + quarter * y*v
    primitive = (-a*y-b*u+c*v, a*x+c*u+b*v, b*x-c*y-a*v, -c*x-b*y+a*u)
    primitive_matrix = [primitive[k].diff(j) - primitive[j].diff(k)
                        for j, k in ((0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3))]
    assert all(not (lhs-rhs).coefficients
               for lhs, rhs in zip(primitive_matrix, (f, r, -s, -s, -r, f)))
    columns = ((Jet(0), f, r, -s), (-f, Jet(0), -s, -r),
               (-r, s, Jet(0), f), (s, r, -f, Jet(0)))
    fields = []
    for axis in projection_axes:
        vector = tuple((sqrt_norm if j == axis else Jet(0)) + IMAGINARY * value
                       for j, value in enumerate(columns[axis]))

        def frame_connection(j, k):
            return conformal_gradient[j] * vector[k] - conformal_gradient[k] * vector[j]

        half = residue(Fraction(1, 2))
        fields.append(Operator(vector, (
            -IMAGINARY * scale * dot(primitive, vector),
            half * (frame_connection(0, 1) + frame_connection(2, 3)),
            half * (frame_connection(0, 2) - frame_connection(1, 3)),
            half * (frame_connection(0, 3) + frame_connection(1, 2)),
        )))
    return fields, squared_norm.value


def determinant(columns):
    total = 0
    for assignment in permutations(range(4)):
        inversions = sum(assignment[j] > assignment[k] for j in range(4) for k in range(j+1, 4))
        term = (-1)**inversions
        for j, k in enumerate(assignment):
            term *= columns[j][k]
        total += term
    return total % PRIME


def replay(point, axes):
    (left, right), squared_norm = root_operators(point, axes)
    words = {'X': left, 'Y': right}
    level = {'XY': left.bracket(right)}
    for length in range(2, 6):
        words.update(level)
        if length < 5:
            level = {first + name: op.bracket(word)
                     for first, op in (('X', left), ('Y', right))
                     for name, word in level.items()}
    # Choose the first independent vector parts in increasing word length.
    pivots = {}
    for name, word in words.items():
        vector = [entry.value for entry in word.vector]
        for axis, pivot in pivots.values():
            factor = vector[axis]
            vector = [(x - factor * y) % PRIME for x, y in zip(vector, pivot)]
        for axis, value in enumerate(vector):
            if value:
                inverse = pow(value, -1, PRIME)
                pivots[name] = axis, [x * inverse % PRIME for x in vector]
                break
    print(f'p={PRIME}, i={IMAGINARY}, lambda={pow(2, 80, PRIME)}, '
          f'P={pow(2, -200, PRIME)}, point={point}, projection axes={axes}, S={squared_norm}')
    print(f'vector rank {len(pivots)} with basis {tuple(pivots)}')
    if len(pivots) < 4:
        return False
    basis = [words[name] for name in pivots]
    columns = [[entry.value for entry in op.vector] for op in basis]
    minor = determinant(columns)
    for name, word in words.items():
        if name in pivots:
            continue
        v = [entry.value for entry in word.vector]
        numerators = [determinant(columns[:j] + [v] + columns[j+1:]) for j in range(4)]
        relation = tuple((minor * entry.value - dot(numerators, (op.coefficient[k].value
                           for op in basis))) % PRIME for k, entry in enumerate(word.coefficient))
        central, i1, i2, i3 = relation
        matrix_det = (central**2 + i1**2 + i2**2 + i3**2) % PRIME
        if matrix_det:
            print(f'vector columns {columns}, minor {minor}')
            print(f'redundant word {name}, vector {v}, Cramer numerators {numerators}')
            print(f'coefficient {relation}, determinant {matrix_det}')
            return True
    print('no invertible cleared zeroth-order relation among tested words')
    return False


if __name__ == '__main__':
    assert all(PRIME % divisor for divisor in range(2, 32))
    assert (IMAGINARY**2 + 1) % PRIME == 0
    if not replay((0, 0, 0, 0), (0, 2)):
        raise SystemExit('The R18 witness failed.')
