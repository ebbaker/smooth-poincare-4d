# Master-3 formalization register

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The [overview](../research-overview/OVERVIEW.md) gives the source versions and setup configuration. This is the sole live register for the master’s `F3` tasks. Research was activated on 4 December 2026. F3-M3 constructs the marked closing for a chosen oriented tube. Its group, Euler characteristic, spin selection, chosen returns and remaining quotient obligations are recorded below.

| Task | Status | Next decision or required input |
| --- | --- | --- |
| F3-B01 · spin-case interface | Accepted at M1 | [Types, equivalences, product controls and framing convention](../notes/F3_B01_SPIN_CASES.md). |
| F3-E01 · spin host data | Accepted at M1 | Double cover of positive frames, weight orbit, two labels, covering monodromy and its change on a marked loop. The geometric interpretation of the labels is checked at M2. |
| F3-E02 · marked correspondence | Partial at M3 | The chosen collared exterior, cap-compatible framing, smooth oriented closing, embedded belt, group quotient, Euler increase and chosen marked returns are checked. Recognition and descent for arbitrary representative and tube choices remain open. [M3](#f3-m3--closing-a-chosen-circle-tube) |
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

## F3-M2 · The full normal turn and the bounding cap spin

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. Lead chat configured as `gpt-6.2-astra` at ultra effort. Bounded proof packets were launched with `gpt-6.2-sol` at ultra. Independent serving telemetry is unavailable. Input checkout `c6abac5aff4ffb07b760427c3e8da5cc664778e3`, manuscript SHA-256 `078c0232dd509cd5ae371882c5fbd220ab933027ebb140738e2b87cf7c332629`, Lean 4.35.0-rc3, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`. The lead fixed the oriented tube and cap coordinates as the geometric part of F3-E02. The quaternion-cover and frame-reduction calculations use those coordinates. [Derivation and primary sources](../notes/F3_E02_NORMAL_TURN_AND_CAP.md) · [Blueprint](../../blueprint-3/src/cases.tex) · [Next geometric input](../continuation-notes/CONTINUATION.md)

| Checked result | Hypotheses and conclusion |
| --- | --- |
| Smooth tube and host fibre | On the product tube with circle tangent first, the derivative on the zero section fixes the tangent and axial columns and rotates the oriented normal plane once. It gives the stated column map in any positive host frame. For each specified spin cover and frame, a based loop in the frame fibre exchanges sheets exactly when its intrinsic fibre class is the full-turn class. The simultaneously turned framed weight loop retains its entire projected path and based core class and gains one in its monodromy bit. |
| Bounding spin on the whole cap | In the global product frame the cap spin is covered by the identity on the cap times the unit-quaternion spin projection. Its restriction is the displayed boundary pullback. The moving outward-radius and tangent frame on the north meridian lifts from the positive pair to the negative pair. A path-connected, locally path-connected covering total space with two lifts at the reference frame and fibre exchange admits a homeomorphism over the cap frame space to the product spin cover. On the boundary this homeomorphism exists precisely for exchange on the moving meridian. |
| Host comparison and markings | Supply a boundary frame map, a boundary covering with the same connectivity and sheet count, and a commuting map to the specified host cover injective on the reference fibre. If the mapped vertical loop is based homotopic to the actual full turn, the boundary cover matches the cap precisely at host meridian bit one. An annulus of frames preserves that bit between core and rim. Under a marked host equivalence the lift covers the ambient derivative on all four columns. The belt is the unparametrized sphere image over the cap centre. |

**Next mathematical obligation.** Construct the chosen embedded circle exterior and its oriented collar in Lean. Realize the boundary frame map, radial comparison and lifted spin cover of its actual attachment. Then assemble the smooth closing with the embedded belt, derive its group and Euler characteristic, and prove the marked inverse laws. F3-E02 remains open at the level of the global correspondence.

### Public import and axiom checks

From `formalization/`, `lake build` passed (13,118 jobs). From a fresh `import SmoothPoincare`, Lean accepted `#check`, `#print` and `#print axioms` for all 183 new source-named public declarations in the 14 modules below. For every declaration the complete axiom list is `[propext, Classical.choice, Quot.sound]`. The blocks give the printed signatures and axiom output. Lean abbreviates proof terms by `⋯`. The module links give the corresponding definitions, witnesses and proofs. `make -C formalization/blueprint-3` rebuilt the six-page PDF, HTML, dependency graph and local declaration links.

[CircleTubeTurn.lean](../../SmoothPoincare/Master3/CircleTubeTurn.lean) · SHA-256 prefix `5971e1368a711fdc`

<details>
<summary>9 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.CircleTube.Model : Type
'SmoothPoincare.Master3.CircleTube.Model' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.tubeModel :
  ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 1) × ℝ × ℂ) (ModelProd (EuclideanSpace ℝ (Fin 1)) (ModelProd ℝ ℂ))
'SmoothPoincare.Master3.CircleTube.tubeModel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.twist :
  Diffeomorph SmoothPoincare.Master3.CircleTube.tubeModel SmoothPoincare.Master3.CircleTube.tubeModel
    SmoothPoincare.Master3.CircleTube.Model SmoothPoincare.Master3.CircleTube.Model ↑⊤
'SmoothPoincare.Master3.CircleTube.twist' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.twist_preserves_radius (p : SmoothPoincare.Master3.CircleTube.Model) :
  (SmoothPoincare.Master3.CircleTube.twist p).2.1 ^ 2 + ‖(SmoothPoincare.Master3.CircleTube.twist p).2.2‖ ^ 2 =
    p.2.1 ^ 2 + ‖p.2.2‖ ^ 2
'SmoothPoincare.Master3.CircleTube.twist_preserves_radius' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.inAngle (v : ℝ × ℝ × ℂ) : ℝ × ℝ × ℂ
'SmoothPoincare.Master3.CircleTube.inAngle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.twist_inAngle (v : ℝ × ℝ × ℂ) :
  SmoothPoincare.Master3.CircleTube.twist (Circle.exp (2 * Real.pi * v.1), v.2) =
    (Circle.exp (2 * Real.pi * (SmoothPoincare.Master3.CircleTube.inAngle v).1),
      (SmoothPoincare.Master3.CircleTube.inAngle v).2)
'SmoothPoincare.Master3.CircleTube.twist_inAngle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.fderiv_inAngle_core (t : ℝ) (v : ℝ × ℝ × ℂ) :
  (fderiv ℝ SmoothPoincare.Master3.CircleTube.inAngle (t, 0, 0)) v =
    (v.1, v.2.1, ↑(Circle.exp (2 * Real.pi * t)) * v.2.2)
'SmoothPoincare.Master3.CircleTube.fderiv_inAngle_core' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.inFrame {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (v : ℝ × ℝ × ℂ) :
  TangentSpace (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) a.point
'SmoothPoincare.Master3.CircleTube.inFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.derivative_inFrame
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (t : ℝ)
  (a : SmoothPoincare.Master3.PositiveFrame V) (v : ℝ × ℝ × ℂ) :
  SmoothPoincare.Master3.CircleTube.inFrame a ((fderiv ℝ SmoothPoincare.Master3.CircleTube.inAngle (t, 0, 0)) v) =
    SmoothPoincare.Master3.CircleTube.inFrame
      (SmoothPoincare.Master3.PositiveFrame.normalRotate (Circle.exp (2 * Real.pi * t)) a) v
'SmoothPoincare.Master3.CircleTube.derivative_inFrame' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[NormalFrameTurn.lean](../../SmoothPoincare/Master3/NormalFrameTurn.lean) · SHA-256 prefix `463a360029e51322`

<details>
<summary>23 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.PositiveFrame.normalRotate {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (z : Circle) (a : SmoothPoincare.Master3.PositiveFrame V) : SmoothPoincare.Master3.PositiveFrame V
'SmoothPoincare.Master3.PositiveFrame.normalRotate' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotate_point
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (z : Circle)
  (a : SmoothPoincare.Master3.PositiveFrame V) : (SmoothPoincare.Master3.PositiveFrame.normalRotate z a).point = a.point
'SmoothPoincare.Master3.PositiveFrame.normalRotate_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_zero
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (z : Circle)
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  (SmoothPoincare.Master3.PositiveFrame.normalRotate z a).basis 0 = a.basis 0
'SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_zero' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_one
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (z : Circle)
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  (SmoothPoincare.Master3.PositiveFrame.normalRotate z a).basis 1 = a.basis 1
'SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_two
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (z : Circle)
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  (SmoothPoincare.Master3.PositiveFrame.normalRotate z a).basis 2 = (↑z).re • a.basis 2 + (↑z).im • a.basis 3
'SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_two' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_three
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (z : Circle)
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  (SmoothPoincare.Master3.PositiveFrame.normalRotate z a).basis 3 = -(↑z).im • a.basis 2 + (↑z).re • a.basis 3
'SmoothPoincare.Master3.PositiveFrame.normalRotate_basis_three' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotate_one
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V) :
  SmoothPoincare.Master3.PositiveFrame.normalRotate 1 a = a
'SmoothPoincare.Master3.PositiveFrame.normalRotate_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.continuous_normalRotate
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} :
  Continuous fun p => SmoothPoincare.Master3.PositiveFrame.normalRotate p.1 p.2
