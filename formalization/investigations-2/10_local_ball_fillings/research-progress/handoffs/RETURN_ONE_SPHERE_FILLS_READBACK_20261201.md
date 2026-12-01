# QAF-F10-E04/E05 · Independent endpoint readback

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual serving model and reasoning effort are
unavailable. The readback used checkout `acbb589e2087e60efb77f88e87285572f99629ad`
with the integrated E04 and E05 files in the working tree. The reference
edition was `4e1ddafc`, ball section blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Ball section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) ·
[E03 readback](RETURN_MATCHING_READBACK_20261201.md)

## Endpoint hypotheses and preliminary estimates

- `exists_positiveFilling_of_exactHopfTrace` fixes the original positive
  chart, $s>0$, the closed radius-$s$ ball in the free chart, and the
  marked exterior `E`. It requires a smooth positive real $h$ on the
  entire unit angular sphere and equality of the full trace with
  $d(h\alpha)$. The conclusion returns $k_0>0$ and the marked Euler germ
  with multiplier $k_0^2$. The quotient and Reeb check determines the
  tangent two-form by its horizontal pair and the two mixed pairs.
  `exists_preliminaryHopfRayCap` gives the inclusive bound $2k_0^4$,
  including at the Cartesian center, and the center curvature is
  $k_0^2\sigma$. The scale function has an outer plateau across the cut,
  so the cap recovers the entire prescribed angular trace at $s$.
  [Hopf endpoint and cap](../../../../SmoothPoincare/QAF/HopfBallFilling.lean) ·
  [Quotient and Reeb test](../../../../SmoothPoincare/QAF/HopfReebTest.lean)
- `exists_positiveFilling_of_tangentialPinch` fixes the same chart data,
  $c>0$ and `E`. Its inclusive comass hypothesis is the unit-sphere
  bound $\lVert b/(cs^2)-b_0\rVert\le1/10$ on the entire trace from `E`.
  It returns the marked Euler germ with multiplier $c$.
  `exists_preliminaryPinchCap` gives the strict bound $c^2/14$ and the
  center curvature $c\sigma$. The proof keeps the mixed logarithmic ramp
  term and the strict contact bounds $73/700$ and $121/350$. The two
  preliminary density bounds agree with the pinned manuscript and the
  marked conclusions require positivity after E03 transport.
  [Pinched endpoint and cap](../../../../SmoothPoincare/QAF/TangentialPinchFilling.lean) ·
  [Density calculation](../../../../SmoothPoincare/QAF/PinchCapDensity.lean)

## Marking and quantifiers

Two Lean examples extracted from `HasEulerGermFilling` verify the open
retained restriction equality with the same `E`, literal equality at
each point of the held neighborhood, and membership and literal
equality at every chart rim point. They also verify the Euler pullback
formula on an open set containing $q$, using `C.chart.pole_eq_zero` and
the identity with `C.chart.chart`. The retained set is open in the
ambient manifold and hence supplies a neighborhood across the rim.
[Marked result](../../../../SmoothPoincare/QAF/SingleSphereFilling.lean)

The disk-bound replay fixes `C`, `D`, $s$ and $c$ before universally
quantifying `E`. Its two premises test exact normalized trace agreement
off `D` and the inclusive two-slot estimate at every point of `D` on
that same `E`. The conclusion fills that marked exterior. The larger
closed radius-$2s$ ball assumption belongs to the older whole-trace API
used by this corollary. Exterior selection with the disk estimate is a
separate parent obligation. The pinned aperture result gives the
complement prescription after the disk and scale are fixed.
[Disk-bound corollary](../../../../SmoothPoincare/QAF/TangentialPinchFilling.lean) ·
[Aperture source](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/aperture.tex)

## Local Lean replay

From `formalization/`, `lake env lean /tmp/qaf_one_sphere_fills_readback.lean`
succeeded with the public imports `HopfBallFilling`, `TangentialPinchFilling`,
`HopfReebTest` and `HopfRayEmbedding` under `SmoothPoincare.QAF`. The source
SHA-256 was `27d244eefca4fa612cde7a03b70db2d09539e4a4fbaffcafd416dbbb517e6d41`.
The replay inspected the types and axioms of both endpoints, both
preliminary caps, the whole-trace and disk corollaries, the quotient and
Reeb criterion, the contact bounds and `HasEulerGermFilling`. It printed
both endpoint proofs and the disk corollary proof, and checked all three
examples above. Every inspected axiom set was
`[propext, Classical.choice, Quot.sound]`. The pins were Lean `v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
