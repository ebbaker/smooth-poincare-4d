# F3-FTK progress register

This is the sole live register for F3-FTK. The [plan](../research-plan/PLAN.md) specifies the outputs. The master dispatched the mod-two slope control after the F3-B01 product decision.

| Task | Status | Deliverable |
| --- | --- | --- |
| F3-FTK-B01 | Accepted at M1 | Ordered (meridian, longitude), column sum modulo two and evaluation convention fixed below. |
| F3-FTK-E01 | Accepted at M1 | All four functionals checked, including the zero branch, with the integral sign, exchange and even-shear tests. |
| F3-FTK-B02 | Reserved | Freeze the odd-dihedral normal form and independent geometric premises. |
| F3-FTK-E02 | Awaits B02 | Prove conjugacy of the degree-one coset in the specified model. |
| F3-FTK-B03 | Reserved | Specify the two marked prism presentations and their geometric suppliers. |
| F3-FTK-E03 | Awaits B03 | Derive the signed terminal orders from the two supplied presentations. |

The [continuation](../continuation-notes/CONTINUATION.md) gives the bounded handoff. The bounded M1 dispatch covered the slope calculation.

## F3-FTK-M1 · Which label extends at the level of the slope lattice?

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI Codex. Local lead configuration `gpt-6.2-astra` at ultra, fixed E packet launched with `gpt-6.2-sol` at ultra. Independent serving telemetry unavailable. Baseline `d4c410dab8d6`, master-3 TeX SHA-256 prefix `078c0232dd509cd5`. Frozen inputs are §4, the spin-filling theorem (iii) and the [E01 replay](../../../../papers/master-3/research-progress/handoffs/RETURN_E01.md). Lean 4.35.0-rc3 and [locked dependencies](../../../lake-manifest.json). [Public module](../../../SmoothPoincare/Master3/FibredTwoKnotSpheres.lean)

B01 fixed the ordered coordinates (μ,a), meridian and longitude. An integral basis has determinant ±1. Its two reduced columns u,v are distinct, nonzero and sum to the filling label w. The exterior spin class is measured from the invariant boundary framing. The finite input is its restriction α to this two-dimensional parity lattice. An admissible basis must have α(u)=α(v)=1. Swapping columns, changing either sign and adding any even integral multiple of the opposite column preserve w.

| α(μ), α(a) | Admissible label |
| --- | --- |
| 0, 0 | None |
| 0, 1 | μ |
| 1, 0 | a |
| 1, 1 | μ+a |

For arbitrary nonzero w, `admissibleLabel_iff` gives precisely α≠0 and α(w)=0. Given such a w, choose u with α(u)=1 and use (u,u+w). Each nonzero functional has exactly one admissible label. Application to a smooth filling needs the specified boundary spin restriction, the marked attaching map, and the extension over that filling. The master selected this single finite control at the opening milestone. Odd-dihedral conjugation is the next separate child decision.

### Public Lean audit · 26 declarations

From `formalization/`, `lake build` completed successfully (13,101 jobs). With `import SmoothPoincare`, `lake env lean --stdin` accepted `#check`, `#print` and `#print axioms` on every declaration below. The types and axiom lists are from this run. Structure entries also include their printed fields. The blueprint PDF, HTML and dependency graph rebuilt with `make -C formalization/blueprint-3`.

[FibredTwoKnotSpheres.lean](../../../SmoothPoincare/Master3/FibredTwoKnotSpheres.lean) · SHA-256 prefix `8201ec258191db1e`

<details>
<summary>26 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.SlopeParity : Type
'SmoothPoincare.Master3.SlopeParity' does not depend on any axioms

SmoothPoincare.Master3.BoundaryFunctional : Type
'SmoothPoincare.Master3.BoundaryFunctional' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.IsParityBasis (u v : SmoothPoincare.Master3.SlopeParity) : Prop
'SmoothPoincare.Master3.IsParityBasis' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.isParityBasis_iff_det_ne_zero (u v : SmoothPoincare.Master3.SlopeParity) :
  SmoothPoincare.Master3.IsParityBasis u v ↔ u.1 * v.2 - u.2 * v.1 ≠ 0
