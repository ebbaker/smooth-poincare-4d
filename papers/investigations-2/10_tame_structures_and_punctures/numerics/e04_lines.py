"""Replay the bounded TAM-E04 area and radial continuation diagnostics."""

import csv
import math
import platform
from pathlib import Path


INNER = 3 / 4
LEFT = 7 / 8
RIGHT = 9 / 8
OUTER = 5 / 4
RADIUS = 2
RADII = (
    0, 0.5, 0.75, 0.78, 0.8, 0.82, 0.84, 0.85, 0.86, 0.87, 0.873,
    0.875, 0.9, 1, 1.1, 1.125,
    1.127, 1.13, 1.14, 1.15, 1.16, 1.18, 1.2, 1.22, 1.25, 1.4, 1.8, 2, 2.2,
)
PHASES = (0.0, math.pi / 2, math.pi, 3 * math.pi / 2)
TAIL_CUTOFFS = (1.2, 1.18, 1.16, 1.15, 1.145, 1.14, 1.135, 1.13, 1.127)
TOL = 5e-11
RECHECK_TOL = 5e-13


def switch(t):
    if t <= 0:
        return 0.0
    if t >= 1:
        return 1.0
    first = math.exp(-1 / t)
    second = math.exp(-1 / (1 - t))
    return first / (first + second)


def complement(r):
    # Evaluate 1-b(r) without subtracting a near-one floating-point value.
    return switch(8 * (abs(r - 1) - 1 / 8))


def angle_terms(r, rho):
    dr, dp = complement(r), complement(rho)
    gap = math.pi / 2 * (dr + dp - dr * dp)
    return math.sin(gap), math.cos(gap)


def integrate(f, left, right, tol):
    def simpson(a, b, fa, fm, fb):
        return (b - a) * (fa + 4 * fm + fb) / 6

    def refine(a, b, fa, fm, fb, coarse, budget, depth):
        m = (a + b) / 2
        fl, fr = f((a + m) / 2), f((m + b) / 2)
        lval = simpson(a, m, fa, fl, fm)
        rval = simpson(m, b, fm, fr, fb)
        defect = lval + rval - coarse
        if abs(defect) <= 15 * budget:
            return lval + rval + defect / 15
        if depth == 0:
            raise RuntimeError(f"quadrature depth exhausted on {(a, b)}")
        return (
            refine(a, m, fa, fl, fm, lval, budget / 2, depth - 1)
            + refine(m, b, fm, fr, fb, rval, budget / 2, depth - 1)
        )

    if right <= left:
        return 0.0
    breaks = [left, *(r for r in (INNER, LEFT, RIGHT, OUTER) if left < r < right), right]
    budget = tol / (len(breaks) - 1)
    integrals = []
    for a, b in zip(breaks, breaks[1:]):
        fa, fm, fb = f(a), f((a + b) / 2), f(b)
        integrals.append(refine(a, b, fa, fm, fb, simpson(a, b, fa, fm, fb), budget, 28))
    return math.fsum(integrals)


def scaled_area(rho, tol):
    rmax = math.sqrt(max(0, RADIUS**2 - rho**2))
    kappa, _ = angle_terms(1, rho)
    return 2 * math.pi * integrate(
        lambda r: r * kappa / angle_terms(r, rho)[0], 0, rmax, tol / (2 * math.pi)
    )


def exterior_tail(cutoff, tol):
    # For rho=1, scale both integrals by the smallest cosine in the sample.
    kappa, _ = angle_terms(cutoff, 1)
    area = 2 * math.pi * integrate(
        lambda r: r * kappa / angle_terms(r, 1)[0], cutoff, OUTER, tol / (2 * math.pi)
    )

    def scaled_winding(r):
        cosine, sine = angle_terms(r, 1)
        return kappa * sine / cosine

    phase = integrate(scaled_winding, cutoff, OUTER, tol)
    return area, phase, kappa


def tangent_residual(r, rho, theta1, theta2):
    cosine, sine = angle_terms(r, rho)
    unit1 = complex(math.cos(theta1), math.sin(theta1))
    unit2 = complex(math.cos(theta2), math.sin(theta2))
    zeta = unit1 * unit2
    v1, v2 = cosine * unit1, -sine * 1j * unit2
    jv1 = cosine * 1j * v1 + sine * zeta * v2.conjugate()
    jv2 = cosine * 1j * v2 - sine * zeta * v1.conjugate()
    return math.hypot(abs(jv1 - 1j * unit1), abs(jv2))


def run(directory):
    errors = []
    print(f"Python {platform.python_version()} | {platform.system()} {platform.machine()}")
    print(f"Simpson absolute targets {TOL:g}, {RECHECK_TOL:g}; sample angles 0, pi/2, pi, 3pi/2")
    print("rho    status       flat_B2     planted_B2      kappa_area   plateau_share")
    with (directory / "e04_lines_grid.csv").open("w", newline="") as file:
        writer = csv.writer(file, lineterminator="\n")
        writer.writerow(("rho", "status", "flat_area", "planted_area", "scaled_area", "plateau_fraction"))
        for rho in RADII:
            flat = math.pi * max(0, RADIUS**2 - rho**2)
            if LEFT <= rho <= RIGHT:
                writer.writerow((rho, "blocked", flat, "nan", "", ""))
                print(f"{rho:5.3f}  blocked    {flat:10.6f}")
                continue
            area = scaled_area(rho, RECHECK_TOL)
            errors.append(abs(scaled_area(rho, TOL) - area))
            kappa, _ = angle_terms(1, rho)
            plateau_numerator = math.pi * max(0, min(RIGHT**2, RADIUS**2 - rho**2) - LEFT**2)
            plateau_fraction = plateau_numerator / area if area else None
            actual = area / kappa
            writer.writerow((rho, "continued", flat, actual, area, plateau_fraction))
            fraction = f"{plateau_fraction:13.9f}" if plateau_fraction is not None else "—"
            print(f"{rho:5.3f}  continued  {flat:10.6f}  {actual:13.6g}  {area:13.9f}  {fraction}")
    print("\nBlocked slope rho=1: integrate only the part cutoff <= r1 <= 5/4")
    print("cutoff    area                turns of theta2 from the outer crossing")
    for cutoff in TAIL_CUTOFFS:
        area, phase, kappa = exterior_tail(cutoff, RECHECK_TOL)
        coarse_area, coarse_phase, _ = exterior_tail(cutoff, TOL)
        errors.extend((abs(area - coarse_area), abs(phase - coarse_phase)))
        print(f"{cutoff:6.3f}   {area / kappa:17.9g}   {phase / (2 * math.pi * kappa):17.9g}")
    samples = [
        tangent_residual(r, rho, theta1, theta2)
        for r in (0.76, 0.84, 0.95, 1.16, 1.24)
        for rho in (0.78, 0.85, 0.873, 0.875, 1, 1.125, 1.127, 1.15, 1.22)
        for theta1 in PHASES
        for theta2 in PHASES
    ]
    print(f"\nMax two-pass scaled-integral discrepancy: {max(errors):.3g}")
    print(f"Max unit tangent J-residual across {len(samples)} samples: {max(samples):.3g}")
    assert max(errors) < 3e-10
    assert max(samples) < 2e-15


if __name__ == "__main__":
    run(Path(__file__).resolve().parent)
