# M2F-02-E04 · Arbitrary collar primitive and exact boundary trace

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `6f2dc19bfafd8acd4351a652b9194feb419c966d` with the current gauge and outward-frame modules. Selected lead Astra/ultra. Bounded E routing GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. [Frozen request](REQUEST_M2F_02_CLOSED_TRACE_20261130.md) · [Implementation](../../../../SmoothPoincare/MasterTwo/EnclosingPrimitiveTrace.lean)

On the specified smooth real three-dimensional boundary and open four-dimensional collar, pullback commutes with exterior differentiation. Therefore two smooth collar primitives with the same derivative have a closed trace difference on the actual included boundary. The checked smooth de Rham supplier realizes that difference as the exterior derivative of a smooth real function on that boundary when its smooth degree-one cohomology object is zero. [Degree-one supplier](../../../../SmoothPoincare/MasterTwo/WeightedDeRhamPrimitives.lean) · [Master manuscript, Theorem `thm:enclosing`](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

The pointwise outward-frame theorem converts an arbitrary primitive's outward Liouville derivative to a positive evaluation on the included characteristic vector. This uses the characteristic pairing of that primitive and permits its normal evaluation to differ from the gauge built from the trace. Extending the trace potential along the supplied projection gives a corrected primitive with the same characteristic evaluation. The collar gauge theorem then yields positive action for every invariant probability of the original flow. In the forward direction the existing exact collar correction supplies the required primitive with the same exterior derivative and strictly outward Liouville vectors. [Outward frames](../../../../SmoothPoincare/MasterTwo/EnclosingOutwardPrimitive.lean) · [Collar gauge](../../../../SmoothPoincare/MasterTwo/EnclosingBoundaryGauge.lean)

## Type checks

An isolated import passed `#check` on all three public declarations.

| Declaration | Scope checked |
| --- | --- |
| `EnclosingBoundaryCollar.exists_boundary_primitive_trace` | For any smooth collar one-form with the same exterior derivative, its boundary pullback minus the original boundary primitive equals the derivative of a smooth function on the supplied boundary. |
| `EnclosingOutwardFrames.liouville_outward_iff_of_primitive` | For an arbitrary collar one-form, the characteristic evaluation is positive exactly when the supplied Liouville velocity has positive derivative of the actual outward defining function. Only the characteristic slot of the contraction equality is needed. |
| `EnclosingOutwardFrames.positiveAction_iff_exists_outwardCollarPrimitive` | Positive action for all invariant probabilities is equivalent to existence of a primitive on the very same collar with the fixed exterior derivative and strictly outward Liouville vectors at every included boundary point. |

## Axiom checks

All three `#print axioms` replies report exactly `propext`, `Classical.choice` and `Quot.sound`.

## Targeted build

`lake build SmoothPoincare.MasterTwo.EnclosingPrimitiveTrace` passed in the pinned Lean v4.35.0-rc3 package, with Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.

## Remaining geometric inputs

The equivalence takes the vanishing smooth degree-one de Rham object of the supplied boundary and the adapted outward-frame data as explicit inputs. The theorem concerns the fixed enclosing collar. Exterior recognition has additional geometric and contact-topological dependencies.