'SmoothPoincare.Master3.isParityBasis_iff_det_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.IsParityBasis.add_ne_zero {u v : SmoothPoincare.Master3.SlopeParity}
  (h : SmoothPoincare.Master3.IsParityBasis u v) : u + v ≠ 0
'SmoothPoincare.Master3.IsParityBasis.add_ne_zero' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.AdmissibleLabel (α : SmoothPoincare.Master3.BoundaryFunctional)
  (w : SmoothPoincare.Master3.SlopeParity) : Prop
'SmoothPoincare.Master3.AdmissibleLabel' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.admissibleLabel_ne_zero {α : SmoothPoincare.Master3.BoundaryFunctional}
  {w : SmoothPoincare.Master3.SlopeParity} (h : SmoothPoincare.Master3.AdmissibleLabel α w) : w ≠ 0
'SmoothPoincare.Master3.admissibleLabel_ne_zero' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.admissibleLabel_iff {α : SmoothPoincare.Master3.BoundaryFunctional}
  {w : SmoothPoincare.Master3.SlopeParity} (hw : w ≠ 0) : SmoothPoincare.Master3.AdmissibleLabel α w ↔ α ≠ 0 ∧ α w = 0
'SmoothPoincare.Master3.admissibleLabel_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.not_admissibleLabel_zeroFunctional (w : SmoothPoincare.Master3.SlopeParity) :
  ¬SmoothPoincare.Master3.AdmissibleLabel 0 w
'SmoothPoincare.Master3.not_admissibleLabel_zeroFunctional' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.admissibleLabel_iff_nonzero {α : SmoothPoincare.Master3.BoundaryFunctional}
  {w : SmoothPoincare.Master3.SlopeParity} : SmoothPoincare.Master3.AdmissibleLabel α w ↔ w ≠ 0 ∧ α ≠ 0 ∧ α w = 0
'SmoothPoincare.Master3.admissibleLabel_iff_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.parityFunctional (p q : ZMod 2) : SmoothPoincare.Master3.BoundaryFunctional
'SmoothPoincare.Master3.parityFunctional' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.parityFunctional_apply (p q : ZMod 2) (w : SmoothPoincare.Master3.SlopeParity) :
  (SmoothPoincare.Master3.parityFunctional p q) w = p * w.1 + q * w.2
'SmoothPoincare.Master3.parityFunctional_apply' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.parityFunctional_coordinates (α : SmoothPoincare.Master3.BoundaryFunctional) :
  α = SmoothPoincare.Master3.parityFunctional (α (1, 0)) (α (0, 1))
'SmoothPoincare.Master3.parityFunctional_coordinates' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.parityFunctional_eq_zero_iff (p q : ZMod 2) :
  SmoothPoincare.Master3.parityFunctional p q = 0 ↔ p = 0 ∧ q = 0
'SmoothPoincare.Master3.parityFunctional_eq_zero_iff' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.admissibleLabel_coordinateTable (p q : ZMod 2) (w : SmoothPoincare.Master3.SlopeParity) :
  SmoothPoincare.Master3.AdmissibleLabel (SmoothPoincare.Master3.parityFunctional p q) w ↔
    p = 0 ∧ q = 1 ∧ w = (1, 0) ∨ p = 1 ∧ q = 0 ∧ w = (0, 1) ∨ p = 1 ∧ q = 1 ∧ w = (1, 1)
'SmoothPoincare.Master3.admissibleLabel_coordinateTable' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.existsUnique_admissibleLabel {α : SmoothPoincare.Master3.BoundaryFunctional} (hα : α ≠ 0) :
  ∃! w, SmoothPoincare.Master3.AdmissibleLabel α w
'SmoothPoincare.Master3.existsUnique_admissibleLabel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.reduceSlope : ℤ × ℤ →+ SmoothPoincare.Master3.SlopeParity
'SmoothPoincare.Master3.reduceSlope' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.integralSlopeDet (κ ℓ : ℤ × ℤ) : ℤ
'SmoothPoincare.Master3.integralSlopeDet' does not depend on any axioms

