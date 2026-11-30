# M2F-02 formalization plan

Prepared for Edward B. Baker III, 29 November 2026 (New York), with OpenAI Codex assistance. Exact serving configuration unavailable. Opening checkout `1abe9c8`. E09–E12 use the 30 November manuscript at `801ea19`. [Mathematical conventions and primary sources](../research-overview/OVERVIEW.md) · [Blueprint](../../../blueprint-2/src/zero_circles.tex) · [Sole register](../research-progress/REGISTER.md)

Use the shared package with Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. Module names below are relative to `formalization/SmoothPoincare/MasterTwo/`; the planned public namespace is `SmoothPoincare.MasterTwo`. E01 has been checked; the register records the evidence for each name. The lead freezes each geometric subgoal's full type and imports after resolving its B decision. A packet may close with a missing dependency stated at its actual scope. [Pinned manifest](../../../lake-manifest.json)

| Task | Manuscript locator | Blueprint node | Planned declaration and module | Mathematical check |
| --- | --- | --- | --- | --- |
| E01 | `thm:last`, normalized saddle wedge matrix | `m2:zero-jet` | `saddleNormalForm_pos`, `ZeroCirclePreparation.lean` | Prove strict positivity of the explicit scalar quadratic form on every nonzero real vector when both perturbations have absolute value at most $1/4$. |
| E02 | `thm:last`, existence and marked reduction | `m2:zero-prepare` | `existsTransversePoleTriple`, `reduceNonemptyToOneCircle`, `ZeroCirclePreparation.lean` | From Gerig and Perutz inputs and the verified normal jets, construct the compatible conformal class. Carry the numerical coefficient through the same inverted chart in the relative statement. |
| E03 | `thm:last`, attained minimum | `m2:zero-minimum` | `minTransversePoleCount`, `ZeroCircleCount.lean` | Derive the two-valued minimum from nonemptiness, E02, A2 and round stereography. Check diffeomorphism invariance and attainment under the full triple quantifier. |
| E04 | `thm:enclosing`, first paragraph of proof | `m2:zero-average` | `positiveAction_iff_outwardPrimitive`, `CharacteristicAction.lean` | Apply the least-action identity supplied by 06 to identify all-invariant-measure positivity, one common positive time average, and a smooth outward primitive with the oriented boundary convention. |
| E05 | `thm:enclosing` | `m2:zero-exterior` | `positiveAction_exteriorBall`, `EnclosingSphere.lean` | Return the pole-containing smooth ball and identify the inside with a coordinate puncture. Keep tightness and the marked pole ball in the output. |
| E06 | `cor:ball-measures` | `m2:zero-action` | `standard_iff_existsPositiveActionBall`, `EnclosingSphere.lean` | Fix the original form before quantifying over actual smoothly embedded enclosing balls; prove both directions with end control and the sphere-boundary extension theorem. |
| E07 | Unlabelled subsection “The size of a deformation that removes the circle” | `m2:zero-core-volume` | `gerigCoreVolume_ge_eight_area_sq`, `GerigCore.lean` | Establish the density, exchange symmetry and four-ball volume for the same scaled model, including the clockwise area. |
| E08 | Same subsection, supporting 08 `prop:thin-death` | `m2:zero-death` | `existsControlledDeathOnMatchedCore`, `GerigCoreDeformation.lean` | Given full form equality on a closed ball with smooth extension past its rim, build the path in any prescribed enlargement. Track the original form at time zero and all intermediate singularities. |
| E09 | Relative conclusion after `cor:ball-measures` | `m2:zero-relative-filling` | `relativeExteriorFilling`, `EnclosingSphere.lean` | After E05 and the marked relative splitting supplier from 01, identify the whole straightened exterior. Under the additional compact-inside parametrization, glue a positive endpoint on the original puncture with equality on its entire given exterior. |
| E10 | `sec:twisted-example`, geometric construction | `m2:zero-prepared-ball` | `existsPreparedRimBall`, `PreparedTubeBall.lean` | On the original cap-free prepared core prove the framed spanning-disk, geometrically once-crossing belt, cancellation and narrow-belt rim agreement. Hand the actual ball and marks to 06. |
| E11 | §6, “The size of a deformation that removes the circle” | `m2:zero-disk-rim` | `diskGermOfAreaNormalMatch`, `rimMatchedFillingEndpoint`, `DiskRimMatching.lean` | Freeze separate Moser suppliers, the ambient germ, signed rim trace and meridian obstruction. Track which filling is the initial point in E08 and which part of the exterior is preserved. |
| E12 | Same subsection, Hopf interface | `m2:zero-core-interface` | `fourPeriod_le_interfaceArea`, `GerigCore.lean` | Given E07, derive the exact Stokes normalization of the actual compact inside, then the necessary inequality. |

**B01 · Representation for zero sets and end marks.** Coordinate with 01 on `PoleTriple` and equivalence of residue markings. Freeze the map from a transverse pole form to its finite component count and the identification of compatible positive-plane fields on the same compactification. Check the E01 scalar packet independently of the global differential form APIs. E02 requires this decision and the geometric imports. E03 can be staged as a natural-number minimum lemma with the realization and recognition assumptions visible until the geometric instantiation is discharged.

**B02 · Boundary and filling interfaces.** Match the oriented boundary embedding and complete smooth flow to the least-action and smooth gauge identities owned by [06](../../06_boundary_action_and_deformation/README.md). For E05 write separate interfaces for the strong cobordism and homology computation, Floer naturality, contact classification, filling and parametrized-ball isotopy. Freeze the direction of the contact map. Exact imports need local declarations or explicit theorem parameters in any conditional result. E04 can advance independently of the Floer interfaces.

**B03 · Birth-core geometry.** Fix Euclidean product measure, the coefficient of the wedge square and the model constants. E07 can advance before the relative deformation. E08 requires a frozen representation of a compactly supported path of closed forms, its singular time and the rim extension. If the only available map identifies a disk germ or boundary pullback, return its weaker input to B03.

**E01 opening packet.** The scalar statement below is the target before identifying a matrix representation. Complete squares and check the uniform lower coefficient $1+b-a^2\geq11/16$. A successful E01 proves the algebraic positivity claim. Applying that claim to the actual derivative image belongs to E02.

```lean
∀ a b x y z : ℝ,
  |a| ≤ 1 / 4 → |b| ≤ 1 / 4 →
  (x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) →
  0 < x^2 + y^2 + (1 + b) * z^2 + 2 * a * x * z
```

For every completed declaration, compare its elaborated type against the pinned source and blueprint, run `lake build` from `formalization/`, then record `#check` and `#print axioms`. Retain the exact conditional hypotheses. Acceptance requires a local proof without `sorryAx` or unreviewed project axioms, followed by a rebuild of the second blueprint. Mark statement and proof separately. [Formalization workflow](../../../FORMALIZATION_SETUP_WORKFLOW.md)
