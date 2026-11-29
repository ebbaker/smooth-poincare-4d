#!/usr/bin/env python3
"""Exact-rational planar and polynomial latitude Grams for NSV-E33."""

from fractions import Fraction as Q

ZERO = (Q(0),)
ONE = (Q(1),)
X = (Q(0), Q(1))
STEP = (Q(0), Q(0), Q(0), Q(10), Q(-15), Q(6))


def add(a, b):
    result = list(a) + [Q(0)] * max(0, len(b) - len(a))
    for k, coefficient in enumerate(b):
        result[k] += coefficient
    return tuple(result)


def scale(a, factor):
    return tuple(factor * coefficient for coefficient in a)


def mul(a, b):
    result = [Q(0)] * (len(a) + len(b) - 1)
    for i, coefficient in enumerate(a):
        if coefficient:
            for j, other in enumerate(b):
                if other:
                    result[i + j] += coefficient * other
    return tuple(result)


def deriv(a):
    return tuple(k * a[k] for k in range(1, len(a))) or ZERO


def eval_poly(a, x):
    value = Q(0)
    for coefficient in reversed(a):
        value = value * x + coefficient
    return value


def integral(a, left, right):
    primitive = (Q(0),) + tuple(c / (k + 1) for k, c in enumerate(a))
    return eval_poly(primitive, right) - eval_poly(primitive, left)


def step(left, right):
    coord = (-(left / (right - left)), 1 / (right - left))
    result = ZERO
    for coefficient in reversed(STEP):
        result = add(mul(result, coord), (coefficient,))
    return result


def rising(left, right, midpoint):
    if midpoint < left:
        return ZERO
    if midpoint > right:
        return ONE
    return step(left, right)


def falling(left, right, midpoint):
    return add(ONE, scale(rising(left, right, midpoint), -1))


def planar_basis(mask, centre_sq):
    # Mode 1 is multiplied by centre dot (q-centre).
    return ((scale(mul(mask, (centre_sq, Q(1))), Q(1, 4)),
             scale(mask, Q(1, 2))), (mask, ZERO))


def planar_lap(modes):
    return tuple(scale(add(mul(X, deriv(deriv(mode))),
                           scale(deriv(mode), k + 1)), -4)
                 for k, mode in enumerate(modes))


def planar_inner(a, b, centre_sq, left, right):
    radial = mul(a[0], b[0])
    linear = scale(mul(X, mul(a[1], b[1])), centre_sq / 2)
    return integral(add(radial, linear), left, right)


def planar_grams():
    mass, dirichlet, lap = [[[Q(0)] * 3 for _ in range(3)]
                            for _ in range(3)]

    def add_piece(basis, centre_sq, left, right, multiplier, pairs):
        for i, j in pairs:
            ai, aj = basis[i], basis[j]
            li, lj = planar_lap(ai), planar_lap(aj)
            for matrix, a, b in ((mass, ai, aj), (dirichlet, li, aj),
                                 (lap, li, lj)):
                matrix[i][j] += multiplier * planar_inner(
                    a, b, centre_sq, left, right)

    base_pairs = [(i, j) for i in range(2) for j in range(2)]
    outer_left, outer_right = Q(17, 8)**2, Q(31, 8)**2
    add_piece(planar_basis(ONE, Q(0)), Q(0), Q(0), outer_left, 1, base_pairs)
    taper = add(ONE, scale(step(outer_left, outer_right), -1))
    add_piece(planar_basis(taper, Q(0)), Q(0), outer_left, outer_right, 1,
              base_pairs)
    hole_left, hole_right = Q(17, 64)**2, Q(19, 64)**2
    add_piece(planar_basis(ONE, Q(1)), Q(1), Q(0), hole_right, -2, base_pairs)
    add_piece(planar_basis(step(hole_left, hole_right), Q(1)), Q(1),
              hole_left, hole_right, 2, base_pairs)
    window_left, window_right = Q(1, 50)**2, Q(3, 50)**2
    centre_sq = Q(13, 20)**2
    window_pairs = [(i, j) for i in range(3) for j in range(3)
                    if i == 2 or j == 2]
    base = planar_basis(ONE, centre_sq)
    for mask, left, right in (
        (ONE, Q(0), window_left),
        (add(ONE, scale(step(window_left, window_right), -1)),
         window_left, window_right),
    ):
        window_q = planar_basis(mask, centre_sq)[0]
        add_piece((*base, window_q), centre_sq, left, right, 1, window_pairs)
    for matrix in (mass, dirichlet, lap):
        assert all(matrix[i][j] == matrix[j][i]
                   for i in range(3) for j in range(3))
    return mass, dirichlet, lap


