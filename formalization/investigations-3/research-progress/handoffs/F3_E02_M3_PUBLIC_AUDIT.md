# Public declaration audit for the chosen circle closing

4 December 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex. This is the frozen F3-M3 return for the [owning register](../REGISTER.md#f3-m3--closing-a-chosen-circle-tube). Input checkout `0903a26a6b0e7270d7cc511ba0aae1714cec3503`, manuscript §3 SHA-256 `078c0232dd509cd5ae371882c5fbd220ab933027ebb140738e2b87cf7c332629`, Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`. The selected lead settings were retained. Independent serving telemetry is unavailable. Bounded proof packets used `gpt-6.2-sol` at ultra effort. [Geometric argument and evidence scope](../../notes/F3_E02_CHOSEN_CIRCLE_CLOSING.md)

## Public import, bodies and axioms

From `formalization/`, `lake build` passed (13,168 jobs). A fresh `lake env lean --stdin` loaded only `import SmoothPoincare` and accepted `#check`, `#print` and `#print axioms` for each of the 382 public declarations listed below. The inventory comes from the compiled declaration indices of the 27 new modules, excluding private and local helpers. The blocks preserve the printed types and individual axiom lists. The source links and checksums identify the bodies. The public replay of the 237 M1/M2 declarations matched their registered axiom lists.

| Declarations | Axiom output |
| ---: | --- |
| 381 | `depends on axioms: [propext, Classical.choice, Quot.sound]` |
| 1 | `does not depend on any axioms` |

The compilation log for the declaration replay had SHA-256 `1db08e96bbe7cc289d12ff420fbec8d00aa3a9512e3a3666592968aec0c7f012`. The corresponding generated Lean input had SHA-256 `8d7e585be2027812dab0fb69e34736a5ced3bcbd2ebbe954ba38d526b05f0d7c`. Each declaration was replayed in the following form.

```lean
import SmoothPoincare
#check SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing_eulerChar
#print SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing_eulerChar
#print axioms SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing_eulerChar
```

## AttachingCapReference

[AttachingCapReference.lean](../../../SmoothPoincare/Master3/AttachingCapReference.lean) · SHA-256 `848a2bc67ebc0561c809059d000979059d8547b6ddf55fa44749f90eb0ebd2dd`

<details>
<summary>13 public declarations</summary>

```text
SmoothPoincare.Master3.Cap.quaternionFrameCoordinates : Quaternion ℝ ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 4)
'SmoothPoincare.Master3.Cap.quaternionFrameCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.polarCoefficients (b : SmoothPoincare.Master3.Cap.Boundary) :
  Quaternion ℝ →ₗ[ℝ] ℝ × EuclideanSpace ℝ (Fin 3)
'SmoothPoincare.Master3.Cap.polarCoefficients' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.polarCoefficients_apply (b : SmoothPoincare.Master3.Cap.Boundary) (q : Quaternion ℝ) :
  have v := (SmoothPoincare.Master3.Cap.frameCoordinates b.2).symm q;
  have d := ↑b.1⁻¹ * v.1;
  (SmoothPoincare.Master3.Cap.polarCoefficients b) q = ((2 * Real.pi)⁻¹ * d.im, d.re • ↑b.2 + ↑v.2)
'SmoothPoincare.Master3.Cap.polarCoefficients_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.polarCoefficients_reconstruct (t : ℝ) (y : ↑DifferentialGeometry.Topology.SphereTwo)
  (q : Quaternion ℝ) :
  have z := Circle.exp (2 * Real.pi * t);
  have v := (SmoothPoincare.Master3.Cap.frameCoordinates y).symm q;
  have d := ↑z⁻¹ * v.1;
  (fderiv ℝ SmoothPoincare.Master3.Cap.diskCollarInAngle (t, 0))
        (((SmoothPoincare.Master3.Cap.polarCoefficients (z, y)) q).1, d.re) =
      v.1 ∧
    (fderiv ℝ (fun a => (1 + a.1) • a.2) (0, ↑y)) (d.re, ↑v.2) =
      ((SmoothPoincare.Master3.Cap.polarCoefficients (z, y)) q).2
'SmoothPoincare.Master3.Cap.polarCoefficients_reconstruct' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.roundToAxial :
  (ℝ × EuclideanSpace ℝ (Fin 3)) ≃ₗ[ℝ] SmoothPoincare.Master3.CircleTube.AngleCoordinates
'SmoothPoincare.Master3.Cap.roundToAxial' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.capReferenceFrameSection {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame A.host)
'SmoothPoincare.Master3.Cap.capReferenceFrameSection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.capReferenceFrameSection_point {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (b : SmoothPoincare.Master3.Cap.Boundary) :
  ((SmoothPoincare.Master3.Cap.capReferenceFrameSection T turned) b).point =
    T.param
      (((SmoothPoincare.Master3.Cap.attachingDiffeomorph turned) b).1,
        ↑((SmoothPoincare.Master3.Cap.attachingDiffeomorph turned) b).2)
'SmoothPoincare.Master3.Cap.capReferenceFrameSection_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.capReferenceFrameSection_mfderiv {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (t : ℝ)
  (y : ↑DifferentialGeometry.Topology.SphereTwo) (q : Quaternion ℝ) :
  have z := Circle.exp (2 * Real.pi * t);
  have x := (t, SmoothPoincare.Master3.Cap.normalCoordinates ↑y);
  (mfderiv% (T.axialAttachingParam turned) x)
      (SmoothPoincare.Master3.Cap.roundToAxial ((SmoothPoincare.Master3.Cap.polarCoefficients (z, y)) q)) =
    (SmoothPoincare.Master3.frameReference ((SmoothPoincare.Master3.Cap.capReferenceFrameSection T turned) (z, y)))
      (SmoothPoincare.Master3.Cap.quaternionFrameCoordinates q)
'SmoothPoincare.Master3.Cap.capReferenceFrameSection_mfderiv' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingFrameMap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
    SmoothPoincare.Master3.PositiveFrame A.host)
'SmoothPoincare.Master3.Cap.attachingFrameMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingFrameMap_vertical {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  ((Path.refl (1, p)).prod SmoothPoincare.Master3.SpinFour.fullTurn).map ⋯ =
    SmoothPoincare.Master3.normalFrameTurn
      ((SmoothPoincare.Master3.Cap.attachingFrameMap T turned)
        ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1))
'SmoothPoincare.Master3.Cap.attachingFrameMap_vertical' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingFrameMap_northMeridian {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (t : ↑unitInterval) :
  (SmoothPoincare.Master3.Cap.attachingFrameMap T turned)
      ((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t) =
    (SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned) (SmoothPoincare.Master3.normalTurnCirclePath t, 1)
'SmoothPoincare.Master3.Cap.attachingFrameMap_northMeridian' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingSpin_matchesCap_iff {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool) :
  (∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s
            (SmoothPoincare.Master3.Cap.attachingFrameMap T turned))) ↔
    (T.framedCore.monodromyBit s + if turned = true then 1 else 0) = 1
'SmoothPoincare.Master3.Cap.attachingSpin_matchesCap_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.existsUnique_matchingAttachingLabel {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) :
  ∃! turned,
    ∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s
            (SmoothPoincare.Master3.Cap.attachingFrameMap T turned))
'SmoothPoincare.Master3.Cap.existsUnique_matchingAttachingLabel' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## AttachingLinearFrames

[AttachingLinearFrames.lean](../../../SmoothPoincare/Master3/AttachingLinearFrames.lean) · SHA-256 `43a16cc444f55d749f4f261e9df0875af4b95c1c53b8ce0e04b03c22ed999369`

<details>
<summary>32 public declarations</summary>

```text
SmoothPoincare.Master3.Cap.attachingLinearFrameMap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  C(SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap,
    SmoothPoincare.Master3.PositiveFrame A.host)
'SmoothPoincare.Master3.Cap.attachingLinearFrameMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingLinearFrameMap_point {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (b : SmoothPoincare.Master3.Cap.Boundary)
  (L : SmoothPoincare.Master3.PositiveFrameMap) :
  ((SmoothPoincare.Master3.Cap.attachingLinearFrameMap T turned) (b, L)).point =
    ((SmoothPoincare.Master3.Cap.capReferenceFrameSection T turned) b).point
'SmoothPoincare.Master3.Cap.attachingLinearFrameMap_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingLinearFrameMap_mfderiv {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (t : ℝ)
  (y : ↑DifferentialGeometry.Topology.SphereTwo) (L : SmoothPoincare.Master3.PositiveFrameMap)
  (v : EuclideanSpace ℝ (Fin 4)) :
  have b := (Circle.exp (2 * Real.pi * t), y);
  have x := (t, SmoothPoincare.Master3.Cap.normalCoordinates ↑y);
  (mfderiv% (T.axialAttachingParam turned) x)
      (SmoothPoincare.Master3.Cap.roundToAxial
        ((SmoothPoincare.Master3.Cap.polarCoefficients b)
          (SmoothPoincare.Master3.Cap.quaternionFrameCoordinates.symm (↑L v)))) =
    (SmoothPoincare.Master3.frameReference ((SmoothPoincare.Master3.Cap.attachingLinearFrameMap T turned) (b, L))) v
'SmoothPoincare.Master3.Cap.attachingLinearFrameMap_mfderiv' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingLinearFrameMap_basis {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (t : ℝ)
  (y : ↑DifferentialGeometry.Topology.SphereTwo) (L : SmoothPoincare.Master3.PositiveFrameMap) (i : Fin 4) :
  have b := (Circle.exp (2 * Real.pi * t), y);
  have x := (t, SmoothPoincare.Master3.Cap.normalCoordinates ↑y);
  have e := EuclideanSpace.basisFun (Fin 4) ℝ;
  (mfderiv% (T.axialAttachingParam turned) x)
      (SmoothPoincare.Master3.Cap.roundToAxial
        ((SmoothPoincare.Master3.Cap.polarCoefficients b)
          (SmoothPoincare.Master3.Cap.quaternionFrameCoordinates.symm (↑L (e i))))) =
    ((SmoothPoincare.Master3.Cap.attachingLinearFrameMap T turned) (b, L)).basis i
'SmoothPoincare.Master3.Cap.attachingLinearFrameMap_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryFrameInclusion :
  C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
    SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap)
'SmoothPoincare.Master3.Cap.boundaryFrameInclusion' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingLinearFrameMap_comp_inclusion {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  (SmoothPoincare.Master3.Cap.attachingLinearFrameMap T turned).comp SmoothPoincare.Master3.Cap.boundaryFrameInclusion =
    SmoothPoincare.Master3.Cap.attachingFrameMap T turned
'SmoothPoincare.Master3.Cap.attachingLinearFrameMap_comp_inclusion' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameRotation :
  C(SmoothPoincare.Master3.PositiveFrameMap, ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.Cap.frameRotation' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.inCoordinates_frameRotation (L : SmoothPoincare.Master3.PositiveFrameMap) :
  SmoothPoincare.Master3.SpinFour.inCoordinates (SmoothPoincare.Master3.Cap.frameRotation L) =
    SmoothPoincare.Master3.positiveFrameReduction (1, L)
'SmoothPoincare.Master3.Cap.inCoordinates_frameRotation' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameRotation_inCoordinates (g : ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  SmoothPoincare.Master3.Cap.frameRotation (SmoothPoincare.Master3.SpinFour.inCoordinates g) = g
'SmoothPoincare.Master3.Cap.frameRotation_inCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryFrameRetraction :
  C(SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap,
    SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.Cap.boundaryFrameRetraction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryFrameRetraction_inclusion
  (q : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  SmoothPoincare.Master3.Cap.boundaryFrameRetraction (SmoothPoincare.Master3.Cap.boundaryFrameInclusion q) = q
'SmoothPoincare.Master3.Cap.boundaryFrameRetraction_inclusion' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryFrameReduction :
  (ContinuousMap.id (SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap)).Homotopy
    (SmoothPoincare.Master3.Cap.boundaryFrameInclusion.comp SmoothPoincare.Master3.Cap.boundaryFrameRetraction)
'SmoothPoincare.Master3.Cap.boundaryFrameReduction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryFrameReduction_fixed (t : ↑unitInterval)
  (q : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  SmoothPoincare.Master3.Cap.boundaryFrameReduction (t, SmoothPoincare.Master3.Cap.boundaryFrameInclusion q) =
    SmoothPoincare.Master3.Cap.boundaryFrameInclusion q
'SmoothPoincare.Master3.Cap.boundaryFrameReduction_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.LinearBoundarySpinTotal : Type
'SmoothPoincare.Master3.Cap.LinearBoundarySpinTotal' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBoundarySpinProjection :
  C(SmoothPoincare.Master3.Cap.LinearBoundarySpinTotal,
    SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap)
'SmoothPoincare.Master3.Cap.linearBoundarySpinProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBoundarySpinProjection_covering :
  IsCoveringMap ⇑SmoothPoincare.Master3.Cap.linearBoundarySpinProjection
'SmoothPoincare.Master3.Cap.linearBoundarySpinProjection_covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBoundarySpinProjection_twoSheets
  (b : SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap) :
  Nat.card ↑(⇑SmoothPoincare.Master3.Cap.linearBoundarySpinProjection ⁻¹' {b}) = 2
'SmoothPoincare.Master3.Cap.linearBoundarySpinProjection_twoSheets' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.bodyFrameRetraction :
  C(SmoothPoincare.Master3.Cap.Body × SmoothPoincare.Master3.PositiveFrameMap,
    SmoothPoincare.Master3.Cap.Body × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.Cap.bodyFrameRetraction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.LinearBodySpinTotal : Type
'SmoothPoincare.Master3.Cap.LinearBodySpinTotal' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBodySpinProjection :
  C(SmoothPoincare.Master3.Cap.LinearBodySpinTotal,
    SmoothPoincare.Master3.Cap.Body × SmoothPoincare.Master3.PositiveFrameMap)
'SmoothPoincare.Master3.Cap.linearBodySpinProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBodySpinProjection_covering :
  IsCoveringMap ⇑SmoothPoincare.Master3.Cap.linearBodySpinProjection
'SmoothPoincare.Master3.Cap.linearBodySpinProjection_covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBodySpinProjection_twoSheets
  (w : SmoothPoincare.Master3.Cap.Body × SmoothPoincare.Master3.PositiveFrameMap) :
  Nat.card ↑(⇑SmoothPoincare.Master3.Cap.linearBodySpinProjection ⁻¹' {w}) = 2
'SmoothPoincare.Master3.Cap.linearBodySpinProjection_twoSheets' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBodyFrameInclusion :
  C(SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap,
    SmoothPoincare.Master3.Cap.Body × SmoothPoincare.Master3.PositiveFrameMap)
'SmoothPoincare.Master3.Cap.linearBodyFrameInclusion' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBoundarySpinRestriction :
  SmoothPoincare.Master3.Cap.LinearBoundarySpinTotal ≃ₜ
    SmoothPoincare.Master3.CoverPullback.GraphCover ⇑SmoothPoincare.Master3.Cap.linearBodySpinProjection
      ⇑SmoothPoincare.Master3.Cap.linearBodyFrameInclusion
'SmoothPoincare.Master3.Cap.linearBoundarySpinRestriction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearBoundarySpinRestriction_commutes
  (w : SmoothPoincare.Master3.Cap.LinearBoundarySpinTotal) :
  SmoothPoincare.Master3.Cap.linearBodySpinProjection
      (↑(SmoothPoincare.Master3.Cap.linearBoundarySpinRestriction w)).2 =
    SmoothPoincare.Master3.Cap.linearBodyFrameInclusion (SmoothPoincare.Master3.Cap.linearBoundarySpinProjection w)
'SmoothPoincare.Master3.Cap.linearBoundarySpinRestriction_commutes' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.LinearHostSpinPullback {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool) :
  Type
'SmoothPoincare.Master3.Cap.LinearHostSpinPullback' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearHostSpinProjection {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool) :
  C(SmoothPoincare.Master3.Cap.LinearHostSpinPullback T s turned,
    SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap)
'SmoothPoincare.Master3.Cap.linearHostSpinProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearHostSpinProjection_covering {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool) :
  IsCoveringMap ⇑(SmoothPoincare.Master3.Cap.linearHostSpinProjection T s turned)
'SmoothPoincare.Master3.Cap.linearHostSpinProjection_covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.linearHostSpinProjection_twoSheets {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool)
  (b : SmoothPoincare.Master3.Cap.Boundary × SmoothPoincare.Master3.PositiveFrameMap) :
  Nat.card ↑(⇑(SmoothPoincare.Master3.Cap.linearHostSpinProjection T s turned) ⁻¹' {b}) = 2
'SmoothPoincare.Master3.Cap.linearHostSpinProjection_twoSheets' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingLinearSpin_matchesCap_iff_orthogonal {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool) :
  (∃ H,
      ⇑SmoothPoincare.Master3.Cap.linearBoundarySpinProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.linearHostSpinProjection T s turned)) ↔
    ∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s
            (SmoothPoincare.Master3.Cap.attachingFrameMap T turned))
'SmoothPoincare.Master3.Cap.attachingLinearSpin_matchesCap_iff_orthogonal' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingLinearSpin_matchesCap_iff {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool) :
  (∃ H,
      ⇑SmoothPoincare.Master3.Cap.linearBoundarySpinProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.linearHostSpinProjection T s turned)) ↔
    (T.framedCore.monodromyBit s + if turned = true then 1 else 0) = 1
'SmoothPoincare.Master3.Cap.attachingLinearSpin_matchesCap_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.existsUnique_matchingLinearAttachingLabel {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) :
  ∃! turned,
    ∃ H,
      ⇑SmoothPoincare.Master3.Cap.linearBoundarySpinProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.linearHostSpinProjection T s turned)
'SmoothPoincare.Master3.Cap.existsUnique_matchingLinearAttachingLabel' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## AttachingSpinFrames

[AttachingSpinFrames.lean](../../../SmoothPoincare/Master3/AttachingSpinFrames.lean) · SHA-256 `33829a5fc23435f8367a5d7aaf556aa399844bbea57012ceffc54bcc6390f661`

<details>
<summary>41 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame A.host)
'SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (z : Circle) (r : ↑unitInterval) :
  T.nativeRadialFrames (z, r) = T.frame (z, ↑r • ↑SmoothPoincare.Master3.Cap.north)
'SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames_zero {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (z : Circle) : T.nativeRadialFrames (z, 0) = T.frame (z, 0)
'SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames_zero' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames_one {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (z : Circle) :
  T.nativeRadialFrames (z, 1) = T.frame (z, ↑SmoothPoincare.Master3.Cap.north)
'SmoothPoincare.Master3.CircleExterior.Chart.nativeRadialFrames_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.framedCore {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : SmoothPoincare.Master3.FramedWeightLoop A
'SmoothPoincare.Master3.CircleExterior.Chart.framedCore' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame A.host)
'SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_false {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : T.attachingRadialFrames false = T.nativeRadialFrames
'SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_false' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_true_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (z : Circle) (r : ↑unitInterval) :
  (T.attachingRadialFrames true) (z, r) =
    SmoothPoincare.Master3.PositiveFrame.normalRotate z (T.nativeRadialFrames (z, r))
'SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_true_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_base {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (r : ↑unitInterval) :
  (T.attachingRadialFrames true) (1, r) = T.nativeRadialFrames (1, r)
'SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_base' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_turn_loop {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (r : ↑unitInterval) :
  (SmoothPoincare.Master3.CircleTube.radialFrameLoop (T.attachingRadialFrames true) r).cast ⋯ ⋯ =
    SmoothPoincare.Master3.turnFrameLoop (SmoothPoincare.Master3.CircleTube.radialFrameLoop T.nativeRadialFrames r)
'SmoothPoincare.Master3.CircleExterior.Chart.attachingRadialFrames_turn_loop' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.axialToRound :
  SmoothPoincare.Master3.CircleTube.AngleCoordinates ≃L[ℝ] ℝ × SmoothPoincare.Master3.CircleExterior.Normal
'SmoothPoincare.Master3.CircleExterior.Chart.axialToRound' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.smooth_angle :
  ContMDiff (modelWithCornersSelf ℝ (ℝ × SmoothPoincare.Master3.CircleExterior.Normal))
    SmoothPoincare.Master3.CircleExterior.model (↑⊤) SmoothPoincare.Master3.CircleExterior.angle
'SmoothPoincare.Master3.CircleExterior.Chart.smooth_angle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.axialAngleFrame {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  SmoothPoincare.Master3.CircleTube.IsAngleFrame
    (⇑T.param ∘ SmoothPoincare.Master3.CircleExterior.angle ∘ ⇑SmoothPoincare.Master3.CircleExterior.Chart.axialToRound)
    p
    (T.frame (SmoothPoincare.Master3.CircleExterior.angle (SmoothPoincare.Master3.CircleExterior.Chart.axialToRound p)))
'SmoothPoincare.Master3.CircleExterior.Chart.axialAngleFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.axialAttachingParam {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  SmoothPoincare.Master3.CircleTube.AngleCoordinates → A.host.Carrier
'SmoothPoincare.Master3.CircleExterior.Chart.axialAttachingParam' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.axialAttachingParam_eq {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  T.axialAttachingParam turned =
    (⇑T.param ∘
        SmoothPoincare.Master3.CircleExterior.angle ∘ ⇑SmoothPoincare.Master3.CircleExterior.Chart.axialToRound) ∘
      SmoothPoincare.Master3.Cap.attachingInAngle turned
'SmoothPoincare.Master3.CircleExterior.Chart.axialAttachingParam_eq' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.mfderiv_axialAttachingParam {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (t r : ℝ)
  (v : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  (mfderiv% (T.axialAttachingParam turned) (t, r, 0)) v =
    SmoothPoincare.Master3.CircleTube.inFrame
      (T.frame
        (SmoothPoincare.Master3.CircleExterior.angle
          (SmoothPoincare.Master3.CircleExterior.Chart.axialToRound (t, r, 0))))
      (v.1, v.2.1, (if turned = true then ↑(Circle.exp (2 * Real.pi * t)) else 1) * star v.2.2)
'SmoothPoincare.Master3.CircleExterior.Chart.mfderiv_axialAttachingParam' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.diskCollarInAngle (p : ℝ × ℝ) : ℂ
'SmoothPoincare.Master3.Cap.diskCollarInAngle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.fderiv_diskCollarInAngle (t : ℝ) (v : ℝ × ℝ) :
  (fderiv ℝ SmoothPoincare.Master3.Cap.diskCollarInAngle (t, 0)) v =
    v.2 • (SmoothPoincare.Master3.Cap.meridianColumns (Circle.exp (2 * Real.pi * t))).1 +
      (2 * Real.pi * v.1) • (SmoothPoincare.Master3.Cap.meridianColumns (Circle.exp (2 * Real.pi * t))).2
'SmoothPoincare.Master3.Cap.fderiv_diskCollarInAngle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.changeFrame {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (L : SmoothPoincare.Master3.PositiveFrameMap) :
  SmoothPoincare.Master3.PositiveFrame V
'SmoothPoincare.Master3.Cap.changeFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.changeFrame_point {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (L : SmoothPoincare.Master3.PositiveFrameMap) :
  (SmoothPoincare.Master3.Cap.changeFrame a L).point = a.point
'SmoothPoincare.Master3.Cap.changeFrame_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.changeFrame_basis {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) (L : SmoothPoincare.Master3.PositiveFrameMap) (i : Fin 4) :
  (SmoothPoincare.Master3.Cap.changeFrame a L).basis i =
    (SmoothPoincare.Master3.frameReference a) (↑L ((EuclideanSpace.basisFun (Fin 4) ℝ) i))
'SmoothPoincare.Master3.Cap.changeFrame_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.continuous_changeFrame
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} :
  Continuous fun p => SmoothPoincare.Master3.Cap.changeFrame p.1 p.2
'SmoothPoincare.Master3.Cap.continuous_changeFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameReference_changeFrame
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V)
  (L : SmoothPoincare.Master3.PositiveFrameMap) (v : EuclideanSpace ℝ (Fin 4)) :
  (SmoothPoincare.Master3.frameReference (SmoothPoincare.Master3.Cap.changeFrame a L)) v =
    (SmoothPoincare.Master3.frameReference a) (↑L v)
'SmoothPoincare.Master3.Cap.frameReference_changeFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapChange : SmoothPoincare.Master3.PositiveFrameMap
'SmoothPoincare.Master3.Cap.northCapChange' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapChange_on_basis :
  have e := EuclideanSpace.basisFun (Fin 4) ℝ;
  ↑SmoothPoincare.Master3.Cap.northCapChange (e 0) = e 2 ∧
    ↑SmoothPoincare.Master3.Cap.northCapChange (e 1) = -e 3 ∧
      ↑SmoothPoincare.Master3.Cap.northCapChange (e 2) = e 1 ∧
        ↑SmoothPoincare.Master3.Cap.northCapChange (e 3) = (2 * Real.pi)⁻¹ • e 0
'SmoothPoincare.Master3.Cap.northCapChange_on_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapAdaptedFrame {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : SmoothPoincare.Master3.PositiveFrame V) : SmoothPoincare.Master3.PositiveFrame V
'SmoothPoincare.Master3.Cap.northCapAdaptedFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapAdaptedFrame_point
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V) :
  (SmoothPoincare.Master3.Cap.northCapAdaptedFrame a).point = a.point
'SmoothPoincare.Master3.Cap.northCapAdaptedFrame_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapAdaptedFrame_basis
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (a : SmoothPoincare.Master3.PositiveFrame V) :
  (SmoothPoincare.Master3.Cap.northCapAdaptedFrame a).basis 0 = a.basis 2 ∧
    (SmoothPoincare.Master3.Cap.northCapAdaptedFrame a).basis 1 = -a.basis 3 ∧
      (SmoothPoincare.Master3.Cap.northCapAdaptedFrame a).basis 2 = a.basis 1 ∧
        (SmoothPoincare.Master3.Cap.northCapAdaptedFrame a).basis 3 = (2 * Real.pi)⁻¹ • a.basis 0
'SmoothPoincare.Master3.Cap.northCapAdaptedFrame_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) :
  C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame A.host)
'SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.mfderiv_northMeridianColumns {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool) (t : ℝ) :
  have z := Circle.exp (2 * Real.pi * t);
  have a := (SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned) (z, 1);
  have D := mfderiv% (T.axialAttachingParam turned) (t, 1, 0);
  D (0, 0, 1) = a.basis 0 ∧
    D (0, 0, Complex.I) = a.basis 1 ∧ D (0, 1, 0) = a.basis 2 ∧ D ((2 * Real.pi)⁻¹, 0, 0) = a.basis 3
'SmoothPoincare.Master3.Cap.mfderiv_northMeridianColumns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames_bit_eq {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool)
  (r : ↑unitInterval) :
  s.monodromyBit ((SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned) (1, r))
      (FundamentalGroup.fromPath
        ⟦SmoothPoincare.Master3.CircleTube.radialFrameLoop
            (SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned) r⟧) =
    s.monodromyBit ((T.attachingRadialFrames turned) (1, r))
      (FundamentalGroup.fromPath ⟦SmoothPoincare.Master3.CircleTube.radialFrameLoop (T.attachingRadialFrames turned) r⟧)
'SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames_bit_eq' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames_bit_eq_core {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool) :
  s.monodromyBit ((SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned) (1, 1))
      (FundamentalGroup.fromPath
        ⟦SmoothPoincare.Master3.CircleTube.radialFrameLoop
            (SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned) 1⟧) =
    T.framedCore.monodromyBit s + if turned = true then 1 else 0
'SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames_bit_eq_core' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame V)) :
  C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
    SmoothPoincare.Master3.PositiveFrame V)
'SmoothPoincare.Master3.Cap.frameMapFromSection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection_point
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame V))
  (b : SmoothPoincare.Master3.Cap.Boundary) (g : ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  ((SmoothPoincare.Master3.Cap.frameMapFromSection a) (b, g)).point = (a b).point
'SmoothPoincare.Master3.Cap.frameMapFromSection_point' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection_basis
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame V))
  (b : SmoothPoincare.Master3.Cap.Boundary) (g : ↑SmoothPoincare.Master3.SpinFour.SpinRotation) (i : Fin 4) :
  ((SmoothPoincare.Master3.Cap.frameMapFromSection a) (b, g)).basis i =
    (SmoothPoincare.Master3.frameReference (a b))
      (↑(SmoothPoincare.Master3.SpinFour.inCoordinates g) ((EuclideanSpace.basisFun (Fin 4) ℝ) i))
