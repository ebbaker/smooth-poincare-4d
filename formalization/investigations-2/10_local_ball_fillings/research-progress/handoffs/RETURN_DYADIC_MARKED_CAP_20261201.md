# QAF-F10-E02 · Transporting a supplied Cartesian cap to the marked manifold

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This fixed E packet was routed as GPT-6.2 Sol/ultra.
Actual serving settings are unavailable. Checkout
`a87852fc3b6cb7f16beeb04951b3e1e01952b6bb`. The source is Proposition
`prop:shell` in `ball_filling.tex`, with series SHA-256
`089ddc9541a3f53bdc51e43c071a80da7e3a2e41a159db921784aeb7ef478936`.
[Manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex#L45) · [Plan](../../research-plan/02_PLAN.md)

`DyadicCartesianCap C hs hball E` supplies a smooth one-form on the full
open Cartesian ball $B_{2s}$ with positive oriented curvature square at
every point, including its center. Its outer agreement for
$15s/8<|z|<2s$ is equality of one-forms with the actual
`C.dyadicExteriorPrimitive hs hball E`. The chart and exterior $E$ are
fixed throughout. The data retain $s>0$ and the inclusion of the closed
outer ball in `C.freeChart`, which also clears the enlarged held end.
[DyadicMarkedCap.lean](../../../../SmoothPoincare/QAF/DyadicMarkedCap.lean)

`DyadicCartesianCap.toLocalBallReplacement` uses the original chart
preimage of $B_{2s}$ as the open cap. The retained open is the original
twice-punctured manifold minus the image of the closed ball of radius
$31s/16$. The removed image is compact by continuity of the inverse
chart on that ball and closed by Hausdorffness. It lies in the open
cap and clears the enlarged end. These facts give the full cover of
$M\setminus\{p\}$ and retain the rim and every exterior point past it.
The overlap lies in the prescribed outer band because
$15s/8<31s/16<2s$. [DyadicMarkedCap.lean](../../../../SmoothPoincare/QAF/DyadicMarkedCap.lean)

The cap primitive is the pullback by the actual forward chart. The
oriented square uses the positive inverse-chart frame supplied by
`C.positive`. Evaluating both the volume and the curvature square on
an arbitrary tuple multiplies their Cartesian basis values by the same
determinant. This proves the required positivity for every positive
frame on the marked cap. The overlap proof composes the actual forward
and inverse chart differentials, giving literal equality on the entire
open intersection. [DyadicMarkedCap.lean](../../../../SmoothPoincare/QAF/DyadicMarkedCap.lean)

From `formalization/`, `lake build +SmoothPoincare.QAF.DyadicMarkedCap`
succeeded without warnings. Public replay through `lake env lean --stdin`
checked the interface and applied `D.toLocalBallReplacement.paste` to
produce a marked primitive on the original once-punctured manifold with
literal equality to $E$ at every point satisfying `OutsideCut C (2*s)`.
The public declarations and the representative application were audited
with `#print axioms`. All seven audits listed exactly
`[propext, Classical.choice, Quot.sound]`. The pins are Lean
`v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Manifest](../../../../lake-manifest.json)

## Independent readback of the radial and cutoff construction

The radial cylinder uses the original measured curvature $dA_e-F_0$.
Its horizontal slice at $s$ is the derivative of the prescribed inner
angular primitive. Pullback along $x\mapsto(x,|x|)$ recovers the full
Cartesian derivative. The scalar ray estimate and the angular projection
bound $|x|^{-1}$ give $\lVert a\rVert\le\pi s\varepsilon$ for one smooth
form throughout the open annulus, with the same $E$, $F_0$ and tolerance
from the full closed shell. [Radial construction](../../../../SmoothPoincare/QAF/CartesianRadialPrimitive.lean) · [Cartesian estimate](../../../../SmoothPoincare/QAF/CartesianRadialEstimate.lean)

The cutoff has $0\le\chi\le1$ and $\lVert d\chi\rVert\le2/s$.
The actual curvature includes $d\chi\wedge a$, so its error is bounded
by $(1+2\pi)\varepsilon$ and the strict singular-value margin gives
positive square. The primitive equals the Euler primitive for $r<9s/8$
and the original exterior primitive for $r>15s/8$ on the annulus.
These are the open agreements used to glue through the center and the
rim. The manuscript's separate numerical density
$2[m-(1+2\pi)\varepsilon]^2$ remains outside these checked conclusions.
[Cutoff](../../../../SmoothPoincare/QAF/DyadicGaugeCutoff.lean) · [Cartesian cap](../../../../SmoothPoincare/QAF/DyadicCoordinateCap.lean)

The reviewed source digests begin `419ef022c631`,
`87ea14e97501` and `0b881d1b8b1f` for the Cartesian estimate,
radial construction and gauge cutoff, respectively. Source replay of
the Cartesian estimate and public-import replay of the radial and
cutoff interfaces passed through `lake env lean --stdin`. All seven
independent axiom audits listed exactly
`[propext, Classical.choice, Quot.sound]`.
