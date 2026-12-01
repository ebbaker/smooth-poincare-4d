import DifferentialGeometry.Analysis.Integration.RadialIntegral.Smoothness
import DifferentialGeometry.Tensor.Exterior.Basic
import Mathlib.Analysis.Normed.Module.Alternating.Curry
import SmoothPoincare.MasterTwo.PrimitiveGermExtension

/-! # Local primitives of closed two-forms

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Actual serving model and effort unavailable.

The radial construction is the degree-two case of the Poincaré lemma in
[Danny Calegari, *Differential Forms*, §2.4](https://math.uchicago.edu/~dannyc/courses/differential_topology_2016/differential_forms_notes.pdf).
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Filter MeasureTheory Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

private abbrev Alt (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] (k : ℕ) :=
  E [⋀^Fin k]→L[ℝ] ℝ

section Model

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Integrate the contraction of a two-form along the rays of the linear contraction. -/
def radialTwoFormPrimitive (β : E → E [⋀^Fin 2]→L[ℝ] ℝ) (x : E) :
    E [⋀^Fin 1]→L[ℝ] ℝ :=
  (DifferentialGeometry.Integral.radialIntegral 1 β x).curryLeft x

private theorem alternatize_contraction_of_closed (D : E →L[ℝ] Alt E 2)
    (hD : alternatizeUncurryFin D = 0) (x : E)
    (L : Alt E 2 →L[ℝ] Alt E 1) (hL : ∀ a, L a = a.curryLeft x) :
    alternatizeUncurryFin (L.comp D) = D x := by
  ext v
  have hz := congrArg (fun a : Alt E 3 => a (Matrix.vecCons x v)) hD
  rw [alternatizeUncurryFin_apply, Fin.sum_univ_three] at hz
  rw [alternatizeUncurryFin_apply, Fin.sum_univ_two]
  have h0 : Fin.removeNth (0 : Fin 3) (Matrix.vecCons x v) = v := by simp
  have h1 : Fin.removeNth (1 : Fin 3) (Matrix.vecCons x v) =
      Matrix.vecCons x (Fin.removeNth (0 : Fin 2) v) := by
    funext i
    fin_cases i <;> rfl
  have h2 : Fin.removeNth (2 : Fin 3) (Matrix.vecCons x v) =
      Matrix.vecCons x (Fin.removeNth (1 : Fin 2) v) := by
    funext i
    fin_cases i <;> rfl
  rw [h0, h1, h2] at hz
  simp only [ContinuousLinearMap.comp_apply, hL, curryLeft_apply_apply]
  norm_num [Matrix.cons_val_zero, Matrix.cons_val_succ] at hz ⊢
  linarith

open DifferentialGeometry.Integral in
private theorem map_radialIntegral
    {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
    [NormedAddCommGroup W] [NormedSpace ℝ W] [CompleteSpace W]
    (L : V →L[ℝ] W) (k : ℕ) {U : Set E} (hstar : StarConvex ℝ 0 U)
    {f : E → V} (hf : ContinuousOn f U) {x : E} (hx : x ∈ U) :
    L (radialIntegral k f x) = radialIntegral k (L ∘ f) x := by
  have hInt : IntervalIntegrable (fun t : ℝ => t ^ k • f (t • x)) volume 0 1 := by
    apply ContinuousOn.intervalIntegrable
    rw [uIcc_of_le zero_le_one]
    exact (continuousOn_id.pow k).smul
      (hf.comp (by fun_prop) (fun t ht => hstar.smul_mem hx ht.1 ht.2))
  unfold radialIntegral
  rw [← L.intervalIntegral_comp_comm hInt]
  simp only [map_smul, Function.comp_apply]

open DifferentialGeometry.Integral in
/-- A closed smooth two-form on an open set star-shaped about zero has the explicit smooth
radial primitive on that set. -/
theorem radialTwoFormPrimitive_spec {U : Set E} (hU : IsOpen U)
    (hstar : StarConvex ℝ 0 U) (β : E → E [⋀^Fin 2]→L[ℝ] ℝ)
    (hβ : ContDiffOn ℝ ∞ β U) (hclosed : ∀ x ∈ U, extDeriv β x = 0) :
    ContDiffOn ℝ ∞ (radialTwoFormPrimitive β) U ∧
      EqOn (extDeriv (radialTwoFormPrimitive β)) β U := by
  let K : Alt E 2 →L[ℝ] E →L[ℝ] Alt E 1 := curryLeftLI.toContinuousLinearMap
  let B := radialIntegral 1 β
  have hB : ContDiffOn ℝ ∞ B U :=
    contDiffOn_radialIntegral ⊤ 1 hU hstar hβ
  have hK₀ : ContDiff ℝ ∞ (K : Alt E 2 → E →L[ℝ] Alt E 1) :=
    ContinuousLinearMap.contDiff (𝕜 := ℝ) (E := Alt E 2) (F := E →L[ℝ] Alt E 1) K
  have hK : ContDiffOn ℝ ∞ (fun y => K (B y)) U := hK₀.comp_contDiffOn hB
  have hαSmooth : ContDiffOn ℝ ∞ (radialTwoFormPrimitive β) U :=
    hK.clm_apply contDiffOn_id
  refine ⟨hαSmooth, ?_⟩
  intro x hx
  let D := radialIntegral 2 (fderiv ℝ β) x
  have hBD : HasFDerivAt B D x :=
    hasFDerivAt_radialIntegral 1 hU hstar (hβ.of_le (by simp)) hx
  let L : Alt E 2 →L[ℝ] Alt E 1 := (ContinuousLinearMap.apply ℝ (Alt E 1) x).comp K
  have hL (a : Alt E 2) : L a = a.curryLeft x := rfl
  have hKAt : HasFDerivAt (K : Alt E 2 → E →L[ℝ] Alt E 1) K (B x) :=
    ContinuousLinearMap.hasFDerivAt (𝕜 := ℝ) (E := Alt E 2) (F := E →L[ℝ] Alt E 1) K
  have hKB : HasFDerivAt ((K : Alt E 2 → E →L[ℝ] Alt E 1) ∘ B) (K.comp D) x := by
    exact @HasFDerivAt.comp ℝ _ E _ _ (Alt E 2) _ _ (E →L[ℝ] Alt E 1) _ _
      B D x K K hKAt hBD
  have hprod := hKB.clm_apply (hasFDerivAt_id x)
  simp only [Function.comp_apply, id_eq] at hprod
  have hproduct : (K (B x)).comp (ContinuousLinearMap.id ℝ E) + (K.comp D).flip x =
      (B x).curryLeft + L.comp D := by
    apply ContinuousLinearMap.ext
    intro v
    rfl
  rw [hproduct] at hprod
  have hα : HasFDerivAt (radialTwoFormPrimitive β) ((B x).curryLeft + L.comp D) x := hprod
  -- Rescaling the ray integral recovers the endpoint form.
  have hrad₁ := hasDerivAt_radialIntegral_smul 1 hU hstar hβ.continuousOn hx
  have hrad₂ : HasDerivAt (fun t : ℝ => B (t • x)) (D x) 1 := by
    have ht : HasDerivAt (fun t : ℝ => t • x) x 1 := by
      simpa using (hasDerivAt_id (1 : ℝ)).smul_const x
    exact (by simpa only [one_smul] using hBD :
      HasFDerivAt B D ((1 : ℝ) • x)).comp_hasDerivAt 1 ht
  have hrad : D x = β x - (2 : ℝ) • B x := by
    have h := hrad₂.unique hrad₁
    norm_num at h
    exact h
  let A : (E →L[ℝ] Alt E 2) →L[ℝ] Alt E 2 :=
    (alternatizeUncurryFinCLM ℝ E ℝ).comp
      (ContinuousLinearMap.compL ℝ E (Alt E 2) (Alt E 1) L)
  let ev : (E →L[ℝ] Alt E 2) →L[ℝ] Alt E 2 := ContinuousLinearMap.apply ℝ (Alt E 2) x
  have hDf : ContinuousOn (fderiv ℝ β) U := hβ.continuousOn_fderiv_of_isOpen hU (by simp)
  -- Closedness identifies the alternation under the integral with the radial derivative.
  have hAD : A D = ev D := by
    have hA := map_radialIntegral (V := E →L[ℝ] Alt E 2) (W := Alt E 2) A 2 hstar hDf hx
    have hEv := map_radialIntegral (V := E →L[ℝ] Alt E 2) (W := Alt E 2) ev 2 hstar hDf hx
    change A D = _ at hA
    change ev D = _ at hEv
    rw [hA, hEv, radialIntegral, radialIntegral]
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le zero_le_one]
    intro t ht
    exact congrArg (fun q : Alt E 2 => t ^ 2 • q)
      (alternatize_contraction_of_closed _ (hclosed _ (hstar.smul_mem hx ht.1 ht.2)) x L hL)
  unfold extDeriv
  rw [hα.fderiv, alternatizeUncurryFin_add, alternatizeUncurryFin_curryLeft]
  change (2 : ℕ) • B x + A D = β x
  rw [hAD, show ev D = D x from rfl, hrad, two_smul ℕ, two_smul ℝ]
  abel

private theorem extDeriv_translate {k : ℕ} (a : E → Alt E k) (c x : E)
    (ha : DifferentiableAt ℝ a (x + c)) :
    extDeriv (fun y => a (y + c)) x = extDeriv a (x + c) := by
  have htrans : ∀ y : E, fderiv ℝ (fun z => z + c) y = ContinuousLinearMap.id ℝ E :=
    fun y => ((hasFDerivAt_id y).add_const c).fderiv
  have hs : ContDiff ℝ ∞ (fun y : E => y + c) := by fun_prop
  simpa only [htrans, compContinuousLinearMap_id] using
    (extDeriv_pullback (f := fun y : E => y + c) ha hs.contDiffAt (by simp))

/-- Center the contraction at the center of any open ball. -/
theorem exists_twoFormPrimitive_on_ball {c : E} {r : ℝ} (hr : 0 < r)
    (β : E → E [⋀^Fin 2]→L[ℝ] ℝ)
    (hβ : ContDiffOn ℝ ∞ β (Metric.ball c r))
    (hclosed : ∀ x ∈ Metric.ball c r, extDeriv β x = 0) :
    ∃ a : E → E [⋀^Fin 1]→L[ℝ] ℝ, ContDiffOn ℝ ∞ a (Metric.ball c r) ∧
      EqOn (extDeriv a) β (Metric.ball c r) := by
  let b := fun z : E => β (z + c)
  have hmaps : MapsTo (fun z : E => z + c) (Metric.ball 0 r) (Metric.ball c r) := by
    intro z hz
    simpa [Metric.mem_ball, dist_eq_norm] using hz
  have hmaps' : MapsTo (fun z : E => z + -c) (Metric.ball c r) (Metric.ball 0 r) := by
    intro z hz
    simpa [Metric.mem_ball, dist_eq_norm, ← sub_eq_add_neg] using hz
  have hs : ContDiffOn ℝ ∞ b (Metric.ball 0 r) :=
    hβ.comp (by fun_prop) hmaps
  have hc : ∀ z ∈ Metric.ball 0 r, extDeriv b z = 0 := by
    intro z hz
    have hd : DifferentiableAt ℝ β (z + c) :=
      (hβ.contDiffAt (Metric.isOpen_ball.mem_nhds (hmaps hz))).differentiableAt (by simp)
    rw [extDeriv_translate β c z hd]
    exact hclosed _ (hmaps hz)
  have hstar : StarConvex ℝ (0 : E) (Metric.ball 0 r) :=
    (convex_ball 0 r).starConvex (Metric.mem_ball_self hr)
  obtain ⟨hsmooth, heq⟩ := radialTwoFormPrimitive_spec Metric.isOpen_ball hstar b hs hc
  refine ⟨fun z => radialTwoFormPrimitive b (z + -c), hsmooth.comp (by fun_prop) hmaps', ?_⟩
  intro z hz
  rw [extDeriv_translate _ _ _ ((hsmooth.contDiffAt (Metric.isOpen_ball.mem_nhds
    (hmaps' hz))).differentiableAt (by simp)), heq (hmaps' hz)]
  simp [b]

end Model

section Manifold

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

/-- Every point has a chart ball on which the coordinate representative of a closed smooth
two-form on the original manifold admits a smooth one-form primitive. -/
theorem exists_chartTwoFormPrimitive (b : DifferentialForm I M 2)
    (hb : b.exteriorDerivative = 0) (p : M) :
    ∃ r : ℝ, 0 < r ∧ Metric.ball (extChartAt I p p) r ⊆ (extChartAt I p).target ∧
      ∃ a : E → E [⋀^Fin 1]→L[ℝ] ℝ, ContDiffOn ℝ ∞ a (Metric.ball (extChartAt I p p) r) ∧
        EqOn (extDeriv a) (chartDifferentialForm b p) (Metric.ball (extChartAt I p p) r) := by
  let c := extChartAt I p
  have hp : c p ∈ interior c.target :=
    (ModelWithCorners.isInteriorPoint_iff (I := I)).mp BoundarylessManifold.isInteriorPoint
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (isOpen_interior.mem_nhds hp)
  have hsub : Metric.ball (c p) r ⊆ c.target := hball.trans interior_subset
  refine ⟨r, hr, hsub, exists_twoFormPrimitive_on_ball hr (chartDifferentialForm b p)
    ((DifferentialForm.localRep_contDiffOn b p).mono hsub) ?_⟩
  intro z hz
  have hy : c.symm z ∈ c.source := c.map_target (hsub hz)
  have hloc := DifferentialForm.exteriorDerivative_localRepresentation
    (α := b) (x₀ := p) hy (BoundarylessManifold.isInteriorPoint (I := I) (x := c.symm z))
  rw [show extChartAt I p (c.symm z) = z from c.right_inv (hsub hz)] at hloc
  change _ = extDeriv (chartDifferentialForm b p) z at hloc
  rw [← hloc]
  have hzero : DifferentialForm.exteriorDerivativeAtInterior b (c.symm z)
      (BoundarylessManifold.isInteriorPoint (I := I) (x := c.symm z)) = 0 := by
    change b.exteriorDerivative (c.symm z) = 0
    rw [hb]
    rfl
  rw [hzero, continuousAlternatingMap_trivializationAt_apply]
  rfl

/-- Every point of the compact carrier has a neighborhood with a primitive supplied
as a smooth one-form on the original manifold. -/
theorem exists_localTwoFormPrimitive [FiniteDimensional ℝ E] [T2Space M] [CompactSpace M]
    (b : DifferentialForm I M 2) (hb : b.exteriorDerivative = 0) (p : M) :
    ∃ W : Set M, IsOpen W ∧ p ∈ W ∧
      ∃ a : DifferentialForm I M 1, ∀ y ∈ W, a.exteriorDerivative y = b y := by
  obtain ⟨r, hr, hsub, a, ha, hda⟩ := exists_chartTwoFormPrimitive b hb p
  exact exists_ambientOneFormPrimitive_germ_of_chart b p hr hsub a ha hda

end Manifold

end SmoothPoincare.MasterTwo
