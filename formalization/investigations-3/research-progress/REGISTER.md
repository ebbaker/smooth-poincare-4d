# Master-3 formalization register

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The [overview](../research-overview/OVERVIEW.md) gives the source versions and setup configuration. This is the sole live register for the master’s `F3` tasks. Research was activated on 4 December 2026. F3-M1 assesses the spin-case interface, product controls, and the ready geometric and arithmetic dependencies.

| Task | Status | Next decision or required input |
| --- | --- | --- |
| F3-B01 · spin-case interface | Accepted at M1 | [Types, equivalences, product controls and framing convention](../notes/F3_B01_SPIN_CASES.md). |
| F3-E01 · spin host data | Accepted at M1 | Double cover of positive frames, weight orbit, two labels, covering monodromy and its change on a marked loop. Smooth cap extension remains open. |
| F3-E02 · marked correspondence | Partial at M1 | Both marked equivalence relations and the conditional group/Euler test are checked. Identify the explicit normal turn and cap boundary spin, then construct the marked geometric surgeries and inverse laws. |
| F3-B02 · surgery energy | Accepted at M1 | [Metric, volume and density](../notes/F3_B02_SURGERY_ENERGY.md) fixed to the first-series definitions. |
| F3-E03 · localization | Accepted conditionally at M1 | Pointwise vanishing on the exterior for the supplied metric gives equality with the regional integral. |
| F3-B03 · invariant pole at the matched metric | Queued | E07 uses the constant-frame matched metric, fixed pole and residue, compact gauge inverse and global correction in the round norm. |
| F3-E04 · empty zero set | Awaiting matched data | The round comparator, realized correction and identification of the specified pole member are still required. |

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

## F3-M1 · Spin cases, marked pairs and the product controls

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The local record for this chat confirms lead model `gpt-6.2-astra` and reasoning effort `ultra`. The bounded product, spin and finite-parity packets were launched with `gpt-6.2-sol` at ultra. Independent serving metadata for the lead and helpers is unavailable. Baseline checkout `d4c410dab8d6b1c03ac300ba99c82be3cf5d115f`, manuscript SHA-256 `078c0232dd509cd5ae371882c5fbd220ab933027ebb140738e2b87cf7c332629`. The [plan](../research-plan/PLAN.md) records Lean 4.35.0-rc3, Mathlib `c55e6e786f49` and DifferentialGeometry `788efe978944`. The [type-and-premise table](../notes/F3_B01_SPIN_CASES.md) was fixed after the standard and Poincaré product tests and before releasing the host implementation.