SmoothPoincare.Master3.isParityBasis_reduce_of_det {κ ℓ : ℤ × ℤ}
  (h : SmoothPoincare.Master3.integralSlopeDet κ ℓ = 1 ∨ SmoothPoincare.Master3.integralSlopeDet κ ℓ = -1) :
  SmoothPoincare.Master3.IsParityBasis (SmoothPoincare.Master3.reduceSlope κ) (SmoothPoincare.Master3.reduceSlope ℓ)
'SmoothPoincare.Master3.isParityBasis_reduce_of_det' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.integralSlopeLabel (κ ℓ : ℤ × ℤ) : SmoothPoincare.Master3.SlopeParity
'SmoothPoincare.Master3.integralSlopeLabel' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.integralSlopeLabel_ne_zero_of_det {κ ℓ : ℤ × ℤ}
  (h : SmoothPoincare.Master3.integralSlopeDet κ ℓ = 1 ∨ SmoothPoincare.Master3.integralSlopeDet κ ℓ = -1) :
  SmoothPoincare.Master3.integralSlopeLabel κ ℓ ≠ 0
'SmoothPoincare.Master3.integralSlopeLabel_ne_zero_of_det' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.integralSlopeLabel_exchange (κ ℓ : ℤ × ℤ) :
  SmoothPoincare.Master3.integralSlopeLabel ℓ κ = SmoothPoincare.Master3.integralSlopeLabel κ ℓ
'SmoothPoincare.Master3.integralSlopeLabel_exchange' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.integralSlopeLabel_neg_left (κ ℓ : ℤ × ℤ) :
  SmoothPoincare.Master3.integralSlopeLabel (-κ) ℓ = SmoothPoincare.Master3.integralSlopeLabel κ ℓ
'SmoothPoincare.Master3.integralSlopeLabel_neg_left' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.integralSlopeLabel_neg_right (κ ℓ : ℤ × ℤ) :
  SmoothPoincare.Master3.integralSlopeLabel κ (-ℓ) = SmoothPoincare.Master3.integralSlopeLabel κ ℓ
'SmoothPoincare.Master3.integralSlopeLabel_neg_right' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.integralSlopeLabel_even_shear_left (k : ℤ) (κ ℓ : ℤ × ℤ) :
  SmoothPoincare.Master3.integralSlopeLabel (κ + (2 * k) • ℓ) ℓ = SmoothPoincare.Master3.integralSlopeLabel κ ℓ
'SmoothPoincare.Master3.integralSlopeLabel_even_shear_left' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.integralSlopeLabel_even_shear_right (k : ℤ) (κ ℓ : ℤ × ℤ) :
  SmoothPoincare.Master3.integralSlopeLabel κ (ℓ + (2 * k) • κ) = SmoothPoincare.Master3.integralSlopeLabel κ ℓ
'SmoothPoincare.Master3.integralSlopeLabel_even_shear_right' depends on axioms: [propext, Quot.sound]
```

</details>

## Set 03 · E05 marked smooth transfer and E08 abstract replay

4 December 2026, for Edward B. Baker III with OpenAI Codex. At setup `d47e08f55576`, the E05 marked terminal argument and E08 word replay are paper inputs. These four new tasks have no accepted Lean returns. [Source scopes, versions and target declarations](../research-plan/PLAN.md#set-03--marked-terminal-closings-and-prism-relators) · [Series register](../../research-progress/03_REGISTER.md)

| ID | Readiness | Required return |
| --- | --- | --- |
| F3-FTK-B04 | Reserved for series activation | Freeze the signed Hopf charts, degree-one weight, surviving seam and spin labels on the original closings. |
| F3-FTK-E04 | Awaits B04, F3-ATL-E03 and the geometric recognition suppliers | Derive the six marked terminal transfers and identify their allowed closing labels. |
| F3-FTK-B05 | Available independently on activation | Freeze the based word move ledger and the passage to the signed cyclic graph. |
| F3-FTK-E05 | Awaits B05 | Replay the five abstract prism presentations and their one-product path in both directions. |
