# Master-3 formalization register

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The [overview](../research-overview/OVERVIEW.md) gives the source versions and setup configuration. This is the sole live register for the master’s `F3` tasks. The setup is complete. Scientific proof work awaits activation.

| Task | Status | Next decision or required input |
| --- | --- | --- |
| F3-B01 · spin-case interface | Ready after activation | Compare the actual manifold and diffeomorphism types, specify both marked quotients, and test the weight condition on the two product inputs. |
| F3-E01 · spin host data | Reserved after B01 | Frozen Lean types and normal-framing conventions. |
| F3-E02 · marked correspondence | Dependent | E01 and the geometric prerequisites for the two inverse constructions listed in the [plan](../research-plan/PLAN.md). |
| F3-B02 · surgery energy | Queued for master dispatch | Identify the self-dual block and Riemannian measure on the given smooth closing. |
| F3-E03 · localization | Reserved after B02 | The approved metric and density interface, measurable surgery region and complement-vanishing hypothesis. |
| F3-B03 · invariant pole at the matched metric | Queued for master dispatch | The exact E06 matching data and E07 gauge, residue and norm conventions. |
| F3-E04 · empty zero set | Reserved after B03 | A certified round comparator and correction for the prescribed member at the chosen positive parameter. |

The child registers own their task rows. [Case atlas](../01_case_atlas/research-progress/REGISTER.md) · [Fibred two-knot spheres](../02_fibred_two_knot_spheres/research-progress/REGISTER.md) · [Census spheres](../03_census_spheres/research-progress/REGISTER.md) · [Descent and bounds](../04_descent_and_bounds/research-progress/REGISTER.md)

## F3-M0 · Setup and reuse checks

The shared [import module](../../SmoothPoincare/Master3/PriorResults.lean) builds in the original package. From `formalization/`, `lake build` succeeded (13,094 jobs). With just `import SmoothPoincare.Master3.PriorResults`, `lake env lean --stdin` accepted `#check` and `#print axioms` on each of the following declarations. Each reported exactly `propext`, `Classical.choice`, and `Quot.sound`.

| Source | Checked declaration |
| --- | --- |
| Sections and connections | `SectionsAndConnections.threeAxisWeylEstimate` |
| First-order twistor | `FirstOrderTwistor.signedCollar_defect_of_signature` |
| First master | `SmoothPoincare.orientedSmoothPoincare_iff_entry_and_recognition` |
| Second master | `SmoothPoincare.MasterTwo.poleSpace_conformal` |
| Second master | `SmoothPoincare.MasterTwo.existsZeroExcess_of_returnDescent` |
| Second master | `SmoothPoincare.MasterTwo.MarkedMeridianWitness.markedWord_ne_one` |
| Quaternionic annular fillings | `SmoothPoincare.QAF.markedFilling_iff_qualifyingShell` |

The [prior-results summary](../PRIOR_RESULTS.md) explains the hypotheses of these earlier results. The [third blueprint](../../blueprint-3/README.md) builds the PDF, web pages, dependency graph and declaration links. Master-3 mathematical nodes enter at planned status. A future case-level receipt must identify the particular sphere, geometric premises and strength of the conclusion before it goes to the [paper atlas](../../../papers/investigations-3/01_case_atlas/notes/CASE_LEDGER.md).
