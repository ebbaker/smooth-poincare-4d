import DifferentialGeometry.Analysis.Integration.Measure.Parametric.FiniteIntegral
import DifferentialGeometry.Tensor.Exterior.ModelDifferentialForm
import Mathlib.Analysis.Normed.Module.Alternating.Curry
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-! # The rotation homotopy identity in product coordinates

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
The time variable is the second product coordinate. It is placed in the
first form slot in the contraction.
-/

open MeasureTheory Set ContinuousAlternatingMap
open scoped ContDiff
attribute [local instance] MeasureTheory.Measure.Subtype.measureSpace

noncomputable section

namespace SmoothPoincare.QAF

local instance : IsFiniteMeasure (volume : Measure (Icc (0 : ℝ) 1)) where
  measure_univ_lt_top := by
    rw [MeasureTheory.Measure.Subtype.volume_univ measurableSet_Icc.nullMeasurableSet]
    exact isCompact_Icc.measure_lt_top

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private abbrev CylinderTwoForm (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  (E × ℝ) [⋀^Fin 2]→L[ℝ] ℝ

private abbrev ModelOneForm (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  E [⋀^Fin 1]→L[ℝ] ℝ

private def cylinderSpatial : E →L[ℝ] E × ℝ := ContinuousLinearMap.inl ℝ E ℝ

private def cylinderTime : E × ℝ := (0, 1)

/-- Insert the unit time vector in the first slot and restrict the remaining slot to space. -/
def contractCylinderTime : CylinderTwoForm E →L[ℝ] ModelOneForm E :=
  (compContinuousLinearMapCLM cylinderSpatial).comp
    ((ContinuousLinearMap.apply ℝ ((E × ℝ) [⋀^Fin 1]→L[ℝ] ℝ) cylinderTime).comp
      ContinuousAlternatingMap.curryLeftLI.toContinuousLinearMap)

@[simp]
theorem contractCylinderTime_apply (a : CylinderTwoForm E) (v : E) :
    contractCylinderTime a ![v] = a ![(0, 1), (v, 0)] := by
  change a (Matrix.vecCons (0, 1) (fun i => cylinderSpatial (![v] i))) = _
  apply congrArg a
  funext i
  fin_cases i <;> rfl

/-- Actual integral of the time contraction over the fixed unit interval. -/
def cylinderHomotopyIntegral (η : E × ℝ → CylinderTwoForm E) (x : E) :
    ModelOneForm E :=
  ∫ t : Icc (0 : ℝ) 1, contractCylinderTime (η (x, t))

/-- The integrated contraction is smooth on the entire spatial chart. -/
theorem contDiffOn_cylinderHomotopyIntegral {U : Set E} (hU : IsOpen U)
    {η : E × ℝ → CylinderTwoForm E}
    (hη : ContDiffOn ℝ ∞ η (U ×ˢ (univ : Set ℝ))) :
    ContDiffOn ℝ ∞ (cylinderHomotopyIntegral η) U := by
  exact DifferentialGeometry.Integral.Measure.contDiffOn_integral_subtype_of_isCompact
    ⊤ isCompact_Icc (volume : Measure (Icc (0 : ℝ) 1)) hU (hU.prod isOpen_univ)
    (prod_mono_right (subset_univ _))
    (contractCylinderTime.contDiff.comp_contDiffOn hη)

private theorem hasFDerivAt_cylinderHomotopyIntegral {U : Set E} (hU : IsOpen U)
    {η : E × ℝ → CylinderTwoForm E}
    (hη : ContDiffOn ℝ ∞ η (U ×ˢ (univ : Set ℝ))) {x : E} (hx : x ∈ U) :
    HasFDerivAt (cylinderHomotopyIntegral η)
      (∫ t : Icc (0 : ℝ) 1,
        (fderiv ℝ (fun p => contractCylinderTime (η p)) (x, t)).comp cylinderSpatial) x := by
  let F : E × ℝ → ModelOneForm E := fun p => contractCylinderTime (η p)
  have hF : ContDiffOn ℝ ∞ F (U ×ˢ (univ : Set ℝ)) :=
    (contractCylinderTime (E := E)).contDiff.comp_contDiffOn hη
  have hOpen : IsOpen (U ×ˢ (univ : Set ℝ)) := hU.prod isOpen_univ
  have hDf : ContinuousOn
      (fun p : E × ℝ => (fderiv ℝ F p).comp cylinderSpatial) (U ×ˢ (univ : Set ℝ)) :=
    (hF.continuousOn_fderiv_of_isOpen hOpen (by simp)).clm_comp continuousOn_const
  apply DifferentialGeometry.Integral.Measure.hasFDerivAt_integral_compactOn volume hU
    (fun v (t : Icc (0 : ℝ) 1) => F (v, t))
    (fun v (t : Icc (0 : ℝ) 1) => (fderiv ℝ F (v, t)).comp cylinderSpatial)
  · exact hF.continuousOn.comp (by fun_prop) (fun p hp => ⟨hp.1, mem_univ _⟩)
  · exact hDf.comp (by fun_prop) (fun p hp => ⟨hp.1, mem_univ _⟩)
  · intro v hv t
    have hp : (v, (t : ℝ)) ∈ U ×ˢ (univ : Set ℝ) := ⟨hv, mem_univ _⟩
    have hD := ((hF.contDiffAt (hOpen.mem_nhds hp)).differentiableAt
      (by simp : (∞ : WithTop ℕ∞) ≠ 0)).hasFDerivAt
    have hpath : HasFDerivAt (fun z : E => (z, (t : ℝ))) cylinderSpatial v :=
      (hasFDerivAt_id v).prodMk (hasFDerivAt_const (t : ℝ) v)
    exact hD.comp v hpath
  · exact hx

/-- The spatial two-form obtained by fixing the time coordinate. -/
def cylinderHorizontal : CylinderTwoForm E →L[ℝ] (E [⋀^Fin 2]→L[ℝ] ℝ) :=
  compContinuousLinearMapCLM cylinderSpatial

private theorem cylinderMixedDerivative (η : E × ℝ → CylinderTwoForm E)
    (x : E) (t : ℝ) (hη : DifferentiableAt ℝ η (x, t))
    (hclosed : extDeriv η (x, t) = 0) :
    alternatizeUncurryFin
        ((fderiv ℝ (fun p => contractCylinderTime (η p)) (x, t)).comp cylinderSpatial) =
      cylinderHorizontal (fderiv ℝ η (x, t) cylinderTime) := by
  have hF := ((contractCylinderTime (E := E)).hasFDerivAt.comp (x, t)
    hη.hasFDerivAt).fderiv
  change fderiv ℝ (fun p => contractCylinderTime (η p)) (x, t) = _ at hF
  rw [hF]
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = ![v 0, v 1] := by
    funext i
    fin_cases i <;> rfl
  rw [hv]
  let w := ![cylinderTime, cylinderSpatial (v 0), cylinderSpatial (v 1)]
  have hc := DFunLike.congr_fun hclosed w
  rw [extDeriv, alternatizeUncurryFin_apply, Fin.sum_univ_three] at hc
  have hw₀ : Fin.removeNth (0 : Fin 3) w = ![cylinderSpatial (v 0), cylinderSpatial (v 1)] := by
    funext i
    fin_cases i <;> rfl
  have hw₁ : Fin.removeNth (1 : Fin 3) w = ![cylinderTime, cylinderSpatial (v 1)] := by
    funext i
    fin_cases i <;> rfl
  have hw₂ : Fin.removeNth (2 : Fin 3) w = ![cylinderTime, cylinderSpatial (v 0)] := by
    funext i
    fin_cases i <;> rfl
  rw [hw₀, hw₁, hw₂] at hc
  rw [alternatizeUncurryFin_apply, Fin.sum_univ_two]
  have hv₀ : Fin.removeNth (0 : Fin 2) ![v 0, v 1] = ![v 1] := by
    funext i
    fin_cases i
    rfl
  have hv₁ : Fin.removeNth (1 : Fin 2) ![v 0, v 1] = ![v 0] := by
    funext i
    fin_cases i
    rfl
  rw [hv₀, hv₁]
  have hslice (a : CylinderTwoForm E) :
      cylinderHorizontal a ![v 0, v 1] = a ![cylinderSpatial (v 0), cylinderSpatial (v 1)] := by
    change a (cylinderSpatial ∘ ![v 0, v 1]) = _
    apply congrArg a
    funext i
    fin_cases i <;> rfl
  rw [hslice]
  have hrel :
      fderiv ℝ η (x, t) cylinderTime ![cylinderSpatial (v 0), cylinderSpatial (v 1)] -
        fderiv ℝ η (x, t) (cylinderSpatial (v 0)) ![cylinderTime, cylinderSpatial (v 1)] +
        fderiv ℝ η (x, t) (cylinderSpatial (v 1)) ![cylinderTime, cylinderSpatial (v 0)] = 0 := by
    change
      (-1 : ℤ) ^ 0 • fderiv ℝ η (x, t) cylinderTime
          ![cylinderSpatial (v 0), cylinderSpatial (v 1)] +
        (-1 : ℤ) ^ 1 • fderiv ℝ η (x, t) (cylinderSpatial (v 0))
          ![cylinderTime, cylinderSpatial (v 1)] +
        (-1 : ℤ) ^ 2 • fderiv ℝ η (x, t) (cylinderSpatial (v 1))
          ![cylinderTime, cylinderSpatial (v 0)] = (0 : ℝ) at hc
    simpa [sub_eq_add_neg] using hc
  change
    (-1 : ℤ) ^ 0 • contractCylinderTime
        (fderiv ℝ η (x, t) (cylinderSpatial (v 0))) ![v 1] +
      (-1 : ℤ) ^ 1 • contractCylinderTime
        (fderiv ℝ η (x, t) (cylinderSpatial (v 1))) ![v 0] =
      fderiv ℝ η (x, t) cylinderTime ![cylinderSpatial (v 0), cylinderSpatial (v 1)]
  simp only [pow_zero, one_zsmul, pow_one, neg_zsmul, contractCylinderTime_apply]
  change
    fderiv ℝ η (x, t) (cylinderSpatial (v 0)) ![cylinderTime, cylinderSpatial (v 1)] +
      -fderiv ℝ η (x, t) (cylinderSpatial (v 1)) ![cylinderTime, cylinderSpatial (v 0)] =
    fderiv ℝ η (x, t) cylinderTime ![cylinderSpatial (v 0), cylinderSpatial (v 1)]
  linarith

/-- For a closed two-form on a product, differentiating its horizontal
restriction gives the spatial exterior derivative of its time contraction. -/
theorem hasDerivAt_cylinderHorizontal_of_closed (η : E × ℝ → CylinderTwoForm E)
    (x : E) (t : ℝ) (hη : DifferentiableAt ℝ η (x, t))
    (hclosed : extDeriv η (x, t) = 0) :
    HasDerivAt (fun q => cylinderHorizontal (η (x, q)))
      (extDeriv (fun y => contractCylinderTime (η (y, t))) x) t := by
  have hpath : HasFDerivAt (fun y : E => (y, t)) cylinderSpatial x :=
    (hasFDerivAt_id x).prodMk (hasFDerivAt_const t x)
  have hspatial :
      fderiv ℝ (fun y => contractCylinderTime (η (y, t))) x =
        (fderiv ℝ (fun p => contractCylinderTime (η p)) (x, t)).comp cylinderSpatial := by
    have hF := (contractCylinderTime (E := E)).hasFDerivAt.comp (x, t) hη.hasFDerivAt
    change HasFDerivAt (fun p => contractCylinderTime (η p)) _ (x, t) at hF
    exact (hF.comp x hpath).fderiv.trans
      (congrArg (fun D => D.comp (cylinderSpatial (E := E))) hF.fderiv.symm)
  rw [extDeriv, hspatial, cylinderMixedDerivative η x t hη hclosed]
  have ht := hη.hasFDerivAt.comp t ((hasFDerivAt_const x t).prodMk (hasFDerivAt_id t))
  exact ((cylinderHorizontal (E := E)).hasFDerivAt.comp t ht).hasDerivAt

/-- Local homotopy identity for a closed, smooth two-form on a product chart.
The primitive is the actual integrated time contraction. -/
theorem extDeriv_cylinderHomotopyIntegral {U : Set E} (hU : IsOpen U)
    {η : E × ℝ → CylinderTwoForm E}
    (hη : ContDiffOn ℝ ∞ η (U ×ˢ (univ : Set ℝ)))
    (hclosed : ∀ p ∈ U ×ˢ (univ : Set ℝ), extDeriv η p = 0) {x : E} (hx : x ∈ U) :
    extDeriv (cylinderHomotopyIntegral η) x =
      cylinderHorizontal (η (x, 1)) - cylinderHorizontal (η (x, 0)) := by
  let F : E × ℝ → ModelOneForm E := fun p => contractCylinderTime (η p)
  let D (t : ℝ) := (fderiv ℝ F (x, t)).comp cylinderSpatial
  let L := alternatizeUncurryFinCLM (n := 1) ℝ E ℝ
  have hOpen : IsOpen (U ×ˢ (univ : Set ℝ)) := hU.prod isOpen_univ
  have hF : ContDiffOn ℝ ∞ F (U ×ˢ (univ : Set ℝ)) :=
    (contractCylinderTime (E := E)).contDiff.comp_contDiffOn hη
  have hD : Continuous D := by
    have h := hF.continuousOn_fderiv_of_isOpen hOpen (by simp)
    rw [← continuousOn_univ]
    exact (h.comp (continuousOn_const.prodMk continuousOn_id)
      (fun t _ => ⟨hx, mem_univ t⟩)).clm_comp continuousOn_const
  have hηdiff (t : ℝ) : DifferentiableAt ℝ η (x, t) :=
    (hη.contDiffAt (hOpen.mem_nhds ⟨hx, mem_univ t⟩)).differentiableAt (by simp)
  have hderiv (t : ℝ) : HasDerivAt (fun t => cylinderHorizontal (η (x, t))) (L (D t)) t := by
    rw [show L (D t) = cylinderHorizontal (fderiv ℝ η (x, t) cylinderTime) from
      cylinderMixedDerivative η x t (hηdiff t) (hclosed _ ⟨hx, mem_univ t⟩)]
    have ht := (hηdiff t).hasFDerivAt.comp t
      ((hasFDerivAt_const x t).prodMk (hasFDerivAt_id t))
    exact ((cylinderHorizontal (E := E)).hasFDerivAt.comp t ht).hasDerivAt
  have hFTC := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hderiv t)
    ((L.continuous.comp hD).intervalIntegrable 0 1)
  let : NormedAddCommGroup (E →L[ℝ] ModelOneForm E) :=
    ContinuousLinearMap.toNormedAddCommGroup
  have hint : Integrable (fun t : Icc (0 : ℝ) 1 => D t) volume := by
    have hc : Continuous (fun t : Icc (0 : ℝ) 1 => D t) := hD.comp continuous_subtype_val
    exact integrableOn_univ.mp (hc.continuousOn.integrableOn_compact isCompact_univ)
  calc
    extDeriv (cylinderHomotopyIntegral η) x = L (∫ t : Icc (0 : ℝ) 1, D t) := by
      exact congrArg L (hasFDerivAt_cylinderHomotopyIntegral hU hη hx).fderiv
    _ = ∫ t : Icc (0 : ℝ) 1, L (D t) := by
      have hL := ContinuousLinearMap.integral_comp_comm
        (𝕜 := ℝ) (E := E →L[ℝ] ModelOneForm E) (Fₗ := E [⋀^Fin 2]→L[ℝ] ℝ)
        (μ := (volume : Measure (Icc (0 : ℝ) 1))) L hint
      exact hL.symm
    _ = ∫ t in (0 : ℝ)..1, L (D t) := by
      rw [integral_subtype measurableSet_Icc (fun t : ℝ => L (D t)),
        integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le zero_le_one]
    _ = _ := hFTC

end SmoothPoincare.QAF