def angular_grams(order):
    weight = (Q(1), Q(0), Q(-1))
    log_poly = (Q(0),) + tuple(Q((-1)**(k - 1), k)
                              for k in range(1, order + 1))
    endpoints = tuple(map(Q, ("-1", "-4/5", "-3/5", "-2/5",
                              "2/5", "3/5", "3/4", "1")))
    for left, right in zip(endpoints, endpoints[1:]):
        mass, dirichlet, lap = [[[Q(0)] * 3 for _ in range(3)]
                                for _ in range(3)]
        midpoint = (left + right) / 2
        alpha = rising(Q(3, 5), Q(3, 4), midpoint)
        beta = mul(rising(Q(-4, 5), Q(-3, 5), midpoint),
                   falling(Q(-2, 5), Q(2, 5), midpoint))
        gamma = mul(rising(Q(-3, 5), Q(-2, 5), midpoint),
                    falling(Q(3, 5), Q(3, 4), midpoint))
        basis = (add(alpha, beta), mul(beta, log_poly), gamma)
        first = [deriv(a) for a in basis]
        second = [scale(deriv(mul(weight, a)), -1) for a in first]
        for i in range(3):
            for j in range(i, 3):
                mass[i][j] += integral(mul(basis[i], basis[j]), left, right)
                mixed = add(mul(basis[i], second[j]), mul(basis[j], second[i]))
                dirichlet[i][j] += integral(scale(mixed, Q(1, 2)), left, right)
                lap[i][j] += integral(mul(second[i], second[j]), left, right)
        for matrix in (mass, dirichlet, lap):
            for i in range(3):
                for j in range(i):
                    matrix[i][j] = matrix[j][i]
        yield left, right, (mass, dirichlet, lap)


def sum_gram(plane, sphere):
    pm, pd, pl = plane
    sm, sd, sl = sphere
    return sum(pl[i][j] * sm[i][j] + 2 * pd[i][j] * sd[i][j] +
               pm[i][j] * sl[i][j] for i in range(3) for j in range(3))


def arctan_bounds(denominator, terms):
    x = Q(1, denominator)
    partial = sum((-1)**k * x**(2 * k + 1) / (2 * k + 1)
                  for k in range(terms))
    next_partial = partial + (-1)**terms * x**(2 * terms + 1) / (2 * terms + 1)
    return min(partial, next_partial), max(partial, next_partial)


def rational_bounds(order):
    plane = planar_grams()
    slabs = [(left, right, sum_gram(plane, sphere))
             for left, right, sphere in angular_grams(order)]
    reduced = sum(energy for _, _, energy in slabs)
    assert all(energy >= 0 for _, _, energy in slabs)
    # Machin's identity and two alternating-series rational bounds.
    tan5_lo, tan5_hi = arctan_bounds(5, 20)
    tan239_lo, tan239_hi = arctan_bounds(239, 10)
    pi_low, pi_high = (Q(314159265358979323846, 10**20),
                       Q(314159265358979323847, 10**20))
    assert pi_low < 16 * tan5_lo - 4 * tan239_hi
    assert 16 * tan5_hi - 4 * tan239_lo < pi_high
    low, high = 2 * pi_low**2 * reduced, 2 * pi_high**2 * reduced
    r = Q(4, 5)
    e0 = r**(order + 1) / ((order + 1) * (1 - r))
    e1 = r**order / (1 - r)
    e2 = r**(order - 1) * (order / (1 - r) + r / (1 - r)**2)
    norm_error = 26 * (20399 * e0 + 26 * e1 + e2) + Q(8 * 10**12, 2**90)
    assert high < 1460**2 and low > 1 and norm_error < 1
    square_error = 2920 * norm_error + norm_error**2

    def transfer(polynomial_energy):
        return (max(Q(0), 2 * pi_low**2 * polynomial_energy - square_error),
                2 * pi_high**2 * polynomial_energy + square_error)

    return transfer(reduced), [(left, right, *(transfer(energy) if left >= Q(-4, 5)
                                             else (Q(0), Q(0))))
                               for left, right, energy in slabs]


def outward_decimal(number, places, upper=False):
    scale_factor = 10**places
    value = number * scale_factor
    integer = (value.numerator + (value.denominator - 1 if upper else 0))
    integer //= value.denominator
    quotient, remainder = divmod(abs(integer), scale_factor)
    sign = "-" if integer < 0 else ""
    return f"{sign}{quotient}.{remainder:0{places}d}"


if __name__ == "__main__":
    (lo, hi), slabs = rational_bounds(150)
    print("Enclosure:", outward_decimal(lo, 7), outward_decimal(hi, 7, upper=True))
    for left, right, lo, hi in slabs:
        print(f"[{left}, {right}]:", outward_decimal(lo, 5),
              outward_decimal(hi, 5, upper=True))
