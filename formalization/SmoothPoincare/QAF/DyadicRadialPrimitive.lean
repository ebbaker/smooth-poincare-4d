import SmoothPoincare.QAF.SphereHomotopy
import SmoothPoincare.QAF.SphereParameterIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds

/-! # Radial transport of the initial angular primitive

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
-/

open MeasureTheory Set ContinuousAlternatingMap
open scoped ContDiff

noncomputable section

namespace SmoothPoincare.QAF

attribute [local instance] MeasureTheory.Measure.Subtype.measureSpace

local instance : IsFiniteMeasure (volume : Measure (Icc (0 : ℝ) 1)) where
  measure_univ_lt_top := by
    rw [MeasureTheory.Measure.Subtype.volume_univ measurableSet_Icc.nullMeasurableSet]
    exact isCompact_Icc.measure_lt_top

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private abbrev AngularOneForm (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  E [⋀^Fin 1]→L[ℝ] ℝ

private abbrev RadialTwoForm (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  (E × ℝ) [⋀^Fin 2]→L[ℝ] ℝ

/-- The time contraction integrated between the initial and current radius. -/
def radialIncrement (η : E × ℝ → RadialTwoForm E) (s : ℝ) (y : E × ℝ) :
    AngularOneForm E :=
  ∫ t in s..y.2, contractCylinderTime (η (y.1, t))

private def radiusParameter (s : ℝ) (z : (E × ℝ) × ℝ) : E × ℝ :=
  (z.1.1, s + (z.1.2 - s) * z.2)

private theorem contDiff_radiusParameter (s : ℝ) :
    ContDiff ℝ ∞ (radiusParameter (E := E) s) := by
  unfold radiusParameter
  fun_prop

omit [NormedAddCommGroup E] [NormedSpace ℝ E] in
private theorem radiusParameter_mem {U : Set E} {J : Set ℝ} (hJ : Convex ℝ J)
    {s : ℝ} (hs : s ∈ J) {z : (E × ℝ) × ℝ} (hz : z ∈ (U ×ˢ J) ×ˢ Icc (0 : ℝ) 1) :
    radiusParameter s z ∈ U ×ˢ J := by
  refine ⟨hz.1.1, ?_⟩
  change s + (z.1.2 - s) * z.2 ∈ J
  have hEnd : s + (z.1.2 - s) = z.1.2 := by ring
  have h := hJ.add_smul_mem hs (hEnd ▸ hz.1.2) hz.2
  simpa [smul_eq_mul, mul_comm] using h

private theorem radialIncrement_eq_integral_unit (η : E × ℝ → RadialTwoForm E)
    (s : ℝ) (y : E × ℝ) :
    radialIncrement η s y =
      ∫ t : Icc (0 : ℝ) 1, (y.2 - s) • contractCylinderTime (η (radiusParameter s (y, t))) := by
  let p (t : ℝ) := contractCylinderTime (η (y.1, t))
  change (∫ t in s..y.2, p t) =
    ∫ t : Icc (0 : ℝ) 1, (y.2 - s) • p (s + (y.2 - s) * t)
  rw [integral_subtype measurableSet_Icc (fun t : ℝ => (y.2 - s) • p (s + (y.2 - s) * t)),
    integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one,
    intervalIntegral.integral_smul, intervalIntegral.smul_integral_comp_add_mul p]
  rw [show s + (y.2 - s) * 1 = y.2 by ring]
  simp

/-- The angular increment is smooth jointly in the angular variables and the radius
throughout an open radial interval that contains the initial radius. -/
theorem contDiffOn_radialIncrement {U : Set E} {J : Set ℝ}
    (hU : IsOpen U) (hJ : IsOpen J) (hJconv : Convex ℝ J)
    {s : ℝ} (hs : s ∈ J) {η : E × ℝ → RadialTwoForm E}
    (hη : ContDiffOn ℝ ∞ η (U ×ˢ J)) :
    ContDiffOn ℝ ∞ (radialIncrement η s) (U ×ˢ J) := by
  let Ω := (radiusParameter (E := E) s) ⁻¹' (U ×ˢ J)
  have hΩ : IsOpen Ω := (hU.prod hJ).preimage (contDiff_radiusParameter s).continuous
  have hsub : (U ×ˢ J) ×ˢ Icc (0 : ℝ) 1 ⊆ Ω :=
    fun _ hz => radiusParameter_mem hJconv hs hz
  have hF : ContDiffOn ℝ ∞
      (fun z : (E × ℝ) × ℝ => (z.1.2 - s) • contractCylinderTime (η (radiusParameter s z))) Ω := by
    have hScale : ContDiff ℝ ∞ (fun z : (E × ℝ) × ℝ => z.1.2 - s) := by fun_prop
    exact hScale.contDiffOn.smul ((contractCylinderTime (E := E)).contDiff.comp_contDiffOn
      (hη.comp (contDiff_radiusParameter s).contDiffOn (fun _ hz => hz)))
  refine (DifferentialGeometry.Integral.Measure.contDiffOn_integral_subtype_of_isCompact
    ⊤ isCompact_Icc (volume : Measure (Icc (0 : ℝ) 1)) (hU.prod hJ) hΩ hsub hF).congr ?_
  intro y _
  exact radialIncrement_eq_integral_unit η s y

/-- Differentiation of the angular increment in the radial direction inserts
the actual mixed coefficient of the curvature. -/
theorem hasDerivAt_radialIncrement {U : Set E} {J : Set ℝ}
    (hJ : IsOpen J) (hJconv : Convex ℝ J)
    {s r : ℝ} (hs : s ∈ J) (hr : r ∈ J) (hsr : s ≤ r)
    {η : E × ℝ → RadialTwoForm E} (hη : ContDiffOn ℝ ∞ η (U ×ˢ J))
    {x : E} (hx : x ∈ U) :
    HasDerivAt (fun q => radialIncrement η s (x, q))
      (contractCylinderTime (η (x, r))) r := by
  let p (t : ℝ) := contractCylinderTime (η (x, t))
  have hp : ContinuousOn p J :=
    (contractCylinderTime (E := E)).continuous.comp_continuousOn
      (hη.continuousOn.comp (continuousOn_const.prodMk continuousOn_id)
        (fun t ht => ⟨hx, ht⟩))
  have hint : IntervalIntegrable p volume s r :=
    (hp.mono (hJconv.ordConnected.out hs hr)).intervalIntegrable_of_Icc hsr
  have hpAt := hp.continuousAt (hJ.mem_nhds hr)
  exact intervalIntegral.integral_hasDerivAt_right hint
    (ContinuousOn.stronglyMeasurableAtFilter hJ hp r hr) hpAt

/-- The spatial exterior derivative of the radial increment is the difference
of the full tangential two-forms at the two radii. -/
theorem extDeriv_radialIncrement_horizontal {U : Set E} {J : Set ℝ}
    (hU : IsOpen U) (hJ : IsOpen J) (hJconv : Convex ℝ J)
    {s r : ℝ} (hs : s ∈ J) (hr : r ∈ J)
    {η : E × ℝ → RadialTwoForm E} (hη : ContDiffOn ℝ ∞ η (U ×ˢ J))
    (hclosed : ∀ y ∈ U ×ˢ J, extDeriv η y = 0) {x : E} (hx : x ∈ U) :
    extDeriv (fun y => radialIncrement η s (y, r)) x =
      cylinderHorizontal (η (x, r)) - cylinderHorizontal (η (x, s)) := by
  let q (t : ℝ) := s + (r - s) * t
  let Ω := U ×ˢ (q ⁻¹' J)
  let F (z : E × ℝ) := (r - s) • contractCylinderTime (η (z.1, q z.2))
  have hq : ContDiff ℝ ∞ q := by dsimp [q]; fun_prop
  have hqJ : IsOpen (q ⁻¹' J) := hJ.preimage hq.continuous
  have hΩ : IsOpen Ω := hU.prod hqJ
  have htJ (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : q t ∈ J :=
    (radiusParameter_mem hJconv hs (z := ((x, r), t)) ⟨⟨hx, hr⟩, ht⟩).2
  have hsub : U ×ˢ Icc (0 : ℝ) 1 ⊆ Ω := fun z hz => ⟨hz.1, htJ z.2 hz.2⟩
  have hF : ContDiffOn ℝ ∞ F Ω :=
    ((contractCylinderTime (E := E)).contDiff.comp_contDiffOn
      (hη.comp (contDiff_fst.prodMk (hq.comp contDiff_snd)).contDiffOn
        (fun z hz => ⟨hz.1, hz.2⟩))).const_smul (r - s)
  have havg : (fun y => radialIncrement η s (y, r)) =
      averageModelForm (volume : Measure (Icc (0 : ℝ) 1)) F := by
    funext y
    exact radialIncrement_eq_integral_unit η s (y, r)
  rw [havg, extDeriv_averageModelForm_eq_integral isCompact_Icc volume hU hΩ hsub hF hx]
  let endpoint (t : ℝ) := cylinderHorizontal (η (x, q t))
  let D (t : ℝ) := extDeriv (fun y => F (y, t)) x
  have hEndpoint : ContDiffOn ℝ ∞ endpoint (q ⁻¹' J) :=
    (cylinderHorizontal (E := E)).contDiff.comp_contDiffOn
      (hη.comp (contDiff_const.prodMk hq).contDiffOn (fun t ht => ⟨hx, ht⟩))
  have hDeriv (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      HasDerivAt endpoint (D t) t := by
    have hz : (x, q t) ∈ U ×ˢ J := ⟨hx, htJ t ht⟩
    have hηd := (hη.contDiffAt ((hU.prod hJ).mem_nhds hz)).differentiableAt (by simp)
    have hbase := hasDerivAt_cylinderHorizontal_of_closed η x (q t) hηd (hclosed _ hz)
    have hq' : HasDerivAt q (r - s) t := by
      simpa [q] using ((hasDerivAt_id t).const_mul (r - s)).const_add s
    have hd := hbase.scomp t hq'
    change HasDerivAt endpoint
      ((r - s) • extDeriv (fun y => contractCylinderTime (η (y, q t))) x) t at hd
    change HasDerivAt endpoint
      (extDeriv ((r - s) • (fun y => contractCylinderTime (η (y, q t)))) x) t
    rw [extDeriv_smul]
    exact hd
  have hD : ContinuousOn D (Icc (0 : ℝ) 1) :=
    ((hEndpoint.continuousOn_deriv_of_isOpen hqJ (by simp)).mono htJ).congr
      (fun t ht => (hDeriv t ht).deriv.symm)
  change (∫ t : Icc (0 : ℝ) 1, D t) = _
  rw [integral_subtype measurableSet_Icc D, integral_Icc_eq_integral_Ioc,
    ← intervalIntegral.integral_of_le zero_le_one]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t ht => hDeriv t (by simpa only [uIcc_of_le zero_le_one] using ht))
    (hD.intervalIntegrable_of_Icc zero_le_one)]
  have hq₁ : q 1 = r := by dsimp [q]; ring
  have hq₀ : q 0 = s := by simp [q]
  simp [endpoint, hq₁, hq₀]

/-- The initial primitive plus its radial increment, acting on angular directions. -/
def radialCylinderPrimitive (η : E × ℝ → RadialTwoForm E)
    (a₀ : E → AngularOneForm E) (s : ℝ) (y : E × ℝ) :
    (E × ℝ) [⋀^Fin 1]→L[ℝ] ℝ :=
  (a₀ y.1 + radialIncrement η s y).compContinuousLinearMap (ContinuousLinearMap.fst ℝ E ℝ)

/-- The transported primitive is smooth on the product of the two open domains. -/
theorem contDiffOn_radialCylinderPrimitive {U : Set E} {J : Set ℝ}
    (hU : IsOpen U) (hJ : IsOpen J) (hJconv : Convex ℝ J)
    {s : ℝ} (hs : s ∈ J) {η : E × ℝ → RadialTwoForm E}
    (hη : ContDiffOn ℝ ∞ η (U ×ˢ J))
    {a₀ : E → AngularOneForm E} (ha₀ : ContDiffOn ℝ ∞ a₀ U) :
    ContDiffOn ℝ ∞ (radialCylinderPrimitive η a₀ s) (U ×ˢ J) := by
  let P : AngularOneForm E →L[ℝ] (E × ℝ) [⋀^Fin 1]→L[ℝ] ℝ :=
    compContinuousLinearMapCLM (ContinuousLinearMap.fst ℝ E ℝ)
  change ContDiffOn ℝ ∞ (P ∘ ((a₀ ∘ Prod.fst) + radialIncrement η s)) (U ×ˢ J)
  exact P.contDiff.comp_contDiffOn
    ((ha₀.comp contDiff_fst.contDiffOn (fun _ h => h.1)).add
      (contDiffOn_radialIncrement hU hJ hJconv hs hη))

private theorem cylinderForm_eq_of_components {a b : RadialTwoForm E}
    (hHorizontal : cylinderHorizontal a = cylinderHorizontal b)
    (hMixed : contractCylinderTime a = contractCylinderTime b) : a = b := by
  let c := a - b
  have hcH : cylinderHorizontal c = 0 := by dsimp [c]; rw [map_sub, hHorizontal, sub_self]
  have hcM : contractCylinderTime c = 0 := by dsimp [c]; rw [map_sub, hMixed, sub_self]
  suffices hc : c = 0 by exact sub_eq_zero.mp hc
  have hHH (u v : E) : c ![(u, 0), (v, 0)] = 0 := by
    have hh := DFunLike.congr_fun hcH ![u, v]
    change c (ContinuousLinearMap.inl ℝ E ℝ ∘ ![u, v]) = 0 at hh
    convert hh using 1
    apply congrArg c
    funext i
    fin_cases i <;> rfl
  have hTH (u : E) : c ![(0, 1), (u, 0)] = 0 := by
    have hh := DFunLike.congr_fun hcM ![u]
    rwa [contractCylinderTime_apply] at hh
  have hHT (u : E) : c ![(u, 0), (0, 1)] = 0 := by
    have hh := c.toAlternatingMap.map_perm (![(0, 1), (u, 0)] : Fin 2 → E × ℝ)
      (Equiv.swap 0 1)
    change c (![(0, 1), (u, 0)] ∘ Equiv.swap 0 1) = _ • c ![(0, 1), (u, 0)] at hh
    rw [hTH, smul_zero] at hh
    convert hh using 1
    apply congrArg c
    funext i
    fin_cases i <;> simp
  have hTT : c ![(0, 1), (0, 1)] = 0 :=
    c.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
  have hPair (u v : E × ℝ) :
      (c.curryLeft u).curryLeft v (0 : Fin 0 → E × ℝ) = c ![u, v] := by
    rw [curryLeft_apply_apply, curryLeft_apply_apply]
    apply congrArg c
    funext i
    fin_cases i <;> rfl
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = ![v 0, v 1] := by
    funext i
    fin_cases i <;> rfl
  rw [hv]
  change c ![v 0, v 1] = 0
  have hsplit (z : E × ℝ) : z = (z.1, 0) + z.2 • (0, 1) := by
    ext <;> simp
  calc
    c ![v 0, v 1] = c ![((v 0).1, 0) + (v 0).2 • (0, 1),
        ((v 1).1, 0) + (v 1).2 • (0, 1)] := by
      exact congrArg₂ (fun u w => c ![u, w]) (hsplit _) (hsplit _)
    _ = 0 := by
      rw [← hPair]
      simp only [map_add, map_smul, curryLeft_add, curryLeft_smul, _root_.add_apply,
        _root_.smul_apply, ContinuousAlternatingMap.add_apply,
        ContinuousAlternatingMap.smul_apply, hPair, hHH, hHT, hTH, hTT, smul_zero, add_zero]

/-- The radial transport preserves the given curvature once the initial
angular primitive has the correct tangential derivative. -/
theorem extDeriv_radialCylinderPrimitive {U : Set E} {J : Set ℝ}
    (hU : IsOpen U) (hJ : IsOpen J) (hJconv : Convex ℝ J)
    {s r : ℝ} (hs : s ∈ J) (hr : r ∈ J) (hsr : s ≤ r)
    {η : E × ℝ → RadialTwoForm E} (hη : ContDiffOn ℝ ∞ η (U ×ˢ J))
    (hclosed : ∀ y ∈ U ×ˢ J, extDeriv η y = 0)
    {a₀ : E → AngularOneForm E} (ha₀ : ContDiffOn ℝ ∞ a₀ U)
    (ha₀d : ∀ x ∈ U, extDeriv a₀ x = cylinderHorizontal (η (x, s)))
    {x : E} (hx : x ∈ U) :
    extDeriv (radialCylinderPrimitive η a₀ s) (x, r) = η (x, r) := by
  let A := radialCylinderPrimitive η a₀ s
  have hA := contDiffOn_radialCylinderPrimitive hU hJ hJconv hs hη ha₀
  have hAd : DifferentiableAt ℝ A (x, r) :=
    (hA.contDiffAt ((hU.prod hJ).mem_nhds (show (x, r) ∈ U ×ˢ J from ⟨hx, hr⟩))).differentiableAt
      (by simp)
  have hSlice (y : E) : HasFDerivAt (fun z : E => (z, r)) (ContinuousLinearMap.inl ℝ E ℝ) y :=
    (hasFDerivAt_id y).prodMk (hasFDerivAt_const r y)
  have hSliceSmooth : ContDiff ℝ ∞ (fun z : E => (z, r)) := contDiff_id.prodMk contDiff_const
  apply cylinderForm_eq_of_components
  · have hD := extDeriv_pullback (f := fun z : E => (z, r)) hAd hSliceSmooth.contDiffAt
        (by simp [minSmoothness_of_isRCLikeNormedField])
    have hPull : (fun z : E => (A (z, r)).compContinuousLinearMap
        (fderiv ℝ (fun y : E => (y, r)) z)) =
        (fun z : E => a₀ z + radialIncrement η s (z, r)) := by
      funext z
      rw [(hSlice z).fderiv]
      rfl
    rw [hPull, (hSlice x).fderiv] at hD
    have hInc : DifferentiableAt ℝ (fun y => radialIncrement η s (y, r)) x := by
      have hc := contDiffOn_radialIncrement hU hJ hJconv hs hη
      exact ((hc.comp hSliceSmooth.contDiffOn (fun y hy => ⟨hy, hr⟩)).contDiffAt
        (hU.mem_nhds hx)).differentiableAt (by simp)
    change extDeriv (a₀ + fun y => radialIncrement η s (y, r)) x = _ at hD
    rw [extDeriv_add ((ha₀.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)) hInc,
      ha₀d x hx, extDeriv_radialIncrement_horizontal hU hJ hJconv hs hr hη hclosed hx] at hD
    change (extDeriv A (x, r)).compContinuousLinearMap (ContinuousLinearMap.inl ℝ E ℝ) =
      cylinderHorizontal (η (x, r))
    rw [← hD]
    abel
  · apply ContinuousAlternatingMap.ext
    intro v
    have hv : v = ![v 0] := by
      funext i
      fin_cases i
      rfl
    rw [hv, contractCylinderTime_apply, extDeriv_apply hAd, Fin.sum_univ_two]
    let h (z : E × ℝ) := A z ![(v 0, 0)]
    have hZero : (fun z : E × ℝ => A z ![(0, 1)]) = fun _ => 0 := by
      funext z
      change (a₀ z.1 + radialIncrement η s z)
        (ContinuousLinearMap.fst ℝ E ℝ ∘ ![(0, 1)]) = 0
      rw [show ContinuousLinearMap.fst ℝ E ℝ ∘ ![(0, 1)] = ![0] by
        funext i
        fin_cases i
        rfl]
      exact (a₀ z.1 + radialIncrement η s z).map_coord_zero 0 (by rfl)
    have hScalar : HasDerivAt (fun t => h (x,t))
        ((contractCylinderTime (η (x, r))) ![v 0]) r := by
      have hd := (hasDerivAt_radialIncrement hJ hJconv hs hr hsr hη hx).const_add (a₀ x)
      have he := ((ContinuousAlternatingMap.apply ℝ E ℝ ![v 0]).hasFDerivAt.comp r
        hd.hasFDerivAt).hasDerivAt
      have hFun : (fun t => h (x,t)) = fun t => (a₀ x + radialIncrement η s (x,t)) ![v 0] := by
        funext t
        change (a₀ x + radialIncrement η s (x,t))
          (ContinuousLinearMap.fst ℝ E ℝ ∘ ![(v 0, 0)]) = _
        congr 1
        funext i
        fin_cases i
        rfl
      rw [hFun]
      change HasDerivAt ((ContinuousAlternatingMap.apply ℝ E ℝ ![v 0]) ∘
        fun t => a₀ x + radialIncrement η s (x,t)) _ r
      rw [ContinuousLinearMap.comp_apply, ContinuousLinearMap.toSpanSingleton_apply_one,
        ContinuousAlternatingMap.apply_apply] at he
      exact he
    have hEval : fderiv ℝ h (x, r) (0, 1) =
        (contractCylinderTime (η (x, r))) ![v 0] := by
      have hPath := hasFDerivAt_prodMk_right (𝕜 := ℝ) x r
      have hh : DifferentiableAt ℝ h (x,r) := hAd.continuousAlternatingMap_apply_const ![(v 0, 0)]
      exact (((hh.hasFDerivAt.comp r hPath).hasDerivAt).unique hScalar)
    have hw₀ : Fin.removeNth (0 : Fin 2) (![(0, 1), (v 0, 0)] : Fin 2 → E × ℝ) =
        ![(v 0, 0)] := by funext i; fin_cases i; rfl
    have hw₁ : Fin.removeNth (1 : Fin 2) (![(0, 1), (v 0, 0)] : Fin 2 → E × ℝ) =
        ![(0, 1)] := by funext i; fin_cases i; rfl
    rw [hw₀, hw₁, hZero]
    change (-1 : ℤ) ^ 0 • fderiv ℝ h (x, r) (0, 1) +
      (-1 : ℤ) ^ 1 • fderiv ℝ (fun _ : E × ℝ => (0 : ℝ)) (x, r) (v 0, 0) = _
    simp [hEval, contractCylinderTime_apply]

/-- The radial integral and the initial angular primitive give the physical
`π s ε` bound after dividing angular covector norms by the current radius. -/
theorem dyadicRadial_primitive_norm_bound {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {s r ε : ℝ} (hs : 0 < s) (hsr : s ≤ r) (hrs : r ≤ 2 * s) (hε : 0 ≤ ε)
    (a : F) (p : ℝ → F) (ha : ‖a‖ ≤ Real.pi * s ^ 2 * ε)
    (hp : ∀ t ∈ Icc s r, ‖p t‖ ≤ t * ε) :
    ‖a + ∫ t in s..r, p t‖ / r ≤ Real.pi * s * ε := by
  have hr : 0 < r := hs.trans_le hsr
  have hBound : IntervalIntegrable (fun t : ℝ => t * ε) volume s r :=
    (continuous_id.mul continuous_const).intervalIntegrable s r
  have hint : ‖∫ t in s..r, p t‖ ≤ (r ^ 2 - s ^ 2) / 2 * ε := by
    calc
      ‖∫ t in s..r, p t‖ ≤ ∫ t in s..r, t * ε :=
        intervalIntegral.norm_integral_le_of_norm_le hsr
          (Filter.Eventually.of_forall (fun t ht => hp t ⟨ht.1.le, ht.2⟩)) hBound
      _ = _ := by rw [intervalIntegral.integral_mul_const, integral_id]
  rw [div_le_iff₀ hr]
  have hπ : 0 ≤ Real.pi * s - (r + s) / 2 := by
    nlinarith [mul_pos (show 0 < Real.pi - 3 from by linarith [Real.pi_gt_three]) hs]
  have hfactor := mul_nonneg (mul_nonneg (sub_nonneg.mpr hsr) hπ) hε
  calc
    ‖a + ∫ t in s..r, p t‖ ≤ ‖a‖ + ‖∫ t in s..r, p t‖ := norm_add_le _ _
    _ ≤ Real.pi * s ^ 2 * ε + (r ^ 2 - s ^ 2) / 2 * ε := add_le_add ha hint
    _ ≤ Real.pi * s * ε * r := by nlinarith

end SmoothPoincare.QAF
