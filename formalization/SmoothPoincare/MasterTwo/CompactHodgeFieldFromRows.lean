import SmoothPoincare.MasterTwo.CompactHodgeChartGram
import SmoothPoincare.MasterTwo.CompactHodgeCoframe

/-! # Recovering the original negative field from its physical flux rows -/

noncomputable section

open Module DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Metric
open scoped Manifold ContDiff BigOperators Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

/-- The inverse symbol square recovers the negative field itself from its signed
wedge measurements in any actual cotangent coframe. -/
theorem PoleFibreScale.compactHodgeField_eq_rows (t : PoleFibreScale)
    {ξ : PoleCovector} (hξ : ξ ≠ 0) (e : Basis (Fin 4) ℝ PoleCovector) (B : t.negativeForms) :
    let G : Matrix (Fin 4) (Fin 4) ℝ := fun i j => t.dualMetric (e i) (e j)
    let f (j : Fin 4) := t.formWedge (physicalPrincipalWedge ξ (e j)) (B : PoleTwoForm)
    (B : PoleTwoForm) = ∑ k : Fin 4,
      ((G⁻¹.mulVec f) k / (-Real.sqrt 2 / 2 * t.dualMetric ξ ξ)) •
        t.normalizedNegativePart (physicalPrincipalWedge ξ (e k)) := by
  intro G f
  obtain ⟨v, hv, hσ, _⟩ := t.compactHodgeFlux_square hξ B
  let a : Fin 4 → ℝ := fun k => e.repr v k
  have ha : G.mulVec a = f := by
    funext i
    calc
      (G.mulVec a) i = ∑ j, t.dualMetric (e i) (e j) * e.repr v j := rfl
      _ = t.dualMetric (e i) v := by
        have h := congrArg (t.dualMetric (e i)) (e.sum_repr v)
        simpa only [map_sum, map_smul, smul_eq_mul, mul_comm] using h
      _ = f i := hv (e i)
  have hdet : IsUnit G.det := (t.compactHodgeFlux_matrixReconstruct hξ e 0 B).1
  have hf : G⁻¹.mulVec f = a := by
    rw [← ha, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul G hdet, Matrix.one_mulVec]
  let L : PoleCovector →ₗ[ℝ] PoleTwoForm :=
    (((Real.sqrt 2 / 2) : ℝ) • (LinearMap.id - t.formStar.toContinuousLinearMap.toLinearMap)).comp
      (physicalPrincipalWedge ξ)
  let k := -Real.sqrt 2 / 2 * t.dualMetric ξ ξ
  have hk : k ≠ 0 := by
    have hs : 0 < Real.sqrt 2 := Real.sqrt_pos.2 (by norm_num)
    dsimp [k]
    exact (mul_neg_of_neg_of_pos (by linarith) (t.positive ξ hξ)).ne
  have hL : L v = k • (B : PoleTwoForm) := by
    have h := congrArg (fun w : ℝ × t.negativeForms => (w.2 : PoleTwoForm)) hσ
    rw [(t.physicalGaugePrincipalSymbol_rows ξ v).2] at h
    exact h
  have hsum : (∑ j : Fin 4, a j • L (e j)) = L v := by
    have h := congrArg L (e.sum_repr v)
    simpa only [map_sum, map_smul, a] using h
  rw [hf]
  calc
    (B : PoleTwoForm) = k⁻¹ • L v := by rw [hL, inv_smul_smul₀ hk]
    _ = k⁻¹ • ∑ j : Fin 4, a j • L (e j) := by rw [hsum]
    _ = _ := by
      rw [Finset.smul_sum]
      apply Finset.sum_congr rfl
      intro j _
      change k⁻¹ • a j • L (e j) = (a j / k) • L (e j)
      rw [smul_smul, div_eq_mul_inv, mul_comm (a j)]

