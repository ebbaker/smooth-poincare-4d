#!/usr/bin/env python3
"""Exact constants for E94; does not verify its geometric premises."""
from fractions import Fraction as Q
checks={
 'source_latitude_norm_lt_3_over_50':Q(69,100)**4/4<Q(3,50),
 'belt_latitude_norm_gt_six_source_bounds':Q(1,2)*Q(9,10)**3>6*Q(3,50),
 'cosine_lower_gt_9_over_10':1-Q(1,3)**2/2>Q(9,10),
 'profile_floor_above_target':Q(9,7000)>Q(22,44799),
 'first_band_below_belt':Q(22,7)/3+Q(5,64)<Q(5,4),
 'second_band_above_belt':2*Q(3)/3-Q(5,64)>Q(7,4),
 'planar_hole_clearance':1-Q(69,100)>Q(1,4)+Q(1,128),
}
assert all(checks.values()),checks
for name,passed in checks.items(): print(name,passed)
