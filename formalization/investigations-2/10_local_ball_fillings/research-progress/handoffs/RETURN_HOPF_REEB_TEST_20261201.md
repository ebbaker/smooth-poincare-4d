# QAF-F10-E04 · Computed Hopf trace test and marked endpoint readback

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The research request selected GPT-6.2 Astra/ultra
for the lead and GPT-6.2 Sol/ultra for bounded execution. Actual serving
model and effort are unavailable. Starting checkout
`f9af8d1a577705756ef1bdc2444013d0d527b92c`. The input is
`prop:ball-hopf` in `4e1ddafcd42afe663e0061d00b050951caa66a63`, ball section
blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Manuscript section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) · [Owner 10 register](../02_REGISTER.md)

## The full trace test

The physical columns are $(n,in,jn,kn)$ in the original positive
Cartesian coordinates. Their determinant is one. The actual angular
frame in `TangentSpace` projects to the last three columns. In that
outward frame, $\alpha$ evaluates as $(1/2,0,0)$, and
$\alpha\wedge d\alpha$ has coefficient $1/2$. The ratio
$q=(\alpha\wedge b)/(\alpha\wedge d\alpha)$ is exactly the component of
$b$ on the two horizontal basis vectors. The quotient is smooth for
every smooth real two-form $b$ on the unit sphere. Pointwise
proportionality of top forms identifies it locally with the ratio of
two smooth coefficients evaluated on a fixed model tuple. The
denominator stays nonzero on a neighborhood of the chosen point.
[Frame inputs](../../../../SmoothPoincare/QAF/HopfFrame.lean) · [Quotient proof](../../../../SmoothPoincare/QAF/HopfReebTest.lean)

`hopfProfile_exteriorDerivative_apply` proves the complete product rule
$d(h\alpha)=dh\wedge\alpha+h\,d\alpha$ in both actual tangent slots.
The normalized wedge calculations use the pinned alternating-map
product. `hopfProfile_curvature_iff` proves that the given smooth $h$
has $b=d(h\alpha)$ exactly when it equals $q$ and both horizontal
basis evaluations satisfy $b(R,Y)=-dh(Y)$, with $R$ twice the first
angular vector. These tests determine all three independent components
and agree on reversed pairs by alternation. For a supplied smooth
$b$, `exists_positive_hopfProfile_iff` expresses the directly computed
test using only $q>0$ and those two equations with $h=q$.
[Public test](../../../../SmoothPoincare/QAF/HopfReebTest.lean)

## Independent marked endpoint readback

- `hopfRayCap_trace` compares smooth one-forms after pullback by the
  actual embedding $j_s(n)=sn$. The Euclidean Euler primitive contributes
  $s^2$, which is canceled by the prescribed scale square
  $(\sqrt{h(n)}/s)^2$. Exterior differentiation gives equality in both
  angular slots on the entire cut. [Cap trace](../../../../SmoothPoincare/QAF/HopfBallFilling.lean)
- `exists_preliminaryHopfRayCap` constructs a smooth global Cartesian cap
  with oriented-square density at least $2k_0^4$, literal $k_0^2\lambda$
  on $|x|<s/4$, and curvature $k_0^2\sigma$ at zero. The outer scale
  holds for every radius $r\ge s/2$. The cap uses the original Euclidean
  orientation, $\sigma=dx^0\wedge dx^1+dx^2\wedge dx^3$, and
  $\lambda=\tfrac12\iota_E\sigma$.
  [Ray scale](RETURN_HOPF_RAY_SCALE_20261201.md) · [Density](../../../../SmoothPoincare/QAF/HopfRayDensity.lean) · [Cap endpoint](../../../../SmoothPoincare/QAF/HopfBallFilling.lean)
- `OrdinaryCut.exists_positiveFilling_of_exactHopfTrace` fixes the
  specified exterior `E` and requires clearance for the closed
  radius-$s$ ball in `C.freeChart`. Its full trace is the pullback of
  that exterior's curvature. The E03 matching supplier gives the
  original-chart positive marked filling with literal equality on the
  open retained set and throughout the exterior, including the entire
  rim. The final positive primitive retains the $k_0^2\lambda$ center
  germ. The quantitative $2k_0^4$ bound belongs to the preliminary cap
  before the orientation-preserving inverse collar pullback.
  [Measured trace and output](../../../../SmoothPoincare/QAF/SingleSphereFilling.lean) · [Matching endpoint](../../../../SmoothPoincare/QAF/CollarMoserFilling.lean)

## Public replays

`lake build SmoothPoincare.QAF.HopfReebTest` succeeded under Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`
and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
The checked test module SHA-256 was
`7944072e28a05ea79b1ee8fa5099411dba2fc42673f7cecc0bff6551abac2dca`.
From `formalization/`, these import-only files both passed `lake env lean`.

| Replay | Commands and declarations |
| --- | --- |
| `/tmp/qaf-hopf-reeb.yg65xU/PublicReplay.lean` | Imports `SmoothPoincare.QAF.HopfReebTest`. Runs `#check`, `#print` and `#print axioms` on `hopfProfile_exteriorDerivative_apply`, `hopfFrame_cartesian_det`, `hopfAlpha_wedge_angular`, `hopfTraceQuotient`, `hopfTraceQuotient_eq_horizontal`, `hopfAlpha_wedge_curvature_angular`, `contMDiff_hopfTraceQuotient`, `hopfReeb`, `hopfProfile_curvature_iff` and `exists_positive_hopfProfile_iff`. |
| `/tmp/qaf-hopf-endpoint.fbNhJE/PublicEndpoint.lean` | Independently imports `SmoothPoincare.QAF.HopfBallFilling`. Runs the same three commands on `hopfRayCap_trace`, `exists_preliminaryHopfRayCap` and `OrdinaryCut.exists_positiveFilling_of_exactHopfTrace`, and prints `OrdinaryCut.HasEulerGermFilling`. The endpoint module SHA-256 was `20f9e2ce1599fd9c4cf716b1fc30a64aac695f654df0c3aff3bacfb6ebfb3b25`. |

All audited declarations reported `[propext, Classical.choice, Quot.sound]`.