/-- The three normalized wedges with the first coframe vector form a basis of
the physical negative fibre after omitting the vanishing self-wedge. -/
theorem PoleFibreScale.compactHodge_negativeBasis (t : PoleFibreScale)
    (e : Basis (Fin 4) ℝ PoleCovector) :
    ∃ E : Basis (Fin 3) ℝ t.negativeForms, ∀ j,
      (E j : PoleTwoForm) = t.normalizedNegativePart (physicalPrincipalWedge (e 0) (e j.succ)) := by
  let P (j : Fin 3) : t.negativeForms := ⟨t.normalizedNegativePart (physicalPrincipalWedge (e 0) (e j.succ)), by
    rw [t.mem_negativeForms, PoleFibreScale.normalizedNegativePart, map_smul, map_sub,
      t.formStar_formStar, ← neg_sub, smul_neg]⟩
  let L : (Fin 3 → ℝ) →ₗ[ℝ] t.negativeForms := {
    toFun := fun a => ∑ j, a j • P j
    map_add' a b := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
    map_smul' c a := by simp only [Pi.smul_apply, RingHom.id_apply, smul_smul, Finset.smul_sum, smul_eq_mul] }
  have hs : Function.Surjective L := by
    intro B
    let G : Matrix (Fin 4) (Fin 4) ℝ := fun i j => t.dualMetric (e i) (e j)
    let f (j : Fin 4) := t.formWedge (physicalPrincipalWedge (e 0) (e j)) (B : PoleTwoForm)
    let a (k : Fin 4) := ((G⁻¹.mulVec f) k / (-Real.sqrt 2 / 2 * t.dualMetric (e 0) (e 0)))
    have hw : physicalPrincipalWedge (e 0) (e 0) = 0 := by
      ext v
      simp [physicalPrincipalWedge_apply, mul_comm]
    have hb := t.compactHodgeField_eq_rows (e.ne_zero 0) e B
    change (B : PoleTwoForm) = ∑ k : Fin 4,
      a k • t.normalizedNegativePart (physicalPrincipalWedge (e 0) (e k)) at hb
    rw [Fin.sum_univ_succ] at hb
    simp only [hw, PoleFibreScale.normalizedNegativePart, map_zero, sub_zero, smul_zero, zero_add] at hb
    refine ⟨fun j => a j.succ, Subtype.ext ?_⟩
    change ((∑ j : Fin 3, a j.succ • P j : t.negativeForms) : PoleTwoForm) = (B : PoleTwoForm)
    simpa only [Submodule.coe_sum, Submodule.coe_smul, P, PoleFibreScale.normalizedNegativePart]
      using hb.symm
  have hdim : Module.finrank ℝ (Fin 3 → ℝ) = Module.finrank ℝ t.negativeForms := by
    rw [Module.finrank_fintype_fun_eq_card, t.finrank_negativeForms, Fintype.card_fin]
  let : Module.Free ℝ t.negativeForms := Module.Free.of_divisionRing ℝ t.negativeForms
  have hi : Function.Injective L :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (K := ℝ) (V := Fin 3 → ℝ) (V₂ := t.negativeForms) hdim (f := L)).mpr hs
  let E := LinearEquiv.ofBijective L ⟨hi, hs⟩
  refine ⟨(Pi.basisFun ℝ (Fin 3)).map E, fun j => ?_⟩
  change ((∑ k : Fin 3, (Pi.basisFun ℝ (Fin 3) j k) • P k : t.negativeForms) : PoleTwoForm) = _
  simp only [Pi.basisFun_apply, Pi.single_apply, Submodule.coe_sum, Submodule.coe_smul]
  rw [Finset.sum_eq_single j]
  · simp [P]
  · intro k _ hkj
    simp [hkj]
  · simp

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

/-- The normalized negative section in the physical chart, with its first
covector fixed to the pullback of the zeroth coordinate. -/
def compactHodgeChartNegativeSection (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) (x : PoleModel) (k : Fin 4) : PoleTwoForm :=
  (d.scale (C.chart.symm x)).normalizedNegativePart
    (physicalPrincipalWedge (compactHodgeChartCovector C x 0).toLinearMap
      (compactHodgeChartCovector C x k).toLinearMap)