'SmoothPoincare.Master3.PositiveFrame.continuous_normalRotate' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotateMap
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} :
  C(Circle × SmoothPoincare.Master3.PositiveFrame V, SmoothPoincare.Master3.PositiveFrame V)
'SmoothPoincare.Master3.PositiveFrame.normalRotateMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.normalRotateMap_apply
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (z : Circle)
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  SmoothPoincare.Master3.PositiveFrame.normalRotateMap (z, a) = SmoothPoincare.Master3.PositiveFrame.normalRotate z a
'SmoothPoincare.Master3.PositiveFrame.normalRotateMap_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.normalTurnCirclePath : Path 1 1
'SmoothPoincare.Master3.normalTurnCirclePath' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.normalTurnCirclePath_apply (t : ↑unitInterval) :
  SmoothPoincare.Master3.normalTurnCirclePath t = Circle.exp (2 * Real.pi * ↑t)
'SmoothPoincare.Master3.normalTurnCirclePath_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.turnFrameLoop {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  {a : SmoothPoincare.Master3.PositiveFrame V} (γ : Path a a) : Path a a
'SmoothPoincare.Master3.turnFrameLoop' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.turnFrameLoop_apply {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  {a : SmoothPoincare.Master3.PositiveFrame V} (γ : Path a a) (t : ↑unitInterval) :
  (SmoothPoincare.Master3.turnFrameLoop γ) t =
    SmoothPoincare.Master3.PositiveFrame.normalRotate (Circle.exp (2 * Real.pi * ↑t)) (γ t)
'SmoothPoincare.Master3.turnFrameLoop_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.normalFrameTurn {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) : Path a a
'SmoothPoincare.Master3.normalFrameTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.normalFrameTurn_apply {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (t : ↑unitInterval) :
  (SmoothPoincare.Master3.normalFrameTurn a) t =
    SmoothPoincare.Master3.PositiveFrame.normalRotate (Circle.exp (2 * Real.pi * ↑t)) a
'SmoothPoincare.Master3.normalFrameTurn_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.normalFrameTurn_point {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (t : ↑unitInterval) :
  ((SmoothPoincare.Master3.normalFrameTurn a) t).point = a.point
'SmoothPoincare.Master3.normalFrameTurn_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.turnFrameLoop_map_projection
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} {a : SmoothPoincare.Master3.PositiveFrame V}
  (γ : Path a a) : (SmoothPoincare.Master3.turnFrameLoop γ).map ⋯ = γ.map ⋯
'SmoothPoincare.Master3.turnFrameLoop_map_projection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.turnFrameLoop_class {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  {a : SmoothPoincare.Master3.PositiveFrame V} (γ : Path a a) :
  FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.turnFrameLoop γ⟧ =
    FundamentalGroup.fromPath ⟦γ.trans (SmoothPoincare.Master3.normalFrameTurn a)⟧
'SmoothPoincare.Master3.turnFrameLoop_class' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.turnFrameLoop_monodromyBit
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  {a : SmoothPoincare.Master3.PositiveFrame V} (γ : Path a a) :
  s.monodromyBit a (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.turnFrameLoop γ⟧) =
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) +
      s.monodromyBit a (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.normalFrameTurn a⟧)
'SmoothPoincare.Master3.SpinLift.turnFrameLoop_monodromyBit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.normalTurn {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) : SmoothPoincare.Master3.FramedWeightLoop S
'SmoothPoincare.Master3.FramedWeightLoop.normalTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.normalTurn_coreClass {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) : L.normalTurn.coreClass = L.coreClass
'SmoothPoincare.Master3.FramedWeightLoop.normalTurn_coreClass' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.normalTurn_monodromyBit {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host) :
  L.normalTurn.monodromyBit s =
    L.monodromyBit s +
      s.monodromyBit L.frame (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.normalFrameTurn L.frame⟧)
'SmoothPoincare.Master3.FramedWeightLoop.normalTurn_monodromyBit' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[SpinFourTurn.lean](../../SmoothPoincare/Master3/SpinFourTurn.lean) · SHA-256 prefix `685f02fea3133c92`

<details>
<summary>43 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.SpinFour.UnitQuaternion : Set (Quaternion ℝ)
'SmoothPoincare.Master3.SpinFour.UnitQuaternion' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.SpinPair : Type
'SmoothPoincare.Master3.SpinFour.SpinPair' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.axialUnit (θ : ℝ) : ↑SmoothPoincare.Master3.SpinFour.UnitQuaternion
'SmoothPoincare.Master3.SpinFour.axialUnit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.continuous_axialUnit : Continuous SmoothPoincare.Master3.SpinFour.axialUnit
'SmoothPoincare.Master3.SpinFour.continuous_axialUnit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.axialUnit_zero : SmoothPoincare.Master3.SpinFour.axialUnit 0 = 1
'SmoothPoincare.Master3.SpinFour.axialUnit_zero' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.axialUnit_pi : SmoothPoincare.Master3.SpinFour.axialUnit Real.pi = -1
'SmoothPoincare.Master3.SpinFour.axialUnit_pi' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.fullTurnLift : Path 1 (-1, -1)
'SmoothPoincare.Master3.SpinFour.fullTurnLift' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinAction (p : SmoothPoincare.Master3.SpinFour.SpinPair) (q : Quaternion ℝ) :
  Quaternion ℝ
'SmoothPoincare.Master3.SpinFour.spinAction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.inv_coe_eq_star (u : ↑SmoothPoincare.Master3.SpinFour.UnitQuaternion) : (↑u)⁻¹ = star ↑u
'SmoothPoincare.Master3.SpinFour.inv_coe_eq_star' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinAction_norm (p : SmoothPoincare.Master3.SpinFour.SpinPair) (q : Quaternion ℝ) :
  ‖SmoothPoincare.Master3.SpinFour.spinAction p q‖ = ‖q‖
'SmoothPoincare.Master3.SpinFour.spinAction_norm' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinAction_one (q : Quaternion ℝ) : SmoothPoincare.Master3.SpinFour.spinAction 1 q = q
'SmoothPoincare.Master3.SpinFour.spinAction_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinAction_neg_pair (p : SmoothPoincare.Master3.SpinFour.SpinPair) (q : Quaternion ℝ) :
  SmoothPoincare.Master3.SpinFour.spinAction (-p.1, -p.2) q = SmoothPoincare.Master3.SpinFour.spinAction p q
'SmoothPoincare.Master3.SpinFour.spinAction_neg_pair' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.continuous_spinAction :
  Continuous fun pq => SmoothPoincare.Master3.SpinFour.spinAction pq.1 pq.2
'SmoothPoincare.Master3.SpinFour.continuous_spinAction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.axialAction_one (θ : ℝ) :
  SmoothPoincare.Master3.SpinFour.spinAction
      (SmoothPoincare.Master3.SpinFour.axialUnit θ, SmoothPoincare.Master3.SpinFour.axialUnit θ) 1 =
    1
'SmoothPoincare.Master3.SpinFour.axialAction_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.axialAction_axisI (θ : ℝ) :
  SmoothPoincare.Master3.SpinFour.spinAction
      (SmoothPoincare.Master3.SpinFour.axialUnit θ, SmoothPoincare.Master3.SpinFour.axialUnit θ)
      SmoothPoincare.Master3.SpinFour.axisI =
    SmoothPoincare.Master3.SpinFour.axisI
'SmoothPoincare.Master3.SpinFour.axialAction_axisI' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.axialAction_axisJ (θ : ℝ) :
  SmoothPoincare.Master3.SpinFour.spinAction
      (SmoothPoincare.Master3.SpinFour.axialUnit θ, SmoothPoincare.Master3.SpinFour.axialUnit θ)
      SmoothPoincare.Master3.SpinFour.axisJ =
    Real.cos (2 * θ) • SmoothPoincare.Master3.SpinFour.axisJ + Real.sin (2 * θ) • SmoothPoincare.Master3.SpinFour.axisK
'SmoothPoincare.Master3.SpinFour.axialAction_axisJ' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.axialAction_axisK (θ : ℝ) :
  SmoothPoincare.Master3.SpinFour.spinAction
      (SmoothPoincare.Master3.SpinFour.axialUnit θ, SmoothPoincare.Master3.SpinFour.axialUnit θ)
      SmoothPoincare.Master3.SpinFour.axisK =
    -Real.sin (2 * θ) • SmoothPoincare.Master3.SpinFour.axisJ + Real.cos (2 * θ) • SmoothPoincare.Master3.SpinFour.axisK
'SmoothPoincare.Master3.SpinFour.axialAction_axisK' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.fullTurnLift_action (t : ↑unitInterval) :
  SmoothPoincare.Master3.SpinFour.spinAction (SmoothPoincare.Master3.SpinFour.fullTurnLift t) 1 = 1 ∧
    SmoothPoincare.Master3.SpinFour.spinAction (SmoothPoincare.Master3.SpinFour.fullTurnLift t)
          SmoothPoincare.Master3.SpinFour.axisI =
        SmoothPoincare.Master3.SpinFour.axisI ∧
      SmoothPoincare.Master3.SpinFour.spinAction (SmoothPoincare.Master3.SpinFour.fullTurnLift t)
            SmoothPoincare.Master3.SpinFour.axisJ =
          Real.cos (2 * Real.pi * ↑t) • SmoothPoincare.Master3.SpinFour.axisJ +
            Real.sin (2 * Real.pi * ↑t) • SmoothPoincare.Master3.SpinFour.axisK ∧
        SmoothPoincare.Master3.SpinFour.spinAction (SmoothPoincare.Master3.SpinFour.fullTurnLift t)
            SmoothPoincare.Master3.SpinFour.axisK =
          -Real.sin (2 * Real.pi * ↑t) • SmoothPoincare.Master3.SpinFour.axisJ +
            Real.cos (2 * Real.pi * ↑t) • SmoothPoincare.Master3.SpinFour.axisK
