# M2F-03-CORE-TRIAL · return

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. Actual helper serving settings unavailable. Checkout fa997b9bb68cafb27f677c09934a5c328163dd79 and the working native E03 modules. Lean v4.35.0-rc3, mathlib c55e6e786f49471c72fbddbec5415808896aec1e, DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a. [Frozen request](COMPACT_CORE_TRIAL_REQUEST_20261130.md) · [Calculation](../../notes/COMPACT_CORE_TRIAL_20261130.md)

## Original nonflat E03 trial and geometry

The actual original B08 coupled trial for the single marked \(u_1\) has unit moments, a verified finite net and finite residual, with the measured shell in the unchanged conformally Euclidean germ of the original second cap. The cap energy and signed outer flux imply \(E^2>191\). For \(\ell=1/50\) the actual charged bracket is below \(-20000\). Any smooth variation retaining the given outer tangential trace up to gauge and one fixed exterior differential patch also fails for every admissible radius and charged finite net. The 44,800 disjoint tests would force flux \(>44799E^2>4.4799\), whereas the fixed trace gives absolute flux \(<3\). Changed exteriors have their own exclusions at their stated scope. [Trial](../../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) · [All-radius replay](../../../../../papers/master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md) · [Changed exterior](../../../../../papers/master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md)

The original complete 223-piece core admits no complete cover by the theorem's conformally Euclidean charts. The first cap already has an open flat-disk-times-round-sphere region with \(W_{1212}=1/3\). It lies outside the original marked end chart. This statement holds for the original metric's entire conformal class and independently of trial and residue. A new local second-cap trial would need verified positive signed moments against its true global residual and net allowance. The fixed metric additionally needs propagation on its non-conformally-flat pieces and overlapping positive enclosures across the entire original core at the same coefficient, including the strips and end overlap. The underlying nonvanishing of \(Lu_1\) remains open. [Metric](../../../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md) · [Atlas](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Round control

The round standard sphere with a fixed pole has an exact mathematical E03 certificate. The stereographic unit form is identified with its original unit residue in positive round normal coordinates. The trial is its linear primitive and has residual zero. The closed unit ball is the exact complement of the chosen original normal end. A shell, explicit finite grid and unit signed moments give the strict margin \(1-\sqrt3/4>1/2\) on that entire core. The profile-A Fourier/continuum certificate remains a separate statement.

## Formal scope

The new Lean module checks the exact bracket specializations and applies the signed estimate in the Euclidean chart of the round control. The finite net in Lean comes from compactness, while the note constructs an explicit normalized mesh. The round normal-coordinate identification, original nonflat metric and flux inequalities are mathematical derivations in the note and its sources. [Definitions and theorem types](../../../../SmoothPoincare/MasterTwo/SignedCoreTrial.lean)

| Checked declaration | Public conclusion |
| --- | --- |
| roundCoreTrialBracket | The measured round bracket equals \(1-\sqrt3/4\). |
| roundCoreTrialBracket_gt_half | The measured round bracket exceeds \(1/2\). |
| nativeSecondCapTrialBracket_lt_negTwentyThousand | \(E>13\), \(H\ge0\) and \(\eta\ge0\) force the native unit-moment bracket at \(\ell=1/50\) below \(-20000\). |
| roundCoreTrialChart | The concrete Euclidean shell admits a nonempty finite frontier net of radius \(1/1024\) with unit moments for a constant unit column and certifies \(1-\sqrt3/4\) on the closure of the unit ball. |

The target module build and standalone client import both passed on the pinned project. The printed declaration types agree with these scopes. Each declaration uses only propext, Classical.choice and Quot.sound in the axiom audit. The relative link and whitespace checks passed for the assigned files.
