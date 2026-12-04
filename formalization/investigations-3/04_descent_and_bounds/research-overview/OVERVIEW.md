# Descent and bounds — research overview

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead configuration recorded as `gpt-6.2-astra/ultra`. Separate serving telemetry unavailable. Setup source tree at `2eb438a31d7d` with the concurrent 4 December Master 3 revisions. The manuscript read for this setup has SHA-256 prefix `1ced1ad8d20a`. This is a formalization specification.

## Three ways a classification could end

Use the [atlas format](../../01_case_atlas/research-overview/OVERVIEW.md) with ρ : D → T, chosen S₀ in T and natural size. For a geometric application, T is the set of oriented diffeomorphism classes of smooth homotopy four-spheres and S₀ is the standard class. Given surjectivity of ρ, each of these hypotheses gives ∀ t : T, t = S₀.

1. A finite family of classes covers D and all descriptions in each class realize S₀.
2. For a given N, every description of size ≤ N realizes S₀ and every nonstandard type is represented at size ≤ N.
3. A subset B consists of standard descriptions. For every d outside B a successor represents the same sphere and is strictly smaller.

The converse in the manuscript uses all descriptions as one class, N=0, and B=D respectively when every t is standard. The implications use induction or quantifier reasoning. A finite number of examined levels supplies none of the uniform premises above. Finite exact fibres are part of the format and certify only a limited search domain. [Master `prop:endings`](../../../../papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex) · [Paper branch S1–S3](../../../../papers/investigations-3/04_descent_and_bounds/research-overview/OVERVIEW.md)

For spherical cases the measure is |G|. Fixed type supplies a terminal theorem. For each free case the input is an admissible change of host preserving the sphere of that spin case and strictly reducing the group order. Induction concludes that every sphere **in the spherical format** is standard. Exhaustivity of that format on smooth sphere types is open. An identification of an unordered pair of closings must justify how it supplies the reduction for each spin case before it can enter this induction. [Master `prop:descent`](../../../../papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex) · [Opening corrections](../../../../papers/master-3/research-progress/handoffs/TO_ATL_OPENING_CORRECTIONS_20261204.md)

## Reuse and controls

The existing `SmoothPoincare.MasterTwo.existsZeroExcess_of_returnDescent` yields a reachable zero-excess state from a strict successor on every reachable positive state with full signed intersection data. It assumes a different state type and measure. A geometric comparison would have to map states, prove preservation of the sphere through each move and interpret the terminal state. The generic induction here may use `Nat.strong_induction_on` directly. A fixed handle presentation and a reduction after stabilization provide neither the exact outgoing sewing nor the required comparison on the original smooth sphere. [Prior Lean theorem](../../../SmoothPoincare/MasterTwo/HandleDescent.lean) · [Owner's checked scope](../../../investigations-2/17_relative_handle_descent/research-progress/REGISTER.md)

The spun Poincaré homology sphere and the Higman-group homology sphere have nontrivial fundamental group. The abstract induction can apply on any type satisfying its premises. A geometric proposal must locate the use of simple connectivity in its domain, its strict successor or its base recognition. The same conclusion applied to these controls exposes a missing geometric condition. [Known traps, entry 2](../../../../AVOID.md) · [Source ledger for descent and bounds](../../../../papers/investigations-3/04_descent_and_bounds/references/README.md)
