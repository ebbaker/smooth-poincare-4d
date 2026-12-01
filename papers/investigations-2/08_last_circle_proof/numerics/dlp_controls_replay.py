#!/usr/bin/env python3
"""Independent order-two jet replay of the raw-core Nijenhuis brackets."""

PRIME = 1009
ZERO = (0, 0, 0, 0)
UNIT = tuple(tuple(int(i == j) for i in range(4)) for j in range(4))


class Jet:
    """Degree-three Taylor polynomials over the field of order PRIME."""

    def __init__(self, terms):
        self.terms = terms

    @classmethod
    def scalar(cls, value):
        return cls({ZERO: value % PRIME})

    @property
    def value(self):
        return self.terms.get(ZERO, 0)

    def __add__(self, other):
        if isinstance(other, int):
            other = Jet.scalar(other)
        result = self.terms.copy()
        for powers, value in other.terms.items():
            result[powers] = (result.get(powers, 0) + value) % PRIME
        return Jet({powers: value for powers, value in result.items() if value})

    __radd__ = __add__

    def __neg__(self):
        return (-1) * self

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        if isinstance(other, int):
            return Jet({powers: value * other % PRIME for powers, value in self.terms.items()})
        result = {}
        for left, a in self.terms.items():
            for right, b in other.terms.items():
                powers = tuple(i + j for i, j in zip(left, right))
                if sum(powers) <= 3:
                    result[powers] = (result.get(powers, 0) + a * b) % PRIME
        return Jet({powers: value for powers, value in result.items() if value})

    __rmul__ = __mul__

    def derivative(self, axis):
        return Jet({
            tuple(i - j for i, j in zip(powers, UNIT[axis])): powers[axis] * value % PRIME
            for powers, value in self.terms.items() if powers[axis]
        })


def bracket(left, right):
    return tuple(sum(
        a * v.derivative(k) - b * u.derivative(k)
        for k, (a, b) in enumerate(zip(left, right))
    ) for u, v in zip(left, right))


def determinant(columns, rows):
    if len(rows) == 1:
        return columns[0][rows[0]].value
    return sum(
        (-1)**i * column[rows[0]].value
        * determinant(columns[:i] + columns[i + 1:], rows[1:])
        for i, column in enumerate(columns)
    ) % PRIME


def replay(point, multiplier=1, third_row=2):
    assert all(denominator % PRIME for _, denominator in point)
    x, y, u, v = (Jet({ZERO: a * pow(b, -1, PRIME) % PRIME, axis: 1})
                  for axis, (a, b) in zip(UNIT, point))
    lam = pow(2, 80, PRIME)
    t = x*x + y*y - u*u - v*v - 1
    f = -((lam + x)*v + y*u)
    g = (x - lam)*u - y*v
    q = t*t + f*f + g*g
    assert q.value
    zero = Jet.scalar(0)
    a = ((zero, -t, -f, -g), (t, zero, -g, f), (f, g, zero, -t), (g, -f, t, zero))
    half = pow(2, -1, PRIME)

    def derivative_numerator(k, l, j):
        return q * a[l][j].derivative(k) - half * a[l][j] * q.derivative(k)

    def nij(i, j):
        # q² N_J(e_i,e_j), with J = A/sqrt(q). Coordinate indices are zero based.
        return tuple(multiplier * sum(
            a[k][i] * derivative_numerator(k, l, j)
            - a[k][j] * derivative_numerator(k, l, i)
            + a[l][k] * (derivative_numerator(j, k, i) - derivative_numerator(i, k, j))
            for k in range(4)
        ) for l in range(4))

    left, right = nij(0, 1), nij(0, 2)
    middle = bracket(left, right)
    columns = (left, right, middle, bracket(left, middle))
    residues = tuple(tuple(c.value for c in column) for column in columns)
    minors = (
        determinant(columns[:2], (0, 1)),
        determinant(columns[:3], (0, 1, third_row)),
        determinant(columns, (0, 1, 2, 3)),
    )
    print(f"point={point} prime={PRIME} lambda={lam} q={q.value}")
    print(f"columns={residues} minors={minors}")
    return q.value, residues, minors


if __name__ == "__main__":
    q, columns, minors = replay(((1, 2), (1, 3), (1, 4), (1, 5)))
    assert q == 82 and minors == (18, 780, 973)
    assert columns == ((353, 6, 370, 827), (913, 693, 270, 100),
                       (328, 1008, 269, 557), (562, 906, 323, 499))
    PRIME = 101
    q, columns, minors = replay(((0, 1), (0, 1), (1, 1), (0, 1)), multiplier=2, third_row=3)
    assert q == 91 and minors[2] == 75
    assert columns == ((0, 29, 0, 68), (23, 0, 64, 0), (0, 55, 0, 89), (43, 0, 99, 0))