| Result | Hypotheses and evidence |
| --- | --- |
| [Product controls](../../SmoothPoincare/Master3/ProductControls.lean) | For each pointed space P, the based group of S¹ × P modulo the normal closure of its winding-one circle class is π₁(P). At every point of the standard S³ this circle normally generates. With a free continuous SL₂(𝔽₅) action on S³, the group at the north orbit survives in full. A determinant-one matrix proves it is nontrivial. The named Poincaré model takes its classical action as input. |
| [Spin host and weight](../../SmoothPoincare/Master3/SpinHost.lean) | The carrier is a small closed connected oriented smooth four-manifold with rational Euler characteristic zero. The spin cover has two sheets over each positive frame and connected preimage of the frames at each host point. The weight set is exactly the conjugacy/inversion orbit of a normal generator. The normally generating property and every mod-two character evaluation are constant on it. |
| Framed loops and labels | A based positive-frame loop projects, after a connecting path, to the specified weight. Its bit comes from the actual permutation of the two sheets. The unique solution of m+j=1 is j=1−m. The spin-twist rule assumes that the new cover's monodromy differs by the specified base character on the core. Winding parity evaluates to one on the circle of either product. With the bounding reference bit one, the two selected labels are zero and one. |
| [Vertical monodromy](../../SmoothPoincare/Master3/VerticalMonodromy.lean) | For each spin lift and each positive frame, the lifted frame fibre is path connected. A path between the sheets projects to an exchanging vertical loop. Appending it to any framed weight loop preserves its projected, transported core class and adds one to its bit. The proof uses the ordinary spin-cover hypotheses, with no extra path-connectedness premise. |
| [Marked host quotient](../../SmoothPoincare/Master3/MarkedCases.lean) | Equivalence requires the same oriented smooth diffeomorphism to preserve free circle membership and to lift to a homeomorphism of spin covers over its tangent map on all four columns. Reflexivity, symmetry and transitivity are proved. |
| [Marked pair and surgery tests](../../SmoothPoincare/Master3/MarkedSurgery.lean) | An embedded image in an oriented homotopy sphere includes a witness of smooth embedding of S². Equivalence requires an oriented ambient diffeomorphism carrying the entire image. Given the surgery π₁ quotient equivalence and Euler increment two, the output group is trivial and χ=2 exactly for a normally generating core and χ(host)=0. A nontrivial based group rules out any homotopy equivalence to S⁴. This last theorem applies to the Higman control once its nontrivial group is supplied. |
| [Energy localization](../../SmoothPoincare/Master3/SurgeryEnergy.lean) | On a specified oriented homotopy four-sphere take a smooth Riemannian metric, oriented orthonormal frames, a measurable region and vanishing of the metric's geometric positive Weyl block on the complement. The total positive-block Hilbert–Schmidt energy equals its integral there, in the same Riemannian volume. The metric construction and a numerical entry bound remain separate. |

The finite control selected under the master handoff was the ordered slope lattice. Its [owning register](../02_fibred_two_knot_spheres/research-progress/REGISTER.md) records the integral basis, all four boundary functionals and the exact axiom output. The [atlas handoff](handoffs/TO_ATLAS_F3_M1.md) records what these tests establish for each marking.

**First geometric obligation.** In a specified smooth tube S¹ × B³, show that the path of frames given by one full normal rotation realizes the detected sheet exchange. Compare the induced framed circle spin with the restriction of the spin structure on D² × S². The ambient-isotopy, boundary extension, and belt-preserving return still have to be constructed for the two marked quotients. The accepted Lean declarations give neither the marked bijection nor a smooth identification of a new sphere.

### Public Lean audit · 54 declarations

From `formalization/`, `lake build` completed successfully (13,101 jobs). With `import SmoothPoincare`, `lake env lean --stdin` accepted `#check`, `#print` and `#print axioms` on every declaration below. The types and axiom lists are from this run. Structure entries also include their printed fields. The blueprint PDF, HTML and dependency graph rebuilt with `make -C formalization/blueprint-3`.

Two further public-import examples checked normal generation and both reference framing labels together, first at every p in S³ and then at the north orbit of the supplied binary icosahedral action. Lean elaborated both `Quotient spinCaseSetoid` and `Quotient beltPairSetoid` in `Type 1`.

[ProductControls.lean](../../SmoothPoincare/Master3/ProductControls.lean) · SHA-256 prefix `7652319519390b28`

<details>
<summary>12 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.productCircle_normalClosure_eq_ker_snd.{u_1} (H : Type u_1) [Group H] :
  Subgroup.normalClosure {(Multiplicative.ofAdd 1, 1)} = (MonoidHom.snd (Multiplicative ℤ) H).ker
'SmoothPoincare.Master3.productCircle_normalClosure_eq_ker_snd' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.productCircle_quotientEquiv.{u_1} (H : Type u_1) [Group H] :
  (Multiplicative ℤ × H) ⧸ Subgroup.normalClosure {(Multiplicative.ofAdd 1, 1)} ≃* H
'SmoothPoincare.Master3.productCircle_quotientEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.productCircle_normallyGenerates_iff.{u_1} (H : Type u_1) [Group H] :
  Subgroup.normalClosure {(Multiplicative.ofAdd 1, 1)} = ⊤ ↔ Subsingleton H