'SmoothPoincare.Master3.Cap.frameMapFromSection_basis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection_identity
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame V))
  (b : SmoothPoincare.Master3.Cap.Boundary) :
  (SmoothPoincare.Master3.Cap.frameMapFromSection a) (b, SmoothPoincare.Master3.SpinFour.rotationProjection 1) = a b
'SmoothPoincare.Master3.Cap.frameMapFromSection_identity' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection_vertical
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame V))
  (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  ((Path.refl (1, p)).prod SmoothPoincare.Master3.SpinFour.fullTurn).map ⋯ =
    SmoothPoincare.Master3.normalFrameTurn
      ((SmoothPoincare.Master3.Cap.frameMapFromSection a)
        ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1))
'SmoothPoincare.Master3.Cap.frameMapFromSection_vertical' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection_matchesCap_iff
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame V))
  (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  (∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s
            (SmoothPoincare.Master3.Cap.frameMapFromSection a))) ↔
    s.monodromyBit
        ((SmoothPoincare.Master3.Cap.frameMapFromSection a)
          ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1))
        (FundamentalGroup.fromPath ⟦(SmoothPoincare.Master3.Cap.framedMeridian p).map ⋯⟧) =
      1
'SmoothPoincare.Master3.Cap.frameMapFromSection_matchesCap_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection_meridian_eq_of_columns {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool)
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame A.host)) (t : ↑unitInterval)
  (hPoint :
    ((SmoothPoincare.Master3.Cap.frameMapFromSection a)
          ((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t)).point =
      T.param (SmoothPoincare.Master3.normalTurnCirclePath t, ↑SmoothPoincare.Master3.Cap.north))
  (hColumns :
    have b :=
      (SmoothPoincare.Master3.Cap.frameMapFromSection a)
        ((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t);
    have D := mfderiv% (T.axialAttachingParam turned) (↑t, 1, 0);
    D (0, 0, 1) = b.basis 0 ∧
      D (0, 0, Complex.I) = b.basis 1 ∧ D (0, 1, 0) = b.basis 2 ∧ D ((2 * Real.pi)⁻¹, 0, 0) = b.basis 3) :
  (SmoothPoincare.Master3.Cap.frameMapFromSection a)
      ((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t) =
    (SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned) (SmoothPoincare.Master3.normalTurnCirclePath t, 1)
'SmoothPoincare.Master3.Cap.frameMapFromSection_meridian_eq_of_columns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.frameMapFromSection_matchesCap_iff_coreBit {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host) (turned : Bool)
  (a : C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame A.host))
  (hNorth :
    ∀ (t : ↑unitInterval),
      (SmoothPoincare.Master3.Cap.frameMapFromSection a)
          ((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t) =
        (SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned)
          (SmoothPoincare.Master3.normalTurnCirclePath t, 1)) :
  (∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s
            (SmoothPoincare.Master3.Cap.frameMapFromSection a))) ↔
    (T.framedCore.monodromyBit s + if turned = true then 1 else 0) = 1
'SmoothPoincare.Master3.Cap.frameMapFromSection_matchesCap_iff_coreBit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.existsUnique_matchingNorthLabel {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (s : SmoothPoincare.Master3.SpinLift A.host)
  (a : Bool → C(SmoothPoincare.Master3.Cap.Boundary, SmoothPoincare.Master3.PositiveFrame A.host))
  (hNorth :
    ∀ (turned : Bool) (t : ↑unitInterval),
      (SmoothPoincare.Master3.Cap.frameMapFromSection (a turned))
          ((SmoothPoincare.Master3.Cap.framedMeridian SmoothPoincare.Master3.Cap.north) t) =
        (SmoothPoincare.Master3.Cap.northCapAdaptedRadialFrames T turned)
          (SmoothPoincare.Master3.normalTurnCirclePath t, 1)) :
  ∃! turned,
    ∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s
            (SmoothPoincare.Master3.Cap.frameMapFromSection (a turned)))
'SmoothPoincare.Master3.Cap.existsUnique_matchingNorthLabel' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## AttachingTransverseDerivative

[AttachingTransverseDerivative.lean](../../../SmoothPoincare/Master3/AttachingTransverseDerivative.lean) · SHA-256 `4a8cf1e41cecf45e632c413c7884abafb2718f96759a5807c8b54d93d6569698`

<details>
<summary>6 public declarations</summary>

```text
SmoothPoincare.Master3.Cap.attachingInAngle_apply (turned : Bool)
  (x : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  SmoothPoincare.Master3.Cap.attachingInAngle turned x =
    (x.1, x.2.1, (if turned = true then ↑(Circle.exp (2 * Real.pi * x.1)) else 1) * star x.2.2)
'SmoothPoincare.Master3.Cap.attachingInAngle_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingInAngle_differentiable (turned : Bool) :
  Differentiable ℝ (SmoothPoincare.Master3.Cap.attachingInAngle turned)
'SmoothPoincare.Master3.Cap.attachingInAngle_differentiable' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.fderiv_attachingInAngle (turned : Bool)
  (x v : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  have phase := if turned = true then ↑(Circle.exp (2 * Real.pi * x.1)) else 1;
  have angularTerm := if turned = true then ↑(2 * Real.pi) * Complex.I * phase * star x.2.2 else 0;
  (fderiv ℝ (SmoothPoincare.Master3.Cap.attachingInAngle turned) x) v =
    (v.1, v.2.1, phase * star v.2.2 + v.1 • angularTerm)
'SmoothPoincare.Master3.Cap.fderiv_attachingInAngle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.fderiv_radialSphereCollar (y w : EuclideanSpace ℝ (Fin 3)) (α : ℝ) :
  (fderiv ℝ (fun p => (1 + p.1) • p.2) (0, y)) (α, w) = α • y + w
'SmoothPoincare.Master3.Cap.fderiv_radialSphereCollar' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.mfderiv_axialAttachingParam_chain {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool)
  (x v : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  (mfderiv% (T.axialAttachingParam turned) x) v =
    SmoothPoincare.Master3.CircleTube.inFrame
      (T.frame
        (SmoothPoincare.Master3.CircleExterior.angle
          (SmoothPoincare.Master3.CircleExterior.Chart.axialToRound
            (SmoothPoincare.Master3.Cap.attachingInAngle turned x))))
      ((fderiv ℝ (SmoothPoincare.Master3.Cap.attachingInAngle turned) x) v)
'SmoothPoincare.Master3.CircleExterior.Chart.mfderiv_axialAttachingParam_chain' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.mfderiv_axialAttachingParam_general {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (turned : Bool)
  (x v : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  have phase := if turned = true then ↑(Circle.exp (2 * Real.pi * x.1)) else 1;
  have angularTerm := if turned = true then ↑(2 * Real.pi) * Complex.I * phase * star x.2.2 else 0;
  (mfderiv% (T.axialAttachingParam turned) x) v =
    SmoothPoincare.Master3.CircleTube.inFrame
      (T.frame
        (SmoothPoincare.Master3.CircleExterior.angle
          (SmoothPoincare.Master3.CircleExterior.Chart.axialToRound
            (SmoothPoincare.Master3.Cap.attachingInAngle turned x))))
      (v.1, v.2.1, phase * star v.2.2 + v.1 • angularTerm)
'SmoothPoincare.Master3.CircleExterior.Chart.mfderiv_axialAttachingParam_general' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## BeltExteriorReturn

[BeltExteriorReturn.lean](../../../SmoothPoincare/Master3/BeltExteriorReturn.lean) · SHA-256 `b654dbef34a477d73c40e90dbc50c610696841bc2992b75e96d14a3aa99130a3`

<details>
<summary>9 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.beltExterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : Set (T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.beltExterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.beltExterior_eq_range {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  T.beltExterior h = Set.range ⇑(T.exteriorMap h)
'SmoothPoincare.Master3.CircleExterior.Chart.beltExterior_eq_range' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.beltExteriorHomeomorph {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : ↑T.exterior ≃ₜ ↑(T.beltExterior h)
'SmoothPoincare.Master3.CircleExterior.Chart.beltExteriorHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.beltExteriorHomeomorph_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) (x : ↑T.exterior) :
  ↑((T.beltExteriorHomeomorph h) x) = (T.exteriorMap h) x
'SmoothPoincare.Master3.CircleExterior.Chart.beltExteriorHomeomorph_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.beltRim {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  C(SmoothPoincare.Master3.Cap.Boundary, ↑(T.beltExterior h))
'SmoothPoincare.Master3.CircleExterior.Chart.beltRim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.beltRim_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (q : SmoothPoincare.Master3.Cap.Boundary) : ↑((T.beltRim h) q) = (T.capMap h) (SmoothPoincare.Master3.Cap.inclusion q)
'SmoothPoincare.Master3.CircleExterior.Chart.beltRim_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.returnCap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  ∃ F,
    (∀ (x : ↑(T.beltExterior h)), F (DifferentialGeometry.Topology.adjunctionLower (⇑(T.beltRim h)) x) = ↑x) ∧
      (∀ (c : SmoothPoincare.Master3.Cap.Body),
          F (DifferentialGeometry.Topology.adjunctionCell (⇑SmoothPoincare.Master3.Cap.inclusion) (⇑(T.beltRim h)) c) =
            (T.capMap h) c) ∧
        ⇑F ''
            DifferentialGeometry.Topology.adjunctionCell ⇑SmoothPoincare.Master3.Cap.inclusion ⇑(T.beltRim h) ''
              SmoothPoincare.Master3.Cap.beltImage =
          T.belt h
'SmoothPoincare.Master3.CircleExterior.Chart.returnCap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.reverseTubeRim {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  C(SmoothPoincare.Master3.Cap.Boundary, ↑(T.beltExterior h))
'SmoothPoincare.Master3.CircleExterior.Chart.reverseTubeRim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.returnHost {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  ∃ F,
    (∀ (x : ↑(T.beltExterior h)),
        F (DifferentialGeometry.Topology.adjunctionLower (⇑(T.reverseTubeRim h)) x) =
          ↑((T.beltExteriorHomeomorph h).symm x)) ∧
      ∀ (c : SmoothPoincare.Master3.CircleExterior.Chart.TubeBody),
        F
            (DifferentialGeometry.Topology.adjunctionCell SmoothPoincare.Master3.CircleExterior.Chart.tubeRim
              (⇑(T.reverseTubeRim h)) c) =
          T.tubeInHost c
'SmoothPoincare.Master3.CircleExterior.Chart.returnHost' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## BeltTubeReturn

[BeltTubeReturn.lean](../../../SmoothPoincare/Master3/BeltTubeReturn.lean) · SHA-256 `5dc7c384df8235b575706ec41283e22e83554add55fb67a5592e85176b233597`

<details>
<summary>20 public declarations</summary>

```text
SmoothPoincare.Master3.BeltPair.Tube (K : SmoothPoincare.Master3.BeltPair) : Type
structure SmoothPoincare.Master3.BeltPair.Tube (K : SmoothPoincare.Master3.BeltPair) : Type
number of parameters: 1
fields:
  SmoothPoincare.Master3.BeltPair.Tube.param : C(ℂ × ↑DifferentialGeometry.Topology.SphereTwo, K.sphere.Carrier)
  SmoothPoincare.Master3.BeltPair.Tube.openEmbedding : Topology.IsOpenEmbedding ⇑self.param
  SmoothPoincare.Master3.BeltPair.Tube.smooth : IsLocalDiffeomorph
      ((modelWithCornersSelf ℝ ℂ).prod (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2))))
      (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤ ⇑self.param
  SmoothPoincare.Master3.BeltPair.Tube.centre_image : (Set.range fun y => self.param (0, y)) = K.belt
constructor:
  SmoothPoincare.Master3.BeltPair.Tube.mk {K : SmoothPoincare.Master3.BeltPair}
    (param : C(ℂ × ↑DifferentialGeometry.Topology.SphereTwo, K.sphere.Carrier))
    (openEmbedding : Topology.IsOpenEmbedding ⇑param)
    (smooth :
      IsLocalDiffeomorph ((modelWithCornersSelf ℝ ℂ).prod (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2))))
        (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤ ⇑param)
    (centre_image : (Set.range fun y => param (0, y)) = K.belt) : K.Tube