'SmoothPoincare.Master3.SpinFour.fullTurnLift_action' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.fullTurnLift_opposite_endpoints :
  SmoothPoincare.Master3.SpinFour.fullTurnLift 0 ≠ SmoothPoincare.Master3.SpinFour.fullTurnLift 1 ∧
    ∀ (q : Quaternion ℝ),
      SmoothPoincare.Master3.SpinFour.spinAction (SmoothPoincare.Master3.SpinFour.fullTurnLift 0) q =
        SmoothPoincare.Master3.SpinFour.spinAction (SmoothPoincare.Master3.SpinFour.fullTurnLift 1) q
'SmoothPoincare.Master3.SpinFour.fullTurnLift_opposite_endpoints' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinAction_mul (p r : SmoothPoincare.Master3.SpinFour.SpinPair) (q : Quaternion ℝ) :
  SmoothPoincare.Master3.SpinFour.spinAction (p * r) q =
    SmoothPoincare.Master3.SpinFour.spinAction p (SmoothPoincare.Master3.SpinFour.spinAction r q)
'SmoothPoincare.Master3.SpinFour.spinAction_mul' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinPerm : SmoothPoincare.Master3.SpinFour.SpinPair →* Equiv.Perm (Quaternion ℝ)
'SmoothPoincare.Master3.SpinFour.spinPerm' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinPerm_ker_eq : ↑SmoothPoincare.Master3.SpinFour.spinPerm.ker = {1, (-1, -1)}
'SmoothPoincare.Master3.SpinFour.spinPerm_ker_eq' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.SpinRotation : Set (Quaternion ℝ → Quaternion ℝ)
'SmoothPoincare.Master3.SpinFour.SpinRotation' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.rotationProjection (p : SmoothPoincare.Master3.SpinFour.SpinPair) :
  ↑SmoothPoincare.Master3.SpinFour.SpinRotation
'SmoothPoincare.Master3.SpinFour.rotationProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.continuous_rotationProjection :
  Continuous SmoothPoincare.Master3.SpinFour.rotationProjection
'SmoothPoincare.Master3.SpinFour.continuous_rotationProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.rotationProjection_surjective :
  Function.Surjective SmoothPoincare.Master3.SpinFour.rotationProjection
'SmoothPoincare.Master3.SpinFour.rotationProjection_surjective' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.isQuotientCoveringMap_rotationProjection :
  IsQuotientCoveringMap SmoothPoincare.Master3.SpinFour.rotationProjection ↥SmoothPoincare.Master3.SpinFour.spinPerm.ker
'SmoothPoincare.Master3.SpinFour.isQuotientCoveringMap_rotationProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.isCoveringMap_rotationProjection :
  IsCoveringMap SmoothPoincare.Master3.SpinFour.rotationProjection
'SmoothPoincare.Master3.SpinFour.isCoveringMap_rotationProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.twoSheets_rotationProjection (g : ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  Nat.card ↑(SmoothPoincare.Master3.SpinFour.rotationProjection ⁻¹' {g}) = 2
'SmoothPoincare.Master3.SpinFour.twoSheets_rotationProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.fullTurn :
  Path (SmoothPoincare.Master3.SpinFour.rotationProjection 1) (SmoothPoincare.Master3.SpinFour.rotationProjection 1)
'SmoothPoincare.Master3.SpinFour.fullTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.fullTurn_monodromy :
  SmoothPoincare.Master3.SpinFour.isCoveringMap_rotationProjection.monodromy
      (Path.Homotopic.Quotient.mk SmoothPoincare.Master3.SpinFour.fullTurn) ⟨1, ⋯⟩ =
    ⟨(-1, -1), ⋯⟩
'SmoothPoincare.Master3.SpinFour.fullTurn_monodromy' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.fullTurn_class_ne_one :
  FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk SmoothPoincare.Master3.SpinFour.fullTurn) ≠ 1
'SmoothPoincare.Master3.SpinFour.fullTurn_class_ne_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.unitQuaternionHomeomorphSphereThree :
  ↑SmoothPoincare.Master3.SpinFour.UnitQuaternion ≃ₜ ↑DifferentialGeometry.Topology.SphereThree
'SmoothPoincare.Master3.SpinFour.unitQuaternionHomeomorphSphereThree' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinPair_simplyConnected : SimplyConnectedSpace SmoothPoincare.Master3.SpinFour.SpinPair
'SmoothPoincare.Master3.SpinFour.spinPair_simplyConnected' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.natCard_fundamentalGroup_spinRotation
  (g : ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  Nat.card (FundamentalGroup (↑SmoothPoincare.Master3.SpinFour.SpinRotation) g) = 2
'SmoothPoincare.Master3.SpinFour.natCard_fundamentalGroup_spinRotation' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.fundamentalGroup_eq_one_or_fullTurn
  (g :
    FundamentalGroup (↑SmoothPoincare.Master3.SpinFour.SpinRotation)
      (SmoothPoincare.Master3.SpinFour.rotationProjection 1)) :
  g = 1 ∨ g = FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk SmoothPoincare.Master3.SpinFour.fullTurn)
'SmoothPoincare.Master3.SpinFour.fundamentalGroup_eq_one_or_fullTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.exists_spinAction_eq_of_det_pos (L : Quaternion ℝ ≃ₗᵢ[ℝ] Quaternion ℝ)
  (hpos : 0 < LinearMap.det ↑L.toLinearEquiv) :
  ∃ p, ∀ (q : Quaternion ℝ), SmoothPoincare.Master3.SpinFour.spinAction p q = L q
'SmoothPoincare.Master3.SpinFour.exists_spinAction_eq_of_det_pos' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinLinearMap (p : SmoothPoincare.Master3.SpinFour.SpinPair) :
  Quaternion ℝ →L[ℝ] Quaternion ℝ
'SmoothPoincare.Master3.SpinFour.spinLinearMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinLinearMap_apply (p : SmoothPoincare.Master3.SpinFour.SpinPair) (q : Quaternion ℝ) :
  (SmoothPoincare.Master3.SpinFour.spinLinearMap p) q = SmoothPoincare.Master3.SpinFour.spinAction p q
'SmoothPoincare.Master3.SpinFour.spinLinearMap_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.continuous_spinLinearMap : Continuous SmoothPoincare.Master3.SpinFour.spinLinearMap
'SmoothPoincare.Master3.SpinFour.continuous_spinLinearMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinIsometry (p : SmoothPoincare.Master3.SpinFour.SpinPair) :
  Quaternion ℝ ≃ₗᵢ[ℝ] Quaternion ℝ
'SmoothPoincare.Master3.SpinFour.spinIsometry' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinIsometry_apply (p : SmoothPoincare.Master3.SpinFour.SpinPair) (q : Quaternion ℝ) :
  (SmoothPoincare.Master3.SpinFour.spinIsometry p) q = SmoothPoincare.Master3.SpinFour.spinAction p q
'SmoothPoincare.Master3.SpinFour.spinIsometry_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.spinIsometry_det_pos (p : SmoothPoincare.Master3.SpinFour.SpinPair) :
  0 < LinearMap.det ↑(SmoothPoincare.Master3.SpinFour.spinIsometry p).toLinearEquiv
'SmoothPoincare.Master3.SpinFour.spinIsometry_det_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[PositiveFrameReduction.lean](../../SmoothPoincare/Master3/PositiveFrameReduction.lean) · SHA-256 prefix `aba4bb77777883b6`

<details>
<summary>20 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.FrameFiber {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) : Type
'SmoothPoincare.Master3.FrameFiber' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrameMap : Type
'SmoothPoincare.Master3.PositiveFrameMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameReference {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) : EuclideanSpace ℝ (Fin 4) ≃ₗ[ℝ] EuclideanSpace ℝ (Fin 4)
'SmoothPoincare.Master3.frameReference' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameReference_basis {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (i : Fin 4) :
  (SmoothPoincare.Master3.frameReference a) ((EuclideanSpace.basisFun (Fin 4) ℝ) i) = a.basis i
'SmoothPoincare.Master3.frameReference_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameFiber_eq_of_basis {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (b c : SmoothPoincare.Master3.FrameFiber a)
  (h : ∀ (i : Fin 4), (↑b).basis i = (↑c).basis i) : b = c
'SmoothPoincare.Master3.frameFiber_eq_of_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameFiberCoordinates {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  SmoothPoincare.Master3.FrameFiber a ≃ₜ SmoothPoincare.Master3.PositiveFrameMap
'SmoothPoincare.Master3.frameFiberCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameFiberCoordinates_apply_basis
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V)
  (b : SmoothPoincare.Master3.FrameFiber a) (i : Fin 4) :
  ↑((SmoothPoincare.Master3.frameFiberCoordinates a) b) ((EuclideanSpace.basisFun (Fin 4) ℝ) i) =
    (SmoothPoincare.Master3.frameReference a).symm ((↑b).basis i)
