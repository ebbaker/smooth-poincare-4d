# M2F-01-E01-NORMALIZED · Fibre involution and dimensions

29 November 2026 (America/New_York). Prepared for Edward B. Baker III
with OpenAI Codex assistance. The bounded execution helper was dispatched
as `gpt-6.2-sol` at ultra effort. Independent serving model and effort
verification is unavailable. Baseline `85c17134fcae03c981d31955dcdd28e75a893079`.
The [frozen request](REQUEST_M2F_01_NORMALIZED_20261129.md) and
[intake hashes](../../../numerics/NORMALIZED_INTAKE_20261129.json) fix
the input. Lean is `v4.35.0-rc3`, mathlib is
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry is
`788efe97894474c032de6dfb1289d515f613d15a`.

## Proof returned

The [Lean module](../../../../SmoothPoincare/MasterTwo/NormalizedHodge.lean)
works over ℝ with the existing four-dimensional covector module, its
supplied symmetric positive dual metric, and the supplied unit volume
functional. It obtains an orthogonal basis from the pinned
`LinearMap.BilinForm.exists_orthogonal_basis`, then rescales each entry
by the reciprocal square root of its positive squared length.
The induced metric sends each exterior basis vector to its matching
dual coordinate functional. Applied in degree four, this gives unit
squared length to the top basis vector. Evaluating it by the supplied
volume functional yields a scalar whose square is one by `volume_unit`.

In degree two, mathlib's `wedgePairing_eq_apply_topVector_smul` computes
the three complementary pairs on the six two-element subsets of
`Fin 4`. The star sends each exterior basis vector to its complementary
one multiplied by the permutation sign and the top volume scalar.
Interchanging the two degree-two factors preserves their wedge sign,
so the square of the star on each basis vector is the square of the
top volume scalar. Linearity extends the involution to all tensors.

The three wedges with indices containing zero select one member of
each complementary pair. Their sum and difference with their star
images give three vectors in each respective chirality. The three
original basis coordinates identify these vectors with independent
coordinate vectors in each case. The two chiral submodules are
complementary by the projections `(id ± star)/2`, and their dimensions
sum to six. Thus each has dimension three. The existing covariant
exterior bridge transports the involution and ranks to continuous
alternating two-forms on the same model.

This proves the local linear algebra used in the manuscript's opening
Hodge discussion. For the corresponding oriented Riemannian convention,
Atiyah–Hitchin–Singer §1, journal p. 427, specifies the metric and volume
pairing and the middle-degree eigenspaces. The proof above uses the
pinned Lean definitions and algebraic lemmas directly.
[Primary reading copy](../../../../../references/Atiyah.pdf) ·
[Article DOI](https://doi.org/10.1098/rspa.1978.0143) ·
[Manuscript](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

## Public declarations

Every declaration is in `SmoothPoincare.MasterTwo.PoleFibreScale`.
Every scale parameter `g` has the original type `PoleFibreScale`.
Tensor statements quantify over all `η : CovariantPoleTensor` and
form statements over all `α : PoleTwoForm` when such an argument occurs.
The scale supplies the real positive symmetric dual metric, its
nonsingularity, and the normalized volume for the actual star.

| Declaration | Result |
| --- | --- |
| `star_star` | `g.star (g.star η) = η` |
| `positiveResidue` | `ker(g.star.toLinearMap - id)` inside the covariant exterior power |
| `mem_positiveResidue` | `η ∈ g.positiveResidue ↔ g.star η = η` |
| `finrank_positiveResidue` | `Module.finrank ℝ g.positiveResidue = 3` |
| `finrank_negativeResidue` | `Module.finrank ℝ g.negativeResidue = 3` for the original submodule |
| `formStar_formStar` | `g.formStar (g.formStar α) = α` |
| `positiveForms` | Kernel of the underlying linear `g.formStar - id` on the continuous two-form fibre |
| `negativeForms` | Kernel of the underlying linear `g.formStar + id` on that fibre |
| `mem_positiveForms` | `α ∈ g.positiveForms ↔ g.formStar α = α` |
| `mem_negativeForms` | `α ∈ g.negativeForms ↔ g.formStar α = -α` |
| `finrank_positiveForms` | `Module.finrank ℝ g.positiveForms = 3` |
| `finrank_negativeForms` | `Module.finrank ℝ g.negativeForms = 3` |

## Verification and scope

`lake build SmoothPoincare.MasterTwo.NormalizedHodge` succeeded with 3,378
jobs in the pinned project. A scratch Lean file importing
`SmoothPoincare.MasterTwo.NormalizedHodge` ran `#check` and `#print axioms`
on all 12 declarations. Each uses exactly `propext`, `Classical.choice`
and `Quot.sound`. Module SHA-256
`1621fe339afc1f67ea2c47c4e2fcab81379fd6002c7a2ae23347095e41726f07`.

This packet supplies the fibre identities at each supplied scale.
Smooth metric dependence, bundle gluing, identification with a
geometric normal chart, conformal scale comparison, A1 weighted
existence and exhaustion, and A2 smooth recognition are separate
obligations.