'SmoothPoincare.Master3.BeltPair.Tube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.exterior {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) : Set K.sphere.Carrier
'SmoothPoincare.Master3.BeltPair.Tube.exterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.exterior_closed {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) :
  IsClosed N.exterior
'SmoothPoincare.Master3.BeltPair.Tube.exterior_closed' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.instCompactSpaceElemCarrierSphereExterior {K : SmoothPoincare.Master3.BeltPair}
  (N : K.Tube) : CompactSpace ↑N.exterior
'SmoothPoincare.Master3.BeltPair.Tube.instCompactSpaceElemCarrierSphereExterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.param_mem_exterior {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube)
  (q : ℂ × ↑DifferentialGeometry.Topology.SphereTwo) : N.param q ∈ N.exterior ↔ 1 ≤ ‖q.1‖
'SmoothPoincare.Master3.BeltPair.Tube.param_mem_exterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.rim {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) :
  C(SmoothPoincare.Master3.Cap.Boundary, ↑N.exterior)
'SmoothPoincare.Master3.BeltPair.Tube.rim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.diskMap {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) :
  C(SmoothPoincare.Master3.Cap.Body, K.sphere.Carrier)
'SmoothPoincare.Master3.BeltPair.Tube.diskMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.refill {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) :
  ∃ G,
    (∀ (x : ↑N.exterior), G (DifferentialGeometry.Topology.adjunctionLower (⇑N.rim) x) = ↑x) ∧
      (∀ (d : SmoothPoincare.Master3.Cap.Body),
          G (DifferentialGeometry.Topology.adjunctionCell (⇑SmoothPoincare.Master3.Cap.inclusion) (⇑N.rim) d) =
            N.diskMap d) ∧
        ⇑G ''
            DifferentialGeometry.Topology.adjunctionCell ⇑SmoothPoincare.Master3.Cap.inclusion ⇑N.rim ''
              SmoothPoincare.Master3.Cap.beltImage =
          K.belt