'SmoothPoincare.Master3.frameFiberCoordinates_apply_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameFiberCoordinates_symm_basis
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V)
  (A : SmoothPoincare.Master3.PositiveFrameMap) (i : Fin 4) :
  (↑((SmoothPoincare.Master3.frameFiberCoordinates a).symm A)).basis i =
    (SmoothPoincare.Master3.frameReference a) (↑A ((EuclideanSpace.basisFun (Fin 4) ℝ) i))
'SmoothPoincare.Master3.frameFiberCoordinates_symm_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.identityPositiveFrameMap : SmoothPoincare.Master3.PositiveFrameMap
'SmoothPoincare.Master3.identityPositiveFrameMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameFiberCoordinates_self {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  (SmoothPoincare.Master3.frameFiberCoordinates a) ⟨a, ⋯⟩ = SmoothPoincare.Master3.identityPositiveFrameMap
'SmoothPoincare.Master3.frameFiberCoordinates_self' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameMapOfIsometry (L : EuclideanSpace ℝ (Fin 4) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 4))
  (h : 0 < LinearMap.det ↑L.toLinearEquiv) : SmoothPoincare.Master3.PositiveFrameMap
'SmoothPoincare.Master3.positiveFrameMapOfIsometry' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameReduction :
  C(↑unitInterval × SmoothPoincare.Master3.PositiveFrameMap, SmoothPoincare.Master3.PositiveFrameMap)
'SmoothPoincare.Master3.positiveFrameReduction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameReduction_zero (A : SmoothPoincare.Master3.PositiveFrameMap) :
  SmoothPoincare.Master3.positiveFrameReduction (0, A) = A
'SmoothPoincare.Master3.positiveFrameReduction_zero' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameReduction_one (A : SmoothPoincare.Master3.PositiveFrameMap) :
  ∃ L,
    ∃ (h : 0 < LinearMap.det ↑L.toLinearEquiv),
      SmoothPoincare.Master3.positiveFrameReduction (1, A) = SmoothPoincare.Master3.positiveFrameMapOfIsometry L h
'SmoothPoincare.Master3.positiveFrameReduction_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameReduction_fixed (t : ↑unitInterval)
  (L : EuclideanSpace ℝ (Fin 4) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 4)) (h : 0 < LinearMap.det ↑L.toLinearEquiv) :
  SmoothPoincare.Master3.positiveFrameReduction (t, SmoothPoincare.Master3.positiveFrameMapOfIsometry L h) =
    SmoothPoincare.Master3.positiveFrameMapOfIsometry L h
'SmoothPoincare.Master3.positiveFrameReduction_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameReduction_identity (t : ↑unitInterval) :
  SmoothPoincare.Master3.positiveFrameReduction (t, SmoothPoincare.Master3.identityPositiveFrameMap) =
    SmoothPoincare.Master3.identityPositiveFrameMap
'SmoothPoincare.Master3.positiveFrameReduction_identity' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameIsometricLoop
  (γ : Path SmoothPoincare.Master3.identityPositiveFrameMap SmoothPoincare.Master3.identityPositiveFrameMap) :
  Path SmoothPoincare.Master3.identityPositiveFrameMap SmoothPoincare.Master3.identityPositiveFrameMap
'SmoothPoincare.Master3.positiveFrameIsometricLoop' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameIsometricLoop_apply
  (γ : Path SmoothPoincare.Master3.identityPositiveFrameMap SmoothPoincare.Master3.identityPositiveFrameMap)
  (t : ↑unitInterval) :
  (SmoothPoincare.Master3.positiveFrameIsometricLoop γ) t = SmoothPoincare.Master3.positiveFrameReduction (1, γ t)
'SmoothPoincare.Master3.positiveFrameIsometricLoop_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.positiveFrameIsometricLoop_homotopic
  (γ : Path SmoothPoincare.Master3.identityPositiveFrameMap SmoothPoincare.Master3.identityPositiveFrameMap) :
  γ.Homotopic (SmoothPoincare.Master3.positiveFrameIsometricLoop γ)
'SmoothPoincare.Master3.positiveFrameIsometricLoop_homotopic' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameFiber_exists_homotopic_isometric
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V)
  (γ : Path ⟨a, ⋯⟩ ⟨a, ⋯⟩) :
  ∃ δ,
    γ.Homotopic δ ∧
      ∀ (t : ↑unitInterval),
        ∃ L,
          ∃ (h : 0 < LinearMap.det ↑L.toLinearEquiv),
            (SmoothPoincare.Master3.frameFiberCoordinates a) (δ t) =
              SmoothPoincare.Master3.positiveFrameMapOfIsometry L h
'SmoothPoincare.Master3.frameFiber_exists_homotopic_isometric' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[SpinRotationCoordinates.lean](../../SmoothPoincare/Master3/SpinRotationCoordinates.lean) · SHA-256 prefix `3e30712136f6b21e`