'SmoothPoincare.Master3.productCircle_normallyGenerates_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactorClass.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P) :
  FundamentalGroup (Circle × P) (1, p)
'SmoothPoincare.Master3.circleFactorClass' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactor_normalClosure_eq_ker_snd.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P) :
  Subgroup.normalClosure {SmoothPoincare.Master3.circleFactorClass p} =
    (FundamentalGroup.map ContinuousMap.snd (1, p)).ker
'SmoothPoincare.Master3.circleFactor_normalClosure_eq_ker_snd' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactor_quotientEquiv.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P) :
  FundamentalGroup (Circle × P) (1, p) ⧸ Subgroup.normalClosure {SmoothPoincare.Master3.circleFactorClass p} ≃*
    FundamentalGroup P p
'SmoothPoincare.Master3.circleFactor_quotientEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactor_normallyGenerates_iff.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P) :
  Subgroup.normalClosure {SmoothPoincare.Master3.circleFactorClass p} = ⊤ ↔ Subsingleton (FundamentalGroup P p)
'SmoothPoincare.Master3.circleFactor_normallyGenerates_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactor_normallyGenerates_sphereThree (p : ↑DifferentialGeometry.Topology.SphereThree) :
  Subgroup.normalClosure {SmoothPoincare.Master3.circleFactorClass p} = ⊤
'SmoothPoincare.Master3.circleFactor_normallyGenerates_sphereThree' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactor_notNormallyGenerates.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P)
  [Nontrivial (FundamentalGroup P p)] : Subgroup.normalClosure {SmoothPoincare.Master3.circleFactorClass p} ≠ ⊤
'SmoothPoincare.Master3.circleFactor_notNormallyGenerates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.binaryIcosahedralGroup_nontrivial : Nontrivial (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5))
'SmoothPoincare.Master3.binaryIcosahedralGroup_nontrivial' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactor_quotientEquiv_binaryIcosahedralQuotient
  [MulAction (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)) ↑DifferentialGeometry.Topology.SphereThree]
  [ContinuousConstSMul (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)) ↑DifferentialGeometry.Topology.SphereThree]
  [IsCancelSMul (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)) ↑DifferentialGeometry.Topology.SphereThree] :
  FundamentalGroup
        (Circle ×
          DifferentialGeometry.Topology.MulActionOrbitQuotient (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5))
            ↑DifferentialGeometry.Topology.SphereThree)
        (1, ⟦DifferentialGeometry.Topology.sphereThreeNorth⟧) ⧸
      Subgroup.normalClosure
        {SmoothPoincare.Master3.circleFactorClass ⟦DifferentialGeometry.Topology.sphereThreeNorth⟧} ≃*
    Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)
'SmoothPoincare.Master3.circleFactor_quotientEquiv_binaryIcosahedralQuotient' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactor_notNormallyGenerates_binaryIcosahedralQuotient
  [MulAction (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)) ↑DifferentialGeometry.Topology.SphereThree]
  [ContinuousConstSMul (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)) ↑DifferentialGeometry.Topology.SphereThree]
  [IsCancelSMul (Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)) ↑DifferentialGeometry.Topology.SphereThree] :
  Subgroup.normalClosure {SmoothPoincare.Master3.circleFactorClass ⟦DifferentialGeometry.Topology.sphereThreeNorth⟧} ≠ ⊤
'SmoothPoincare.Master3.circleFactor_notNormallyGenerates_binaryIcosahedralQuotient' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[SpinHost.lean](../../SmoothPoincare/Master3/SpinHost.lean) · SHA-256 prefix `0929ecd5c47d7787`

<details>
<summary>29 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.PositiveFrame (V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4) : Type
fields:
  SmoothPoincare.Master3.PositiveFrame.point : V.Carrier
  SmoothPoincare.Master3.PositiveFrame.basis : Module.Basis (Fin 4) ℝ
      (TangentSpace (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) self.point)
  SmoothPoincare.Master3.PositiveFrame.positive : self.basis.orientation = V.orientation.orientation self.point
