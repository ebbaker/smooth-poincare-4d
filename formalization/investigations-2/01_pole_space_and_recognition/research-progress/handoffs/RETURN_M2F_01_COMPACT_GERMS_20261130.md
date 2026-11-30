# M2F-01-B02 · Compact same-field gluing

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `6f2dc19bfafd8acd4351a652b9194feb419c966d`. Selected lead Astra/ultra. Bounded E routing GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. [Frozen request](REQUEST_M2F_01_COMPACT_GERMS_20261130.md) · [Implementation](../../../../SmoothPoincare/MasterTwo/CompactHodgeGerms.lean) · [B02 compact regularity input](../../../continuation-notes/PRIMAL_CHART_SYSTEM_20261130.md)

## Result

On the original compact smooth boundaryless Hausdorff four-manifold, the local input at each point \(q\) supplies an open neighborhood \(U\) and a smooth closed real two-form on the open submanifold. The form agrees almost everywhere with the same tested field \(F\) for the restriction of \(dV_g\) to \(U\). The quantifier includes the marked pole. The local subtype volume of the restricted metric is equivalent for this assertion by `map_riemannianVolumeMeasure_restrictOpen`. The metric and the signed Hodge contract remain the supplied ones. [Original compact field and tests](../../../../SmoothPoincare/MasterTwo/WeightedCompactDistribution.lean)

Local smoothness in the ambient bundle uses equality of the tangent coordinate derivatives for the restricted charts. In a common trivialization, continuous coefficients that agree almost everywhere on an open overlap agree at every point there, by open positivity of \(dV_g\). The resulting global section is smooth because it agrees locally with each chosen form. Exterior differentiation commutes with pullback along open inclusions, whose tangent maps act as the identity in the pinned representation. A finite subcover combines the local almost-everywhere equalities into one global equality. The reverse implication restricts the global form, and open positivity also gives uniqueness of the global smooth representative.

## Type checks

The imported module passed `#check` on all six public declarations.

| Declaration | Scope checked |
| --- | --- |
| `CompactHodgeLocalRepresentative` | Closed local `DifferentialForm I U 2` and restricted compact-volume equality to \(F\). |
| `CompactHodgeHasLocalRepresentatives` | Such a representative at every \(q : M\). |
| `compactHodgeLocalRepresentative_iff_subtype` | The same predicate with the induced metric and its volume on \(U\). |
| `compactHodge_globalRepresentative_unique` | Two smooth global two-forms agreeing almost everywhere with \(F\) coincide. |
| `compactHodge_hasLocalRepresentatives_iff_exists_global` | Equivalent existence of the local forms and of a closed smooth global representative for the original volume. |
| `compactHodge_regularSupplier_iff_local` | For the given `RiemannianHodgeContract`, the exact `CompactPoleL1WeakNegative` regularity input is equivalent to the local input. |

## Axiom checks

`#print axioms` reports precisely `propext`, `Classical.choice` and `Quot.sound` for each of the six declarations.

## Targeted build

`lake build SmoothPoincare.MasterTwo.CompactHodgeGerms` passed under Lean v4.35.0-rc3, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.

## Remaining local input

For each \(F\) satisfying `CompactPoleL1WeakNegative d F`, the local analytic step must produce the closed smooth representatives in `CompactHodgeHasLocalRepresentatives g F`, in particular on a neighborhood of the actual pole where only the compact \(L^1\) hypothesis has been established. This is the local elliptic regularity dependency in the scientific argument. [Scientific A1, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md)
