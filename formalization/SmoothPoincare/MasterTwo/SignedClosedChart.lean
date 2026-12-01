import SmoothPoincare.MasterTwo.SignedClosedChartCartesian
import SmoothPoincare.MasterTwo.SignedChartGeometry
import DifferentialGeometry.Tensor.Exterior.Model

/-! # Harmonic projections of the actual smooth closed chart pullback

M2F-03-E03 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The coefficients belong to the original field evaluated through the given inverse chart.
-/

noncomputable section

open Bundle DifferentialGeometry Filter Manifold Set
open scoped ContDiff Manifold Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "Alt" k => PoleModel [⋀^Fin k]→L[ℝ] ℝ

variable {H X : Type*} [TopologicalSpace H] [TopologicalSpace X] [ChartedSpace H X]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ X] [I.Boundaryless]

/-- The actual inverse-chart pullback, expressed as a Euclidean alternating form. -/
def signedChartPullback (C : PartialDiffeomorph I 𝓘₄ X PoleModel ∞)
    (β : DifferentialForm I X 2) (z : PoleModel) : PoleTwoForm :=
  (β (C.symm z)).compContinuousLinearMap (mfderiv 𝓘₄ I C.symm z)

private theorem signedChartPullback_germ (C : PartialDiffeomorph I 𝓘₄ X PoleModel ∞)
    (β : DifferentialForm I X 2) {x : PoleModel} (hx : x ∈ C.target) :
    ContDiffAt ℝ ∞ (signedChartPullback C β) x ∧
      (β.exteriorDerivative = 0 → extDeriv (signedChartPullback C β) x = 0) := by
  let q := C.symm x
  let c := extChartAt I q
  let T : PoleModel → PoleModel := c ∘ C.symm
  let e := trivializationAt (Alt 2) (Bundle.continuousAlternatingMap ℝ (Fin 2) PoleModel
    (TangentSpace I (M := X)) ℝ (Bundle.Trivial X ℝ)) q
  let rep : PoleModel → PoleTwoForm := fun y => (e ⟨c.symm y, β (c.symm y)⟩).2
  have hsrc : ∀ᶠ y in 𝓝 x, y ∈ C.target ∧ C.symm y ∈ c.source := by
    have hC := C.symm.contMDiffOn.contMDiffAt (C.open_target.mem_nhds hx)
    have hpre := hC.continuousAt.preimage_mem_nhds (extChartAt_source_mem_nhds q (I := I))
    filter_upwards [C.open_target.mem_nhds hx, hpre] with y hy hyc using ⟨hy, hyc⟩
  have hT {y : PoleModel} (hy : y ∈ C.target) (hyc : C.symm y ∈ c.source) :
      ContDiffAt ℝ ∞ T y := by
    have hchart : C.symm y ∈ (chartAt H q).source := by
      rw [← extChartAt_source (I := I)]
      exact hyc
    exact ((contMDiffAt_extChartAt' (I := I) (x := q) (n := ∞) hchart).comp y
      (C.symm.contMDiffOn.contMDiffAt (C.open_target.mem_nhds hy))).contDiffAt
  have hxsource : q ∈ c.source := mem_extChartAt_source q
  have hxT : T x ∈ c.target := c.map_source hxsource
  have hrep : ContDiffAt ℝ ∞ rep (T x) :=
    (DifferentialForm.localRep_contDiffOn β q).contDiffAt
      ((isOpen_extChartAt_target (I := I) q).mem_nhds hxT)
  have hrepEq : signedChartPullback C β =ᶠ[𝓝 x]
      fun y => (rep (T y)).compContinuousLinearMap (fderiv ℝ T y) := by
    filter_upwards [hsrc] with y hy
    have hchart : C.symm y ∈ (chartAt H q).source := by
      rw [← extChartAt_source (I := I)]
      exact hy.2
    have hcY : T y ∈ c.target := c.map_source hy.2
    have hCI : ContMDiffAt 𝓘₄ I ∞ C.symm y :=
      C.symm.contMDiffOn.contMDiffAt (C.open_target.mem_nhds hy.1)
    have hnear : c.symm ∘ T =ᶠ[𝓝 y] C.symm := by
      filter_upwards [hCI.continuousAt.preimage_mem_nhds (extChartAt_source_mem_nhds' hy.2)]
        with z hz using c.left_inv hz
    have hcs : ContMDiffAt 𝓘₄ I ∞ c.symm (T y) :=
      (contMDiffOn_extChartAt_symm q).contMDiffAt
        ((isOpen_extChartAt_target (I := I) q).mem_nhds hcY)
    have hd := mfderiv_comp (I := 𝓘₄) (I' := 𝓘₄) (I'' := I) y
      (hcs.mdifferentiableAt (by simp))
      ((hT hy.1 hy.2).contMDiffAt.mdifferentiableAt (by simp))
    rw [hnear.mfderiv_eq, mfderiv_eq_fderiv] at hd
    have htr := TangentBundle.symmL_trivializationAt (I := I) hchart
    rw [ModelWithCorners.Boundaryless.range_eq_univ (I := I), mfderivWithin_univ] at htr
    have hre : rep (T y) = (β (C.symm y)).compContinuousLinearMap
        (mfderiv 𝓘₄ I c.symm (T y)) := by
      dsimp only [rep, e, T, Function.comp_apply]
      rw [c.left_inv hy.2, continuousAlternatingMap_trivializationAt_apply, htr]
    have hda (v : PoleModel) :
        (mfderiv 𝓘₄ I C.symm y) v =
          (mfderiv 𝓘₄ I c.symm (T y)) ((fderiv ℝ T y) v) :=
      DFunLike.congr_fun hd v
    rw [signedChartPullback, hre]
    ext v
    change β (C.symm y) (fun i => mfderiv 𝓘₄ I C.symm y (v i)) =
      β (C.symm y) (fun i => mfderiv 𝓘₄ I c.symm (T y) (fderiv ℝ T y (v i)))
    exact congrArg (β (C.symm y)) (funext fun i => hda (v i))
  have hTm := hT hx hxsource
  have hDiff : ContDiffAt ℝ ∞
      (fun y => (rep (T y)).compContinuousLinearMap (fderiv ℝ T y)) x := by
    have hfd : ContDiffAt ℝ ∞ (fderiv ℝ T) x := hTm.fderiv_right (by simp)
    have hCLM := (ContinuousAlternatingMap.compContinuousLinearMapCLM_contDiff_of_space_real
      (F₁ := PoleModel) (F₁' := PoleModel) (F₂ := ℝ) (ι := Fin 2)).of_le
        (show (∞ : ℕ∞ω) ≤ ⊤ from le_top)
    exact (hCLM.contDiffAt.comp x hfd).clm_apply (hrep.comp x hTm)
  refine ⟨hDiff.congr_of_eventuallyEq hrepEq, fun hClosed => ?_⟩
  have hext : extDeriv rep (T x) = 0 := by
    have he := DifferentialForm.exteriorDerivative_localRepresentation (α := β)
      hxsource (BoundarylessManifold.isInteriorPoint (I := I) (M := X) (x := q))
    change (trivializationAt (Alt 3) (Bundle.continuousAlternatingMap ℝ (Fin 3) PoleModel
      (TangentSpace I (M := X)) ℝ (Bundle.Trivial X ℝ)) q ⟨q, β.exteriorDerivative q⟩).2
        = extDeriv rep (T x) at he
    rw [hClosed] at he
    refine he.symm.trans ?_
    rw [continuousAlternatingMap_trivializationAt_apply]
    ext v
    rfl
  rw [hrepEq.extDeriv_eq, extDeriv_pullback (hrep.differentiableAt (by simp)) hTm (by simp), hext]
  ext v
  rfl

/-- Smoothness in the alternating-map norm on the chart target, before taking
Cartesian components. This also applies to a chart centered at an ordinary cut. -/
theorem contDiffAt_inverseChartTwoForm
    (C : PartialDiffeomorph I 𝓘₄ X PoleModel ∞) (β : DifferentialForm I X 2)
    {z : PoleModel} (hz : z ∈ C.target) :
    ContDiffAt ℝ ∞ (signedChartPullback C β) z :=
  (signedChartPullback_germ C β hz).1

/-- The actual inverse-chart pullback has smooth Cartesian evaluations
throughout the chart target. -/
theorem signedChartFormCoordinates_contDiffOn
    (C : PartialDiffeomorph I 𝓘₄ X PoleModel ∞) (β : DifferentialForm I X 2) :
    ContDiffOn ℝ ∞ (signedChartFormCoordinates C β) C.target := by
  intro x hx
  exact (signedCartesianCoefficients_contDiffAt (signedChartPullback_germ C β hx).1).contDiffWithinAt

/-- The original smooth closed form supplies the harmonic scalar of its own
chart pullback once the native chart is identified with positive flat chirality. -/
theorem signedChartProjection_harmonic
    (C : PartialDiffeomorph I 𝓘₄ X PoleModel ∞) (β : DifferentialForm I X 2)
    (hβ : β.exteriorDerivative = 0) {U : Set PoleModel} (hU : IsOpen U) (hsub : U ⊆ C.target)
    (hstar : ∀ z ∈ U, flatCoordinateStar (signedChartFormCoordinates C β z).ofLp =
      (signedChartFormCoordinates C β z).ofLp) (γ : EuclideanSpace ℝ (Fin 6)) :
    InnerProductSpace.HarmonicOnNhd (fun z => ⟪signedChartFormCoordinates C β z, γ⟫) U :=
  signedCartesianProjection_harmonic hU (signedChartPullback C β)
    (fun _ hx => (signedChartPullback_germ C β (hsub hx)).1)
    (fun _ hx => (signedChartPullback_germ C β (hsub hx)).2 hβ) hstar γ

variable {M : Type*} [TopologicalSpace M] [T1Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale}

/-- The same marked puncture member supplies the scalar on every admitted chart. -/
theorem signedMarkedProjection_harmonic (d : RiemannianHodgeContract I g ν p s)
    (β : poleSpace I d) (C : PartialDiffeomorph I 𝓘₄ (poleOpen p) PoleModel ∞)
    {U : Set PoleModel} (hU : IsOpen U) (hsub : U ⊆ C.target)
    (hstar : ∀ z ∈ U, flatCoordinateStar (signedChartFormCoordinates C β.val z).ofLp =
      (signedChartFormCoordinates C β.val z).ofLp) (γ : EuclideanSpace ℝ (Fin 6)) :
    InnerProductSpace.HarmonicOnNhd (fun z => ⟪signedChartFormCoordinates C β.val z, γ⟫) U :=
  signedChartProjection_harmonic C β.val ((mem_poleSpace I d β.val).mp β.property).1
    hU hsub hstar γ

end SmoothPoincare.MasterTwo