<details>
<summary>6 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.SpinFour.inCoordinates :
  C(↑SmoothPoincare.Master3.SpinFour.SpinRotation, { A // 0 < LinearMap.det ↑A })
'SmoothPoincare.Master3.SpinFour.inCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.inCoordinates_apply (g : ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
  (x : EuclideanSpace ℝ (Fin 4)) :
  ↑(SmoothPoincare.Master3.SpinFour.inCoordinates g) x =
    SmoothPoincare.Master3.SpinFour.Q✝ (↑g (SmoothPoincare.Master3.SpinFour.Q✝.symm x))
'SmoothPoincare.Master3.SpinFour.inCoordinates_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.exists_inCoordinates_eq (L : EuclideanSpace ℝ (Fin 4) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 4))
  (hL : 0 < LinearMap.det ↑L.toLinearEquiv) : ∃ g, ↑(SmoothPoincare.Master3.SpinFour.inCoordinates g) = ↑↑L
'SmoothPoincare.Master3.SpinFour.exists_inCoordinates_eq' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.inCoordinates_isEmbedding :
  Topology.IsEmbedding ⇑SmoothPoincare.Master3.SpinFour.inCoordinates
'SmoothPoincare.Master3.SpinFour.inCoordinates_isEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.inCoordinates_identity :
  SmoothPoincare.Master3.SpinFour.inCoordinates (SmoothPoincare.Master3.SpinFour.rotationProjection 1) =
    SmoothPoincare.Master3.identityPositiveFrameMap
'SmoothPoincare.Master3.SpinFour.inCoordinates_identity' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinFour.inCoordinates_fullTurn_basis (t : ↑unitInterval) :
  have b := EuclideanSpace.basisFun (Fin 4) ℝ;
  have A := ↑(SmoothPoincare.Master3.SpinFour.inCoordinates (SmoothPoincare.Master3.SpinFour.fullTurn t));
  have θ := 2 * Real.pi * ↑t;
  A (b 0) = b 0 ∧
    A (b 1) = b 1 ∧ A (b 2) = Real.cos θ • b 2 + Real.sin θ • b 3 ∧ A (b 3) = -Real.sin θ • b 2 + Real.cos θ • b 3
'SmoothPoincare.Master3.SpinFour.inCoordinates_fullTurn_basis' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[NormalTurnMonodromy.lean](../../SmoothPoincare/Master3/NormalTurnMonodromy.lean) · SHA-256 prefix `db14296986fac8ed`

<details>
<summary>6 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.normalFiberTurn {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) : Path ⟨a, ⋯⟩ ⟨a, ⋯⟩
'SmoothPoincare.Master3.normalFiberTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.frameFiberLoop_class_eq_one_or_fullTurn
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V)
  (γ : Path ⟨a, ⋯⟩ ⟨a, ⋯⟩) :
  FundamentalGroup.fromPath ⟦γ⟧ = 1 ∨
    FundamentalGroup.fromPath ⟦γ⟧ = FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.normalFiberTurn a⟧
'SmoothPoincare.Master3.frameFiberLoop_class_eq_one_or_fullTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.normalFrameTurn_monodromyBit_eq_one
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (a : SmoothPoincare.Master3.PositiveFrame V) :
  s.monodromyBit a (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.normalFrameTurn a⟧) = 1
'SmoothPoincare.Master3.SpinLift.normalFrameTurn_monodromyBit_eq_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.frameFiberLoop_exchanges_iff
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (a : SmoothPoincare.Master3.PositiveFrame V) (γ : Path ⟨a, ⋯⟩ ⟨a, ⋯⟩) :
  s.monodromyBit a (FundamentalGroup.fromPath ⟦γ.map ⋯⟧) = 1 ↔
    FundamentalGroup.fromPath ⟦γ⟧ = FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.normalFiberTurn a⟧
'SmoothPoincare.Master3.SpinLift.frameFiberLoop_exchanges_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.normalTurn_monodromyBit_eq_add_one {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host) :
  L.normalTurn.monodromyBit s = L.monodromyBit s + 1
'SmoothPoincare.Master3.FramedWeightLoop.normalTurn_monodromyBit_eq_add_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.FramedWeightLoop.normalTurn_spinFramingLabel_eq_add_one {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host) :
  SmoothPoincare.Master3.spinFramingLabel (L.normalTurn.monodromyBit s) =
    SmoothPoincare.Master3.spinFramingLabel (L.monodromyBit s) + 1
'SmoothPoincare.Master3.FramedWeightLoop.normalTurn_spinFramingLabel_eq_add_one' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[CapSpin.lean](../../SmoothPoincare/Master3/CapSpin.lean) · SHA-256 prefix `3f75c836f4c3b7bf`

<details>
<summary>18 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.Cap.Disk : Set ℂ
'SmoothPoincare.Master3.Cap.Disk' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.Body : Type
'SmoothPoincare.Master3.Cap.Body' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.Boundary : Type
'SmoothPoincare.Master3.Cap.Boundary' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.rim : C(Circle, ↑SmoothPoincare.Master3.Cap.Disk)
'SmoothPoincare.Master3.Cap.rim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.inclusion : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.Cap.Body)
'SmoothPoincare.Master3.Cap.inclusion' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.beltImage : Set SmoothPoincare.Master3.Cap.Body
'SmoothPoincare.Master3.Cap.beltImage' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.beltImage_of_reparametrization
  (e : ↑DifferentialGeometry.Topology.SphereTwo ≃ ↑DifferentialGeometry.Topology.SphereTwo) :
  (Set.range fun y => (⟨0, ⋯⟩, e y)) = SmoothPoincare.Master3.Cap.beltImage
'SmoothPoincare.Master3.Cap.beltImage_of_reparametrization' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.meridianColumns (z : Circle) : ℂ × ℂ
'SmoothPoincare.Master3.Cap.meridianColumns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.meridianColumns_det (z : Circle) :
  (SmoothPoincare.Master3.Cap.meridianColumns z).1.re * (SmoothPoincare.Master3.Cap.meridianColumns z).2.im -
      (SmoothPoincare.Master3.Cap.meridianColumns z).1.im * (SmoothPoincare.Master3.Cap.meridianColumns z).2.re =
    1
'SmoothPoincare.Master3.Cap.meridianColumns_det' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.planeProjection :
  ↑SmoothPoincare.Master3.Cap.Disk × Circle → ↑SmoothPoincare.Master3.Cap.Disk × Circle
'SmoothPoincare.Master3.Cap.planeProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.productCover.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {Z : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [CompactSpace X] [CompactSpace Y] [T2Space X]
  [T2Space Y] [T2Space Z] {f : Y → Z} (hf : IsCoveringMap f) : IsCoveringMap (Prod.map id f)
'SmoothPoincare.Master3.Cap.productCover' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.planeProjection_covering : IsCoveringMap SmoothPoincare.Master3.Cap.planeProjection
'SmoothPoincare.Master3.Cap.planeProjection_covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundingLoop :
  Path (SmoothPoincare.Master3.Cap.rim 1, 1) (SmoothPoincare.Master3.Cap.rim 1, 1)
'SmoothPoincare.Master3.Cap.boundingLoop' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.positiveSheet :
  ↑(SmoothPoincare.Master3.Cap.planeProjection ⁻¹' {(SmoothPoincare.Master3.Cap.rim 1, 1)})
'SmoothPoincare.Master3.Cap.positiveSheet' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.oppositeSheet :
  ↑(SmoothPoincare.Master3.Cap.planeProjection ⁻¹' {(SmoothPoincare.Master3.Cap.rim 1, 1)})
'SmoothPoincare.Master3.Cap.oppositeSheet' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundingLoop_transport :
  ↑(SmoothPoincare.Master3.Cap.planeProjection_covering.monodromy ⟦SmoothPoincare.Master3.Cap.boundingLoop⟧
        SmoothPoincare.Master3.Cap.positiveSheet) =
    (SmoothPoincare.Master3.Cap.rim 1, Circle.exp Real.pi)
'SmoothPoincare.Master3.Cap.boundingLoop_transport' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundingLoop_moves_sheet :
  (↑(SmoothPoincare.Master3.Cap.planeProjection_covering.monodromy ⟦SmoothPoincare.Master3.Cap.boundingLoop⟧
          SmoothPoincare.Master3.Cap.positiveSheet)).2 ≠
    1
'SmoothPoincare.Master3.Cap.boundingLoop_moves_sheet' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.character_extends_iff (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (α : SmoothPoincare.Master3.SpinCharacter SmoothPoincare.Master3.Cap.Boundary (1, p)) :
  (∃ β, MonoidHom.comp β (FundamentalGroup.map SmoothPoincare.Master3.Cap.inclusion (1, p)) = α) ↔
    α (SmoothPoincare.Master3.circleFactorClass p) = 1
'SmoothPoincare.Master3.Cap.character_extends_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[CapFrame.lean](../../SmoothPoincare/Master3/CapFrame.lean) · SHA-256 prefix `cd8b43fe9b385751`

<details>
<summary>9 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.Cap.instFactEqNatFinrankRealEuclideanSpaceFinOfNatHAdd_smoothPoincare :
  Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 2 + 1)
'SmoothPoincare.Master3.Cap.instFactEqNatFinrankRealEuclideanSpaceFinOfNatHAdd_smoothPoincare' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.TangentModel (y : ↑DifferentialGeometry.Topology.SphereTwo) : Type
'SmoothPoincare.Master3.Cap.TangentModel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameCoordinates (y : ↑DifferentialGeometry.Topology.SphereTwo) :
  SmoothPoincare.Master3.Cap.TangentModel y ≃ₗ[ℝ] Quaternion ℝ
'SmoothPoincare.Master3.Cap.frameCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.sphereTangent (y : ↑DifferentialGeometry.Topology.SphereTwo) :
  TangentSpace (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2))) y ≃ₗ[ℝ] ↥(ℝ ∙ ↑y)ᗮ
'SmoothPoincare.Master3.Cap.sphereTangent' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.sphereTangent_apply (y : ↑DifferentialGeometry.Topology.SphereTwo)
  (w : TangentSpace (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2))) y) :
  ↑((SmoothPoincare.Master3.Cap.sphereTangent y) w) = (d% Subtype.val y) w
'SmoothPoincare.Master3.Cap.sphereTangent_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.continuous_frameCoordinates :
  Continuous fun p => (SmoothPoincare.Master3.Cap.frameCoordinates (↑p).1) ((↑p).2.1, ⟨(↑p).2.2, ⋯⟩)
