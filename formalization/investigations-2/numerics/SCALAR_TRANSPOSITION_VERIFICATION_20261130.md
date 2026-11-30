# Adjoint scalar transposition verification

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `01ac1ed919b0488496fafc68fc53fa846051aaf8`. Selected lead GPT-6.2 Astra/ultra, proof helpers configured GPT-6.2 Sol/ultra and non-author reviewer configured GPT-6.2 Astra/ultra. Actual serving settings unavailable. [Proof and domains](../01_pole_space_and_recognition/notes/B02_SCALAR_TRANSPOSITION_20261130.md) · [Independent review](../reviews/SCALAR_TRANSPOSITION_REVIEW_20261130.md)

## Pinned public build

The [full `lake build`](SCALAR_TRANSPOSITION_LAKE_BUILD_20261130.txt) in `formalization/` passed with 12,384 jobs. Lean is v4.35.0-rc3, mathlib is `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry is `788efe97894474c032de6dfb1289d515f613d15a`. The toolchain, Lake file and manifest match the input commit. SHA-256 of the manifest is `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`. The master manuscript still hashes to `2de7257290118dd06e46adeb9870212f0db063b7de881a47fe8ac6c27f69699a`.

## Public theorem and axiom check

From the single import `SmoothPoincare`, the audit ran `#check` and `#print axioms` for 19 declarations. Sixteen are public declarations in the seven new modules, two are newly public in WeightedLocalScalarRegularity, and one is its preserved earlier specialization. Every report gives exactly `propext`, `Classical.choice` and `Quot.sound`. The reviewer independently generated the inventory and reproduced the saved stdout exactly. [Runnable queries](PUBLIC_SCALAR_TRANSPOSITION_AUDIT_20261130.lean) · [Types and axiom output](PUBLIC_SCALAR_TRANSPOSITION_AUDIT_20261130.txt)

| Replay | Bytes of stdout | SHA-256 of stdout |
| --- | ---: | --- |
| Current public audit | 28,014 | `1eab533522178f330e1360d5458f46d7924370c07187cc3b4a11c60c42c739fd` |
| [Preceding 112-query-pair audit](PUBLIC_CHART_INTERIOR_AUDIT_20261130.lean) | 217,422 | `85f4ec4c0012e1eb32fcf1509f76439633f5c998ccc1217b945c91bf00d6c117` |

## Independent hypothesis review

Eight separately written Lean examples passed with empty stdout and stderr. They exercise the lift sign, support and test norm, independent positive constant normalizations, and use of the actual scalar in the original mixed adjoint equation. One obtains a unique midpoint preimage under the remaining geometric and Fredholm hypotheses. A harmonic example with singular boundary data checks why square integrability on the requested ball and tests confined to its interior would be insufficient. The actual mixed mass supplies the larger-ball norm. [Eight public examples](SCALAR_TRANSPOSITION_CHALLENGES_20261130.lean) · [Review and classical source comparison](../reviews/SCALAR_TRANSPOSITION_REVIEW_20261130.md)

## Scope of the marked inverse

The new public `MarkedFiniteAtlasNorms.inverse_of_primal_and_compact_inputs` constructs a real continuous linear equivalence whose underlying map equals the original marked realization for $-3<\delta<0$. Its hypotheses include the primal chart-germ implication, fixed Euclidean annular estimates, smooth closed representation of the compact integrable weak negative field, zero de Rham objects in the two prescribed degrees and the signed marked geometric data. Theorem 6.2 supplies Fredholmness at one paper weight. Lemma 7.1 supplies inclusion of the same primal and formal-adjoint null distributions on the closed interval to the midpoint. The scalar is discharged for physical null pairs. The old all-function predicate with an inner-ball-only $L^2$ hypothesis has its own formal scope. Full A1 and A2 have independently replayed manuscript proofs and remain open in Lean. Universal zero-free existence remains open. [Global theorem](../../SmoothPoincare/MasterTwo/WeightedScalarInteriorInverse.lean)

## Blueprint

The print and web targets rebuilt locally. Pages 14 and 15 were rendered and inspected. Theorems 1.58 and 1.59 carry the two new proof marks. The graph links transposition to physical weak entry, then to the conditional inverse and the open weighted inverse. All 187 declared dependencies are reachable in the acyclic graph of 106 nodes and 138 displayed edges. All 106 PDF destinations and 298 Lean declaration links were checked. The repository-wide link check reports the six pre-existing file-and-line links in the unrelated 09 partial chat record. [Blueprint graph checks](SCALAR_TRANSPOSITION_BLUEPRINT_CHECKS_20261130.json) · [Next local theorem](../continuation-notes/SCALAR_TRANSPOSITION_20261130.md)