'SmoothPoincare.Master3.PositiveFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.columns {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  Fin 4 → TangentBundle (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) V.Carrier
'SmoothPoincare.Master3.PositiveFrame.columns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.instTopologicalSpace
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} :
  TopologicalSpace (SmoothPoincare.Master3.PositiveFrame V)
'SmoothPoincare.Master3.PositiveFrame.instTopologicalSpace' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.continuous_columns
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} :
  Continuous SmoothPoincare.Master3.PositiveFrame.columns
'SmoothPoincare.Master3.PositiveFrame.continuous_columns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.projection {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} :
  C(SmoothPoincare.Master3.PositiveFrame V, V.Carrier)
'SmoothPoincare.Master3.PositiveFrame.projection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.projection_apply
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V) :
  SmoothPoincare.Master3.PositiveFrame.projection a = a.point
'SmoothPoincare.Master3.PositiveFrame.projection_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift (V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4) : Type 1
fields:
  SmoothPoincare.Master3.SpinLift.Total : Type
  SmoothPoincare.Master3.SpinLift.topology : TopologicalSpace self.Total
  SmoothPoincare.Master3.SpinLift.projection : self.Total → SmoothPoincare.Master3.PositiveFrame V
  SmoothPoincare.Master3.SpinLift.covering : IsCoveringMap self.projection
  SmoothPoincare.Master3.SpinLift.twoSheets : ∀ (a : SmoothPoincare.Master3.PositiveFrame V),
      Nat.card ↑(self.projection ⁻¹' {a}) = 2
  SmoothPoincare.Master3.SpinLift.fiberConnected : ∀ (x : V.Carrier), IsConnected {u | (self.projection u).point = x}
'SmoothPoincare.Master3.SpinLift' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.conjugateOrInverseOrbit.{u_1} {G : Type u_1} [Group G] (g : G) : Set G
'SmoothPoincare.Master3.conjugateOrInverseOrbit' depends on axioms: [propext]

SmoothPoincare.Master3.normalClosure_singleton_eq_of_mem_orbit.{u_1} {G : Type u_1} [Group G] {g h : G}
  (hh : h ∈ SmoothPoincare.Master3.conjugateOrInverseOrbit g) : Subgroup.normalClosure {h} = Subgroup.normalClosure {g}
'SmoothPoincare.Master3.normalClosure_singleton_eq_of_mem_orbit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCase : Type 1
fields:
  SmoothPoincare.Master3.SpinCase.host : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4
  SmoothPoincare.Master3.SpinCase.eulerChar_zero : DifferentialGeometry.Homology.eulerChar ℚ ↧self.host.Carrier = 0
  SmoothPoincare.Master3.SpinCase.spin : SmoothPoincare.Master3.SpinLift self.host
  SmoothPoincare.Master3.SpinCase.basepoint : self.host.Carrier
  SmoothPoincare.Master3.SpinCase.weight : Set (FundamentalGroup self.host.Carrier self.basepoint)
  SmoothPoincare.Master3.SpinCase.isWeight : ∃ g,
      Subgroup.normalClosure {g} = ⊤ ∧ self.weight = SmoothPoincare.Master3.conjugateOrInverseOrbit g
'SmoothPoincare.Master3.SpinCase' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCase.normalClosure_eq_top_of_mem_weight (S : SmoothPoincare.Master3.SpinCase)
  {g : FundamentalGroup S.host.Carrier S.basepoint} (hg : g ∈ S.weight) : Subgroup.normalClosure {g} = ⊤
'SmoothPoincare.Master3.SpinCase.normalClosure_eq_top_of_mem_weight' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCharacter.{u_1} (X : Type u_1) [TopologicalSpace X] (x : X) : Type u_1
'SmoothPoincare.Master3.SpinCharacter' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.character_eq_of_mem_orbit.{u_1} {G : Type u_1} [Group G] (α : G →* Multiplicative (ZMod 2))
  {g h : G} (hh : h ∈ SmoothPoincare.Master3.conjugateOrInverseOrbit g) :
  Multiplicative.toAdd (α h) = Multiplicative.toAdd (α g)
'SmoothPoincare.Master3.character_eq_of_mem_orbit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.monodromyCharacter {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (s : SmoothPoincare.Master3.SpinLift V) (a : SmoothPoincare.Master3.PositiveFrame V) :
  SmoothPoincare.Master3.SpinCharacter (SmoothPoincare.Master3.PositiveFrame V) a
'SmoothPoincare.Master3.SpinLift.monodromyCharacter' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.monodromyBit {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (s : SmoothPoincare.Master3.SpinLift V) (a : SmoothPoincare.Master3.PositiveFrame V)
  (γ : FundamentalGroup (SmoothPoincare.Master3.PositiveFrame V) a) : ZMod 2
'SmoothPoincare.Master3.SpinLift.monodromyBit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.monodromyBit_eq_one_iff
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (a : SmoothPoincare.Master3.PositiveFrame V) (γ : FundamentalGroup (SmoothPoincare.Master3.PositiveFrame V) a) :
  s.monodromyBit a γ = 1 ↔ ∀ (u : ↑(s.projection ⁻¹' {{ as := a }.as})), ⋯.monodromy γ u ≠ u
'SmoothPoincare.Master3.SpinLift.monodromyBit_eq_one_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop (S : SmoothPoincare.Master3.SpinCase) : Type
fields:
  SmoothPoincare.Master3.FramedWeightLoop.frame : SmoothPoincare.Master3.PositiveFrame S.host
  SmoothPoincare.Master3.FramedWeightLoop.loop : Path self.frame self.frame
  SmoothPoincare.Master3.FramedWeightLoop.basePath : Path self.frame.point S.basepoint
  SmoothPoincare.Master3.FramedWeightLoop.represents : (FundamentalGroup.fundamentalGroupMulEquivOfPath self.basePath)
        ((FundamentalGroup.map SmoothPoincare.Master3.PositiveFrame.projection self.frame)
          (FundamentalGroup.fromPath ⟦self.loop⟧)) ∈
      S.weight
'SmoothPoincare.Master3.FramedWeightLoop' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.coreClass {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) : FundamentalGroup S.host.Carrier S.basepoint
'SmoothPoincare.Master3.FramedWeightLoop.coreClass' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.coreClass_normallyGenerates {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) : Subgroup.normalClosure {L.coreClass} = ⊤
'SmoothPoincare.Master3.FramedWeightLoop.coreClass_normallyGenerates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.monodromyBit {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host) : ZMod 2
'SmoothPoincare.Master3.FramedWeightLoop.monodromyBit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.evaluate {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S)
  (α : SmoothPoincare.Master3.SpinCharacter S.host.Carrier S.basepoint) : ZMod 2
'SmoothPoincare.Master3.FramedWeightLoop.evaluate' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.evaluate_eq_of_mem_weight {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (α : SmoothPoincare.Master3.SpinCharacter S.host.Carrier S.basepoint)
  {g : FundamentalGroup S.host.Carrier S.basepoint} (hg : g ∈ S.weight) : L.evaluate α = Multiplicative.toAdd (α g)
'SmoothPoincare.Master3.FramedWeightLoop.evaluate_eq_of_mem_weight' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.spinFramingLabel (m : ZMod 2) : ZMod 2
'SmoothPoincare.Master3.spinFramingLabel' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.spinFraming_iff_eq_label (m j : ZMod 2) :
  m + j = 1 ↔ j = SmoothPoincare.Master3.spinFramingLabel m
'SmoothPoincare.Master3.spinFraming_iff_eq_label' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.existsUnique_spinFramingLabel (m : ZMod 2) : ∃! j, m + j = 1
'SmoothPoincare.Master3.existsUnique_spinFramingLabel' depends on axioms: [propext, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.spinFramingLabel_of_twist {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (α : SmoothPoincare.Master3.SpinCharacter S.host.Carrier S.basepoint)
  (s' : SmoothPoincare.Master3.SpinLift S.host) (hTwist : L.monodromyBit s' = L.monodromyBit S.spin + L.evaluate α) :
  SmoothPoincare.Master3.spinFramingLabel (L.monodromyBit s') =
    SmoothPoincare.Master3.spinFramingLabel (L.monodromyBit S.spin) + L.evaluate α
'SmoothPoincare.Master3.FramedWeightLoop.spinFramingLabel_of_twist' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactorSpinCharacter.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P) :
  SmoothPoincare.Master3.SpinCharacter (Circle × P) (1, p)
'SmoothPoincare.Master3.circleFactorSpinCharacter' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleFactorSpinCharacter_eval.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P) :
  Multiplicative.toAdd
      ((SmoothPoincare.Master3.circleFactorSpinCharacter p) (SmoothPoincare.Master3.circleFactorClass p)) =
    1
'SmoothPoincare.Master3.circleFactorSpinCharacter_eval' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.productCircle_referenceFramingLabels.{u_1} {P : Type u_1} [TopologicalSpace P] (p : P) :
  SmoothPoincare.Master3.spinFramingLabel 1 = 0 ∧
    SmoothPoincare.Master3.spinFramingLabel
        (1 +
          Multiplicative.toAdd
            ((SmoothPoincare.Master3.circleFactorSpinCharacter p) (SmoothPoincare.Master3.circleFactorClass p))) =
      1
'SmoothPoincare.Master3.productCircle_referenceFramingLabels' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[VerticalMonodromy.lean](../../SmoothPoincare/Master3/VerticalMonodromy.lean) · SHA-256 prefix `fc31aaccb7a9f5a2`

<details>
<summary>4 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.SpinLift.fiber_isPathConnected
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (a : SmoothPoincare.Master3.PositiveFrame V) : IsPathConnected {u | (s.projection u).point = a.point}
'SmoothPoincare.Master3.SpinLift.fiber_isPathConnected' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.exists_verticalLoop_monodromyBit_eq_one
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  ∃ γ, (∀ (t : ↑unitInterval), (γ t).point = a.point) ∧ s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) = 1
'SmoothPoincare.Master3.SpinLift.exists_verticalLoop_monodromyBit_eq_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.monodromyBit_trans {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (s : SmoothPoincare.Master3.SpinLift V) {a : SmoothPoincare.Master3.PositiveFrame V} (γ δ : Path a a) :
  s.monodromyBit a (FundamentalGroup.fromPath ⟦γ.trans δ⟧) =
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) + s.monodromyBit a (FundamentalGroup.fromPath ⟦δ⟧)
'SmoothPoincare.Master3.SpinLift.monodromyBit_trans' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.exists_appendVertical {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host) :
  ∃ γ L',
    (∀ (t : ↑unitInterval), (γ t).point = L.frame.point) ∧
      L'.frame = L.frame ∧
        L'.loop ≍ L.loop.trans γ ∧ L'.coreClass = L.coreClass ∧ L'.monodromyBit s = L.monodromyBit s + 1
'SmoothPoincare.Master3.FramedWeightLoop.exists_appendVertical' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[MarkedCases.lean](../../SmoothPoincare/Master3/MarkedCases.lean) · SHA-256 prefix `3b3d0c3c5ed3bcd0`

<details>
<summary>3 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.SpinCase.marksCircle (A : SmoothPoincare.Master3.SpinCase) (c : C(Circle, A.host.Carrier)) : Prop
'SmoothPoincare.Master3.SpinCase.marksCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCase.Equivalent (A B : SmoothPoincare.Master3.SpinCase) : Prop
'SmoothPoincare.Master3.SpinCase.Equivalent' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.spinCaseSetoid : Setoid SmoothPoincare.Master3.SpinCase
'SmoothPoincare.Master3.spinCaseSetoid' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[MarkedSurgery.lean](../../SmoothPoincare/Master3/MarkedSurgery.lean) · SHA-256 prefix `cc3cbca5a3bd10e4`

<details>
<summary>5 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.BeltPair : Type 1
fields:
  SmoothPoincare.Master3.BeltPair.sphere : SmoothPoincare.OrientedHomotopyFourSphere
  SmoothPoincare.Master3.BeltPair.belt : Set self.sphere.Carrier
  SmoothPoincare.Master3.BeltPair.embedded : ∃ k,
      Manifold.IsSmoothEmbedding (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (↑⊤) k ∧
        Set.range k = self.belt
'SmoothPoincare.Master3.BeltPair' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Equivalent (A B : SmoothPoincare.Master3.BeltPair) : Prop
'SmoothPoincare.Master3.BeltPair.Equivalent' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.beltPairSetoid : Setoid SmoothPoincare.Master3.BeltPair
'SmoothPoincare.Master3.beltPairSetoid' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.circleSurgery_groupEuler_iff
  (V X : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4) (v : V.Carrier) (x : X.Carrier)
  (g : FundamentalGroup V.Carrier v)
  (πsurgery : FundamentalGroup X.Carrier x ≃* FundamentalGroup V.Carrier v ⧸ Subgroup.normalClosure {g})
  (χsurgery :
    DifferentialGeometry.Homology.eulerChar ℚ ↧X.Carrier = DifferentialGeometry.Homology.eulerChar ℚ ↧V.Carrier + 2) :
  Subsingleton (FundamentalGroup X.Carrier x) ∧ DifferentialGeometry.Homology.eulerChar ℚ ↧X.Carrier = 2 ↔
    Subgroup.normalClosure {g} = ⊤ ∧ DifferentialGeometry.Homology.eulerChar ℚ ↧V.Carrier = 0
'SmoothPoincare.Master3.circleSurgery_groupEuler_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.noSphereHomotopyEquiv_of_nontrivial_piOne.{u_1} {X : Type u_1} [TopologicalSpace X] (x : X)
  [Nontrivial (FundamentalGroup X x)] : ¬Nonempty (ContinuousMap.HomotopyEquiv X FirstOrderTwistor.StandardFourSphere)
'SmoothPoincare.Master3.noSphereHomotopyEquiv_of_nontrivial_piOne' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[SurgeryEnergy.lean](../../SmoothPoincare/Master3/SurgeryEnergy.lean) · SHA-256 prefix `3838a883211f7a0a`

<details>
<summary>1 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.chiralEnergy_eq_surgeryRegion.{u_1} (M : SmoothPoincare.OrientedHomotopyFourSphere)
  (g : DifferentialGeometry.SmoothRiemannianMetric (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) M.Carrier)
  (frame : (x : M.Carrier) → FirstOrderTwistor.OrientedOrthonormalFrameAt g M.orientation x) (U : Set M.Carrier)
  (hU : MeasurableSet U) (hout : ∀ x ∉ U, FirstOrderTwistor.geometricChiralBlock g M.orientation x (frame x) = 0) :
  (FirstOrderTwistor.chiralFrameEnergy g fun x => FirstOrderTwistor.geometricChiralBlock g M.orientation x (frame x)) =
    ∫ (x : M.Carrier) in U,
      SectionsAndConnections.hilbertSchmidtSq
        (FirstOrderTwistor.geometricChiralBlock g M.orientation x
          (frame
            x)) ∂DifferentialGeometry.Integral.Measure.riemannianVolumeMeasure
        (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) M.Carrier g
'SmoothPoincare.Master3.chiralEnergy_eq_surgeryRegion' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>
