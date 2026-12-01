# M2F-03-E03 marked end and complementary cover · return

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. Configured bounded proof helper GPT-6.2 Sol/ultra. Actual serving settings unavailable. Input checkout `0e13b02` plus the sibling working-tree chart geometry. Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Frozen request](REQUEST_MARKED_END_COVER_20261130.md) · [Proof module](../../../../SmoothPoincare/MasterTwo/SignedPoleEnd.lean)

## Physical puncture

For nonzero compact coordinate `y`, the derivative of unit inversion is `‖y‖⁻²` times the reflection across the orthogonal complement of the radial line. Its two covariant slots give the factor `‖y‖⁻⁴`. Pullback by the reflection preserves the continuous alternating-map operator norm because the reflection and its inverse have operator norm one. The exact rescaled norm identity and triangle inequality bound the norm of the rescaled form strictly above half the nonzero coordinate coefficient norm on a deleted neighborhood. The invertible marking frame and covariant exterior equivalence give a nonzero coordinate coefficient for every supplied nonzero physical residue.

`SmoothPoleChart.HasMarkedPrincipalPart.exists_markedPoleEnd` gives a positive radius whose coordinate ball lies inside the actual chart target and a nonzero value of the same smooth form at every point of the associated original puncture end. The proof uses chart injectivity to keep the original puncture away from coordinate zero and the left inverse of the actual chart to relate the pulled-back value to that form. `SmoothPoleChart.HasMarkedPrincipalPart.eventually_ne_zero` states the result for the pullback of the ambient neighborhood filter at the original point. The quantitative half-norm is in the Euclidean coordinate operator norm. The physical conclusion is pointwise nonvanishing. The argument only uses the order-zero term of the supplied marked expansion.

## Exact complementary core

`SmoothPoleChart.HasMarkedPrincipalPart.exists_end_with_signedCover` assumes a compact ambient manifold and returns the same positive radius, zero-free end and compact complement inside the original puncture. Compactness follows because the chart neighborhood is open and its ambient complement lies wholly in the puncture. For any family of partial diffeomorphisms, target subsets and fixed directions indexed by the family, the theorem gives `∀ q, α q ≠ 0` when their inverse images cover that exact complement and each signed projection of the original `α` is strictly positive on its target subset. All pieces use the same form and its one supplied marked residue. The directions may vary by piece. The theorem concerns arbitrary signed positive projections and can consume the strict lower bounds from the native signed-net theorem. Finding the input form or a whole-core cover with positive margins remains a separate existence task. [Complete-cover source](../../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#decision-on-the-complete-cover)

## Verification

`lake build SmoothPoincare.MasterTwo.SignedPoleEnd` passed with 9544 jobs. A fresh client importing only the module checked the eight public proof types and ran `#print axioms` on each. Every proof reports exactly `propext`, `Classical.choice` and `Quot.sound`.

- `norm_rescaled_poleInversion_pullback`
- `HasPolePrincipalPart.eventually_norm_lower`
- `HasPolePrincipalPart.eventually_ne_zero`
- `SmoothPoleChart.HasMarkedPrincipalPart.exists_markedPoleEnd`
- `SmoothPoleChart.HasMarkedPrincipalPart.eventually_ne_zero`
- `SmoothPoleChart.isCompact_markedPoleEnd_compl`
- `ne_zero_of_signedChartFormCoordinates_pos`
- `SmoothPoleChart.HasMarkedPrincipalPart.exists_end_with_signedCover`

Intermediate elaboration failed where manifold tangent fibre aliases were rewritten at reduced transparency. Typed alternating forms and the linear precomposition map resolved those goals. The first successful build warned about a deprecated conditional equality lemma. The final run replaced it and passed without warnings for this module.