'SmoothPoincare.Master3.BeltPair.Tube.refill' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.reverseRim {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  C(SmoothPoincare.Master3.Cap.Boundary, ↑N.exterior)
'SmoothPoincare.Master3.BeltPair.Tube.reverseRim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.Reverse {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) : Type
'SmoothPoincare.Master3.BeltPair.Tube.Reverse' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.recut {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  Set (N.Reverse j)
'SmoothPoincare.Master3.BeltPair.Tube.recut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.recut_eq_range {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  N.recut j = Set.range (DifferentialGeometry.Topology.adjunctionLower ⇑(N.reverseRim j))
'SmoothPoincare.Master3.BeltPair.Tube.recut_eq_range' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.recutExterior {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  ↑N.exterior ≃ₜ ↑(N.recut j)
'SmoothPoincare.Master3.BeltPair.Tube.recutExterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.recutRim {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  C(SmoothPoincare.Master3.Cap.Boundary, ↑(N.recut j))
'SmoothPoincare.Master3.BeltPair.Tube.recutRim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.reverseThenClose {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  ∃ G,
    (∀ (x : ↑(N.recut j)),
        G (DifferentialGeometry.Topology.adjunctionLower (⇑(N.recutRim j)) x) = ↑((N.recutExterior j).symm x)) ∧
      (∀ (d : SmoothPoincare.Master3.Cap.Body),
          G (DifferentialGeometry.Topology.adjunctionCell (⇑SmoothPoincare.Master3.Cap.inclusion) (⇑(N.recutRim j)) d) =
            N.diskMap d) ∧
        ⇑G ''
            DifferentialGeometry.Topology.adjunctionCell ⇑SmoothPoincare.Master3.Cap.inclusion ⇑(N.recutRim j) ''
              SmoothPoincare.Master3.Cap.beltImage =
          K.belt
'SmoothPoincare.Master3.BeltPair.Tube.reverseThenClose' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.reassembly {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  DifferentialGeometry.Topology.AdjunctionSpace ⇑SmoothPoincare.Master3.Cap.inclusion ⇑(N.recutRim j) ≃ₜ
    K.sphere.Carrier
'SmoothPoincare.Master3.BeltPair.Tube.reassembly' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.reassemblyDiffeomorph {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube)
  (j : Bool) :
  have x := DifferentialGeometry.Topology.Handle.chartedSpaceOfHomeomorph (N.reassembly j);
  Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
    (DifferentialGeometry.Topology.AdjunctionSpace ⇑SmoothPoincare.Master3.Cap.inclusion ⇑(N.recutRim j))
    K.sphere.Carrier ↑⊤
'SmoothPoincare.Master3.BeltPair.Tube.reassemblyDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.returnedSphere {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  SmoothPoincare.OrientedHomotopyFourSphere
'SmoothPoincare.Master3.BeltPair.Tube.returnedSphere' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.returnedPair {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube) (j : Bool) :
  SmoothPoincare.Master3.BeltPair
'SmoothPoincare.Master3.BeltPair.Tube.returnedPair' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.returnedPair_equivalent {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube)
  (j : Bool) : (N.returnedPair j).Equivalent K
'SmoothPoincare.Master3.BeltPair.Tube.returnedPair_equivalent' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## CapFramingChoice

[CapFramingChoice.lean](../../../SmoothPoincare/Master3/CapFramingChoice.lean) · SHA-256 `47dd4817f789c65ebf8d1138e33b7ced02998c61015fb41e7fd41eaa5ae62c15`

<details>
<summary>6 public declarations</summary>

```text
SmoothPoincare.Master3.Cap.FramingComparison.{u_1} {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host) (E : Type u_1)
  [TopologicalSpace E] : Type u_1
structure SmoothPoincare.Master3.Cap.FramingComparison.{u_1} {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host) (E : Type u_1)
  [TopologicalSpace E] : Type u_1
number of parameters: 5
fields:
  SmoothPoincare.Master3.Cap.FramingComparison.boundaryFrameMap : C(SmoothPoincare.Master3.Cap.Boundary ×
        ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame S.host)
  SmoothPoincare.Master3.Cap.FramingComparison.spherePoint : ↑DifferentialGeometry.Topology.SphereTwo
  SmoothPoincare.Master3.Cap.FramingComparison.projection : E →
      SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation
  SmoothPoincare.Master3.Cap.FramingComparison.covering : IsCoveringMap self.projection
  SmoothPoincare.Master3.Cap.FramingComparison.twoSheets : Nat.card
        ↑(self.projection ⁻¹' {((1, self.spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}) =
      2
  SmoothPoincare.Master3.Cap.FramingComparison.coverMap : C(E, s.Total)
  SmoothPoincare.Master3.Cap.FramingComparison.coverMap_commutes : ∀ (e : E),
      s.projection (self.coverMap e) = self.boundaryFrameMap (self.projection e)
  SmoothPoincare.Master3.Cap.FramingComparison.coverMap_injOn : Set.InjOn (⇑self.coverMap)
      (self.projection ⁻¹' {((1, self.spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1)})
  SmoothPoincare.Master3.Cap.FramingComparison.vertical_homotopic : (((Path.refl (1, self.spherePoint)).prod
              SmoothPoincare.Master3.SpinFour.fullTurn).map
          ⋯).Homotopic
      (SmoothPoincare.Master3.normalFrameTurn
        (self.boundaryFrameMap ((1, self.spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1)))
  SmoothPoincare.Master3.Cap.FramingComparison.radialFrames : C(Circle × ↑unitInterval,
      SmoothPoincare.Master3.PositiveFrame S.host)
  SmoothPoincare.Master3.Cap.FramingComparison.coreFrame : self.radialFrames (1, 0) = L.frame
  SmoothPoincare.Master3.Cap.FramingComparison.core_homotopic : ((SmoothPoincare.Master3.CircleTube.radialFrameLoop
              self.radialFrames 0).cast
          ⋯ ⋯).Homotopic
      L.loop
  SmoothPoincare.Master3.Cap.FramingComparison.meridianFrame : self.radialFrames (1, 1) =
      self.boundaryFrameMap ((1, self.spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1)
  SmoothPoincare.Master3.Cap.FramingComparison.meridian_homotopic : ((SmoothPoincare.Master3.CircleTube.radialFrameLoop
              self.radialFrames 1).cast
          ⋯ ⋯).Homotopic
      ((SmoothPoincare.Master3.Cap.framedMeridian self.spherePoint).map ⋯)
constructor:
  SmoothPoincare.Master3.Cap.FramingComparison.mk.{u_1} {S : SmoothPoincare.Master3.SpinCase}
    {L : SmoothPoincare.Master3.FramedWeightLoop S} {s : SmoothPoincare.Master3.SpinLift S.host} {E : Type u_1}
    [TopologicalSpace E]
    (boundaryFrameMap :
      C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
        SmoothPoincare.Master3.PositiveFrame S.host))
    (spherePoint : ↑DifferentialGeometry.Topology.SphereTwo)
    (projection : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
    (covering : IsCoveringMap projection)
    (twoSheets :
      Nat.card ↑(projection ⁻¹' {((1, spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}) = 2)
    (coverMap : C(E, s.Total))
    (coverMap_commutes : ∀ (e : E), s.projection (coverMap e) = boundaryFrameMap (projection e))
    (coverMap_injOn :
      Set.InjOn (⇑coverMap) (projection ⁻¹' {((1, spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}))
    (vertical_homotopic :
      (((Path.refl (1, spherePoint)).prod SmoothPoincare.Master3.SpinFour.fullTurn).map ⋯).Homotopic
        (SmoothPoincare.Master3.normalFrameTurn
          (boundaryFrameMap ((1, spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1))))
    (radialFrames : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame S.host))
    (coreFrame : radialFrames (1, 0) = L.frame)
    (core_homotopic : ((SmoothPoincare.Master3.CircleTube.radialFrameLoop radialFrames 0).cast ⋯ ⋯).Homotopic L.loop)
    (meridianFrame :
      radialFrames (1, 1) = boundaryFrameMap ((1, spherePoint), SmoothPoincare.Master3.SpinFour.rotationProjection 1))
    (meridian_homotopic :
      ((SmoothPoincare.Master3.CircleTube.radialFrameLoop radialFrames 1).cast ⋯ ⋯).Homotopic
        ((SmoothPoincare.Master3.Cap.framedMeridian spherePoint).map ⋯)) :
    SmoothPoincare.Master3.Cap.FramingComparison L s E
'SmoothPoincare.Master3.Cap.FramingComparison' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.FramingComparison.MatchesCap.{u_1} {S : SmoothPoincare.Master3.SpinCase}
  {L : SmoothPoincare.Master3.FramedWeightLoop S} {s : SmoothPoincare.Master3.SpinLift S.host} {E : Type u_1}
  [TopologicalSpace E] (D : SmoothPoincare.Master3.Cap.FramingComparison L s E) : Prop
'SmoothPoincare.Master3.Cap.FramingComparison.MatchesCap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.FramingComparison.matchesCap_iff_coreBit.{u_1} {S : SmoothPoincare.Master3.SpinCase}
  {L : SmoothPoincare.Master3.FramedWeightLoop S} {s : SmoothPoincare.Master3.SpinLift S.host} {E : Type u_1}
  [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E]
  (D : SmoothPoincare.Master3.Cap.FramingComparison L s E) : D.MatchesCap ↔ L.monodromyBit s = 1
'SmoothPoincare.Master3.Cap.FramingComparison.matchesCap_iff_coreBit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.matchesLabel.{u_1, u_2} {S : SmoothPoincare.Master3.SpinCase}
  {L : SmoothPoincare.Master3.FramedWeightLoop S} {s : SmoothPoincare.Master3.SpinLift S.host} {E : Type u_1}
  [TopologicalSpace E] {F : Type u_2} [TopologicalSpace F]
  (reference : SmoothPoincare.Master3.Cap.FramingComparison L s E)
  (turned : SmoothPoincare.Master3.Cap.FramingComparison L.normalTurn s F) (j : ZMod 2) : Prop
'SmoothPoincare.Master3.Cap.matchesLabel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.matchesLabel_iff_eq_spinFramingLabel.{u_1, u_2} {S : SmoothPoincare.Master3.SpinCase}
  {L : SmoothPoincare.Master3.FramedWeightLoop S} {s : SmoothPoincare.Master3.SpinLift S.host} {E : Type u_1}
  [TopologicalSpace E] {F : Type u_2} [TopologicalSpace F] [PathConnectedSpace E] [LocallyPathConnectedSpace E]
  [PathConnectedSpace F] [LocallyPathConnectedSpace F] (reference : SmoothPoincare.Master3.Cap.FramingComparison L s E)
  (turned : SmoothPoincare.Master3.Cap.FramingComparison L.normalTurn s F) (j : ZMod 2) :
  SmoothPoincare.Master3.Cap.matchesLabel reference turned j ↔
    j = SmoothPoincare.Master3.spinFramingLabel (L.monodromyBit s)
'SmoothPoincare.Master3.Cap.matchesLabel_iff_eq_spinFramingLabel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.existsUnique_matchingLabel.{u_1, u_2} {S : SmoothPoincare.Master3.SpinCase}
  {L : SmoothPoincare.Master3.FramedWeightLoop S} {s : SmoothPoincare.Master3.SpinLift S.host} {E : Type u_1}
  [TopologicalSpace E] {F : Type u_2} [TopologicalSpace F] [PathConnectedSpace E] [LocallyPathConnectedSpace E]
  [PathConnectedSpace F] [LocallyPathConnectedSpace F] (reference : SmoothPoincare.Master3.Cap.FramingComparison L s E)
  (turned : SmoothPoincare.Master3.Cap.FramingComparison L.normalTurn s F) :
  ∃! j, SmoothPoincare.Master3.Cap.matchesLabel reference turned j
'SmoothPoincare.Master3.Cap.existsUnique_matchingLabel' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## ChosenSpinHostReturn

[ChosenSpinHostReturn.lean](../../../SmoothPoincare/Master3/ChosenSpinHostReturn.lean) · SHA-256 `971796663b3522be5975988ed48cedd24f320747de61a4d4ffab204f6b52078e`

<details>
<summary>18 public declarations</summary>

```text
SmoothPoincare.Master3.PositiveFrame.derivativeHomeomorph
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (hf : f.preservesOrientation V.orientation W.orientation) :
  SmoothPoincare.Master3.PositiveFrame V ≃ₜ SmoothPoincare.Master3.PositiveFrame W
'SmoothPoincare.Master3.PositiveFrame.derivativeHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.PositiveFrame.derivativeHomeomorph_columns
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (hf : f.preservesOrientation V.orientation W.orientation) (a : SmoothPoincare.Master3.PositiveFrame V) (i : Fin 4) :
  ((SmoothPoincare.Master3.PositiveFrame.derivativeHomeomorph f hf) a).columns i =
    tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      (⇑f) (a.columns i)
'SmoothPoincare.Master3.PositiveFrame.derivativeHomeomorph_columns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.pullbackByDiffeomorph
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (hf : f.preservesOrientation V.orientation W.orientation) : SmoothPoincare.Master3.SpinLift V
'SmoothPoincare.Master3.SpinLift.pullbackByDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinLift.pullbackByDiffeomorph_columns
  {V W : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift W)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      V.Carrier W.Carrier ↑⊤)
  (hf : f.preservesOrientation V.orientation W.orientation) (u : s.Total) (i : Fin 4) :
  (s.projection u).columns i =
    tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      (⇑f) (((s.pullbackByDiffeomorph f hf).projection u).columns i)
'SmoothPoincare.Master3.SpinLift.pullbackByDiffeomorph_columns' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCase.pullbackByHomeomorph (A : SmoothPoincare.Master3.SpinCase) {X : Type}
  [TopologicalSpace X] (F : X ≃ₜ A.host.Carrier) : SmoothPoincare.Master3.SpinCase
'SmoothPoincare.Master3.SpinCase.pullbackByHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCase.pullbackByHomeomorph_marksCircle (A : SmoothPoincare.Master3.SpinCase) {X : Type}
  [TopologicalSpace X] (F : X ≃ₜ A.host.Carrier) (c : C(Circle, X)) :
  (A.pullbackByHomeomorph F).marksCircle c ↔ A.marksCircle ((↑F).comp c)
'SmoothPoincare.Master3.SpinCase.pullbackByHomeomorph_marksCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.SpinCase.pullbackByHomeomorph_equivalent (A : SmoothPoincare.Master3.SpinCase) {X : Type}
  [TopologicalSpace X] (F : X ≃ₜ A.host.Carrier) : (A.pullbackByHomeomorph F).Equivalent A
'SmoothPoincare.Master3.SpinCase.pullbackByHomeomorph_equivalent' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.ReturnedHost {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : Type
'SmoothPoincare.Master3.CircleExterior.Chart.ReturnedHost' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : T.ReturnedHost h ≃ₜ A.host.Carrier
'SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph_exterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) (x : ↑(T.beltExterior h)) :
  (T.chosenReturnHomeomorph h) (DifferentialGeometry.Topology.adjunctionLower (⇑(T.reverseTubeRim h)) x) =
    ↑((T.beltExteriorHomeomorph h).symm x)
'SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph_exterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph_tube {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (x : SmoothPoincare.Master3.CircleExterior.Chart.TubeBody) :
  (T.chosenReturnHomeomorph h)
      (DifferentialGeometry.Topology.adjunctionCell SmoothPoincare.Master3.CircleExterior.Chart.tubeRim
        (⇑(T.reverseTubeRim h)) x) =
    T.tubeInHost x
'SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph_tube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenSpinHostReturn {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : SmoothPoincare.Master3.SpinCase
'SmoothPoincare.Master3.CircleExterior.Chart.chosenSpinHostReturn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnDiffeomorph {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
    (T.chosenSpinHostReturn h).host.Carrier A.host.Carrier ↑⊤
'SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnDiffeomorph_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) (x : T.ReturnedHost h) :
  (T.chosenReturnDiffeomorph h) x = (T.chosenReturnHomeomorph h) x
'SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnDiffeomorph_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenSpinHostReturn_equivalent {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  (T.chosenSpinHostReturn h).Equivalent A
'SmoothPoincare.Master3.CircleExterior.Chart.chosenSpinHostReturn_equivalent' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.returnedCoreCircle {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : C(Circle, T.ReturnedHost h)
'SmoothPoincare.Master3.CircleExterior.Chart.returnedCoreCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph_core {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  (↑(T.chosenReturnHomeomorph h)).comp (T.returnedCoreCircle h) =
    T.param.comp ((ContinuousMap.id Circle).prodMk (ContinuousMap.const Circle 0))
'SmoothPoincare.Master3.CircleExterior.Chart.chosenReturnHomeomorph_core' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenSpinHostReturn_marksCore {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  (T.chosenSpinHostReturn h).marksCircle (T.returnedCoreCircle h)
'SmoothPoincare.Master3.CircleExterior.Chart.chosenSpinHostReturn_marksCore' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## CircleAttachingMap

[CircleAttachingMap.lean](../../../SmoothPoincare/Master3/CircleAttachingMap.lean) · SHA-256 `77f238572d6ce655adec879b9cf778650aa09e9a830a1a9f9fb3b93508e2d058`

<details>
<summary>23 public declarations</summary>

```text
SmoothPoincare.Master3.Cap.normalCoordinates : EuclideanSpace ℝ (Fin 3) ≃ₗ[ℝ] ℝ × ℂ
'SmoothPoincare.Master3.Cap.normalCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.normalCoordinates_sq_norm (x : EuclideanSpace ℝ (Fin 3)) :
  (SmoothPoincare.Master3.Cap.normalCoordinates x).1 ^ 2 + ‖(SmoothPoincare.Master3.Cap.normalCoordinates x).2‖ ^ 2 =
    ‖x‖ ^ 2
'SmoothPoincare.Master3.Cap.normalCoordinates_sq_norm' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.boundaryModel :
  ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 1) × EuclideanSpace ℝ (Fin 2))
    (ModelProd (EuclideanSpace ℝ (Fin 1)) (EuclideanSpace ℝ (Fin 2)))
'SmoothPoincare.Master3.Cap.boundaryModel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientTubeModel :
  ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 1) × EuclideanSpace ℝ (Fin 3))
    (ModelProd (EuclideanSpace ℝ (Fin 1)) (EuclideanSpace ℝ (Fin 3)))
'SmoothPoincare.Master3.Cap.ambientTubeModel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientTubeCoordinates :
  Diffeomorph SmoothPoincare.Master3.Cap.ambientTubeModel SmoothPoincare.Master3.CircleTube.tubeModel
    (Circle × EuclideanSpace ℝ (Fin 3)) SmoothPoincare.Master3.CircleTube.Model ↑⊤
'SmoothPoincare.Master3.Cap.ambientTubeCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph (turned : Bool) :
  Diffeomorph SmoothPoincare.Master3.Cap.ambientTubeModel SmoothPoincare.Master3.Cap.ambientTubeModel
    (Circle × EuclideanSpace ℝ (Fin 3)) (Circle × EuclideanSpace ℝ (Fin 3)) ↑⊤
'SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_apply (turned : Bool) (p : Circle × EuclideanSpace ℝ (Fin 3)) :
  SmoothPoincare.Master3.Cap.ambientTubeCoordinates
      ((SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph turned) p) =
    (p.1, (SmoothPoincare.Master3.Cap.normalCoordinates p.2).1,
      (if turned = true then ↑p.1 else 1) * star (SmoothPoincare.Master3.Cap.normalCoordinates p.2).2)
'SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_norm (turned : Bool) (p : Circle × EuclideanSpace ℝ (Fin 3)) :
  ‖((SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph turned) p).2‖ = ‖p.2‖
'SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_norm' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingDiffeomorph (turned : Bool) :
  Diffeomorph SmoothPoincare.Master3.Cap.boundaryModel SmoothPoincare.Master3.Cap.boundaryModel
    SmoothPoincare.Master3.Cap.Boundary SmoothPoincare.Master3.Cap.Boundary ↑⊤
'SmoothPoincare.Master3.Cap.attachingDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.referenceAttachingDiffeomorph :
  Diffeomorph SmoothPoincare.Master3.Cap.boundaryModel SmoothPoincare.Master3.Cap.boundaryModel
    SmoothPoincare.Master3.Cap.Boundary SmoothPoincare.Master3.Cap.Boundary ↑⊤
'SmoothPoincare.Master3.Cap.referenceAttachingDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.turnedAttachingDiffeomorph :
  Diffeomorph SmoothPoincare.Master3.Cap.boundaryModel SmoothPoincare.Master3.Cap.boundaryModel
    SmoothPoincare.Master3.Cap.Boundary SmoothPoincare.Master3.Cap.Boundary ↑⊤
'SmoothPoincare.Master3.Cap.turnedAttachingDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingHomeomorph (turned : Bool) :
  SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary
'SmoothPoincare.Master3.Cap.attachingHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingDiffeomorph_apply (turned : Bool) (p : SmoothPoincare.Master3.Cap.Boundary) :
  (((SmoothPoincare.Master3.Cap.attachingDiffeomorph turned) p).1,
      SmoothPoincare.Master3.Cap.normalCoordinates ↑((SmoothPoincare.Master3.Cap.attachingDiffeomorph turned) p).2) =
    (p.1, (SmoothPoincare.Master3.Cap.normalCoordinates ↑p.2).1,
      (if turned = true then ↑p.1 else 1) * star (SmoothPoincare.Master3.Cap.normalCoordinates ↑p.2).2)
'SmoothPoincare.Master3.Cap.attachingDiffeomorph_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_collar (turned : Bool) (p : SmoothPoincare.Master3.Cap.Boundary)
  (u : ℝ) :
  (SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph turned) (p.1, (1 + u) • ↑p.2) =
    (((SmoothPoincare.Master3.Cap.attachingDiffeomorph turned) p).1,
      (1 + u) • ↑((SmoothPoincare.Master3.Cap.attachingDiffeomorph turned) p).2)
'SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_collar' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.normalCoordinates_north :
  SmoothPoincare.Master3.Cap.normalCoordinates ↑SmoothPoincare.Master3.Cap.north = (1, 0)
'SmoothPoincare.Master3.Cap.normalCoordinates_north' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientTubeCoordinates_collar_north (z : Circle) (u : ℝ) :
  SmoothPoincare.Master3.Cap.ambientTubeCoordinates (z, (1 + u) • ↑SmoothPoincare.Master3.Cap.north) = (z, 1 + u, 0)
'SmoothPoincare.Master3.Cap.ambientTubeCoordinates_collar_north' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingDiffeomorph_north (turned : Bool) (z : Circle) :
  (SmoothPoincare.Master3.Cap.attachingDiffeomorph turned) (z, SmoothPoincare.Master3.Cap.north) =
    (z, SmoothPoincare.Master3.Cap.north)
'SmoothPoincare.Master3.Cap.attachingDiffeomorph_north' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingInAngle (turned : Bool) :
  SmoothPoincare.Master3.CircleTube.AngleCoordinates → SmoothPoincare.Master3.CircleTube.AngleCoordinates
'SmoothPoincare.Master3.Cap.attachingInAngle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_inAngle (turned : Bool)
  (p : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  SmoothPoincare.Master3.Cap.ambientTubeCoordinates
      ((SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph turned)
        (SmoothPoincare.Master3.Cap.ambientTubeCoordinates.symm (SmoothPoincare.Master3.CircleTube.angleParam p))) =
    SmoothPoincare.Master3.CircleTube.angleParam (SmoothPoincare.Master3.Cap.attachingInAngle turned p)
'SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph_inAngle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.fderiv_attachingInAngle_axis (turned : Bool) (t r : ℝ)
  (v : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  (fderiv ℝ (SmoothPoincare.Master3.Cap.attachingInAngle turned) (t, r, 0)) v =
    (v.1, v.2.1, (if turned = true then ↑(Circle.exp (2 * Real.pi * t)) else 1) * star v.2.2)
'SmoothPoincare.Master3.Cap.fderiv_attachingInAngle_axis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingPlaneMatrix (turned : Bool) (z : Circle) : Matrix (Fin 2) (Fin 2) ℝ
'SmoothPoincare.Master3.Cap.attachingPlaneMatrix' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.attachingPlaneMatrix_apply (turned : Bool) (z : Circle) (w : ℂ) :
  have q := if turned = true then ↑z else 1;
  (SmoothPoincare.Master3.Cap.attachingPlaneMatrix turned z).mulVec ![w.re, w.im] = ![(q * star w).re, (q * star w).im]
'SmoothPoincare.Master3.Cap.attachingPlaneMatrix_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.det_attachingPlaneMatrix (turned : Bool) (z : Circle) :
  (SmoothPoincare.Master3.Cap.attachingPlaneMatrix turned z).det = -1
'SmoothPoincare.Master3.Cap.det_attachingPlaneMatrix' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## CircleClosing

[CircleClosing.lean](../../../SmoothPoincare/Master3/CircleClosing.lean) · SHA-256 `e5ebacde2e4245cf7b0ea956fac6ce054c28e55dd16ebd24f57114e1ae62e34b`

<details>
<summary>21 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.attach {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  C(SmoothPoincare.Master3.Cap.Boundary, ↑T.exterior)
'SmoothPoincare.Master3.CircleExterior.Chart.attach' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.Closing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : Type
'SmoothPoincare.Master3.CircleExterior.Chart.Closing' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.instCompactSpaceClosing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : CompactSpace (T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.instCompactSpaceClosing' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.instT2SpaceClosing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : T2Space (T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.instT2SpaceClosing' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.capMap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  C(SmoothPoincare.Master3.Cap.Body, T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.capMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exteriorMap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : C(↑T.exterior, T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.cap_closedEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Topology.IsClosedEmbedding ⇑(T.capMap h)
'SmoothPoincare.Master3.CircleExterior.Chart.cap_closedEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exterior_closedEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Topology.IsClosedEmbedding ⇑(T.exteriorMap h)
'SmoothPoincare.Master3.CircleExterior.Chart.exterior_closedEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.seam_eq {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (q : SmoothPoincare.Master3.Cap.Boundary) :
  (T.capMap h) (SmoothPoincare.Master3.Cap.inclusion q) = (T.exteriorMap h) (T.rim (h q))
'SmoothPoincare.Master3.CircleExterior.Chart.seam_eq' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.pieces_cover {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Set.range ⇑(T.capMap h) ∪ Set.range ⇑(T.exteriorMap h) = Set.univ
'SmoothPoincare.Master3.CircleExterior.Chart.pieces_cover' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.pieces_inter {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Set.range ⇑(T.capMap h) ∩ Set.range ⇑(T.exteriorMap h) =
    Set.range (⇑(T.capMap h) ∘ ⇑SmoothPoincare.Master3.Cap.inclusion)
'SmoothPoincare.Master3.CircleExterior.Chart.pieces_inter' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.belt {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : Set (T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.belt' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.beltMap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  C(↑DifferentialGeometry.Topology.SphereTwo, T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.beltMap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.belt_reparametrization {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (e : ↑DifferentialGeometry.Topology.SphereTwo ≃ ↑DifferentialGeometry.Topology.SphereTwo) :
  Set.range (⇑(T.beltMap h) ∘ ⇑e) = T.belt h
'SmoothPoincare.Master3.CircleExterior.Chart.belt_reparametrization' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.belt_closedEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Topology.IsClosedEmbedding ⇑(T.beltMap h)
'SmoothPoincare.Master3.CircleExterior.Chart.belt_closedEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.belt_disjoint_exterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Disjoint (T.belt h) (Set.range ⇑(T.exteriorMap h))
'SmoothPoincare.Master3.CircleExterior.Chart.belt_disjoint_exterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_closingHomeomorph_of_commuting {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) {B : SmoothPoincare.Master3.SpinCase}
  (T' : SmoothPoincare.Master3.CircleExterior.Chart B)
  (h' : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (a : SmoothPoincare.Master3.Cap.Boundary ≃ SmoothPoincare.Master3.Cap.Boundary)
  (c : SmoothPoincare.Master3.Cap.Body ≃ₜ SmoothPoincare.Master3.Cap.Body) (x : ↑T.exterior ≃ₜ ↑T'.exterior)
  (hc :
    ∀ (q : SmoothPoincare.Master3.Cap.Boundary),
      c (SmoothPoincare.Master3.Cap.inclusion q) = SmoothPoincare.Master3.Cap.inclusion (a q))
  (hx : ∀ (q : SmoothPoincare.Master3.Cap.Boundary), x ((T.attach h) q) = (T'.attach h') (a q))
  (hb : ⇑c '' SmoothPoincare.Master3.Cap.beltImage = SmoothPoincare.Master3.Cap.beltImage) :
  ∃ F,
    (∀ (p : ↑T.exterior), F ((T.exteriorMap h) p) = (T'.exteriorMap h') (x p)) ∧
      (∀ (p : SmoothPoincare.Master3.Cap.Body), F ((T.capMap h) p) = (T'.capMap h') (c p)) ∧ ⇑F '' T.belt h = T'.belt h'
'SmoothPoincare.Master3.CircleExterior.Chart.exists_closingHomeomorph_of_commuting' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.TubeBody : Type
'SmoothPoincare.Master3.CircleExterior.Chart.TubeBody' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeRim (q : SmoothPoincare.Master3.Cap.Boundary) :
  SmoothPoincare.Master3.CircleExterior.Chart.TubeBody
'SmoothPoincare.Master3.CircleExterior.Chart.tubeRim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeInHost {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  C(SmoothPoincare.Master3.CircleExterior.Chart.TubeBody, A.host.Carrier)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeInHost' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.refillTube {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ∃ F,
    (∀ (x : ↑T.exterior), F (DifferentialGeometry.Topology.adjunctionLower (⇑T.rim) x) = ↑x) ∧
      ∀ (x : SmoothPoincare.Master3.CircleExterior.Chart.TubeBody),
        F
            (DifferentialGeometry.Topology.adjunctionCell SmoothPoincare.Master3.CircleExterior.Chart.tubeRim (⇑T.rim)
              x) =
          T.tubeInHost x
'SmoothPoincare.Master3.CircleExterior.Chart.refillTube' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## CircleClosingCover

[CircleClosingCover.lean](../../../SmoothPoincare/Master3/CircleClosingCover.lean) · SHA-256 `f850c8ccc42f37462465d9e4d08fca4b4a291725f43990bc77eef87aa23be803`

<details>
<summary>9 public declarations</summary>

```text
SmoothPoincare.Master3.CircleClosingCover.mulEquivQuotientOfSubsingletonRight.{u} {K G R P : GrpCat} {f : K ⟶ G}
  {g : K ⟶ R} {i : G ⟶ P} {j : R ⟶ P} [Subsingleton ↑R] (h : CategoryTheory.IsPushout f g i j) :
  ↑P ≃* ↑G ⧸ Subgroup.normalClosure (Set.range ⇑(GrpCat.Hom.hom f))
'SmoothPoincare.Master3.CircleClosingCover.mulEquivQuotientOfSubsingletonRight' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.mulEquivQuotientOfSubsingletonRight_apply_inl.{u} {K G R P : GrpCat}
  {f : K ⟶ G} {g : K ⟶ R} {i : G ⟶ P} {j : R ⟶ P} [Subsingleton ↑R] (h : CategoryTheory.IsPushout f g i j) (x : ↑G) :
  (SmoothPoincare.Master3.CircleClosingCover.mulEquivQuotientOfSubsingletonRight h) ((GrpCat.Hom.hom i) x) =
    (QuotientGroup.mk' (Subgroup.normalClosure (Set.range ⇑(GrpCat.Hom.hom f)))) x
'SmoothPoincare.Master3.CircleClosingCover.mulEquivQuotientOfSubsingletonRight_apply_inl' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.mulEquivOfIsoRight.{u} {K G R P : GrpCat} {f : K ⟶ G} {g : K ⟶ R} {i : G ⟶ P}
  {j : R ⟶ P} (h : CategoryTheory.IsPushout f g i j) [CategoryTheory.IsIso g] : ↑G ≃* ↑P
'SmoothPoincare.Master3.CircleClosingCover.mulEquivOfIsoRight' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.mulEquivOfIsoRight_apply.{u} {K G R P : GrpCat} {f : K ⟶ G} {g : K ⟶ R}
  {i : G ⟶ P} {j : R ⟶ P} (h : CategoryTheory.IsPushout f g i j) [CategoryTheory.IsIso g] (x : ↑G) :
  (SmoothPoincare.Master3.CircleClosingCover.mulEquivOfIsoRight h) x = (GrpCat.Hom.hom i) x
'SmoothPoincare.Master3.CircleClosingCover.mulEquivOfIsoRight_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.normalClosure_range_eq_singleton.{u} {K G : Type u} [Group K] [Group G]
  (f : K →* G) (x : K) (hx : Subgroup.normalClosure {x} = ⊤) :
  Subgroup.normalClosure (Set.range ⇑f) = Subgroup.normalClosure {f x}
'SmoothPoincare.Master3.CircleClosingCover.normalClosure_range_eq_singleton' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivQuotientOfSimplyConnectedRight.{u} {X : Type u}
  [TopologicalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = Set.univ) {x₀ : X}
  (hx₀ : x₀ ∈ U ∩ V) [PathConnectedSpace ↑U] [PathConnectedSpace ↑(U ∩ V)] [SimplyConnectedSpace ↑V]
  (m : FundamentalGroup (↑(U ∩ V)) (DifferentialGeometry.Topology.VanKampen.overlapBasepoint U V x₀ hx₀))
  (hm : Subgroup.normalClosure {m} = ⊤) :
  FundamentalGroup X x₀ ≃*
    FundamentalGroup (↑U) (DifferentialGeometry.Topology.VanKampen.leftBasepoint U x₀ ⋯) ⧸
      Subgroup.normalClosure
        {(GrpCat.Hom.hom (DifferentialGeometry.Topology.VanKampen.fundamentalGroupInterToLeft U V x₀ hx₀)) m}
'SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivQuotientOfSimplyConnectedRight' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivQuotientOfSimplyConnectedRight_apply_inl.{u}
  {X : Type u} [TopologicalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = Set.univ) {x₀ : X}
  (hx₀ : x₀ ∈ U ∩ V) [PathConnectedSpace ↑U] [PathConnectedSpace ↑(U ∩ V)] [SimplyConnectedSpace ↑V]
  (m : FundamentalGroup (↑(U ∩ V)) (DifferentialGeometry.Topology.VanKampen.overlapBasepoint U V x₀ hx₀))
  (hm : Subgroup.normalClosure {m} = ⊤)
  (a : FundamentalGroup (↑U) (DifferentialGeometry.Topology.VanKampen.leftBasepoint U x₀ ⋯)) :
  (SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivQuotientOfSimplyConnectedRight hU hV hcover hx₀ m
        hm)
      ((GrpCat.Hom.hom (DifferentialGeometry.Topology.VanKampen.fundamentalGroupLeftToAmbient U x₀ ⋯)) a) =
    (QuotientGroup.mk'
        (Subgroup.normalClosure
          {(GrpCat.Hom.hom (DifferentialGeometry.Topology.VanKampen.fundamentalGroupInterToLeft U V x₀ hx₀)) m}))
      a
'SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivQuotientOfSimplyConnectedRight_apply_inl' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivOfRightBijective.{u} {X : Type u} [TopologicalSpace X]
  {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = Set.univ) {x₀ : X} (hx₀ : x₀ ∈ U ∩ V)
  [PathConnectedSpace ↑U] [PathConnectedSpace ↑(U ∩ V)] [PathConnectedSpace ↑V]
  (hRight :
    Function.Bijective
      ⇑(GrpCat.Hom.hom (DifferentialGeometry.Topology.VanKampen.fundamentalGroupInterToRight U V x₀ hx₀))) :
  FundamentalGroup (↑U) (DifferentialGeometry.Topology.VanKampen.leftBasepoint U x₀ ⋯) ≃* FundamentalGroup X x₀
'SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivOfRightBijective' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivOfRightBijective_apply.{u} {X : Type u}
  [TopologicalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = Set.univ) {x₀ : X}
  (hx₀ : x₀ ∈ U ∩ V) [PathConnectedSpace ↑U] [PathConnectedSpace ↑(U ∩ V)] [PathConnectedSpace ↑V]
  (hRight :
    Function.Bijective
      ⇑(GrpCat.Hom.hom (DifferentialGeometry.Topology.VanKampen.fundamentalGroupInterToRight U V x₀ hx₀)))
  (a : FundamentalGroup (↑U) (DifferentialGeometry.Topology.VanKampen.leftBasepoint U x₀ ⋯)) :
  (SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivOfRightBijective hU hV hcover hx₀ hRight) a =
    (GrpCat.Hom.hom (DifferentialGeometry.Topology.VanKampen.fundamentalGroupLeftToAmbient U x₀ ⋯)) a
'SmoothPoincare.Master3.CircleClosingCover.fundamentalGroupMulEquivOfRightBijective_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## CircleClosingInvariants

[CircleClosingInvariants.lean](../../../SmoothPoincare/Master3/CircleClosingInvariants.lean) · SHA-256 `e5dfe737441a608b09cda96bb6a5b2d7dd69680849cc277eba9bc27bec86bc31`

<details>
<summary>31 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.rimCircle {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  C(Circle, ↑T.exterior)
'SmoothPoincare.Master3.CircleExterior.Chart.rimCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.pushOffCircle {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (r : ℝ) (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  C(Circle, A.host.Carrier)
'SmoothPoincare.Master3.CircleExterior.Chart.pushOffCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.corePushOffHomotopy {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (r : ℝ) (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  T.coreCircle.Homotopy (T.pushOffCircle r p)
'SmoothPoincare.Master3.CircleExterior.Chart.corePushOffHomotopy' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.pushOffCircle_one {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  T.pushOffCircle 1 p = { toFun := Subtype.val, continuous_toFun := ⋯ }.comp (T.rimCircle p)
'SmoothPoincare.Master3.CircleExterior.Chart.pushOffCircle_one' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.marks_coreCircle {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : A.marksCircle T.coreCircle
'SmoothPoincare.Master3.CircleExterior.Chart.marks_coreCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.corePushOff_transport {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (r : ℝ) (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (g : FundamentalGroup Circle 1) :
  (FundamentalGroup.fundamentalGroupMulEquivOfPath ((T.corePushOffHomotopy r p).evalAt 1))
      ((FundamentalGroup.map T.coreCircle 1) g) =
    (FundamentalGroup.map (T.pushOffCircle r p) 1) g
'SmoothPoincare.Master3.CircleExterior.Chart.corePushOff_transport' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.pushOffClass {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (r : ℝ) (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  FundamentalGroup A.host.Carrier ((T.pushOffCircle r p) 1)
'SmoothPoincare.Master3.CircleExterior.Chart.pushOffClass' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.pushOffClass_normallyGenerates {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (r : ℝ) (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  Subgroup.normalClosure {T.pushOffClass r p} = ⊤
'SmoothPoincare.Master3.CircleExterior.Chart.pushOffClass_normallyGenerates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.capHomotopyEquivSphere :
  ContinuousMap.HomotopyEquiv SmoothPoincare.Master3.Cap.Body ↑DifferentialGeometry.Topology.SphereTwo
'SmoothPoincare.Master3.CircleExterior.Chart.capHomotopyEquivSphere' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeHomotopyEquivCircle :
  ContinuousMap.HomotopyEquiv SmoothPoincare.Master3.CircleExterior.Chart.TubeBody Circle
'SmoothPoincare.Master3.CircleExterior.Chart.tubeHomotopyEquivCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.simplyConnectedSpace_cap :
  SimplyConnectedSpace SmoothPoincare.Master3.Cap.Body
'SmoothPoincare.Master3.CircleExterior.Chart.simplyConnectedSpace_cap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.finiteHomologyType_cap :
  DifferentialGeometry.Homology.finiteHomologyType ℚ ↧SmoothPoincare.Master3.Cap.Body
'SmoothPoincare.Master3.CircleExterior.Chart.finiteHomologyType_cap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.finiteHomologyType_tube :
  DifferentialGeometry.Homology.finiteHomologyType ℚ ↧SmoothPoincare.Master3.CircleExterior.Chart.TubeBody
'SmoothPoincare.Master3.CircleExterior.Chart.finiteHomologyType_tube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_cap :
  DifferentialGeometry.Homology.eulerChar ℚ ↧SmoothPoincare.Master3.Cap.Body = 2
'SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_cap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_tube :
  DifferentialGeometry.Homology.eulerChar ℚ ↧SmoothPoincare.Master3.CircleExterior.Chart.TubeBody = 0
'SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_tube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.finiteHomologyType_rim :
  DifferentialGeometry.Homology.finiteHomologyType ℚ ↧SmoothPoincare.Master3.Cap.Boundary
'SmoothPoincare.Master3.CircleExterior.Chart.finiteHomologyType_rim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.FillingCover (X E B : Type) [TopologicalSpace X] [TopologicalSpace E]
  [TopologicalSpace B] : Type
structure SmoothPoincare.Master3.CircleExterior.Chart.FillingCover (X E B : Type) [TopologicalSpace X]
  [TopologicalSpace E] [TopologicalSpace B] : Type
number of parameters: 6
fields:
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.exteriorSide : Set X
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.fillingSide : Set X
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.exterior_open : IsOpen self.exteriorSide
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.filling_open : IsOpen self.fillingSide
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.cover : self.exteriorSide ∪ self.fillingSide = Set.univ
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.exterior_equiv : ContinuousMap.HomotopyEquiv
      (↑self.exteriorSide) E
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.filling_equiv : ContinuousMap.HomotopyEquiv
      (↑self.fillingSide) B
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.rim_equiv : ContinuousMap.HomotopyEquiv
      (↑(self.exteriorSide ∩ self.fillingSide)) SmoothPoincare.Master3.Cap.Boundary
constructor:
  SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.mk {X E B : Type} [TopologicalSpace X] [TopologicalSpace E]
    [TopologicalSpace B] (exteriorSide fillingSide : Set X) (exterior_open : IsOpen exteriorSide)
    (filling_open : IsOpen fillingSide) (cover : exteriorSide ∪ fillingSide = Set.univ)
    (exterior_equiv : ContinuousMap.HomotopyEquiv (↑exteriorSide) E)
    (filling_equiv : ContinuousMap.HomotopyEquiv (↑fillingSide) B)
    (rim_equiv : ContinuousMap.HomotopyEquiv (↑(exteriorSide ∩ fillingSide)) SmoothPoincare.Master3.Cap.Boundary) :
    SmoothPoincare.Master3.CircleExterior.Chart.FillingCover X E B
'SmoothPoincare.Master3.CircleExterior.Chart.FillingCover' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.eulerChar {X E B : Type} [TopologicalSpace X]
  [TopologicalSpace E] [TopologicalSpace B] (C : SmoothPoincare.Master3.CircleExterior.Chart.FillingCover X E B)
  (hE : DifferentialGeometry.Homology.finiteHomologyType ℚ ↧E)
  (hB : DifferentialGeometry.Homology.finiteHomologyType ℚ ↧B) :
  DifferentialGeometry.Homology.eulerChar ℚ ↧X =
    DifferentialGeometry.Homology.eulerChar ℚ ↧E + DifferentialGeometry.Homology.eulerChar ℚ ↧B -
      DifferentialGeometry.Homology.eulerChar ℚ ↧SmoothPoincare.Master3.Cap.Boundary
'SmoothPoincare.Master3.CircleExterior.Chart.FillingCover.eulerChar' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_closing_of_fillingCovers {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) {E : Type} [TopologicalSpace E]
  (closingCover :
    SmoothPoincare.Master3.CircleExterior.Chart.FillingCover (T.Closing h) E SmoothPoincare.Master3.Cap.Body)
  (hostCover :
    SmoothPoincare.Master3.CircleExterior.Chart.FillingCover A.host.Carrier E
      SmoothPoincare.Master3.CircleExterior.Chart.TubeBody) :
  DifferentialGeometry.Homology.eulerChar ℚ ↧(T.Closing h) =
    DifferentialGeometry.Homology.eulerChar ℚ ↧A.host.Carrier + 2
'SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_closing_of_fillingCovers' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.OpenTube : Type
'SmoothPoincare.Master3.CircleExterior.Chart.OpenTube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openTube {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  C(SmoothPoincare.Master3.CircleExterior.Chart.OpenTube, A.host.Carrier)
'SmoothPoincare.Master3.CircleExterior.Chart.openTube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openTube_openEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : Topology.IsOpenEmbedding ⇑T.openTube
'SmoothPoincare.Master3.CircleExterior.Chart.openTube_openEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.range_openTube {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : Set.range ⇑T.openTube = ⇑T.param '' {q | ‖q.2‖ < 2}
'SmoothPoincare.Master3.CircleExterior.Chart.range_openTube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.OpenBand : Type
'SmoothPoincare.Master3.CircleExterior.Chart.OpenBand' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openBand {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  C(SmoothPoincare.Master3.CircleExterior.Chart.OpenBand, ↑T.exterior)
'SmoothPoincare.Master3.CircleExterior.Chart.openBand' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_closing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  DifferentialGeometry.Homology.eulerChar ℚ ↧(T.Closing h) =
    DifferentialGeometry.Homology.eulerChar ℚ ↧A.host.Carrier + 2
'SmoothPoincare.Master3.CircleExterior.Chart.eulerChar_closing' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.outside_pathConnectedSpace {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : PathConnectedSpace ↥T.outside
'SmoothPoincare.Master3.CircleExterior.Chart.outside_pathConnectedSpace' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.fundamentalGroup_closing_of_fillingCovers
  {A : SmoothPoincare.Master3.SpinCase} (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) {E : Type} [TopologicalSpace E]
  (close : SmoothPoincare.Master3.CircleExterior.Chart.FillingCover (T.Closing h) E SmoothPoincare.Master3.Cap.Body)
  (host :
    SmoothPoincare.Master3.CircleExterior.Chart.FillingCover A.host.Carrier E
      SmoothPoincare.Master3.CircleExterior.Chart.TubeBody)
  {x : T.Closing h} (hx : x ∈ close.exteriorSide ∩ close.fillingSide) (r : ℝ)
  (p : ↑DifferentialGeometry.Topology.SphereTwo) (hy : (T.pushOffCircle r p) 1 ∈ host.exteriorSide ∩ host.fillingSide)
  [PathConnectedSpace ↑close.exteriorSide] [PathConnectedSpace ↑(close.exteriorSide ∩ close.fillingSide)]
  [PathConnectedSpace ↑host.exteriorSide] [PathConnectedSpace ↑host.fillingSide]
  [PathConnectedSpace ↑(host.exteriorSide ∩ host.fillingSide)]
  (g :
    FundamentalGroup (↑(close.exteriorSide ∩ close.fillingSide))
      (DifferentialGeometry.Topology.VanKampen.overlapBasepoint close.exteriorSide close.fillingSide x hx))
  (hg : Subgroup.normalClosure {g} = ⊤)
  (eLeft :
    FundamentalGroup (↑close.exteriorSide)
        (DifferentialGeometry.Topology.VanKampen.leftBasepoint close.exteriorSide x ⋯) ≃*
      FundamentalGroup (↑host.exteriorSide)
        (DifferentialGeometry.Topology.VanKampen.leftBasepoint host.exteriorSide ((T.pushOffCircle r p) 1) ⋯))
  (hRight :
    Function.Bijective
      ⇑(GrpCat.Hom.hom
          (DifferentialGeometry.Topology.VanKampen.fundamentalGroupInterToRight host.exteriorSide host.fillingSide
            ((T.pushOffCircle r p) 1) hy)))
  (hMark :
    (GrpCat.Hom.hom
          (DifferentialGeometry.Topology.VanKampen.fundamentalGroupLeftToAmbient host.exteriorSide
            ((T.pushOffCircle r p) 1) ⋯))
        (eLeft
          ((GrpCat.Hom.hom
              (DifferentialGeometry.Topology.VanKampen.fundamentalGroupInterToLeft close.exteriorSide close.fillingSide
                x hx))
            g)) ∈
      SmoothPoincare.Master3.conjugateOrInverseOrbit (T.pushOffClass r p)) :
  FundamentalGroup (T.Closing h) x ≃*
    FundamentalGroup A.host.Carrier ((T.pushOffCircle r p) 1) ⧸ Subgroup.normalClosure {T.pushOffClass r p}
'SmoothPoincare.Master3.CircleExterior.Chart.fundamentalGroup_closing_of_fillingCovers' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.closingPushOffPoint {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) (t : ↑(Set.Ioo 0 1))
  (p : ↑DifferentialGeometry.Topology.SphereTwo) : T.Closing h
'SmoothPoincare.Master3.CircleExterior.Chart.closingPushOffPoint' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.fundamentalGroup_closing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) (t : ↑(Set.Ioo 0 1))
  (p : ↑DifferentialGeometry.Topology.SphereTwo) :
  FundamentalGroup (T.Closing h) (T.closingPushOffPoint h t p) ≃*
    FundamentalGroup A.host.Carrier ((T.pushOffCircle (1 + ↑t) p) 1) ⧸
      Subgroup.normalClosure {T.pushOffClass (1 + ↑t) p}
'SmoothPoincare.Master3.CircleExterior.Chart.fundamentalGroup_closing' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.simplyConnectedSpace_closing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : SimplyConnectedSpace (T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.simplyConnectedSpace_closing' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## CircleExterior

[CircleExterior.lean](../../../SmoothPoincare/Master3/CircleExterior.lean) · SHA-256 `7f397265471a2f01204eb9ab0aa9f3fe419a38b76a8a692ad0f958f09d3716dc`

<details>
<summary>21 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Normal : Type
'SmoothPoincare.Master3.CircleExterior.Normal' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Model : Type
'SmoothPoincare.Master3.CircleExterior.Model' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.model :
  ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 1) × SmoothPoincare.Master3.CircleExterior.Normal)
    (ModelProd (EuclideanSpace ℝ (Fin 1)) SmoothPoincare.Master3.CircleExterior.Normal)
'SmoothPoincare.Master3.CircleExterior.model' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.angle (q : ℝ × SmoothPoincare.Master3.CircleExterior.Normal) :
  SmoothPoincare.Master3.CircleExterior.Model
'SmoothPoincare.Master3.CircleExterior.angle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart (A : SmoothPoincare.Master3.SpinCase) : Type
structure SmoothPoincare.Master3.CircleExterior.Chart (A : SmoothPoincare.Master3.SpinCase) : Type
number of parameters: 1
fields:
  SmoothPoincare.Master3.CircleExterior.Chart.param : C(SmoothPoincare.Master3.CircleExterior.Model, A.host.Carrier)
  SmoothPoincare.Master3.CircleExterior.Chart.openEmbedding : Topology.IsOpenEmbedding ⇑self.param
  SmoothPoincare.Master3.CircleExterior.Chart.localDiffeomorph : IsLocalDiffeomorph
      SmoothPoincare.Master3.CircleExterior.model (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤ ⇑self.param
  SmoothPoincare.Master3.CircleExterior.Chart.marked : A.marksCircle
      (self.param.comp ((ContinuousMap.id Circle).prodMk (ContinuousMap.const Circle 0)))
  SmoothPoincare.Master3.CircleExterior.Chart.frame : C(SmoothPoincare.Master3.CircleExterior.Model,
      SmoothPoincare.Master3.PositiveFrame A.host)
  SmoothPoincare.Master3.CircleExterior.Chart.frame_point : ∀ (q : SmoothPoincare.Master3.CircleExterior.Model),
      (self.frame q).point = self.param q
  SmoothPoincare.Master3.CircleExterior.Chart.frame_derivative : ∀
      (q v : ℝ × SmoothPoincare.Master3.CircleExterior.Normal),
      tangentMap (modelWithCornersSelf ℝ (ℝ × SmoothPoincare.Master3.CircleExterior.Normal))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (⇑self.param ∘ SmoothPoincare.Master3.CircleExterior.angle) ⟨q, v⟩ =
        ⟨(self.frame (SmoothPoincare.Master3.CircleExterior.angle q)).point,
          v.1 • (self.frame (SmoothPoincare.Master3.CircleExterior.angle q)).basis 0 +
            ∑ i, v.2.ofLp i • (self.frame (SmoothPoincare.Master3.CircleExterior.angle q)).basis i.succ⟩
constructor:
  SmoothPoincare.Master3.CircleExterior.Chart.mk {A : SmoothPoincare.Master3.SpinCase}
    (param : C(SmoothPoincare.Master3.CircleExterior.Model, A.host.Carrier))
    (openEmbedding : Topology.IsOpenEmbedding ⇑param)
    (localDiffeomorph :
      IsLocalDiffeomorph SmoothPoincare.Master3.CircleExterior.model (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
        ↑⊤ ⇑param)
    (marked : A.marksCircle (param.comp ((ContinuousMap.id Circle).prodMk (ContinuousMap.const Circle 0))))
    (frame : C(SmoothPoincare.Master3.CircleExterior.Model, SmoothPoincare.Master3.PositiveFrame A.host))
    (frame_point : ∀ (q : SmoothPoincare.Master3.CircleExterior.Model), (frame q).point = param q)
    (frame_derivative :
      ∀ (q v : ℝ × SmoothPoincare.Master3.CircleExterior.Normal),
        tangentMap (modelWithCornersSelf ℝ (ℝ × SmoothPoincare.Master3.CircleExterior.Normal))
            (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑param ∘ SmoothPoincare.Master3.CircleExterior.angle)
            ⟨q, v⟩ =
          ⟨(frame (SmoothPoincare.Master3.CircleExterior.angle q)).point,
            v.1 • (frame (SmoothPoincare.Master3.CircleExterior.angle q)).basis 0 +
              ∑ i, v.2.ofLp i • (frame (SmoothPoincare.Master3.CircleExterior.angle q)).basis i.succ⟩) :
    SmoothPoincare.Master3.CircleExterior.Chart A
'SmoothPoincare.Master3.CircleExterior.Chart' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.smooth {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ContMDiff SmoothPoincare.Master3.CircleExterior.model (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤ ⇑T.param
'SmoothPoincare.Master3.CircleExterior.Chart.smooth' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.coreCircle {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : C(Circle, A.host.Carrier)
'SmoothPoincare.Master3.CircleExterior.Chart.coreCircle' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.coreCircle_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (z : Circle) : T.coreCircle z = T.param (z, 0)
'SmoothPoincare.Master3.CircleExterior.Chart.coreCircle_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : Set A.host.Carrier
'SmoothPoincare.Master3.CircleExterior.Chart.exterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exterior_closed {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : IsClosed T.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.exterior_closed' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.instCompactSpaceElemCarrierHostExterior
  {A : SmoothPoincare.Master3.SpinCase} (T : SmoothPoincare.Master3.CircleExterior.Chart A) : CompactSpace ↑T.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.instCompactSpaceElemCarrierHostExterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.param_mem_exterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (q : SmoothPoincare.Master3.CircleExterior.Model) :
  T.param q ∈ T.exterior ↔ 1 ≤ ‖q.2‖
'SmoothPoincare.Master3.CircleExterior.Chart.param_mem_exterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collar {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  C(SmoothPoincare.Master3.Cap.Boundary × ↑unitInterval, ↑T.exterior)
'SmoothPoincare.Master3.CircleExterior.Chart.collar' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collar_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : SmoothPoincare.Master3.Cap.Boundary) (t : ↑unitInterval) :
  ↑(T.collar (p, t)) = T.param (p.1, (1 + ↑t) • ↑p.2)
'SmoothPoincare.Master3.CircleExterior.Chart.collar_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collar_closedEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : Topology.IsClosedEmbedding ⇑T.collar
'SmoothPoincare.Master3.CircleExterior.Chart.collar_closedEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collar_smooth {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ContMDiff
    (((modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 1))).prod (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2)))).prod
      (modelWithCornersEuclideanHalfSpace 1))
    (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤ fun p => ↑(T.collar p)
'SmoothPoincare.Master3.CircleExterior.Chart.collar_smooth' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.rim {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : C(SmoothPoincare.Master3.Cap.Boundary, ↑T.exterior)
'SmoothPoincare.Master3.CircleExterior.Chart.rim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.rim_apply {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : SmoothPoincare.Master3.Cap.Boundary) :
  ↑(T.rim p) = T.param (p.1, ↑p.2)
'SmoothPoincare.Master3.CircleExterior.Chart.rim_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.rim_injective {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : Function.Injective ⇑T.rim
'SmoothPoincare.Master3.CircleExterior.Chart.rim_injective' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collar_neighborhood {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ⇑T.collar '' {q | ↑q.2 < 1} = Subtype.val ⁻¹' ⇑T.param '' {q | ‖q.2‖ < 2}
'SmoothPoincare.Master3.CircleExterior.Chart.collar_neighborhood' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.isOpen_collar_neighborhood {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : IsOpen (⇑T.collar '' {q | ↑q.2 < 1})
'SmoothPoincare.Master3.CircleExterior.Chart.isOpen_collar_neighborhood' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## ClosingCapChart

[ClosingCapChart.lean](../../../SmoothPoincare/Master3/ClosingCapChart.lean) · SHA-256 `b909a6586a8583bc3d09378d672c63a7b65e7d031ca1e6c0039a05ed2939a14e`

<details>
<summary>19 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.WideBody : Type
'SmoothPoincare.Master3.CircleExterior.Chart.WideBody' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.wideCap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  C(SmoothPoincare.Master3.CircleExterior.Chart.WideBody, T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.wideCap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.wideCap_closedEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Topology.IsClosedEmbedding ⇑(T.wideCap h)
'SmoothPoincare.Master3.CircleExterior.Chart.wideCap_closedEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.OpenDisk : TopologicalSpace.Opens ℂ
'SmoothPoincare.Master3.CircleExterior.Chart.OpenDisk' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.OpenBody : Type
'SmoothPoincare.Master3.CircleExterior.Chart.OpenBody' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openCap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  C(SmoothPoincare.Master3.CircleExterior.Chart.OpenBody, T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.openCap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.range_openCap {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Set.range ⇑(T.openCap h) = Set.range ⇑(T.capMap h) ∪ ⇑(T.exteriorMap h) '' ⇑T.collar '' {q | ↑q.2 < 1}
'SmoothPoincare.Master3.CircleExterior.Chart.range_openCap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openCap_openEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Topology.IsOpenEmbedding ⇑(T.openCap h)
'SmoothPoincare.Master3.CircleExterior.Chart.openCap_openEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.outside {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : TopologicalSpace.Opens A.host.Carrier
'SmoothPoincare.Master3.CircleExterior.Chart.outside' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openExterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) : C(↥T.outside, T.Closing h)
'SmoothPoincare.Master3.CircleExterior.Chart.openExterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.param_mem_outside {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : SmoothPoincare.Master3.CircleExterior.Model) :
  T.param p ∈ T.outside ↔ 1 < ‖p.2‖
'SmoothPoincare.Master3.CircleExterior.Chart.param_mem_outside' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.range_openExterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Set.range ⇑(T.openExterior h) = (Set.range ⇑(T.capMap h))ᶜ
'SmoothPoincare.Master3.CircleExterior.Chart.range_openExterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openExterior_openEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Topology.IsOpenEmbedding ⇑(T.openExterior h)
'SmoothPoincare.Master3.CircleExterior.Chart.openExterior_openEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.open_patches_cover {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary) :
  Set.range ⇑(T.openExterior h) ∪ Set.range ⇑(T.openCap h) = Set.univ
'SmoothPoincare.Master3.CircleExterior.Chart.open_patches_cover' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openCap_inner {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (b : SmoothPoincare.Master3.CircleExterior.Chart.OpenBody) (hr : ‖↑b.1‖ ≤ 1) :
  (T.openCap h) b = (T.capMap h) (⟨↑b.1, ⋯⟩, b.2)
'SmoothPoincare.Master3.CircleExterior.Chart.openCap_inner' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collarTransition
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (b : ℂ × ↑DifferentialGeometry.Topology.SphereTwo) : SmoothPoincare.Master3.CircleExterior.Model
'SmoothPoincare.Master3.CircleExterior.Chart.collarTransition' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collarTransition_norm
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (b : ℂ × ↑DifferentialGeometry.Topology.SphereTwo) :
  ‖(SmoothPoincare.Master3.CircleExterior.Chart.collarTransition h b).2‖ = ‖b.1‖
'SmoothPoincare.Master3.CircleExterior.Chart.collarTransition_norm' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openCap_outer {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (b : SmoothPoincare.Master3.CircleExterior.Chart.OpenBody) (hr : 1 ≤ ‖↑b.1‖) :
  (T.openCap h) b =
    (T.exteriorMap h) ⟨T.param (SmoothPoincare.Master3.CircleExterior.Chart.collarTransition h (↑b.1, b.2)), ⋯⟩
'SmoothPoincare.Master3.CircleExterior.Chart.openCap_outer' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.openCap_mem_exteriorPatch_iff {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (h : SmoothPoincare.Master3.Cap.Boundary ≃ₜ SmoothPoincare.Master3.Cap.Boundary)
  (b : SmoothPoincare.Master3.CircleExterior.Chart.OpenBody) :
  (T.openCap h) b ∈ Set.range ⇑(T.openExterior h) ↔ 1 < ‖↑b.1‖
'SmoothPoincare.Master3.CircleExterior.Chart.openCap_mem_exteriorPatch_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## ClosingOrientation

[ClosingOrientation.lean](../../../SmoothPoincare/Master3/ClosingOrientation.lean) · SHA-256 `ced2bd6193af5be82ef96e27e7f5daec244d6e6fc04fdab5cb372a501252ceb3`

<details>
<summary>3 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.exists_closingOrientation {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) (C : T.SmoothAtlas j) :
  ∃ o,
    ∀ (x : ↥T.outside),
      (Orientation.map (Fin 4) ↑(⋯.mfderivToContinuousLinearEquiv ⋯ x))
          ((A.host.orientation.restrictOpen T.outside).orientation x) =
        o.orientation ((T.openExterior (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) x)
'SmoothPoincare.Master3.CircleExterior.Chart.exists_closingOrientation' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.closedOrientedClosing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) (C : T.SmoothAtlas j) :
  DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4
'SmoothPoincare.Master3.CircleExterior.Chart.closedOrientedClosing' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.closedOrientedClosing_exterior_orientation
  {A : SmoothPoincare.Master3.SpinCase} (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool)
  (C : T.SmoothAtlas j) (x : ↥T.outside) :
  (Orientation.map (Fin 4) ↑(⋯.mfderivToContinuousLinearEquiv ⋯ x))
      ((A.host.orientation.restrictOpen T.outside).orientation x) =
    (T.closedOrientedClosing j C).orientation.orientation
      ((T.openExterior (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) x)
'SmoothPoincare.Master3.CircleExterior.Chart.closedOrientedClosing_exterior_orientation' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## CoverPullback

[CoverPullback.lean](../../../SmoothPoincare/Master3/CoverPullback.lean) · SHA-256 `208f1c80e1f89ffb5e98b18af9ed45c1013a7ce7defe7975e9c42996f7c4511b`

<details>
<summary>9 public declarations</summary>

```text
SmoothPoincare.Master3.CoverPullback.GraphCover.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3} (p : E → Y)
  (f : X → Y) : Type (max 0 u_1 u_3)
'SmoothPoincare.Master3.CoverPullback.GraphCover' does not depend on any axioms

SmoothPoincare.Master3.CoverPullback.graphProjection.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {p : E → Y} (f : C(X, Y)) :
  C(SmoothPoincare.Master3.CoverPullback.GraphCover p ⇑f, X)
'SmoothPoincare.Master3.CoverPullback.graphProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CoverPullback.graphLift.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {p : E → Y} (f : C(X, Y)) :
  C(SmoothPoincare.Master3.CoverPullback.GraphCover p ⇑f, E)
'SmoothPoincare.Master3.CoverPullback.graphLift' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CoverPullback.graphFiberEquiv.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {p : E → Y} (f : C(X, Y)) (x : X) :
  ↑(⇑(SmoothPoincare.Master3.CoverPullback.graphProjection f) ⁻¹' {x}) ≃ ↑(p ⁻¹' {f x})
'SmoothPoincare.Master3.CoverPullback.graphFiberEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CoverPullback.graphCovering.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {p : E → Y} (f : C(X, Y)) (hp : IsCoveringMap p) :
  IsCoveringMap ⇑(SmoothPoincare.Master3.CoverPullback.graphProjection f)
'SmoothPoincare.Master3.CoverPullback.graphCovering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CoverPullback.graphMonodromy.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {p : E → Y} (f : C(X, Y)) (hp : IsCoveringMap p)
  {x y : X} (γ : Path x y) (u : ↑(⇑(SmoothPoincare.Master3.CoverPullback.graphProjection f) ⁻¹' {x})) :
  (SmoothPoincare.Master3.CoverPullback.graphFiberEquiv f y) (⋯.monodromy (Path.Homotopic.Quotient.mk γ) u) =
    hp.monodromy (Path.Homotopic.Quotient.mk (γ.map ⋯)) ((SmoothPoincare.Master3.CoverPullback.graphFiberEquiv f x) u)
'SmoothPoincare.Master3.CoverPullback.graphMonodromy' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CoverPullback.graphLocallyPathConnected.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2}
  {E : Type u_3} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {p : E → Y} (f : C(X, Y))
  [LocallyPathConnectedSpace X] (hp : IsCoveringMap p) :
  LocallyPathConnectedSpace (SmoothPoincare.Master3.CoverPullback.GraphCover p ⇑f)
'SmoothPoincare.Master3.CoverPullback.graphLocallyPathConnected' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CoverPullback.graphPathConnected.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {p : E → Y} (f : C(X, Y)) [PathConnectedSpace X]
  [PathConnectedSpace E] (hp : IsCoveringMap p) (x : X) (v : ↑(p ⁻¹' {f x}))
  (hSurj : Function.Surjective ⇑(FundamentalGroup.map f x)) :
  PathConnectedSpace (SmoothPoincare.Master3.CoverPullback.GraphCover p ⇑f)
'SmoothPoincare.Master3.CoverPullback.graphPathConnected' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CoverPullback.homotopyHomeomorph.{u_1, u_2, u_3} {X : Type u_1} {Y : Type u_2} {E : Type u_3}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] {f g : C(X, Y)} (p : E → Y) (hp : IsCoveringMap p)
  (h : f.Homotopy g) : ∃ H, ∀ (u : SmoothPoincare.Master3.CoverPullback.GraphCover p ⇑f), (↑(H u)).1 = (↑u).1
'SmoothPoincare.Master3.CoverPullback.homotopyHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## ExteriorCollarSmooth

[ExteriorCollarSmooth.lean](../../../SmoothPoincare/Master3/ExteriorCollarSmooth.lean) · SHA-256 `23db246db116fd12fcafab4ef8ee04899d3d7e16233b9e068fb9fe91b6dc8d1d`

<details>
<summary>16 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarModel :
  ModelWithCorners ℝ ((EuclideanSpace ℝ (Fin 1) × EuclideanSpace ℝ (Fin 2)) × EuclideanSpace ℝ (Fin 1))
    (ModelProd (ModelProd (EuclideanSpace ℝ (Fin 1)) (EuclideanSpace ℝ (Fin 2))) (EuclideanHalfSpace 1))
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarModel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarInverse {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (x : ↑T.exterior) :
  SmoothPoincare.Master3.Cap.Boundary × ↑unitInterval
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarInverse' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarInverse_left {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : SmoothPoincare.Master3.Cap.Boundary × ↑unitInterval) :
  T.exteriorCollarInverse (T.collar p) = p
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarInverse_left' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarInverse_right {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) {x : ↑T.exterior} (hx : x ∈ Set.range ⇑T.collar) :
  T.collar (T.exteriorCollarInverse x) = x
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarInverse_right' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExteriorCharts {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : ChartedSpace (EuclideanHalfSpace 4) ↑T.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExteriorCharts' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_isManifold {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : IsManifold (modelWithCornersEuclideanHalfSpace 4) ↑⊤ ↑T.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_isManifold' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_inclusion_smooth {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ContMDiff (modelWithCornersEuclideanHalfSpace 4) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (↑⊤) Subtype.val
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_inclusion_smooth' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collar_smooth {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ContMDiff SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarModel (modelWithCornersEuclideanHalfSpace 4) ↑⊤
    ⇑T.collar
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collar_smooth' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarInverse_smooth {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ContMDiffOn (modelWithCornersEuclideanHalfSpace 4) SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarModel
    (↑⊤) T.exteriorCollarInverse (Set.range ⇑T.collar)
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarInverse_smooth' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_boundary_iff {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (x : ↑T.exterior) :
  (modelWithCornersEuclideanHalfSpace 4).IsBoundaryPoint x ↔ ↑x ∈ Set.range fun q => ↑(T.rim q)
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_boundary_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collar_boundary_iff {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (p : SmoothPoincare.Master3.Cap.Boundary) (t : ↑unitInterval) :
  (modelWithCornersEuclideanHalfSpace 4).IsBoundaryPoint (T.collar (p, t)) ↔ t = 0
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collar_boundary_iff' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarDomain :
  TopologicalSpace.Opens (SmoothPoincare.Master3.Cap.Boundary × ↑unitInterval)
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarDomain' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarNeighborhood {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : TopologicalSpace.Opens ↑T.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarNeighborhood' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarDiffeomorph {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  Diffeomorph SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarModel (modelWithCornersEuclideanHalfSpace 4)
    ↥SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarDomain ↥T.exteriorCollarNeighborhood ↑⊤
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarDiffeomorph_apply
  {A : SmoothPoincare.Master3.SpinCase} (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (p : ↥SmoothPoincare.Master3.CircleExterior.Chart.exteriorCollarDomain) :
  ↑(T.intrinsicExterior_collarDiffeomorph p) = T.collar ↑p
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarDiffeomorph_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarDiffeomorph_symm_apply
  {A : SmoothPoincare.Master3.SpinCase} (T : SmoothPoincare.Master3.CircleExterior.Chart A)
  (x : ↥T.exteriorCollarNeighborhood) : ↑(T.intrinsicExterior_collarDiffeomorph.symm x) = T.exteriorCollarInverse ↑x
'SmoothPoincare.Master3.CircleExterior.Chart.intrinsicExterior_collarDiffeomorph_symm_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## HostSpinPullback

[HostSpinPullback.lean](../../../SmoothPoincare/Master3/HostSpinPullback.lean) · SHA-256 `1ad1991fce7e5c8ed139bdd3c2e0b994421f5bef3b1b38174a05a9da56ef73af`

<details>
<summary>12 public declarations</summary>

```text
SmoothPoincare.Master3.Cap.HostSpinPullback {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V)) :
  Type
'SmoothPoincare.Master3.Cap.HostSpinPullback' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.projection
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V)) :
  C(SmoothPoincare.Master3.Cap.HostSpinPullback s f,
    SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.Cap.HostSpinPullback.projection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.lift {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V)) :
  C(SmoothPoincare.Master3.Cap.HostSpinPullback s f, s.Total)
'SmoothPoincare.Master3.Cap.HostSpinPullback.lift' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.lift_commutes
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V))
  (w : SmoothPoincare.Master3.Cap.HostSpinPullback s f) :
  s.projection ((SmoothPoincare.Master3.Cap.HostSpinPullback.lift s f) w) =
    f ((SmoothPoincare.Master3.Cap.HostSpinPullback.projection s f) w)
'SmoothPoincare.Master3.Cap.HostSpinPullback.lift_commutes' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.fiberEquiv
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V))
  (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  ↑(⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s f) ⁻¹' {b}) ≃ ↑(s.projection ⁻¹' {f b})
'SmoothPoincare.Master3.Cap.HostSpinPullback.fiberEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.twoSheets
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V))
  (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  Nat.card ↑(⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s f) ⁻¹' {b}) = 2
'SmoothPoincare.Master3.Cap.HostSpinPullback.twoSheets' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.lift_injOn
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V))
  (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  Set.InjOn (⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.lift s f))
    (⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s f) ⁻¹' {b})
'SmoothPoincare.Master3.Cap.HostSpinPullback.lift_injOn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.covering
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V)) :
  IsCoveringMap ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s f)
'SmoothPoincare.Master3.Cap.HostSpinPullback.covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.locallyPathConnectedSpace
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V)) :
  LocallyPathConnectedSpace (SmoothPoincare.Master3.Cap.HostSpinPullback s f)
'SmoothPoincare.Master3.Cap.HostSpinPullback.locallyPathConnectedSpace' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.pathConnectedSpace
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V))
  (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (hVertical :
    (((Path.refl (1, p)).prod SmoothPoincare.Master3.SpinFour.fullTurn).map ⋯).Homotopic
      (SmoothPoincare.Master3.normalFrameTurn (f ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)))) :
  PathConnectedSpace (SmoothPoincare.Master3.Cap.HostSpinPullback s f)
'SmoothPoincare.Master3.Cap.HostSpinPullback.pathConnectedSpace' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.HostSpinPullback.matchesCap_iff_hostMeridianBit
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4} (s : SmoothPoincare.Master3.SpinLift V)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame V))
  (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (hVertical :
    (((Path.refl (1, p)).prod SmoothPoincare.Master3.SpinFour.fullTurn).map ⋯).Homotopic
      (SmoothPoincare.Master3.normalFrameTurn (f ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1)))) :
  (∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s f)) ↔
    s.monodromyBit (f ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1))
        (FundamentalGroup.fromPath ⟦(SmoothPoincare.Master3.Cap.framedMeridian p).map ⋯⟧) =
      1
'SmoothPoincare.Master3.Cap.HostSpinPullback.matchesCap_iff_hostMeridianBit' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.Cap.FramingComparison.ofHostPullback {S : SmoothPoincare.Master3.SpinCase}
  (L : SmoothPoincare.Master3.FramedWeightLoop S) (s : SmoothPoincare.Master3.SpinLift S.host)
  (f :
    C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
      SmoothPoincare.Master3.PositiveFrame S.host))
  (p : ↑DifferentialGeometry.Topology.SphereTwo)
  (hVertical :
    (((Path.refl (1, p)).prod SmoothPoincare.Master3.SpinFour.fullTurn).map ⋯).Homotopic
      (SmoothPoincare.Master3.normalFrameTurn (f ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1))))
  (frames : C(Circle × ↑unitInterval, SmoothPoincare.Master3.PositiveFrame S.host))
  (hCoreFrame : frames (1, 0) = L.frame)
  (hCore : ((SmoothPoincare.Master3.CircleTube.radialFrameLoop frames 0).cast ⋯ ⋯).Homotopic L.loop)
  (hMeridianFrame : frames (1, 1) = f ((1, p), SmoothPoincare.Master3.SpinFour.rotationProjection 1))
  (hMeridian :
    ((SmoothPoincare.Master3.CircleTube.radialFrameLoop frames 1).cast ⋯ ⋯).Homotopic
      ((SmoothPoincare.Master3.Cap.framedMeridian p).map ⋯)) :
  SmoothPoincare.Master3.Cap.FramingComparison L s (SmoothPoincare.Master3.Cap.HostSpinPullback s f)
