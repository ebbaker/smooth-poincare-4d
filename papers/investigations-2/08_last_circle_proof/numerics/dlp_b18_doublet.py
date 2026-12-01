"""Exact finite-field Taylor certificate for the DLP-E36 doublet test."""

from itertools import permutations
from math import prod


PRIME = 101
IMAGINARY = 10
POINT = (0, 0, 0, 0)
NORM = 1
LAMBDA = pow(2, 80, PRIME)
PHYSICAL_SCALE = pow(2, -200, PRIME)
AXES = range(4)
MAX_DEGREE = 4
ZERO_POWER = (0, 0, 0, 0)


class Jet:
    """Taylor monomial coefficients, reduced modulo PRIME."""

    def __init__(self, coefficients):
        self.coefficients = {
            power: residue
            for power, value in coefficients.items()
            if (residue := value % PRIME)
        }

    @staticmethod
    def coerce(value):
        if isinstance(value, Jet):
            return value
        return Jet({ZERO_POWER: value})

    def __add__(self, other):
        terms = self.coefficients.copy()
        for power, value in self.coerce(other).coefficients.items():
            terms[power] = terms.get(power, 0) + value
        return Jet(terms)

    __radd__ = __add__

    def __neg__(self):
        return Jet({power: -value for power, value in self.coefficients.items()})

    def __sub__(self, other):
        return self + (-self.coerce(other))

    def __rsub__(self, other):
        return self.coerce(other) + (-self)

    def __mul__(self, other):
        terms = {}
        for left, a in self.coefficients.items():
            for right, b in self.coerce(other).coefficients.items():
                power = tuple(i + j for i, j in zip(left, right))
                if sum(power) <= MAX_DEGREE:
                    terms[power] = terms.get(power, 0) + a*b
        return Jet(terms)

    __rmul__ = __mul__

    def truncate(self, degree):
        return Jet({
            power: value
            for power, value in self.coefficients.items()
            if sum(power) <= degree
        })

    def derivative(self, axis):
        return Jet({
            tuple(power[j] - (j == axis) for j in AXES): power[axis]*value
            for power, value in self.coefficients.items()
            if power[axis]
        })

    def constant(self):
        return self.coefficients.get(ZERO_POWER, 0)


def inverse(value):
    return pow(value, -1, PRIME)


def binomial_jet(unit, exponent_numerator, exponent_denominator, degree):
    """Expand (1+unit)^(numerator/denominator) in total degree."""
    assert unit.constant() == 0
    result = power = Jet.coerce(1)
    coefficient = 1
    exponent = exponent_numerator * inverse(exponent_denominator)
    for k in range(1, degree + 1):
        power = power * unit
        coefficient = coefficient * (exponent - k + 1) * inverse(k) % PRIME
        result += coefficient * power
    return result.truncate(degree)


def form_matrix(f, r, s):
    """Representative A of f(dxdy+dudv)+r(dxdu-dydv)-s(dxdv+dydu)."""
    return ((0, -f, -r, s), (f, 0, s, r), (r, -s, 0, -f), (-s, -r, f, 0))


def clifford_pair(a, b):
    """Flattened two-by-two matrix of c_a c_b on S+ for a != b."""
    assert a != b
    if a > b:
        return tuple(-entry for entry in clifford_pair(b, a))
    i = IMAGINARY
    first = (i, 0, 0, -i)
    second = (0, 1, -1, 0)
    third = (0, i, i, 0)
    return {
        (0, 1): first, (0, 2): second, (0, 3): third,
        (1, 2): third, (1, 3): tuple(-entry for entry in second), (2, 3): first,
    }[a, b]


