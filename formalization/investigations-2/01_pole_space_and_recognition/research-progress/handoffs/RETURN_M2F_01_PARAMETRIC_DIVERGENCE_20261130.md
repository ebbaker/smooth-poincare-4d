# E03-D return · Negative divergence in the marked Cartesian frame

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested for the bounded packet.
Actual serving model and effort are unavailable. Input checkout
`4e46d2c58e5fdded6d50076cd8091a3a7510e998`.
[Request](REQUEST_M2F_01_MARKED_JET_20261130.md) ·
[B02 derivation](../../notes/B02_PHYSICAL_REALIZATION_20261130.md) ·
[Prior review](../../../reviews/WEIGHTED_REALIZATION_REVIEW_20261130.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedParametricDivergence.lean)

For a smooth partial diffeomorphism `Φ` from the Cartesian model to the
original puncture, a smooth Riemannian metric `h` on the puncture, and
a global smooth potential `a`, the component
`parametricPotentialComponent Φ a j x` is the evaluation of `a` at
`Φ x` on the image of the standard single vector `eⱼ` under its actual
differential. The ambient Gram matrix function `G` must agree with the
physical Gram in those differential vectors on a neighborhood of the
calculation point in the open source.

`poleGaugeCodifferential_eq_parametricFlux` gives the negative determinant
flux formula with the same physical metric on both sides,
[
 d_h^*a(\Phi x)=-\rho(x)^{-1}\sum_i
       \partial_i\left(\sum_j \rho G^{ij} (\Phi^* a)_j\right)(x),
 \qquad \rho=\sqrt{\det G}.
]
The pinned Voss–Weyl formula computes the divergence of the raised
potential. The pinned naturality statements transport the divergence
through open restriction and the diffeomorphism between open subtypes.
The constant model Haar factor converts the library density to the
determinant density of the standard orthonormal basis. Trace invariance
changes the basis for the derivative and cancels that constant. The
Gram inverse then recovers the coordinate vector of the raised potential.

`norm_mul_poleGaugeCodifferential_eq_parametricPrincipal_add_drift`
uses differentiability of `G` and the components, and positivity of `ρ`
at the point, to expand the product rule. It gives
[
 r\,d_h^*a(\Phi x)=-\sum_{i,j}G^{ij}\,(r\partial_i)(\Phi^*a)_j
 +\sum_j \mathrm{cylindricalGaugeDrift}(G,j,x)(\Phi^*a)_j.
]
The drift is the existing signed coefficient with factor `-r/ρ`. Those
regularity and positivity conditions are available from the jet and marked
normal-end estimates. The computation is scalar and preserves the existing
orientation of the negative two-form target. It uses no condition along
the artificial boundary of the coordinate end. Weighted Fredholmness and the
two midpoint vanishing arguments remain separate.

## Verification

The module built under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A scratch import checked the
three public declarations and printed their axioms. Each uses only
`propext`, `Classical.choice`, and `Quot.sound`.
