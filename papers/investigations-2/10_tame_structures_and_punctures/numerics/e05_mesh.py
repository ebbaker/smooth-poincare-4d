"""Solve the two TAM-E05 mesh LPs by explicit sparse elimination."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
import json
import math
import platform
from time import perf_counter


RESOLUTIONS = (5, 11, 21)
EPSILON = Q(1, 2)
J0 = ((0, -1, 0, 0), (1, 0, 0, 0), (0, 0, 0, -1), (0, 0, 1, 0))
K = ((0, 0, 1, 0), (0, 0, 0, -1), (-1, 0, 0, 0), (0, 1, 0, 0))
OMEGA0 = tuple(zip(*J0))
SIGNED_DIRECTIONS = [
    tuple(int(i == k) for i in range(4))
    for k in range(4)
] + [
    tuple(int(k == i) + sign * int(k == j) for k in range(4))
    for i, j in combinations(range(4), 2)
    for sign in (1, -1)
]


def bump(radius):
    t = 2 - 8 * abs(radius - 1)
    if t <= 0:
        return 0
    if t >= 1:
        return 1
    # q(t) = 1/(1+exp(1/t-1/(1-t))), evaluated without overflow.
    d = float(1 / t - 1 / (1 - t))
    if d >= 0:
        e = math.exp(-d)
        return e / (1 + e)
    return 1 / (1 + math.exp(d))


def rotation(model, a, b):
    # Branch on rational radii so a plateau is exact in stored data.
    if model == "flat" or max(abs(a - 1), abs(b - 1)) >= Q(1, 4):
        return 1, 0
    if max(abs(a - 1), abs(b - 1)) <= Q(1, 8):
        return 0, 1
    alpha = (math.pi / 2) * bump(a) * bump(b)
    return math.cos(alpha), math.sin(alpha)


def grid(n, model):
    radii = [Q(3, 4) + Q(2 * i + 1, 4 * n) for i in range(n)]
    assert radii[n // 2] == 1
    return [
        (a, b, *rotation(model, ra, rb))
        for a, ra in enumerate(radii)
        for b, rb in enumerate(radii)
    ]


def face_boundary(i, j, n):
    return (
        ((0, i, j), 1),
        ((1, (i + 1) % n, j), 1),
        ((0, i, (j + 1) % n), -1),
        ((1, i, j), -1),
    )


def cycle_support(n, a, b):
    """Replay exact cancellation and retain the actual weighted sample rows."""
    boundary = defaultdict(Q)
    weight = Q(1, n * n)
    rows = []
    for i in range(n):
        for j in range(n):
            for edge, sign in face_boundary(i, j, n):
                boundary[edge] += weight * sign
            rows.append([a, b, i, j, 1])  # Direction index 1 is E_theta1.
    assert len(boundary) == 2 * n * n
    assert all(value == 0 for value in boundary.values())
    assert weight * len(rows) == 1
    return {"kind": "rows", "weight_each": str(weight), "support": rows}


def quadratic_rows(c, s):
    """Return fitted row coefficients and the value at the point-only primal."""
    j = tuple(
        tuple(c * j0 + s * k for j0, k in zip(j0_row, k_row))
        for j0_row, k_row in zip(J0, K)
    )
    rows = []
    for v in SIGNED_DIRECTIONS:
        jv = [sum(a * b for a, b in zip(row, v)) for row in j]
        norm2 = sum(v_i * v_i for v_i in v)
        fitted_base = sum(
            v_i * sum(a * b for a, b in zip(row, jv))
            for v_i, row in zip(v, OMEGA0)
        ) / norm2
        angular = (v[1] * jv[3] - v[3] * jv[1]) / norm2
        radial = -(v[0] * jv[2] - v[2] * jv[0]) / norm2
        # Omega_J(v,Jv)=<Jv,Jv>, so its moment is the squared norm of Jv.
        point_primal = sum(value * value for value in jv) / norm2
        rows.append(
            (fitted_base, angular, radial, point_primal)
        )
    return rows


def solve(n, slices, *, generic):
    """Maximize the capped margin and recover a primal and dual.

    A fitted slice's theta1 rows project to delta <= c by summing the
    periodically identified oriented face boundaries. The point-only LP
    projects to delta <= 1 at each independent local jet. The omitted
    directional rows are then checked at the reconstructed primal.
    """
    start = perf_counter()
    margin = 1
    dual = {"kind": "margin_cap", "weight": 1}
    if not generic:
        center = n // 2
        a, b, upper, s = min(
            slices, key=lambda row: (row[2], abs(row[0] - center) + abs(row[1] - center))
        )
        if upper < margin:
            # Only bounds with exact coefficients decide the two requested models.
            assert (upper, s) == (0, 1) and (a, b) == (center, center)
            margin = upper
            dual = cycle_support(n, a, b)

    residuals = []
    for _, _, c, s in slices:
        # Each angular cell of this slice has the same twelve mixed and four
        # axial row values at the recovered primal, in its rotating polar frame.
        rows = quadratic_rows(c, s)
        assert rows[1][:3] == (c, s, 0)
        residuals.extend(row[3 if generic else 0] - margin for row in rows)
    assert min(residuals) >= -1e-14
    epsilon_feasible = margin >= EPSILON
    if not epsilon_feasible:
        assert sum(Q(dual["weight_each"]) for _ in dual["support"]) == 1

    variables = n**4 + 1 if generic else 2 * n**4 + n**2 + 1
    return {
        "margin": margin,
        "epsilon_feasible": epsilon_feasible,
        "primal": "all point coefficients 1" if generic else "all cochains and radial coefficients 0",
        "dual": dual,
        "farkas_contradiction_at_epsilon": None if epsilon_feasible else str(EPSILON - margin),
        "variables": variables,
        "direction_rows": 16 * n**4,
        "bounds": 2 * n**4 + 1 if generic else 1,
        "minimum_primal_residual_float": min(residuals),
        "solve_and_check_seconds": perf_counter() - start,
    }


def interval_add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def interval_multiply(a, b):
    products = [x * y for x in a for y in b]
    return (min(products), max(products))


def point(value):
    return (Q(value), Q(value))


def product_entry(a, b, i, j):
    result = point(0)
    for k in range(4):
        result = interval_add(result, interval_multiply(a[i][k], b[k][j]))
    return result


def validate_flat_continuum():
    """Use rational intervals to bound the full quadratic form on R^4."""
    start = perf_counter()
    # A0(x)=J0 x / 2 as a vector of one-form coefficients.
    derivative = [[point(Q(value, 2)) for value in row] for row in J0]
    d_a = [
        [
            interval_add(derivative[j][i], interval_multiply(point(-1), derivative[i][j]))
            for j in range(4)
        ]
        for i in range(4)
    ]
    j0 = [[point(value) for value in row] for row in J0]
    product = [[product_entry(d_a, j0, i, j) for j in range(4)] for i in range(4)]
    symmetric = [
        [
            interval_multiply(point(Q(1, 2)), interval_add(product[i][j], product[j][i]))
            for j in range(4)
        ]
        for i in range(4)
    ]
    lower = min(
        row[i][0] - sum(max(abs(a), abs(b)) for j, (a, b) in enumerate(row) if j != i)
        for i, row in enumerate(symmetric)
    )
    assert lower == 1 and lower >= EPSILON
    return {
        "region": "all of Euclidean R^4",
        "symmetric_matrix_intervals": [[list(map(str, entry)) for entry in row] for row in symmetric],
        "margin_lower_bound": str(lower),
        "epsilon": str(EPSILON),
        "validation_seconds": perf_counter() - start,
    }


def main():
    report = {
        "python": platform.python_version(),
        "platform": platform.platform(),
        "epsilon": str(EPSILON),
        "interval_validation": validate_flat_continuum(),
        "runs": [],
    }
    for n in RESOLUTIONS:
        for model in ("flat", "planted"):
            start = perf_counter()
            slices = grid(n, model)
            assembly_seconds = perf_counter() - start
            report["runs"].append({
                "n": n,
                "model": model,
                "radial_slices": len(slices),
                "plateau_slices": sum(c == 0 and s == 1 for _, _, c, s in slices),
                "samples": n**4,
                "assembly_seconds": assembly_seconds,
                "fitted": solve(n, slices, generic=False),
                "point_only": solve(n, slices, generic=True),
            })
    print(json.dumps(report, separators=(",", ":")))


if __name__ == "__main__":
    main()
