# QAF-F10-E03a · Oriented-square interpolation on the cut

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The fixed execution packet was routed as GPT-6.2
Sol/ultra. Actual serving metadata is unavailable. Checkout
`e44375e3bdc378bc534a2daac6aba6292cf1b181`, manuscript blob
`4a3643f7b428e49e70e662b4ac0bc6f01343a342`. The packet covers the
pointwise cut step of `lem:ball-match`, lines 106–112.
[Request](REQUEST_TWO_SIDED_COLLAR_20261201.md) · [Manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex#L106)

`SmoothPoincare.QAF.orientedSquare_interpolation_of_trace_eq` takes
$s>0$, $n\in S^3$, real Cartesian two-forms $F,G$, and equality
of their continuous alternating pullbacks along
`mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n`. For each real $t$ it gives
$$
 \operatorname{orientedSquare}((1-t)F+tG)
 = (1-t)\operatorname{orientedSquare}(F)+t\operatorname{orientedSquare}(G).
$$
The square uses the standard positively oriented Euclidean frame. The
pullback equality is imposed in both angular arguments. The mixed
components of $F,G$ are unrestricted.
[Lean source](../../../../SmoothPoincare/QAF/CollarTraceAlgebra.lean)

The proof adjoins the radial unit vector to the images of a tangent basis
under the differential of $j_s$. The difference $D=G-F$ vanishes on
every pair of tangential basis vectors. Each partition of the four basis
vectors into two pairs contains a tangential pair, so $D\wedge D=0$.
Bilinearity gives the affine interpolation identity. A separate replay
derives strict positivity at the cut for every $0\le t\le1$ from two
strictly positive endpoint squares.

From `formalization/`, `lake build +SmoothPoincare.QAF.CollarTraceAlgebra`
and an independent `lake env lean --stdin` public import succeeded. The
replay used `#check`, `#print`, and `#print axioms` on the public
theorem and checked the pointwise positivity application. Both axiom
outputs listed exactly `[propext, Classical.choice, Quot.sound]`. The
pins are Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Manifest](../../../../lake-manifest.json)

The next implication takes endpoint fields positive on the cut and
produces one closed two-sided band on which their interpolations stay
positive for all times in $[0,1]$. This uses joint continuity and
compactness beyond the pointwise identity.
