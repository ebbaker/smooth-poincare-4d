# QAF-F10-E04 · Cartesian ray density

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual serving model and reasoning effort are
unavailable. This bounded E packet started at
`f9af8d1a577705756ef1bdc2444013d0d527b92c` and uses `prop:ball-hopf` in the
ball section pinned at `4e1ddafc`, blob
`4a3643f7b428e49e70e662b4ac0bc6f01343a342`. The E03 endpoint fixes the ordinary
chart and compares the whole tangential pullback on the selected exterior.
[Ball section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) ·
[E03 readback](RETURN_MATCHING_READBACK_20261201.md) ·
[Lean source](../../../../SmoothPoincare/QAF/HopfRayDensity.lean)

For any constant real two-form `F` and globally smooth real `a` on the
standard oriented Euclidean four-space, `hopfRayCap F a` is the smooth
Cartesian coefficient of $K^*\lambda_F$ for $K(x)=a(x)x$ and
$\lambda_F=\tfrac12\iota_E F$. Alternation kills the rank-one derivative
term $da_x(v)x$ inside the Euler primitive. Pullback commutes with the
exterior derivative, so the cap curvature is `F` pulled back by `DK`.
The matrix determinant lemma gives $\det DK_x=a(x)^3(a(x)+da_x(x))$.
The vanishing scalar case is included using the zero determinant of a
rank-one matrix. The oriented square consequently satisfies

\[
  \operatorname{orientedSquare}(dA_x)
  = a(x)^3\bigl(a(x)+da_x(x)\bigr)\operatorname{orientedSquare}(F).
\]

The formula holds at every Cartesian point, including the center, and
uses no positivity or invertibility premise. The cap consumer supplies the
choice of `a`, its lower bounds and its outer trace before applying E03.
The proof reuses the E03 pullback formula for the oriented square and
mathlib's `Matrix.det_one_add_replicateCol_mul_replicateRow`.
[Signed pullback](../../../../SmoothPoincare/QAF/CollarInverseCap.lean)

## Local Lean replay

From `formalization/`, `lake env lean SmoothPoincare/QAF/HopfRayDensity.lean`
and `lake build SmoothPoincare.QAF.HopfRayDensity` succeeded. A temporary
file importing only `SmoothPoincare.QAF.HopfRayDensity` replayed `#check`,
`#print` and `#print axioms` on `hopfRayMap`, `hopfRayCap`,
`contDiff_hopfRayMap`, `contDiff_hopfRayCap`, `fderiv_hopfRayMap`,
`hopfRayCap_eq_pullback`, `extDeriv_hopfRayCap`, `det_fderiv_hopfRayMap` and
`orientedSquare_hopfRayCap` via `lake env lean /tmp/qaf_hopf_ray_density_replay.lean`.
Its source SHA-256 was
`ce967415c052b2c466dc7938c6a21040b440676ec80e152aa53a51776d190fae`.
Every replayed declaration depended only on
`[propext, Classical.choice, Quot.sound]`. The pins were Lean `v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