/-- The signed input rows already contain the physical chart Jacobian.
Undo that scalar before taking the physical metric dual of the row. -/
def compactHodgeChartFieldFromRows (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) (x : PoleModel) (row : Fin 4 → ℝ) : PoleTwoForm :=
  let G : Matrix (Fin 4) (Fin 4) ℝ := compactHodgeChartCometric d C x
  let f (j : Fin 4) := row j / compactPoleJacobian g C x
  ∑ k : Fin 4, ((G⁻¹.mulVec f) k / (-Real.sqrt 2 / 2 * G 0 0)) •
    compactHodgeChartNegativeSection d C x k

private theorem jacobian_pos_on_target (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M z) {x : PoleModel} (hx : x ∈ C.chart.target) :
    0 < compactPoleJacobian g C x := by
  apply mul_pos _ (paramDensity_pos g (C.chart.symm.ofLE (m := 1) (by simp)) hx)
  let : MeasurableSpace PoleModel := borel _
  let : BorelSpace PoleModel := ⟨rfl⟩
  exact_mod_cast Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure (modelHaar (E := PoleModel)) volume

/-- Synthesis from the measured chart rows gives the same negative field
pointwise, with the actual chart differential and density. -/
theorem compactHodgeChartFieldFromRows_eq
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {x : PoleModel} (hx : x ∈ C.chart.target) {F : M → PoleTwoForm}
    (hF : (d.scale (C.chart.symm x)).formStar (F (C.chart.symm x)) = -F (C.chart.symm x)) :
    compactHodgeChartFieldFromRows d C x (fun j =>
      compactHodgeFlux g C (fun q => (d.scale q).formWedge) F x (cᵢ 0) (cᵢ j)) =
      F (C.chart.symm x) := by
  obtain ⟨e, he⟩ := compactHodge_chartCoframe C hx
  let t := d.scale (C.chart.symm x)
  let B : t.negativeForms := ⟨F (C.chart.symm x), (t.mem_negativeForms _).2 hF⟩
  let σ (k : Fin 4) := (compactHodgeChartCovector C x k).toLinearMap
  have hσ (k : Fin 4) : e k = σ k := he k
  have hG : (fun i j => t.dualMetric (e i) (e j)) = compactHodgeChartCometric d C x := by
    funext i j
    simp only [hσ, t, σ, compactHodgeChartCometric]
  have hrow (j : Fin 4) : compactHodgeFlux g C (fun q => (d.scale q).formWedge)
      F x (cᵢ 0) (cᵢ j) / compactPoleJacobian g C x =
      t.formWedge (physicalPrincipalWedge (e 0) (e j)) (B : PoleTwoForm) := by
    simp only [compactHodgeFlux, wedge_oneForms_eq_physicalPrincipalWedge, hσ]
    change (compactPoleJacobian g C x *
      t.formWedge (physicalPrincipalWedge (σ 0) (σ j)) (B : PoleTwoForm)) /
        compactPoleJacobian g C x = _
    exact mul_div_cancel_left₀ _ (jacobian_pos_on_target g C hx).ne'
  have hsec (j : Fin 4) : t.normalizedNegativePart (physicalPrincipalWedge (e 0) (e j)) =
      compactHodgeChartNegativeSection d C x j := by
    rw [hσ, hσ]
    rfl
  have h := t.compactHodgeField_eq_rows (e.ne_zero 0) e B
  dsimp only at h
  rw [hG] at h
  have hdiag : t.dualMetric (e 0) (e 0) = compactHodgeChartCometric d C x 0 0 :=
    congrFun (congrFun hG 0) 0
  simp_rw [hdiag, ← hrow, hsec] at h
  exact h.symm