def starting_operators():
    x, y, u, v = tuple(
        Jet({ZERO_POWER: value, tuple(int(j == k) for j in AXES): 1})
        for k, value in enumerate(POINT)
    )
    coordinates = (x, y, u, v)
    quadratic = x*x + y*y - u*u - v*v
    f = quadratic - 1
    r = -(LAMBDA + x)*v - y*u
    s = (LAMBDA - x)*u + y*v
    norm_square = f*f + r*r + s*s
    assert norm_square.constant() == NORM**2 % PRIME != 0
    unit = norm_square * inverse(norm_square.constant()) - 1
    inv_sqrt = binomial_jet(unit, -1, 2, MAX_DEGREE) * inverse(NORM)
    inv_s = binomial_jet(unit, -1, 1, MAX_DEGREE) * inverse(norm_square.constant())

    a = form_matrix(f, r, s)
    primitive_matrix = form_matrix(
        (quadratic - 2)*inverse(4),
        -LAMBDA*v*inverse(3) - (x*v + y*u)*inverse(4),
        LAMBDA*u*inverse(3) + (-x*u + y*v)*inverse(4),
    )
    primitive = tuple(sum(entry*coordinate for entry, coordinate in zip(row, coordinates))
                      for row in primitive_matrix)
    gradient_log_scale = tuple(
        norm_square.derivative(j) * inv_s * inverse(8) for j in AXES
    )
    connection = tuple(
        tuple(sum(gradient_log_scale[a] * clifford_pair(a, b)[entry]
                  for a in AXES if a != b)
              - (IMAGINARY * PHYSICAL_SCALE * primitive[b] if entry in (0, 3) else 0)
              for entry in AXES)
        for b in AXES
    )

    def lift_projection(axis):
        vector = tuple(
            IMAGINARY * inv_sqrt * a[j][axis] + int(j == axis)
            for j in AXES
        )
        spin = tuple(
            sum(vector[j] * connection[j][entry] for j in AXES)
            for entry in AXES
        )
        return vector, spin

    return lift_projection(0), lift_projection(2)


def matrix_product(left, right, entry):
    row, column = divmod(entry, 2)
    return sum(left[2*row + j]*right[2*j + column] for j in range(2))


def bracket(first, second, length):
    v, m = first
    w, n = second
    degree = MAX_DEGREE + 1 - length

    def derivative_part(left, right):
        return sum(v[j]*right.derivative(j) - w[j]*left.derivative(j) for j in AXES)

    vector = tuple(derivative_part(v[k], w[k]).truncate(degree) for k in AXES)
    spin = tuple(
        (derivative_part(m[k], n[k]) + matrix_product(m, n, k)
         - matrix_product(n, m, k)).truncate(degree)
        for k in AXES
    )
    return vector, spin


def determinant(columns):
    size = len(columns)
    total = 0
    for order in permutations(range(size)):
        inversions = sum(order[i] > order[j] for i in range(size) for j in range(i + 1, size))
        total += (-1)**inversions * prod(column[row] for column, row in zip(columns, order))
    return total % PRIME


def constant_operator(operator):
    return tuple(tuple(entry.constant() for entry in part) for part in operator)


def certificate():
    assert IMAGINARY**2 % PRIME == PRIME - 1
    x, y = starting_operators()
    c = bracket(x, y, 2)
    e = bracket(y, c, 3)
    h = bracket(y, e, 4)
    k = bracket(y, h, 5)
    vectors, multipliers = zip(*(constant_operator(op) for op in (x, y, c, k)))
    vector, multiplier = constant_operator(e)
    minor = determinant(vectors)
    weights = tuple(
        determinant(vectors[:j] + (vector,) + vectors[j + 1:])
        for j in AXES
    )
    eliminated = tuple(
        (minor*multiplier[j] - sum(weight*matrix[j]
                                   for weight, matrix in zip(weights, multipliers))) % PRIME
        for j in AXES
    )
    obstruction = (eliminated[0]*eliminated[3] - eliminated[1]*eliminated[2]) % PRIME
    assert vectors == ((1, 91, 0, 0), (0, 0, 1, 91), (0, 0, 84, 32), (79, 25, 0, 0))
    assert multipliers == ((0, 0, 0, 0), (0, 0, 0, 0), (0, 87, 0, 0), (2, 0, 0, 65))
    assert (vector, multiplier) == ((75, 58, 0, 0), (97, 0, 0, 72))
    assert minor == 44 and weights == (68, 0, 0, 0)
    assert eliminated == (26, 0, 0, 37) and obstruction == 53
    return minor, weights, eliminated, obstruction


if __name__ == "__main__":
    minor, weights, eliminated, obstruction = certificate()
    print(f"point={POINT}, modulus={PRIME}, i={IMAGINARY}, sqrt(S)={NORM}")
    print(f"lambda={LAMBDA}, P={PHYSICAL_SCALE}")
    print(f"det(vector parts of L_X,L_Y,L_2,L_5)={minor}, replacement minors={weights}")
    print(f"eliminated matrix={eliminated}, determinant={obstruction}")
