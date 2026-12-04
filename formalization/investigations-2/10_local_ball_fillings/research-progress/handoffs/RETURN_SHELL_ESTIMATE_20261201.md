# QAF-F10-B01 / parent QAF-F-E02 · Dyadic shell estimate

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E assignment specifies `gpt-6.2-sol` at ultra effort. Exact serving settings are unavailable. The repository baseline is `d3a456c74437608f191a2c637e851ba4aa91aa0f`. The reference is the 1 December ball-filling section, blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`. [Ball-filling section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) · [Blueprint shell and reduction](../../../../blueprint-2/src/quaternionic_fillings.tex) · [Owner register](../02_REGISTER.md)

## Checked coordinate estimate

For a real two-form field `B : PoleModel → PoleTwoForm` continuous at the origin, the theorem takes `0 < orientedSquare (B 0)` and any neighborhood `W ∈ 𝓝 0`. It yields a radius $s>0$ with $\overline B_{2s}\subseteq W$ and an $\varepsilon\ge0$ such that every $z$ with $s\le\lVert z\rVert\le2s$ satisfies
\[
\lVert B(z)-B(0)\rVert\le\varepsilon,
\qquad
(1+2\pi)\varepsilon<\operatorname{minSkewSingularValue}(B(0)).
\]
The proof selects $\varepsilon=m/(2(1+2\pi))$ for the least center contraction norm $m>0$. If continuity holds to this tolerance inside radius $\delta$ and $B_\rho(0)\subseteq W$, the radius $s=\min(\delta,\rho)/4$ puts the entire closed $2s$ ball inside both open balls. [Lean implementation](../../../../SmoothPoincare/QAF/ShellEstimate.lean)

The square evaluates the pinned wedge product on the standard ordered Euclidean orthonormal basis of `PoleModel = EuclideanSpace ℝ (Fin 4)`. The difference uses the operator norm of the actual continuous alternating two-form. Mathlib's `ContinuousAlternatingMap.norm_curryLeft` identifies this norm with that of the contraction map. Its `ContinuousAlternatingMap.ofSubsingletonLIE` identifies one-slot alternating forms with continuous linear covectors by an isometry. The infimum of the one-slot contraction norms over the physical unit sphere therefore represents the least skew singular value in the manuscript's Euclidean metric. [Pinned currying and norm](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Normed/Module/Alternating/Curry.lean) · [Pinned one-slot isometry](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Normed/Module/Alternating/Basic.lean)

A vector in the contraction kernel makes every term in the shuffle square vanish whenever that vector occupies an input slot. For a top form with nonzero basis value, evaluating after replacing the $i$th basis vector by the kernel vector gives its $i$th coordinate times the original basis value. All other terms in the basis expansion have a repeated input. Every coordinate is therefore zero. The compact unit sphere attains the contraction minimum, so positivity of the square gives $m>0$. [Pinned wedge alternatization](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Alternating/Wedge.lean) · [Lean implementation](../../../../SmoothPoincare/QAF/ShellEstimate.lean)

This proves the finite-dimensional measurement step in the forward direction of `qaf:reduction`. Application to a marked filling takes its actual chart curvature as `B` and its positive chart square at the center as the hypothesis. The construction of the replacement primitive in `prop:shell` and the reverse implication are separate dependencies. [Blueprint reduction](../../../../blueprint-2/src/quaternionic_fillings.tex)

## Pinned verification

The checkout and manifest agree on Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. From `formalization/`, `lake build SmoothPoincare.QAF.ShellEstimate` passed with 3,378 jobs. An external temporary file imported the built module and replayed `#check`, `#print` and `#print axioms` on these six public names under `SmoothPoincare.QAF`.

| Declaration | Checked statement |
| --- | --- |
| `orientedSquare` | Wedge-square density on the positively ordered orthonormal basis. |
| `minSkewSingularValue` | Infimum of the norms of unit-vector contractions. |
| `minSkewSingularValue_attained` | Realization of the infimum by a unit vector and its lower-bound property on all unit vectors. |
| `contraction_ne_zero_of_orientedSquare_pos` | A positive square rules out a nonzero contraction kernel. |
| `minSkewSingularValue_pos` | Strict positivity of the least skew singular value under the positive square hypothesis. |
| `exists_dyadicShell_estimate` | Closed-ball containment, the uniform bound on the inclusive dyadic shell and the strict comparison. |

Each `#print axioms` returned `[propext, Classical.choice, Quot.sound]`. The source SHA-256 is `d2755b8a83b6cb9f270487e11db0ac2a6dccaa5776f74b20ee2d90a00768d43e`. This is a bounded execution return for readback by the lead.
