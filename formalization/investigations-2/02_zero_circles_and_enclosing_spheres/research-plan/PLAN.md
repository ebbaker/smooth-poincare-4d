# M2F-02 formalization plan

Prepared for Edward B. Baker III, 29 November 2026 (New York), with OpenAI Codex assistance. Exact serving configuration unavailable. Source checkout `1abe9c8`. [Mathematical conventions and primary sources](../research-overview/OVERVIEW.md) · [Blueprint](../../../blueprint-2/src/zero_circles.tex) · [Sole register](../research-progress/REGISTER.md)

Use the shared package with Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. Module names below are relative to `formalization/SmoothPoincare/MasterTwo/`; the planned public namespace is `SmoothPoincare.MasterTwo`. All names are proposals. The lead freezes each geometric subgoal's full type and imports after resolving its B decision. A packet may close with a missing dependency stated at its actual scope. [Pinned manifest](../../../lake-manifest.json)

| Task | Manuscript locator | Blueprint node | Planned declaration and module | Mathematical check |
| --- | --- | --- | --- | --- |
| E01 | `thm:last`, normalized saddle wedge matrix | `m2:zero-jet` | `saddleNormalForm_pos`, `ZeroCirclePreparation.lean` | Prove strict positivity of the explicit scalar quadratic form on every nonzero real vector when both perturbations have absolute value at most $1/4$. |
| E02 | `thm:last`, existence and marked reduction | `m2:zero-prepare` | `existsTransversePoleTriple`, `reduceNonemptyToOneCircle`, `ZeroCirclePreparation.lean` | From Gerig and Perutz inputs and the verified normal jets, construct the compatible conformal class. Carry the numerical coefficient through the same inverted chart in the relative statement. |
| E03 | `thm:last`, attained minimum | `m2:zero-minimum` | `minTransversePoleCount`, `ZeroCircleCount.lean` | Derive the two-valued minimum from nonemptiness, E02, A2 and round stereography. Check diffeomorphism invariance and attainment under the full triple quantifier. |
| E04 | `thm:enclosing`, first paragraph of proof | `m2:zero-average` | `positiveAction_iff_outwardPrimitive`, `CharacteristicAction.lean` | Equate all-invariant-measure positivity, one common positive time average, and a smooth outward primitive with the oriented boundary convention. |
| E05 | `thm:enclosing` | `m2:zero-exterior` | `positiveAction_exteriorBall`, `EnclosingSphere.lean` | Return the pole-containing smooth ball and identify the inside with a coordinate puncture. Keep tightness and the marked pole ball in the output. |
| E06 | `cor:ball-measures` | `m2:zero-action` | `standard_iff_existsPositiveActionBall`, `EnclosingSphere.lean` | Fix the original form before quantifying over actual smoothly embedded enclosing balls; prove both directions with end control and the sphere-boundary extension theorem. |
| E07 | Unlabelled subsection “The size of a deformation that removes the circle” | `m2:zero-core-volume` | `gerigCoreVolume_ge_eight_area_sq`, `GerigCore.lean` | Establish the density, exchange symmetry and four-ball volume for the same scaled model, including the clockwise area. |
| E08 | Same subsection, supporting 08 `prop:thin-death` | `m2:zero-death` | `existsControlledDeathOnMatchedCore`, `GerigCoreDeformation.lean` | Given full form equality on a closed ball with smooth extension past its rim, build the path in any prescribed enlargement. Track the original form at time zero and all intermediate singularities. |

**B01 · Representation for zero sets and end marks.** Coordinate with 01 on `PoleTriple` and equivalence of residue markings. Freeze the map from a transverse pole form to its finite component count and the identification of compatible positive-plane fields on the same compactification. Check the E01 scalar packet independently of the global differential form APIs. E02 requires this decision and the geometric imports. E03 can be staged as a natural-number minimum lemma with the realization and recognition assumptions visible until the geometric instantiation is discharged.

**B02 · Boundary and filling interfaces.** Fix an oriented boundary embedding, a complete smooth flow and weak convergence of occupation probabilities. Inspect the pinned mathlib measure compactness and continuous-flow APIs; the discrete empirical-measure API is a possible source of ingredients. For E05 write separate interfaces for the strong cobordism and homology computation, Floer naturality, contact classification, filling and parametrized-ball isotopy. Freeze the direction of the contact map. Exact imports need local declarations or explicit theorem parameters in any conditional result. E04 can advance independently of the Floer interfaces.

**B03 · Birth-core geometry.** Fix Euclidean product measure, the coefficient of the wedge square and the model constants. E07 can advance before the relative deformation. E08 requires a frozen representation of a compactly supported path of closed forms, its singular time and the rim extension. If the only available map identifies a disk germ or boundary pullback, return its weaker input to B03.

**E01 opening packet.** The scalar statement below is the target before identifying a matrix representation. Complete squares and check the uniform lower coefficient $1+b-a^2\geq11/16$. A successful E01 proves the algebraic positivity claim. Applying that claim to the actual derivative image belongs to E02.

```lean
∀ a b x y z : ℝ,
  |a| ≤ 1 / 4 → |b| ≤ 1 / 4 →
  (x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) →
  0 < x^2 + y^2 + (1 + b) * z^2 + 2 * a * x * z
```

For every completed declaration, compare its elaborated type against the pinned source and blueprint, run `lake build` from `formalization/`, then record `#check` and `#print axioms`. Retain the exact conditional hypotheses. Acceptance requires a local proof without `sorryAx` or unreviewed project axioms, followed by a rebuild of the second blueprint. Mark statement and proof separately. [Formalization workflow](../../../FORMALIZATION_SETUP_WORKFLOW.md)
