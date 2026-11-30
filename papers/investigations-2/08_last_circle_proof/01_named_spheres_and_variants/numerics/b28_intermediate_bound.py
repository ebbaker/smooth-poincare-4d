#!/usr/bin/env python3
"""Exact rational checks for B28; inherited E79 inputs are explicit below.

Prepared for Edward B. Baker III, 29 November 2026, OpenAI Codex.
Serving model/effort unavailable. No numerical approximation decides a claim.
"""
from fractions import Fraction as Q
import json

b = Q(209, 100)
x = 2 * b * b
t = Q(1)
s = t
for j in range(1, 31):
    t *= x / (j * (j + 1))
    s += t
tail = t * x / (31 * 32) / (1 - x / (32 * 33))
disk_upper = Q(22, 7) * b * b * (s + tail)
norm_upper = 4 * Q(22, 7) / (3 * Q(153, 125) ** 2) * (50 + Q(18, 4)) ** 2
pi_lower = Q(314159, 100000)
residual_lower = pi_lower**4 / 33600
signed_margin = pi_lower**2 / 2 - Q(29, 10)
checks = {
    "tail_ratio_below_one": x / (32 * 33) < 1,
    "disk_energy_below_263": disk_upper < 263,
    "disk_energy_below_300": disk_upper < 300,
    "test_norm_squared_below_8400": norm_upper < 8400,
    "global_residual_squared_above_00289": residual_lower > Q(289, 100000),
    "floor_above_target_upper": residual_lower > Q(22, 44799),
    "positive_signed_margin": signed_margin > 0,
    "required_measurement_below_minus_29_over_10": signed_margin**2 > Q(8400 * 22, 44799),
}
if not all(checks.values()):
    raise SystemExit(json.dumps(checks, sort_keys=True))
print(json.dumps({"checks": checks, "inherited_inputs": {
    "psi_at_pole_gt": "153/125", "sum_entire_coefficients_lt": "1/4",
    "each_quadrupole_energy_lt": 612, "true_Fo_lt": 22,
}, "diagnostic_decimal_upper_bounds": {
    "disk": float(disk_upper), "test_norm_squared": float(norm_upper),
}, "diagnostic_decimal_residual_lower": float(residual_lower)}, indent=2, sort_keys=True))
