# E03-J return · Levi-Civita jet in the marked Cartesian frame

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested for the bounded packet.
Actual serving model and effort are unavailable. Input checkout
`4e46d2c58e5fdded6d50076cd8091a3a7510e998`.
[Request](REQUEST_M2F_01_MARKED_JET_20261130.md) ·
[B02 derivation](../../notes/B02_PHYSICAL_REALIZATION_20261130.md) ·
[Prior review](../../../reviews/WEIGHTED_REALIZATION_REVIEW_20261130.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedParametricJet.lean)

Let `Φ : PartialDiffeomorph 𝓘(ℝ, PoleModel) I PoleModel N ∞` have source
containing `x`, let `h` be the physical smooth Riemannian metric on `N`, and
let `A` be a smooth tangent section on `N`. The main jet uses a boundaryless
model and a Hausdorff smooth manifold. Write `Eᵢ = dΦₓ(eᵢ)` for the image of the
standard Cartesian single vector and `aⱼ(x) = h(Φ x)(A(Φ x), Eⱼ)` for the
pulled-back metric-dual covector. For a matrix function `G` agreeing as a
neighborhood germ with the Gram of these tangent vectors, the module proves
\[
 h(\Phi x)(\nabla^h_{E_i}A,E_j)
   = \partial_i a_j(x)-\sum_\ell \Gamma^\ell_{ij}(G)(x)a_\ell(x).
\]
The inverse Gram in `Γ` is the ordinary $4\times4$ matrix inverse. Taking
$N=X$ and $A=a^{\sharp_h}$ specializes this to the corresponding
global smooth one-form. The jet calculation uses no orientation choice.

- `parametricCartesianBasis` and `parametricCartesianBasis_apply` identify
  the ordered tangent basis with these exact differential vectors.
  `parametricCartesianCometric_isInverse` gives both Gram inverse identities.
- `contDiffAt_parametricCartesianGram` and
  `contDiffAt_parametricCartesianCovector` give full local smoothness on the
  open source in the ambient Cartesian space.
- `parametricCartesianCovectorJet` is the unscaled identity.
  `scaledParametricCovectorJet` multiplies it by `‖x‖` and uses the
  earlier `scaledCartesianChristoffel` directly.

The proof uses the pinned
`PartialDiffeomorph.toOpensDiffeo` and
`mfderiv_toOpensDiffeo` to push the constant coordinate fields to the open
image. The related-field bracket theorem and open restriction of brackets
show that the pushed fields commute. The pinned `koszul_identity`,
`LeviCivita_torsion_eq_zero` and `LeviCivita_isMetricCompatible` compute
the lowered connection coefficients. The Gram inverse recovers their
raised index. Metric compatibility differentiates the dual components,
and `metricCov_restrictOpen_globalSection` identifies the resulting
derivative with the connection applied to the original global field.

For the marked application the lead supplies the actual exterior
parametrization into the original puncture and the Gram germ equality
with `invertedCartesianGram`. The jet's proof requires no condition on the
artificial boundary of the Cartesian end. Physical norm equivalence,
negative divergence, weighted Fredholm applicability and both midpoint
vanishing claims have separate obligations.

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedParametricJet` passed with
4,335 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A scratch file importing only
the new module checked all 11 new public declarations and printed their
axioms. Each uses only `propext`, `Classical.choice`, and `Quot.sound`.