'SmoothPoincare.Master3.Cap.continuous_frameCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameTrivialization :
  { u // u.2.2 ∈ (ℝ ∙ ↑u.1)ᗮ } ≃ₜ ↑DifferentialGeometry.Topology.SphereTwo × Quaternion ℝ
'SmoothPoincare.Master3.Cap.frameTrivialization' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.north : ↑DifferentialGeometry.Topology.SphereTwo
'SmoothPoincare.Master3.Cap.north' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameCoordinates_north_disk (z : ℂ) :
  (SmoothPoincare.Master3.Cap.frameCoordinates SmoothPoincare.Master3.Cap.north) (z, 0) =
    { re := 0, imI := 0, imJ := z.re, imK := z.im }
'SmoothPoincare.Master3.Cap.frameCoordinates_north_disk' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[CapBoundary.lean](../../SmoothPoincare/Master3/CapBoundary.lean) · SHA-256 prefix `7a0414525b7941ef`

<details>
<summary>18 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.Cap.winding_normalTurn :
  DifferentialGeometry.Topology.fundamentalGroupCircleEquivInt
      (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.normalTurnCirclePath⟧) =
    Multiplicative.ofAdd 1
'SmoothPoincare.Master3.Cap.winding_normalTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.coreMeridian (p : ↑DifferentialGeometry.Topology.SphereTwo) : Path (1, p) (1, p)
'SmoothPoincare.Master3.Cap.coreMeridian' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.coreMeridian_class (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.Cap.coreMeridian p⟧ = SmoothPoincare.Master3.circleFactorClass p
'SmoothPoincare.Master3.Cap.coreMeridian_class' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.framedMeridian (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  Path ((1, p), SmoothPoincare.Master3.Cap.idRot✝) ((1, p), SmoothPoincare.Master3.Cap.idRot✝)
'SmoothPoincare.Master3.Cap.framedMeridian' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.framedMeridian_north_columns (t : ↑unitInterval) :
  have z := SmoothPoincare.Master3.normalTurnCirclePath t;
  ↑((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t).2
        SmoothPoincare.Master3.SpinFour.axisJ =
      (SmoothPoincare.Master3.Cap.frameCoordinates SmoothPoincare.Master3.Cap.north)
        ((SmoothPoincare.Master3.Cap.meridianColumns z).1, 0) ∧
    ↑((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t).2
        SmoothPoincare.Master3.SpinFour.axisK =
      (SmoothPoincare.Master3.Cap.frameCoordinates SmoothPoincare.Master3.Cap.north)
        ((SmoothPoincare.Master3.Cap.meridianColumns z).2, 0)
'SmoothPoincare.Master3.Cap.framedMeridian_north_columns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.projection :
  SmoothPoincare.Master3.Cap.Body × SmoothPoincare.Master3.SpinFour.SpinPair →
    SmoothPoincare.Master3.Cap.Body × ↑SmoothPoincare.Master3.SpinFour.SpinRotation
'SmoothPoincare.Master3.Cap.projection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.projection_covering : IsCoveringMap SmoothPoincare.Master3.Cap.projection
'SmoothPoincare.Master3.Cap.projection_covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.projection_twoSheets
  (x : SmoothPoincare.Master3.Cap.Body × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  Nat.card ↑(SmoothPoincare.Master3.Cap.projection ⁻¹' {x}) = 2
'SmoothPoincare.Master3.Cap.projection_twoSheets' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameInclusion :
  C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
    SmoothPoincare.Master3.Cap.Body × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.Cap.frameInclusion' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.framedMeridian_transport (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  (↑(SmoothPoincare.Master3.Cap.projection_covering.monodromy
          (Path.Homotopic.Quotient.mk ((SmoothPoincare.Master3.Cap.framedMeridian p).map ⋯))
          ⟨(SmoothPoincare.Master3.Cap.inclusion (1, p), 1), ⋯⟩)).2 =
    (-1, -1)
'SmoothPoincare.Master3.Cap.framedMeridian_transport' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryProjection :
  SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.SpinFour.SpinPair →
    SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation
'SmoothPoincare.Master3.Cap.boundaryProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryProjection_covering : IsCoveringMap SmoothPoincare.Master3.Cap.boundaryProjection
'SmoothPoincare.Master3.Cap.boundaryProjection_covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryProjection_twoSheets
  (x : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  Nat.card ↑(SmoothPoincare.Master3.Cap.boundaryProjection ⁻¹' {x}) = 2
'SmoothPoincare.Master3.Cap.boundaryProjection_twoSheets' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryPullback :
  SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.SpinFour.SpinPair ≃ₜ
    { w // SmoothPoincare.Master3.Cap.frameInclusion w.1 = SmoothPoincare.Master3.Cap.projection w.2 }
'SmoothPoincare.Master3.Cap.boundaryPullback' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.verticalClass (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  FundamentalGroup (SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
    ((1, p), SmoothPoincare.Master3.Cap.idRot✝)
'SmoothPoincare.Master3.Cap.verticalClass' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryProjection_vertical_moves (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  SmoothPoincare.Master3.Cap.boundaryProjection_covering.monodromy (SmoothPoincare.Master3.Cap.verticalClass p)
      ⟨((1, p), 1), ⋯⟩ ≠
    ⟨((1, p), 1), ⋯⟩
'SmoothPoincare.Master3.Cap.boundaryProjection_vertical_moves' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryProjection_meridian_moves (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  SmoothPoincare.Master3.Cap.boundaryProjection_covering.monodromy ⟦SmoothPoincare.Master3.Cap.framedMeridian p⟧
      ⟨((1, p), 1), ⋯⟩ ≠
    ⟨((1, p), 1), ⋯⟩
'SmoothPoincare.Master3.Cap.boundaryProjection_meridian_moves' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryCharacter_ext (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (χ ψ :
    SmoothPoincare.Master3.SpinCharacter
      (SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
      ((1, p), SmoothPoincare.Master3.Cap.idRot✝))
  (hv : χ (SmoothPoincare.Master3.Cap.verticalClass p) = ψ (SmoothPoincare.Master3.Cap.verticalClass p))
  (hm :
    χ (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.Cap.framedMeridian p⟧) =
      ψ (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.Cap.framedMeridian p⟧)) :
  χ = ψ
'SmoothPoincare.Master3.Cap.boundaryCharacter_ext' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[CapCoverComparison.lean](../../SmoothPoincare/Master3/CapCoverComparison.lean) · SHA-256 prefix `f2f197febb3aef4e`

<details>
<summary>3 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.covering_monodromy_fixes_iff_mem_range.{u_1, u_2} {X : Type u_1} {E : Type u_2}
  [TopologicalSpace X] [TopologicalSpace E] {p : E → X} (hp : IsCoveringMap p) {x : X} {e : E} (he : p e = x)
  (γ : FundamentalGroup X x) :
  hp.monodromy γ ⟨e, he⟩ = ⟨e, he⟩ ↔ γ ∈ (FundamentalGroup.mapOfEq { toFun := p, continuous_toFun := ⋯ } he).range
'SmoothPoincare.Master3.covering_monodromy_fixes_iff_mem_range' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.exists_coveringHomeomorph_of_range_eq.{u_1, u_2, u_3} {X : Type u_1} {E : Type u_2}
  {F : Type u_3} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace F] [PathConnectedSpace E]
  [LocallyPathConnectedSpace E] [PathConnectedSpace F] [LocallyPathConnectedSpace F] {p : E → X} {q : F → X}
  (hp : IsCoveringMap p) (hq : IsCoveringMap q) {x : X} {e : E} {f : F} (he : p e = x) (hf : q f = x)
  (hrange :
    (FundamentalGroup.mapOfEq { toFun := p, continuous_toFun := ⋯ } he).range =
      (FundamentalGroup.mapOfEq { toFun := q, continuous_toFun := ⋯ } hf).range) :
  ∃ H, H e = f ∧ q ∘ ⇑H = p
'SmoothPoincare.Master3.exists_coveringHomeomorph_of_range_eq' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.exists_coveringHomeomorph_of_monodromyStabilizers.{u_1, u_2, u_3} {X : Type u_1} {E : Type u_2}
  {F : Type u_3} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace F] [PathConnectedSpace E]
  [LocallyPathConnectedSpace E] [PathConnectedSpace F] [LocallyPathConnectedSpace F] {p : E → X} {q : F → X}
  (hp : IsCoveringMap p) (hq : IsCoveringMap q) {x : X} {e : E} {f : F} (he : p e = x) (hf : q f = x)
  (hmatch : ∀ (γ : FundamentalGroup X x), hp.monodromy γ ⟨e, he⟩ = ⟨e, he⟩ ↔ hq.monodromy γ ⟨f, hf⟩ = ⟨f, hf⟩) :
  ∃ H, H e = f ∧ q ∘ ⇑H = p
'SmoothPoincare.Master3.exists_coveringHomeomorph_of_monodromyStabilizers' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[CapSpinComparison.lean](../../SmoothPoincare/Master3/CapSpinComparison.lean) · SHA-256 prefix `8b47eaa03c40dca4`

<details>
<summary>9 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.twoSheetCharacter.{u_1, u_2} {X : Type u_1} {E : Type u_2} [TopologicalSpace X]
  [TopologicalSpace E] {p : E → X} (hp : IsCoveringMap p) {x : X} (h : Nat.card ↑(p ⁻¹' {x}) = 2) :
  SmoothPoincare.Master3.SpinCharacter X x
'SmoothPoincare.Master3.twoSheetCharacter' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.twoSheetCharacter_nonzero_iff_moves.{u_1, u_2} {X : Type u_1} {E : Type u_2} [TopologicalSpace X]
  [TopologicalSpace E] {p : E → X} (hp : IsCoveringMap p) {x : X} (h : Nat.card ↑(p ⁻¹' {x}) = 2)
  (g : FundamentalGroup X x) (u : ↑(p ⁻¹' {x})) :
  Multiplicative.toAdd ((SmoothPoincare.Master3.twoSheetCharacter hp h) g) = 1 ↔ hp.monodromy g u ≠ u
'SmoothPoincare.Master3.twoSheetCharacter_nonzero_iff_moves' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.twoSheetCharacter_eq_iff_same_fixed.{u_1, u_2, u_3} {X : Type u_1} {E : Type u_2} {F : Type u_3}
  [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace F] {p : E → X} {q : F → X} (hp : IsCoveringMap p)
  (hq : IsCoveringMap q) {x : X} (hpTwo : Nat.card ↑(p ⁻¹' {x}) = 2) (hqTwo : Nat.card ↑(q ⁻¹' {x}) = 2)
  (u : ↑(p ⁻¹' {x})) (v : ↑(q ⁻¹' {x})) (g : FundamentalGroup X x) :
  (SmoothPoincare.Master3.twoSheetCharacter hp hpTwo) g = (SmoothPoincare.Master3.twoSheetCharacter hq hqTwo) g ↔
    (hp.monodromy g u = u ↔ hq.monodromy g v = v)
'SmoothPoincare.Master3.twoSheetCharacter_eq_iff_same_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.exists_pointedSpinCoverHomeomorph_iff_meridian_moves.{u_1, u_2, u_3} {X : Type u_1}
  {E : Type u_2} {F : Type u_3} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace F] [PathConnectedSpace E]
  [LocallyPathConnectedSpace E] [PathConnectedSpace F] [LocallyPathConnectedSpace F] {p : E → X} {q : F → X}
  (hp : IsCoveringMap p) (hq : IsCoveringMap q) {x : X} (hpTwo : Nat.card ↑(p ⁻¹' {x}) = 2)
  (hqTwo : Nat.card ↑(q ⁻¹' {x}) = 2) (u : ↑(p ⁻¹' {x})) (v : ↑(q ⁻¹' {x})) (vertical moving : FundamentalGroup X x)
  (hExt : ∀ (χ ψ : SmoothPoincare.Master3.SpinCharacter X x), χ vertical = ψ vertical → χ moving = ψ moving → χ = ψ)
  (hpVertical : hp.monodromy vertical u ≠ u) (hqVertical : hq.monodromy vertical v ≠ v)
  (hqMoving : hq.monodromy moving v ≠ v) : (∃ H, H ↑u = ↑v ∧ q ∘ ⇑H = p) ↔ hp.monodromy moving u ≠ u
'SmoothPoincare.Master3.exists_pointedSpinCoverHomeomorph_iff_meridian_moves' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.exists_pointedBoundarySpinHomeomorph_iff_framedMeridian_moves.{u_2} {E : Type u_2}
  [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E]
  {P : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} (hP : IsCoveringMap P)
  (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (hTwo : Nat.card ↑(P ⁻¹' {((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}) = 2)
  (u : ↑(P ⁻¹' {((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}))
  (hVertical : hP.monodromy (SmoothPoincare.Master3.Cap.verticalClass p) u ≠ u) :
  (∃ H, H ↑u = ((1, p), 1) ∧ SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H = P) ↔
    hP.monodromy ⟦SmoothPoincare.Master3.Cap.framedMeridian p⟧ u ≠ u
'SmoothPoincare.Master3.Cap.exists_pointedBoundarySpinHomeomorph_iff_framedMeridian_moves' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.exists_boundarySpinHomeomorph_iff_framedMeridian_moves.{u_2} {E : Type u_2}
  [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E]
  {P : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} (hP : IsCoveringMap P)
  (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (hTwo : Nat.card ↑(P ⁻¹' {((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}) = 2)
  (u : ↑(P ⁻¹' {((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}))
  (hVertical : hP.monodromy (SmoothPoincare.Master3.Cap.verticalClass p) u ≠ u) :
  (∃ H, SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H = P) ↔
    hP.monodromy ⟦SmoothPoincare.Master3.Cap.framedMeridian p⟧ u ≠ u
'SmoothPoincare.Master3.Cap.exists_boundarySpinHomeomorph_iff_framedMeridian_moves' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.capVerticalClass (b : SmoothPoincare.Master3.Cap.Body) :
  FundamentalGroup (SmoothPoincare.Master3.Cap.Body × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
    (b, SmoothPoincare.Master3.SpinFour.rotationProjection 1)
'SmoothPoincare.Master3.Cap.capVerticalClass' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.projection_capVertical_moves (b : SmoothPoincare.Master3.Cap.Body) :
  SmoothPoincare.Master3.Cap.projection_covering.monodromy (SmoothPoincare.Master3.Cap.capVerticalClass b) ⟨(b, 1), ⋯⟩ ≠
    ⟨(b, 1), ⋯⟩
'SmoothPoincare.Master3.Cap.projection_capVertical_moves' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.exists_pointedCapSpinHomeomorph.{u_2} {E : Type u_2} [TopologicalSpace E]
  [PathConnectedSpace E] [LocallyPathConnectedSpace E]
  {P : E → SmoothPoincare.Master3.Cap.Body × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} (hP : IsCoveringMap P)
  (b : SmoothPoincare.Master3.Cap.Body)
  (hTwo : Nat.card ↑(P ⁻¹' {(b, SmoothPoincare.Master3.SpinFour.rotationProjection 1)}) = 2)
  (u : ↑(P ⁻¹' {(b, SmoothPoincare.Master3.SpinFour.rotationProjection 1)}))
  (hVertical : hP.monodromy (SmoothPoincare.Master3.Cap.capVerticalClass b) u ≠ u) :
  ∃ H, H ↑u = (b, 1) ∧ SmoothPoincare.Master3.Cap.projection ∘ ⇑H = P
'SmoothPoincare.Master3.Cap.exists_pointedCapSpinHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[TubeRadialComparison.lean](../../SmoothPoincare/Master3/TubeRadialComparison.lean) · SHA-256 prefix `ec3ef44c303ab6cd`

<details>
<summary>9 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.CircleTube.radialFrameSection
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) (r : ↑unitInterval) :
  C(Circle, SmoothPoincare.Master3.PositiveFrame V)
'SmoothPoincare.Master3.CircleTube.radialFrameSection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFrameSection_apply
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) (r : ↑unitInterval) (z : Circle) :
  (SmoothPoincare.Master3.CircleTube.radialFrameSection frame r) z = frame (z, r)
'SmoothPoincare.Master3.CircleTube.radialFrameSection_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFrameLoop {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) (r : ↑unitInterval) :
  Path (frame (1, r)) (frame (1, r))
'SmoothPoincare.Master3.CircleTube.radialFrameLoop' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFrameLoop_apply
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) (r t : ↑unitInterval) :
  (SmoothPoincare.Master3.CircleTube.radialFrameLoop frame r) t = frame (Circle.exp (2 * Real.pi * ↑t), r)
'SmoothPoincare.Master3.CircleTube.radialFrameLoop_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFrameLoop_eq_map_section
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) (r : ↑unitInterval) :
  SmoothPoincare.Master3.CircleTube.radialFrameLoop frame r = SmoothPoincare.Master3.normalTurnCirclePath.map ⋯
'SmoothPoincare.Master3.CircleTube.radialFrameLoop_eq_map_section' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFramePath {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) : Path (frame (1, 0)) (frame (1, 1))
'SmoothPoincare.Master3.CircleTube.radialFramePath' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFramePath_apply
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) (t : ↑unitInterval) :
  (SmoothPoincare.Master3.CircleTube.radialFramePath frame) t = frame (1, t)
'SmoothPoincare.Master3.CircleTube.radialFramePath_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFrameLoop_homotopic
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) :
  ((SmoothPoincare.Master3.CircleTube.radialFrameLoop frame 0).trans
        (SmoothPoincare.Master3.CircleTube.radialFramePath frame)).Homotopic
    ((SmoothPoincare.Master3.CircleTube.radialFramePath frame).trans
      (SmoothPoincare.Master3.CircleTube.radialFrameLoop frame 1))
'SmoothPoincare.Master3.CircleTube.radialFrameLoop_homotopic' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.radialFrameLoop_monodromyBit
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (frame : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame V)) (s : SmoothPoincare.Master3.SpinLift V) :
  s.monodromyBit (frame (1, 0))
      (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.CircleTube.radialFrameLoop frame 0⟧) =
    s.monodromyBit (frame (1, 1))
      (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.CircleTube.radialFrameLoop frame 1⟧)
'SmoothPoincare.Master3.CircleTube.radialFrameLoop_monodromyBit' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[MarkedTurnTransport.lean](../../SmoothPoincare/Master3/MarkedTurnTransport.lean) · SHA-256 prefix `2dba09e7a2c8b405`

<details>
<summary>9 checked declarations with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.PositiveFrame.columns_injective
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} :
  Function.Injective SmoothPoincare.Master3.PositiveFrame.columns
'SmoothPoincare.Master3.PositiveFrame.columns_injective' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.derivativeFrameMap
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (s' : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (F : s.Total ≃ₜ s'.Total)
  (hF :
    ∀ (u : s.Total) (i : Fin 4),
      (s'.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((s.projection u).columns i)) :
  C(SmoothPoincare.Master3.PositiveFrame V, SmoothPoincare.Master3.PositiveFrame W)
'SmoothPoincare.Master3.SpinLift.derivativeFrameMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.derivativeFrameMap_columns
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (s' : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (F : s.Total ≃ₜ s'.Total)
  (hF :
    ∀ (u : s.Total) (i : Fin 4),
      (s'.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((s.projection u).columns i))
  (a : SmoothPoincare.Master3.PositiveFrame V) (i : Fin 4) :
  ((s.derivativeFrameMap s' f F hF) a).columns i =
    tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      (⇑f) (a.columns i)
'SmoothPoincare.Master3.SpinLift.derivativeFrameMap_columns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.derivativeFrameMap_point
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (s' : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (F : s.Total ≃ₜ s'.Total)
  (hF :
    ∀ (u : s.Total) (i : Fin 4),
      (s'.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((s.projection u).columns i))
  (a : SmoothPoincare.Master3.PositiveFrame V) : ((s.derivativeFrameMap s' f F hF) a).point = f a.point
'SmoothPoincare.Master3.SpinLift.derivativeFrameMap_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.derivativeFrameMap_intertwines
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (s' : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (F : s.Total ≃ₜ s'.Total)
  (hF :
    ∀ (u : s.Total) (i : Fin 4),
      (s'.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((s.projection u).columns i))
  (u : s.Total) : s'.projection (F u) = (s.derivativeFrameMap s' f F hF) (s.projection u)
'SmoothPoincare.Master3.SpinLift.derivativeFrameMap_intertwines' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.derivativeFrameMap_injective
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (s' : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (F : s.Total ≃ₜ s'.Total)
  (hF :
    ∀ (u : s.Total) (i : Fin 4),
      (s'.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((s.projection u).columns i)) :
  Function.Injective ⇑(s.derivativeFrameMap s' f F hF)
'SmoothPoincare.Master3.SpinLift.derivativeFrameMap_injective' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.monodromyBit_map_of_coverHomeomorph
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (s' : SmoothPoincare.Master3.SpinLift W)
  (d : C(SmoothPoincare.Master3.PositiveFrame V, SmoothPoincare.Master3.PositiveFrame W)) (hd : Function.Injective ⇑d)
  (F : s.Total ≃ₜ s'.Total) (hF : ∀ (u : s.Total), s'.projection (F u) = d (s.projection u))
  {a : SmoothPoincare.Master3.PositiveFrame V} (γ : Path a a) :
  s'.monodromyBit (d a) (FundamentalGroup.fromPath ⟦γ.map ⋯⟧) = s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧)
'SmoothPoincare.Master3.SpinLift.monodromyBit_map_of_coverHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.monodromyBit_derivativeFrameMap
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (s' : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (F : s.Total ≃ₜ s'.Total)
  (hF :
    ∀ (u : s.Total) (i : Fin 4),
      (s'.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((s.projection u).columns i))
  {a : SmoothPoincare.Master3.PositiveFrame V} (γ : Path a a) :
  have d := s.derivativeFrameMap s' f F hF;
  s'.monodromyBit (d a) (FundamentalGroup.fromPath ⟦γ.map ⋯⟧) = s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧)
'SmoothPoincare.Master3.SpinLift.monodromyBit_derivativeFrameMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCase.Equivalent.exists_derivative_monodromy {A B : SmoothPoincare.Master3.SpinCase}
  (h : A.Equivalent B) :
  ∃ f d,
    f.preservesOrientation A.host.orientation B.host.orientation ∧
      (∀ (c : C(Circle, A.host.Carrier)),
          A.marksCircle c ↔ B.marksCircle ({ toFun := ⇑f, continuous_toFun := ⋯ }.comp c)) ∧
        (∀ (a : SmoothPoincare.Master3.PositiveFrame A.host) (i : Fin 4),
            (d a).columns i =
              tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
                (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) (a.columns i)) ∧
          ∀ (a : SmoothPoincare.Master3.PositiveFrame A.host) (γ : Path a a),
            B.spin.monodromyBit (d a) (FundamentalGroup.fromPath ⟦γ.map ⋯⟧) =
              A.spin.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧)
'SmoothPoincare.Master3.SpinCase.Equivalent.exists_derivative_monodromy' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

[HostBoundaryComparison.lean](../../SmoothPoincare/Master3/HostBoundaryComparison.lean) · SHA-256 prefix `e57a6765dcab01c6`

<details>
<summary>1 checked declaration with hypotheses and axioms</summary>

```text
SmoothPoincare.Master3.Cap.exists_boundarySpinHomeomorph_iff_hostMeridianBit.{u_1}
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} {E : Type u_1} [TopologicalSpace E]
  [PathConnectedSpace E] [LocallyPathConnectedSpace E] (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V))
  {P : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} (hP : IsCoveringMap P)
  (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (hTwo : Nat.card ↑(P ⁻¹' {((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}) = 2) (G : C(E, s.Total))
  (hG : ∀ (e : E), s.projection (G e) = f (P e))
  (hInj : Set.InjOn (⇑G) (P ⁻¹' {((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}))
  (hVertical :
    (((Path.refl (1, p)).prod SmoothPoincare.Master3.SpinFour.fullTurn).map ⋯).Homotopic
      (SmoothPoincare.Master3.normalFrameTurn (f ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)))) :
  (∃ H, SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H = P) ↔
    s.monodromyBit (f ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1))
        (FundamentalGroup.fromPath ⟦(SmoothPoincare.Master3.Cap.framedMeridian p).map ⋯⟧) =
      1
'SmoothPoincare.Master3.Cap.exists_boundarySpinHomeomorph_iff_hostMeridianBit' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## F3-M3 · Closing a chosen circle tube

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. F3-E02 is an activated geometric implementation packet under the conventions fixed at M1 and M2. Input checkout `0903a26a6b0e7270d7cc511ba0aae1714cec3503`, §3 manuscript SHA-256 `078c0232dd509cd5ae371882c5fbd220ab933027ebb140738e2b87cf7c332629`, Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`. The selected lead settings were retained. Independent lead serving telemetry is unavailable. Bounded geometry and covering-space packets ran with `gpt-6.2-sol` at ultra effort. [Derivation and primary references](../notes/F3_E02_CHOSEN_CIRCLE_CLOSING.md) · [Blueprint §3](../../blueprint-3/src/cases.tex) · [Full declaration audit](handoffs/F3_E02_M3_PUBLIC_AUDIT.md)

### Exterior and collar

The input is a smooth open product tube about a circle in the specified weight orbit. Its reference frame is positive and its four columns are required to equal the actual derivative in the period-one angle coordinates. In that tube the exterior is the complement of the open unit normal bundle. It is compact. A regular defining function yields smooth four-dimensional half-space charts, with boundary exactly the unit rim. The collar in the host is the smooth map `(z,y,u) ↦ e(z,(1+u)y)`. It is a closed embedding. On a single intrinsic half-space atlas the half-open collar is a diffeomorphism onto its rim neighborhood. Its radial inverse is smooth on the full closed annulus.

### Attaching derivative and spin test

The two actual smooth attachers on the rim are obtained by normal reflection and optional full normal rotation. The frame map first resolves a cap quaternion vector into disk and sphere velocities, converts disk velocity to radial and angular speeds, differentiates the attaching map including its angular shear, and applies the given tube derivative. The north-meridian family joins the native core to the rim up to the displayed positive change of basis. For either label and any supplied spin lift, Lean identifies its actual boundary pullback with the bounding cap restriction exactly when the native core bit plus the label is one. The isomorphism is over every positive linear boundary frame. Its orthonormal restriction is the M2 cap comparison. Transport along Gram–Schmidt gives the linear-frame comparison over the identity of the whole boundary frame space.

### Smooth closing and belt

The smooth boundaryless atlas is on the compact Hausdorff adjunction space itself. It uses the strict exterior and a radius-two disk times the sphere. Their transition and inverse are smooth in the product collars. The orientation agrees with the given host on the exterior at every point. The centre sphere is smoothly embedded, and its range is the unparametrized belt. To package a `BeltPair` on a forward closing, `closingBeltPair` still requires a witness of homotopy equivalence to the standard four-sphere.

### Fundamental group

For every boundary homeomorphism, every overlap radius `1+t` with `0<t<1`, and every unit normal, the checked based isomorphism identifies the closing group with the host group at the actual push-off, modulo its singleton normal closure. The proof uses the two geometric van Kampen covers and identifies the generator by radial transport to the marked core. This gives simple connectivity for the chosen spin case.

### Euler characteristic

For every boundary homeomorphism the Mayer–Vietoris calculations on these two actual fillings give rational Euler characteristic of the closing equal to that of the host plus two. The host field `eulerChar_zero` thus gives two. Neither this proof nor the group calculation takes a surgery formula as a hypothesis.

### Independence and inverse laws

For tube charts aligned on the open radius-two margin, an oriented ambient diffeomorphism carries the constructed closing orientation and the whole belt image to their counterparts. The given lift above its derivative preserves all native columns and the selected framing label. A homotopy-sphere witness on one closing transports to the other. Changing the chart by the forward full turn for the old turned label or inverse full turn for the old reference label flips the bit and preserves the selected closing by a belt-carrying diffeomorphism. In the fixed product frame coordinates a connected, locally path-connected two-sheeted rim cover extends over the tube and retains its vertical exchange. Restriction induces an isomorphism on fundamental groups and mod-two characters from the tube to the rim. For connected, locally path-connected total spaces with preconnected rim restriction, an isomorphism on the rim extends uniquely to a homeomorphism over all tube frames.

*Host return.* Cutting out the new open belt neighborhood recovers the original exterior. Reattaching the original tube gives a map agreeing with its inclusion on both pieces. Pull its smooth structure, orientation, specified spin cover and full weight orbit through that map. The resulting actual host satisfies `SpinCase.Equivalent` over the derivative of this same diffeomorphism, and the reattached core represents its orbit.

*Sphere-pair return.* Start separately from any `BeltPair` with a chosen smooth product disk chart whose centre has exactly the marked image. Reverse-fill its exterior by the circle tube, remove that open tube and undo its boundary label. The return agrees with the original exterior and disk maps. For the resulting smooth structure pulled back by the reassembly, Lean proves `BeltPair.Equivalent` to the given pair with the full centre image.

**Remaining mathematical obligations.** The [derivation](../notes/F3_E02_CHOSEN_CIRCLE_CLOSING.md) gives the classical integral homology and Whitehead argument for recognition. Lean still needs to produce the homotopy-equivalence field from the geometric results, construct the reverse spin host intrinsically from arbitrary sphere-pair data, glue the specified covers on the intrinsic positive frames, and prove descent for arbitrary smooth representative and tubular choices. The latter requires relative isotopy alignment and smooth extension over the circle handlebody. The two inverse laws on the marked quotient types depend on those steps. The chosen returns above use fixed coordinates and transported structures.

### Public import and blueprint audit

From `formalization/`, `lake build` passed (13,168 jobs). The public import accepted `#check`, `#print` and `#print axioms` for 382 declarations in 27 new modules. Lean reported `[propext, Classical.choice, Quot.sound]` for 381 declarations and an empty axiom list for one. The M1/M2 public replay also matched all 237 previously registered axiom lists. Two additional public examples instantiated the chosen returns at the exact host and belt quotient types. The seven-page blueprint PDF, HTML and dependency graph were rebuilt. All 24 new declaration links and all five new graph nodes resolved. [Each elaborated type, axiom list and source checksum](handoffs/F3_E02_M3_PUBLIC_AUDIT.md)