'SmoothPoincare.Master3.Cap.FramingComparison.ofHostPullback' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## MarkedClosingTransport

[MarkedClosingTransport.lean](../../../SmoothPoincare/Master3/MarkedClosingTransport.lean) · SHA-256 `a15100fa7e8ccd1aeb9a9f709883f2ce5172f610b44e263175e04c60281b8892`

<details>
<summary>12 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.Aligned {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤) :
  Prop
'SmoothPoincare.Master3.CircleExterior.Chart.Aligned' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.AlignedOnCut {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤) :
  Prop
'SmoothPoincare.Master3.CircleExterior.Chart.AlignedOnCut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.Aligned.onCut {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (hf : T.Aligned U f) : T.AlignedOnCut U f
'SmoothPoincare.Master3.CircleExterior.Chart.Aligned.onCut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.alignedExteriorOnCut {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (hf : T.AlignedOnCut U f) : ↑T.exterior ≃ₜ ↑U.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.alignedExteriorOnCut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.alignedExterior {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (hf : T.Aligned U f) : ↑T.exterior ≃ₜ ↑U.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.alignedExterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.alignedOutsideOnCut {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (hf : T.AlignedOnCut U f) :
  Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
    ↥T.outside ↥U.outside ↑⊤
'SmoothPoincare.Master3.CircleExterior.Chart.alignedOutsideOnCut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.derivativeFrameMap_native_onCut {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (F : A.spin.Total ≃ₜ B.spin.Total)
  (hF :
    ∀ (u : A.spin.Total) (i : Fin 4),
      (B.spin.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((A.spin.projection u).columns i))
  (hf : T.AlignedOnCut U f) (q : SmoothPoincare.Master3.CircleExterior.Model) (hq : ‖q.2‖ < 2) :
  (A.spin.derivativeFrameMap B.spin f F hF) (T.frame q) = U.frame q
'SmoothPoincare.Master3.CircleExterior.Chart.derivativeFrameMap_native_onCut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.derivativeFrameMap_native {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (F : A.spin.Total ≃ₜ B.spin.Total)
  (hF :
    ∀ (u : A.spin.Total) (i : Fin 4),
      (B.spin.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((A.spin.projection u).columns i))
  (hf : T.Aligned U f) (q : SmoothPoincare.Master3.CircleExterior.Model) :
  (A.spin.derivativeFrameMap B.spin f F hF) (T.frame q) = U.frame q
'SmoothPoincare.Master3.CircleExterior.Chart.derivativeFrameMap_native' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.spinFramingLabel_alignedOnCut {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (F : A.spin.Total ≃ₜ B.spin.Total)
  (hF :
    ∀ (u : A.spin.Total) (i : Fin 4),
      (B.spin.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((A.spin.projection u).columns i))
  (hf : T.AlignedOnCut U f) :
  SmoothPoincare.Master3.spinFramingLabel (T.framedCore.monodromyBit A.spin) =
    SmoothPoincare.Master3.spinFramingLabel (U.framedCore.monodromyBit B.spin)
'SmoothPoincare.Master3.CircleExterior.Chart.spinFramingLabel_alignedOnCut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.spinFramingLabel_aligned {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (F : A.spin.Total ≃ₜ B.spin.Total)
  (hF :
    ∀ (u : A.spin.Total) (i : Fin 4),
      (B.spin.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((A.spin.projection u).columns i))
  (hf : T.Aligned U f) :
  SmoothPoincare.Master3.spinFramingLabel (T.framedCore.monodromyBit A.spin) =
    SmoothPoincare.Master3.spinFramingLabel (U.framedCore.monodromyBit B.spin)
'SmoothPoincare.Master3.CircleExterior.Chart.spinFramingLabel_aligned' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_closingDiffeomorph_onCut {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (j : Bool) (hf : T.AlignedOnCut U f) (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) :
  have x := C.charts;
  have x_1 := D.charts;
  ∃ F,
    (∀ (q : SmoothPoincare.Master3.Cap.Body),
        F ((T.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) =
          (U.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) ∧
      ⇑F '' T.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j) =
          U.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j) ∧
        ∀ (q : ↑T.exterior),
          F ((T.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) =
            (U.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) ((T.alignedExteriorOnCut U f hf) q)
'SmoothPoincare.Master3.CircleExterior.Chart.exists_closingDiffeomorph_onCut' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_closingDiffeomorph {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (j : Bool) (hf : T.Aligned U f) (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) :
  have x := C.charts;
  have x_1 := D.charts;
  ∃ F,
    (∀ (q : SmoothPoincare.Master3.Cap.Body),
        F ((T.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) =
          (U.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) ∧
      ⇑F '' T.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j) =
          U.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j) ∧
        ∀ (q : ↑T.exterior),
          F ((T.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) =
            (U.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) ((T.alignedExterior U f hf) q)
'SmoothPoincare.Master3.CircleExterior.Chart.exists_closingDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## OrientedClosingTransport

[OrientedClosingTransport.lean](../../../SmoothPoincare/Master3/OrientedClosingTransport.lean) · SHA-256 `ab70deffcf21275ec7d570812245c96b31394ab3d5bdecf4c6ff943b6338e45b`

<details>
<summary>3 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.exists_oriented_closingDiffeomorph {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (j : Bool) (hf : T.AlignedOnCut U f) (ho : f.preservesOrientation A.host.orientation B.host.orientation)
  (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) :
  ∃ G,
    G.preservesOrientation (T.closedOrientedClosing j C).orientation (U.closedOrientedClosing j D).orientation ∧
      (∀ (q : SmoothPoincare.Master3.Cap.Body),
          G ((T.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) =
            (U.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) ∧
        ⇑G '' T.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j) =
            U.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j) ∧
          ∀ (q : ↑T.exterior),
            G ((T.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) q) =
              (U.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) ((T.alignedExteriorOnCut U f hf) q)
'SmoothPoincare.Master3.CircleExterior.Chart.exists_oriented_closingDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.closingBeltPair {A : SmoothPoincare.Master3.SpinCase}
  {T : SmoothPoincare.Master3.CircleExterior.Chart A} (j : Bool) (C : T.SmoothAtlas j)
  (hs :
    Nonempty
      (ContinuousMap.HomotopyEquiv (T.Closing (SmoothPoincare.Master3.Cap.attachingHomeomorph j))
        FirstOrderTwistor.StandardFourSphere)) :
  SmoothPoincare.Master3.BeltPair
'SmoothPoincare.Master3.CircleExterior.Chart.closingBeltPair' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_closingBeltPair_equivalent {A B : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (j : Bool) (hf : T.AlignedOnCut U f) (ho : f.preservesOrientation A.host.orientation B.host.orientation)
  (C : T.SmoothAtlas j) (D : U.SmoothAtlas j)
  (hs :
    Nonempty
      (ContinuousMap.HomotopyEquiv (T.Closing (SmoothPoincare.Master3.Cap.attachingHomeomorph j))
        FirstOrderTwistor.StandardFourSphere)) :
  ∃ (ht :
    Nonempty
      (ContinuousMap.HomotopyEquiv (U.Closing (SmoothPoincare.Master3.Cap.attachingHomeomorph j))
        FirstOrderTwistor.StandardFourSphere)),
    (SmoothPoincare.Master3.CircleExterior.Chart.closingBeltPair j C hs).Equivalent
      (SmoothPoincare.Master3.CircleExterior.Chart.closingBeltPair j D ht)
'SmoothPoincare.Master3.CircleExterior.Chart.exists_closingBeltPair_equivalent' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## SelectedCircleClosing

[SelectedCircleClosing.lean](../../../SmoothPoincare/Master3/SelectedCircleClosing.lean) · SHA-256 `e8c495c313c35877840088930094f7bf7c4e0fafd6f15f69f69d00ead0da4968`

<details>
<summary>10 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.selectedTurn {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : Bool
'SmoothPoincare.Master3.CircleExterior.Chart.selectedTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.matchesCap_iff_selectedTurn {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) :
  (∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection A.spin
            (SmoothPoincare.Master3.Cap.attachingFrameMap T j))) ↔
    j = T.selectedTurn
'SmoothPoincare.Master3.CircleExterior.Chart.matchesCap_iff_selectedTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.linearMatchesCap_iff_selectedTurn {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) :
  (∃ H,
      ⇑SmoothPoincare.Master3.Cap.linearBoundarySpinProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.linearHostSpinProjection T A.spin j)) ↔
    j = T.selectedTurn
'SmoothPoincare.Master3.CircleExterior.Chart.linearMatchesCap_iff_selectedTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4
'SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.selectedBelt_embedded {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  Manifold.IsSmoothEmbedding (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2)))
      (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤
      ⇑(T.beltMap (SmoothPoincare.Master3.Cap.attachingHomeomorph T.selectedTurn)) ∧
    Set.range ⇑(T.beltMap (SmoothPoincare.Master3.Cap.attachingHomeomorph T.selectedTurn)) =
      T.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph T.selectedTurn)
'SmoothPoincare.Master3.CircleExterior.Chart.selectedBelt_embedded' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing_simplyConnected {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : SimplyConnectedSpace T.selectedClosing.Carrier
'SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing_simplyConnected' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing_eulerChar {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  DifferentialGeometry.Homology.eulerChar ℚ ↧T.selectedClosing.Carrier = 2
'SmoothPoincare.Master3.CircleExterior.Chart.selectedClosing_eulerChar' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.chosenHostReturn_quotient {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ⟦T.chosenSpinHostReturn (SmoothPoincare.Master3.Cap.attachingHomeomorph T.selectedTurn)⟧ = ⟦A⟧
'SmoothPoincare.Master3.CircleExterior.Chart.chosenHostReturn_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.selectedTurn_aligned {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) {B : SmoothPoincare.Master3.SpinCase}
  (U : SmoothPoincare.Master3.CircleExterior.Chart B)
  (f :
    Diffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      A.host.Carrier B.host.Carrier ↑⊤)
  (hf : T.AlignedOnCut U f) (F : A.spin.Total ≃ₜ B.spin.Total)
  (hF :
    ∀ (u : A.spin.Total) (i : Fin 4),
      (B.spin.projection (F u)).columns i =
        tangentMap (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
          (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (⇑f) ((A.spin.projection u).columns i)) :
  T.selectedTurn = U.selectedTurn
'SmoothPoincare.Master3.CircleExterior.Chart.selectedTurn_aligned' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.BeltPair.Tube.chosenPairReturn_quotient {K : SmoothPoincare.Master3.BeltPair} (N : K.Tube)
  (j : Bool) : ⟦N.returnedPair j⟧ = ⟦K⟧
'SmoothPoincare.Master3.BeltPair.Tube.chosenPairReturn_quotient' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## SmoothCircleClosing

[SmoothCircleClosing.lean](../../../SmoothPoincare/Master3/SmoothCircleClosing.lean) · SHA-256 `1ff371c82c68b540900a1fd9925555fe79b334bfe7d8bb1d9f6dd1dc0472e8bf`

<details>
<summary>5 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.capModel :
  ModelWithCorners ℝ (ℂ × EuclideanSpace ℝ (Fin 2)) (ModelProd ℂ (EuclideanSpace ℝ (Fin 2)))
'SmoothPoincare.Master3.CircleExterior.Chart.capModel' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.collarTransition_smoothAt (j : Bool)
  (b : ℂ × ↑DifferentialGeometry.Topology.SphereTwo) (hb : b.1 ≠ 0) :
  ContMDiffAt SmoothPoincare.Master3.CircleExterior.Chart.capModel SmoothPoincare.Master3.CircleExterior.model (↑⊤)
    (SmoothPoincare.Master3.CircleExterior.Chart.collarTransition (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) b
'SmoothPoincare.Master3.CircleExterior.Chart.collarTransition_smoothAt' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) : Type
structure SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) : Type
number of parameters: 3
fields:
  SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas.charts : ChartedSpace (EuclideanSpace ℝ (Fin 4))
      (T.Closing (SmoothPoincare.Master3.Cap.attachingHomeomorph j))
  SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas.manifold : IsManifold
      (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (↑⊤)
      (T.Closing (SmoothPoincare.Master3.Cap.attachingHomeomorph j))
  SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas.cap_local : IsLocalDiffeomorph
      SmoothPoincare.Master3.CircleExterior.Chart.capModel (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤
      ⇑(T.openCap (SmoothPoincare.Master3.Cap.attachingHomeomorph j))
  SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas.exterior_local : IsLocalDiffeomorph
      (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤
      ⇑(T.openExterior (SmoothPoincare.Master3.Cap.attachingHomeomorph j))
constructor:
  SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas.mk {A : SmoothPoincare.Master3.SpinCase}
    {T : SmoothPoincare.Master3.CircleExterior.Chart A} {j : Bool}
    (charts : ChartedSpace (EuclideanSpace ℝ (Fin 4)) (T.Closing (SmoothPoincare.Master3.Cap.attachingHomeomorph j)))
    (manifold :
      IsManifold (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (↑⊤)
        (T.Closing (SmoothPoincare.Master3.Cap.attachingHomeomorph j)))
    (cap_local :
      IsLocalDiffeomorph SmoothPoincare.Master3.CircleExterior.Chart.capModel
        (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤
        ⇑(T.openCap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)))
    (exterior_local :
      IsLocalDiffeomorph (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
        (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤
        ⇑(T.openExterior (SmoothPoincare.Master3.Cap.attachingHomeomorph j))) :
    T.SmoothAtlas j
'SmoothPoincare.Master3.CircleExterior.Chart.SmoothAtlas' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.smoothAtlas {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) : T.SmoothAtlas j
'SmoothPoincare.Master3.CircleExterior.Chart.smoothAtlas' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.belt_smoothEmbedding {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) (C : T.SmoothAtlas j) :
  Manifold.IsSmoothEmbedding (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 2)))
      (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) ↑⊤
      ⇑(T.beltMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) ∧
    Set.range ⇑(T.beltMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) =
      T.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j)
'SmoothPoincare.Master3.CircleExterior.Chart.belt_smoothEmbedding' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## SmoothCircleExterior

[SmoothCircleExterior.lean](../../../SmoothPoincare/Master3/SmoothCircleExterior.lean) · SHA-256 `26e6968e96266c181f35678511f598fb5e9e51c9274b2375e8d2947a44e90268`

<details>
<summary>6 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.definingFunction {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (x : A.host.Carrier) : ℝ
'SmoothPoincare.Master3.CircleExterior.Chart.definingFunction' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.definingFunction_smooth {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ContMDiff (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (modelWithCornersSelf ℝ ℝ) (↑⊤) T.definingFunction
'SmoothPoincare.Master3.CircleExterior.Chart.definingFunction_smooth' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.sublevel_eq_exterior {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : {x | T.definingFunction x ≤ 0} = T.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.sublevel_eq_exterior' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.zeroLevel_eq_rim {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) : {x | T.definingFunction x = 0} = Set.range fun q => ↑(T.rim q)
'SmoothPoincare.Master3.CircleExterior.Chart.zeroLevel_eq_rim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.definingFunction_regular {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (x : A.host.Carrier) (hx : T.definingFunction x = 0) :
  ¬DifferentialGeometry.Topology.Morse.IsCriticalPointAt (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4)))
      T.definingFunction x
'SmoothPoincare.Master3.CircleExterior.Chart.definingFunction_regular' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exteriorManifoldWithBoundary {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) :
  ∃ C,
    have x := C;
    IsManifold (modelWithCornersEuclideanHalfSpace 4) ↑⊤ ↑T.exterior ∧
      ContMDiff (modelWithCornersEuclideanHalfSpace 4) (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (↑⊤)
          Subtype.val ∧
        (∀ (x_1 : ↑T.exterior), Function.Bijective ⇑(mfderiv% Subtype.val x_1)) ∧
          ∀ (x_1 : ↑T.exterior),
            (modelWithCornersEuclideanHalfSpace 4).IsBoundaryPoint x_1 ↔ ↑x_1 ∈ Set.range fun q => ↑(T.rim q)
'SmoothPoincare.Master3.CircleExterior.Chart.exteriorManifoldWithBoundary' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## TubeAxisDerivative

[TubeAxisDerivative.lean](../../../SmoothPoincare/Master3/TubeAxisDerivative.lean) · SHA-256 `ffa761d3e9c92661637ac70f1938d8149151ec76be80c2d12111e78b3eb570ec`

<details>
<summary>8 public declarations</summary>

```text
SmoothPoincare.Master3.CircleTube.AngleCoordinates : Type
'SmoothPoincare.Master3.CircleTube.AngleCoordinates' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.angleParam (p : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  SmoothPoincare.Master3.CircleTube.Model
'SmoothPoincare.Master3.CircleTube.angleParam' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.contMDiff_angleParam :
  ContMDiff (modelWithCornersSelf ℝ SmoothPoincare.Master3.CircleTube.AngleCoordinates)
    SmoothPoincare.Master3.CircleTube.tubeModel (↑⊤) SmoothPoincare.Master3.CircleTube.angleParam
'SmoothPoincare.Master3.CircleTube.contMDiff_angleParam' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.inAngle_axis (t r : ℝ) :
  SmoothPoincare.Master3.CircleTube.inAngle (t, r, 0) = (t, r, 0)
'SmoothPoincare.Master3.CircleTube.inAngle_axis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.fderiv_inAngle_axis (t r : ℝ)
  (v : SmoothPoincare.Master3.CircleTube.AngleCoordinates) :
  (fderiv ℝ SmoothPoincare.Master3.CircleTube.inAngle (t, r, 0)) v =
    (v.1, v.2.1, ↑(Circle.exp (2 * Real.pi * t)) * v.2.2)
'SmoothPoincare.Master3.CircleTube.fderiv_inAngle_axis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.IsAngleFrame {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (f : SmoothPoincare.Master3.CircleTube.AngleCoordinates → V.Carrier)
  (x : SmoothPoincare.Master3.CircleTube.AngleCoordinates) (a : SmoothPoincare.Master3.PositiveFrame V) : Prop
structure SmoothPoincare.Master3.CircleTube.IsAngleFrame
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (f : SmoothPoincare.Master3.CircleTube.AngleCoordinates → V.Carrier)
  (x : SmoothPoincare.Master3.CircleTube.AngleCoordinates) (a : SmoothPoincare.Master3.PositiveFrame V) : Prop
number of parameters: 4
fields:
  SmoothPoincare.Master3.CircleTube.IsAngleFrame.point_eq : a.point = f x
  SmoothPoincare.Master3.CircleTube.IsAngleFrame.derivative : ∀
      (v : SmoothPoincare.Master3.CircleTube.AngleCoordinates),
      (mfderiv% f x) v = SmoothPoincare.Master3.CircleTube.inFrame a v
constructor:
  SmoothPoincare.Master3.CircleTube.IsAngleFrame.mk
    {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
    {f : SmoothPoincare.Master3.CircleTube.AngleCoordinates → V.Carrier}
    {x : SmoothPoincare.Master3.CircleTube.AngleCoordinates} {a : SmoothPoincare.Master3.PositiveFrame V}
    (point_eq : a.point = f x)
    (derivative :
      ∀ (v : SmoothPoincare.Master3.CircleTube.AngleCoordinates),
        (mfderiv% f x) v = SmoothPoincare.Master3.CircleTube.inFrame a v) :
    SmoothPoincare.Master3.CircleTube.IsAngleFrame f x a
'SmoothPoincare.Master3.CircleTube.IsAngleFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.isAngleFrame_twist_axis
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (φ : SmoothPoincare.Master3.CircleTube.Model → V.Carrier) (t r : ℝ)
  (hφ :
    ContMDiffAt SmoothPoincare.Master3.CircleTube.tubeModel (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (↑⊤) φ
      (SmoothPoincare.Master3.CircleTube.angleParam (t, r, 0)))
  {a : SmoothPoincare.Master3.PositiveFrame V}
  (ha : SmoothPoincare.Master3.CircleTube.IsAngleFrame (φ ∘ SmoothPoincare.Master3.CircleTube.angleParam) (t, r, 0) a) :
  SmoothPoincare.Master3.CircleTube.IsAngleFrame
    (φ ∘ ⇑SmoothPoincare.Master3.CircleTube.twist ∘ SmoothPoincare.Master3.CircleTube.angleParam) (t, r, 0)
    (SmoothPoincare.Master3.PositiveFrame.normalRotate (Circle.exp (2 * Real.pi * t)) a)
'SmoothPoincare.Master3.CircleTube.isAngleFrame_twist_axis' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleTube.isAngleFrame_turnFrameLoop_axis
  {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold 4}
  (φ : SmoothPoincare.Master3.CircleTube.Model → V.Carrier) (r : ℝ) {a : SmoothPoincare.Master3.PositiveFrame V}
  (γ : Path a a)
  (hφ :
    ∀ (t : ↑unitInterval),
      ContMDiffAt SmoothPoincare.Master3.CircleTube.tubeModel (modelWithCornersSelf ℝ (EuclideanSpace ℝ (Fin 4))) (↑⊤) φ
        (SmoothPoincare.Master3.CircleTube.angleParam (↑t, r, 0)))
  (hγ :
    ∀ (t : ↑unitInterval),
      SmoothPoincare.Master3.CircleTube.IsAngleFrame (φ ∘ SmoothPoincare.Master3.CircleTube.angleParam) (↑t, r, 0)
        (γ t))
  (t : ↑unitInterval) :
  SmoothPoincare.Master3.CircleTube.IsAngleFrame
    (φ ∘ ⇑SmoothPoincare.Master3.CircleTube.twist ∘ SmoothPoincare.Master3.CircleTube.angleParam) (↑t, r, 0)
    ((SmoothPoincare.Master3.turnFrameLoop γ) t)
'SmoothPoincare.Master3.CircleTube.isAngleFrame_turnFrameLoop_axis' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## TubeSpinExistence

[TubeSpinExistence.lean](../../../SmoothPoincare/Master3/TubeSpinExistence.lean) · SHA-256 `7e992262d59584d70bbff0fbbf028c2b6a48c0ce49456abd973d627658fb1446`

<details>
<summary>9 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameNorth :
  C(SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
    SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameNorth' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.TubeSpinTotal {E : Type}
  (p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) : Type
'SmoothPoincare.Master3.CircleExterior.Chart.TubeSpinTotal' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection {E : Type} [TopologicalSpace E]
  (p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  C(SmoothPoincare.Master3.CircleExterior.Chart.TubeSpinTotal p,
    SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection_covering {E : Type} [TopologicalSpace E]
  {p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} (hp : IsCoveringMap p) :
  IsCoveringMap ⇑(SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection p)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection_covering' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection_twoSheets {E : Type} [TopologicalSpace E]
  {p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation}
  (hs :
    ∀ (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation),
      Nat.card ↑(p ⁻¹' {b}) = 2)
  (x : SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  Nat.card ↑(⇑(SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection p) ⁻¹' {x}) = 2
'SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection_twoSheets' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinTotal_locallyPathConnectedSpace {E : Type} [TopologicalSpace E]
  {p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} (hp : IsCoveringMap p) :
  LocallyPathConnectedSpace (SmoothPoincare.Master3.CircleExterior.Chart.TubeSpinTotal p)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinTotal_locallyPathConnectedSpace' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinTotal_pathConnectedSpace {E : Type} [TopologicalSpace E]
  {p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} [PathConnectedSpace E]
  (hp : IsCoveringMap p) : PathConnectedSpace (SmoothPoincare.Master3.CircleExterior.Chart.TubeSpinTotal p)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinTotal_pathConnectedSpace' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_tubeSpinExtension {E : Type} [TopologicalSpace E]
  {p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} [PathConnectedSpace E]
  [LocallyPathConnectedSpace E] (hp : IsCoveringMap p)
  (hs :
    ∀ (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation),
      Nat.card ↑(p ⁻¹' {b}) = 2) :
  ∃ H,
    ∀ (e : E),
      (SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection p) ↑(H e) =
        SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim (p e)
'SmoothPoincare.Master3.CircleExterior.Chart.exists_tubeSpinExtension' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection_vertical_moves {E : Type} [TopologicalSpace E]
  {p : E → SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation} (hp : IsCoveringMap p)
  (z : Circle) (d : ↑(Metric.closedBall 0 1))
  (u :
    ↑(⇑(SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection p) ⁻¹'
        {((z, d), SmoothPoincare.Master3.SpinFour.rotationProjection 1)}))
  (h :
    ∀ (v : ↑(p ⁻¹' {((z, SmoothPoincare.Master3.Cap.north), SmoothPoincare.Master3.SpinFour.rotationProjection 1)})),
      hp.monodromy
          (Path.Homotopic.Quotient.mk
            ((Path.refl (z, SmoothPoincare.Master3.Cap.north)).prod SmoothPoincare.Master3.SpinFour.fullTurn))
          v ≠
        v) :
  ⋯.monodromy (Path.Homotopic.Quotient.mk ((Path.refl (z, d)).prod SmoothPoincare.Master3.SpinFour.fullTurn)) u ≠ u
'SmoothPoincare.Master3.CircleExterior.Chart.tubeSpinProjection_vertical_moves' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## TubeSpinExtension

[TubeSpinExtension.lean](../../../SmoothPoincare/Master3/TubeSpinExtension.lean) · SHA-256 `ba2d36227002b16f150ea85d95d5bcdfb81e03a68354e634248d80e5a36578d8`

<details>
<summary>5 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim :
  C(SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation,
    SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRimFundamentalGroup
  (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) :
  FundamentalGroup (SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) b ≃*
    FundamentalGroup
      (SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
      (SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim b)
'SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRimFundamentalGroup' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.existsUnique_tubeSpinCharacter
  (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
  (χ :
    SmoothPoincare.Master3.SpinCharacter
      (SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) b) :
  ∃! ψ, MonoidHom.comp ψ (FundamentalGroup.map SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim b) = χ
'SmoothPoincare.Master3.CircleExterior.Chart.existsUnique_tubeSpinCharacter' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_tubeCoverHomeomorph_of_rimStabilizers.{u_1, u_2} {E : Type u_1}
  {F : Type u_2} [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E] [TopologicalSpace F]
  [PathConnectedSpace F] [LocallyPathConnectedSpace F]
  {p : E → SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation}
  {q : F → SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation}
  (hp : IsCoveringMap p) (hq : IsCoveringMap q)
  (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
  (u : ↑(p ⁻¹' {SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim b}))
  (v : ↑(q ⁻¹' {SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim b}))
  (h :
    ∀ (γ : FundamentalGroup (SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation) b),
      hp.monodromy ((FundamentalGroup.map SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim b) γ) u = u ↔
        hq.monodromy ((FundamentalGroup.map SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim b) γ) v = v) :
  ∃ H, H ↑u = ↑v ∧ q ∘ ⇑H = p
'SmoothPoincare.Master3.CircleExterior.Chart.exists_tubeCoverHomeomorph_of_rimStabilizers' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.extendTubeCoverHomeomorph.{u_1, u_2} {E : Type u_1} {F : Type u_2}
  [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E] [TopologicalSpace F] [PathConnectedSpace F]
  [LocallyPathConnectedSpace F]
  {p : E → SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation}
  {q : F → SmoothPoincare.Master3.CircleExterior.Chart.TubeBody × ↑SmoothPoincare.Master3.SpinFour.SpinRotation}
  (hp : IsCoveringMap p) (hq : IsCoveringMap q)
  [PreconnectedSpace ↑(p ⁻¹' Set.range ⇑SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim)]
  (L :
    ↑(p ⁻¹' Set.range ⇑SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim) ≃ₜ
      ↑(q ⁻¹' Set.range ⇑SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim))
  (hL : ∀ (x : ↑(p ⁻¹' Set.range ⇑SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim)), q ↑(L x) = p ↑x)
  (b : SmoothPoincare.Master3.Cap.Boundary × ↑SmoothPoincare.Master3.SpinFour.SpinRotation)
  (u : ↑(p ⁻¹' {SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim b})) :
  ∃! H, q ∘ ⇑H = p ∧ ∀ (x : ↑(p ⁻¹' Set.range ⇑SmoothPoincare.Master3.CircleExterior.Chart.tubeFrameRim)), H ↑x = ↑(L x)
'SmoothPoincare.Master3.CircleExterior.Chart.extendTubeCoverHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>

## TurnedTubeChoice

[TurnedTubeChoice.lean](../../../SmoothPoincare/Master3/TurnedTubeChoice.lean) · SHA-256 `dc735aaf40486f9520b9d1313d32b2f373dc6f99c54e8b44468a9d0b26763f77`

<details>
<summary>15 public declarations</summary>

```text
SmoothPoincare.Master3.CircleExterior.Chart.nativeFullTurn :
  Diffeomorph SmoothPoincare.Master3.CircleExterior.model SmoothPoincare.Master3.CircleExterior.model
    SmoothPoincare.Master3.CircleExterior.Model SmoothPoincare.Master3.CircleExterior.Model ↑⊤
'SmoothPoincare.Master3.CircleExterior.Chart.nativeFullTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap (oldLabel : Bool) :
  Diffeomorph SmoothPoincare.Master3.CircleExterior.model SmoothPoincare.Master3.CircleExterior.model
    SmoothPoincare.Master3.CircleExterior.Model SmoothPoincare.Master3.CircleExterior.Model ↑⊤
'SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap_attachment (j : Bool)
  (p : SmoothPoincare.Master3.CircleExterior.Model) :
  (SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap j)
      ((SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph !j) p) =
    (SmoothPoincare.Master3.Cap.ambientAttachingDiffeomorph j) p
'SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap_attachment' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap_norm (j : Bool)
  (p : SmoothPoincare.Master3.CircleExterior.Model) :
  ‖((SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap j) p).2‖ = ‖p.2‖
'SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap_norm' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap_apply (j : Bool)
  (p : SmoothPoincare.Master3.CircleExterior.Model) :
  SmoothPoincare.Master3.Cap.ambientTubeCoordinates ((SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap j) p) =
    (p.1, (SmoothPoincare.Master3.Cap.normalCoordinates p.2).1,
      (if j = true then ↑p.1 else ↑p.1⁻¹) * (SmoothPoincare.Master3.Cap.normalCoordinates p.2).2)
'SmoothPoincare.Master3.CircleExterior.Chart.turnToSwap_apply' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.ReparametrizedByTurn {A : SmoothPoincare.Master3.SpinCase}
  (T U : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) : Prop
'SmoothPoincare.Master3.CircleExterior.Chart.ReparametrizedByTurn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnExterior_eq {A : SmoothPoincare.Master3.SpinCase}
  (T U : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) (h : T.ReparametrizedByTurn U j) :
  T.exterior = U.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.turnExterior_eq' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnExteriorHomeomorph {A : SmoothPoincare.Master3.SpinCase}
  (T U : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) (h : T.ReparametrizedByTurn U j) :
  ↑T.exterior ≃ₜ ↑U.exterior
'SmoothPoincare.Master3.CircleExterior.Chart.turnExteriorHomeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_turnClosingDiffeomorph {A : SmoothPoincare.Master3.SpinCase}
  (T U : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) (h : T.ReparametrizedByTurn U j)
  (C : T.SmoothAtlas j) (D : U.SmoothAtlas !j) :
  ∃ F,
    (∀ (p : SmoothPoincare.Master3.Cap.Body),
        F ((T.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) p) =
          (U.capMap (SmoothPoincare.Master3.Cap.attachingHomeomorph !j)) p) ∧
      ⇑F '' T.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph j) =
          U.belt (SmoothPoincare.Master3.Cap.attachingHomeomorph !j) ∧
        ∀ (p : ↑T.exterior),
          F ((T.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph j)) p) =
            (U.exteriorMap (SmoothPoincare.Master3.Cap.attachingHomeomorph !j)) ((T.turnExteriorHomeomorph U j h) p)
'SmoothPoincare.Master3.CircleExterior.Chart.exists_turnClosingDiffeomorph' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.forwardTurn_coreFrame {A : SmoothPoincare.Master3.SpinCase}
  (T U : SmoothPoincare.Master3.CircleExterior.Chart A) (h : T.ReparametrizedByTurn U true) (z : Circle) :
  U.frame (z, 0) = SmoothPoincare.Master3.PositiveFrame.normalRotate z (T.frame (z, 0))
'SmoothPoincare.Master3.CircleExterior.Chart.forwardTurn_coreFrame' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.framedCore_bit_of_turn {A : SmoothPoincare.Master3.SpinCase}
  (T U : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) (h : T.ReparametrizedByTurn U j)
  (s : SmoothPoincare.Master3.SpinLift A.host) : U.framedCore.monodromyBit s = T.framedCore.monodromyBit s + 1
'SmoothPoincare.Master3.CircleExterior.Chart.framedCore_bit_of_turn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.matchingLabel_of_turn {A : SmoothPoincare.Master3.SpinCase}
  (T U : SmoothPoincare.Master3.CircleExterior.Chart A) (j k : Bool) (h : T.ReparametrizedByTurn U j)
  (s : SmoothPoincare.Master3.SpinLift A.host) :
  (∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s
            (SmoothPoincare.Master3.Cap.attachingFrameMap T k))) ↔
    ∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection s (SmoothPoincare.Master3.Cap.attachingFrameMap U !k))
'SmoothPoincare.Master3.CircleExterior.Chart.matchingLabel_of_turn' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnedTube {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) : SmoothPoincare.Master3.CircleExterior.Chart A
'SmoothPoincare.Master3.CircleExterior.Chart.turnedTube' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.turnedTube_reparametrized {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool) : T.ReparametrizedByTurn (T.turnedTube j) j
'SmoothPoincare.Master3.CircleExterior.Chart.turnedTube_reparametrized' depends on axioms: [propext, Classical.choice, Quot.sound]

SmoothPoincare.Master3.CircleExterior.Chart.exists_turnedTube_spinSelectedClosing {A : SmoothPoincare.Master3.SpinCase}
  (T : SmoothPoincare.Master3.CircleExterior.Chart A) (j : Bool)
  (h :
    ∃ H,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑H =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection A.spin
            (SmoothPoincare.Master3.Cap.attachingFrameMap T j))) :
  have U := T.turnedTube j;
  let H := SmoothPoincare.Master3.Cap.attachingHomeomorph j;
  let H' := SmoothPoincare.Master3.Cap.attachingHomeomorph !j;
  (∃ Hs,
      SmoothPoincare.Master3.Cap.boundaryProjection ∘ ⇑Hs =
        ⇑(SmoothPoincare.Master3.Cap.HostSpinPullback.projection A.spin
            (SmoothPoincare.Master3.Cap.attachingFrameMap U !j))) ∧
    ∃ F, (∀ (p : SmoothPoincare.Master3.Cap.Body), F ((T.capMap H) p) = (U.capMap H') p) ∧ ⇑F '' T.belt H = U.belt H'
'SmoothPoincare.Master3.CircleExterior.Chart.exists_turnedTube_spinSelectedClosing' depends on axioms: [propext, Classical.choice, Quot.sound]
```

</details>