/-- The normalized chart wedges are restrictions of genuine smooth two-form sections of
the original bundle. The continuation agrees in a neighborhood of the closed chart ball. -/
theorem exists_smooth_compactHodgeChartNegativeSections [T2Space M] [SigmaCompactSpace M]
    [I.Boundaryless] (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    ∃ S : Fin 4 → DifferentialForm I M 2, ∀ x ∈ closedBall (0 : PoleModel) R, ∀ k,
      (S k (C.chart.symm x) : PoleTwoForm) = compactHodgeChartNegativeSection d C x k := by
  obtain ⟨κ, hκ⟩ := exists_compactPoleChartContinuation C hR
  let u (k : Fin 4) : C^∞⟮I, M; ℝ⟯ := ⟨fun q => cᵢ k (κ q), (cᵢ k).contMDiff.comp κ.contMDiff⟩
  let du (k : Fin 4) : DifferentialForm I M 1 := (DifferentialForm.ofFunctionMap (u k)).exteriorDerivative
  let W (k : Fin 4) : DifferentialForm I M 2 := DifferentialForm.wedge (du 0) (du k)
  let S (k : Fin 4) : DifferentialForm I M 2 := (Real.sqrt 2 / 2) • (W k - d.star I (W k))
  refine ⟨S, fun x hx k => ?_⟩
  let q := C.chart.symm x
  let one := ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  have hdu (j : Fin 4) : du j q = one (compactHodgeChartCovector C x j) := by
    let a := cᵢ j
    have he : ⇑(u j) =ᶠ[𝓝 q] a ∘ C.chart := (hκ x hx).fun_comp a
    have hchart := C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds (C.chart.map_target (hR hx)))
    have ha : ContMDiffAt 𝓘(ℝ, PoleModel) 𝓘(ℝ) ∞ a (C.chart q) := a.contMDiff.contMDiffAt
    have hchain := mfderiv_comp (I := I) (I' := 𝓘(ℝ, PoleModel)) (I'' := 𝓘(ℝ)) q
      (ha.mdifferentiableAt (by simp)) (hchart.mdifferentiableAt (by simp))
    apply ContinuousAlternatingMap.ext
    intro (v : Fin 1 → _)
    have hv : v = fun _ => v 0 := funext fun n => congrArg v (Subsingleton.elim n 0)
    rw [hv]
    refine (DifferentialForm.exteriorDerivative_ofFunction_apply (u j) (u j).contMDiff q (v 0)).trans ?_
    change mfderiv I 𝓘(ℝ) (u j) q (v 0) = _
    rw [he.mfderiv_eq, hchain, mfderiv_eq_fderiv, a.fderiv]
    rfl
  let w : PoleTwoForm := W k q
  have hw : w = physicalPrincipalWedge (compactHodgeChartCovector C x 0).toLinearMap
      (compactHodgeChartCovector C x k).toLinearMap := by
    change ContinuousAlternatingMap.wedgeProduct (du 0 q) (du k q) (ContinuousLinearMap.mul ℝ ℝ) = _
    rw [hdu 0, hdu k]
    exact wedge_oneForms_eq_physicalPrincipalWedge _ _
  change (Real.sqrt 2 / 2) • (w + (-1 : ℝ) • (d.scale q).formStar w) =
    compactHodgeChartNegativeSection d C x k
  rw [hw, compactHodgeChartNegativeSection, PoleFibreScale.normalizedNegativePart]
  congr 1
  apply ContinuousAlternatingMap.ext
  intro v
  simp only [ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply,
    ContinuousAlternatingMap.sub_apply, smul_eq_mul]
  ring

/-- In the original compact chart the three nonzero coordinate-wedge sections
give a pointwise basis of the actual negative fibre. -/
theorem compactHodgeChartNegativeSection_basis
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {x : PoleModel} (hx : x ∈ C.chart.target) :
    ∃ E : Basis (Fin 3) ℝ (d.scale (C.chart.symm x)).negativeForms, ∀ j,
      (E j : PoleTwoForm) = compactHodgeChartNegativeSection d C x j.succ := by
  obtain ⟨e, he⟩ := compactHodge_chartCoframe C hx
  obtain ⟨E, hE⟩ := (d.scale (C.chart.symm x)).compactHodge_negativeBasis e
  refine ⟨E, fun j => ?_⟩
  simpa only [he, compactHodgeChartNegativeSection, compactHodgeChartCovector] using hE j

end SmoothPoincare.MasterTwo
