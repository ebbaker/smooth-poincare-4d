import SmoothPoincare.MasterTwo.MetricHodgeBundle
import DifferentialGeometry.Tensor.Exterior.Defs

/-! # The geometric wedge pairing in the actual alternating-form atlas

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The continuous shuffle wedge and the canonical determinant bridge carry the
same normalization. A specified smooth top form supplies the denominator of
the scalar wedge pairing in each chart.
-/

noncomputable section

open Bundle Module exteriorPower Filter
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

private theorem wedge_ιMulti_append {V : Type*} [AddCommGroup V] [Module ℝ V]
    {k l : ℕ} (f : Fin k → V) (g : Fin l → V) :
    wedge ℝ V k l (ιMulti ℝ k f) (ιMulti ℝ l g) =
      ιMulti ℝ (k + l) (Fin.append f g) := by
  apply Subtype.ext
  simp only [DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul, ιMulti_apply_coe,
    ExteriorAlgebra.ιMulti_apply, List.ofFn_add, List.prod_append, Fin.append_left', Fin.append_right]

/-- The canonical determinant bridge preserves the pinned shuffle wedge. -/
theorem covariantExteriorBridge_wedge (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] {k l : ℕ}
    (η : ⋀[ℝ]^k (Dual ℝ E)) (ζ : ⋀[ℝ]^l (Dual ℝ E)) :
    covariantExteriorBridge E (k + l) (wedge ℝ (Dual ℝ E) k l η ζ) =
      ContinuousAlternatingMap.wedgeProduct
        (covariantExteriorBridge E k η) (covariantExteriorBridge E l ζ)
        (ContinuousLinearMap.mul ℝ ℝ) := by
  classical
  let b := Module.finBasis ℝ (Dual ℝ E)
  let c := b.map LinearMap.toContinuousLinearMap
  have hc {n : ℕ} (i : Fin n → Fin (finrank ℝ (Dual ℝ E))) :
      covariantExteriorBridge E n (ιMulti ℝ n (b ∘ i)) =
        ContinuousAlternatingMap.elementaryCovector c i := by
    ext v
    rw [covariantExteriorBridge_apply_ιMulti, ContinuousAlternatingMap.elementaryCovector_apply,
      ← Matrix.det_transpose]
    rfl
  let w := ContinuousAlternatingMap.wedgeProductL (M := E) (m := k) (n := l)
    (ContinuousLinearMap.mul ℝ ℝ)
  let lhs := (wedge ℝ (Dual ℝ E) k l).compr₂ (covariantExteriorBridge E (k + l)).toLinearMap
  let rhs := (((ContinuousLinearMap.coeLM ℝ).comp
      w.toLinearMap).comp (covariantExteriorBridge E k).toLinearMap).compl₂
      (covariantExteriorBridge E l).toLinearMap
  have hEq : lhs = rhs := by
    refine (b.exteriorPower k).ext fun i => (b.exteriorPower l).ext fun j => ?_
    change covariantExteriorBridge E (k + l)
        (wedge ℝ (Dual ℝ E) k l (b.exteriorPower k i) (b.exteriorPower l j)) =
      w (covariantExteriorBridge E k (b.exteriorPower k i))
        (covariantExteriorBridge E l (b.exteriorPower l j))
    simp only [exteriorPower.basis_apply, exteriorPower.ιMulti_family]
    rw [wedge_ιMulti_append, ContinuousAlternatingMap.wedge_productL_apply, hc, hc,
      ContinuousAlternatingMap.elementaryCovector_wedge, ← hc]
    congr 2
    ext t
    exact Fin.addCases (fun i => by simp [Fin.append]) (fun j => by simp [Fin.append]) t
  exact DFunLike.congr_fun (DFunLike.congr_fun hEq η) ζ

private theorem wedge_eq_smul_top {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] {k l r : ℕ} (h : k + l = r)
    (vol : (⋀[ℝ]^r (Dual ℝ E)) ≃ₗ[ℝ] ℝ)
    (η : ⋀[ℝ]^k (Dual ℝ E)) (ζ : ⋀[ℝ]^l (Dual ℝ E)) :
    ContinuousAlternatingMap.domDomCongr (finCongr h)
      (ContinuousAlternatingMap.wedgeProduct (covariantExteriorBridge E k η)
        (covariantExteriorBridge E l ζ) (ContinuousLinearMap.mul ℝ ℝ)) =
      ((wedge ℝ (Dual ℝ E) k l).compr₂ (h ▸ vol.toLinearMap)) η ζ •
        covariantExteriorBridge E r (vol.symm 1) := by
  subst r
  have hw : wedge ℝ (Dual ℝ E) k l η ζ =
      vol (wedge ℝ (Dual ℝ E) k l η ζ) • vol.symm 1 := by
    apply vol.injective
    simp
  have hb := congrArg (covariantExteriorBridge E (k + l)) hw
  rw [covariantExteriorBridge_wedge, map_smul] at hb
  ext v
  exact DFunLike.congr_fun hb v

private theorem poleWedgeDegree : 2 + 2 = finrank ℝ PoleCovector := by
  simp [PoleCovector, PoleModel]

/-- The continuous wedge is the scalar wedge pairing times the specified volume representative. -/
theorem PoleFibreScale.wedgeProduct_eq_smul_volume (g : PoleFibreScale)
    (α β : PoleTwoForm) :
    ContinuousAlternatingMap.domDomCongr (finCongr poleWedgeDegree)
      (ContinuousAlternatingMap.wedgeProduct α β (ContinuousLinearMap.mul ℝ ℝ)) =
      g.formWedge α β • covariantExteriorBridge PoleModel (finrank ℝ PoleCovector)
        (g.volume.symm 1) := by
  rw [g.formWedge_apply]
  simpa only [LinearEquiv.apply_symm_apply] using wedge_eq_smul_top poleWedgeDegree g.volume
    ((covariantExteriorBridge PoleModel 2).symm α)
    ((covariantExteriorBridge PoleModel 2).symm β)

private theorem topForm_apply_basis_ne_zero {n : ℕ}
    (b : Basis (Fin n) ℝ PoleModel) {τ : PoleModel [⋀^Fin n]→L[ℝ] ℝ} (hτ : τ ≠ 0) :
    τ b ≠ 0 := by
  intro h
  apply hτ
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  apply b.ext_alternating
  intro v hv
  let σ : Equiv.Perm (Fin n) := Equiv.ofBijective v (Finite.injective_iff_bijective.mp hv)
  change τ.toAlternatingMap (b ∘ σ) = 0
  rw [AlternatingMap.map_perm]
  change _ • τ b = 0
  rw [h, smul_zero]

section Bundle

private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]

set_option backward.isDefEq.respectTransparency false in
/-- The actual local wedge pairing is smooth when its specified top form is smooth. -/
theorem contMDiffAt_localFormWedge
    (ν : DifferentialGeometry.DifferentialForm I M (finrank ℝ PoleCovector))
    (scale : M → PoleFibreScale)
    (hν : ∀ x, covariantExteriorBridge PoleModel (finrank ℝ PoleCovector)
      ((scale x).volume.symm 1) = ν x)
    (x₀ : M) : ContMDiffAt I 𝓘(ℝ, PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) ∞
      (localFormWedge I scale x₀) x₀ := by
  let r := finrank ℝ PoleCovector
  let b : Basis (Fin r) ℝ PoleModel :=
    (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.reindex (finCongr poleWedgeDegree)
  let e₂ := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀
  let V := PoleModel [⋀^Fin r]→L[ℝ] ℝ
  let F := Bundle.continuousAlternatingMap ℝ (Fin r) PoleModel (TangentSpace I : M → Type _)
    ℝ (Bundle.Trivial M ℝ)
  let eᵣ := trivializationAt V F x₀
  let ev := ContinuousAlternatingMap.apply ℝ PoleModel ℝ b
  let d (x : M) := ev (eᵣ ⟨x, ν x⟩).2
  have hνChart : ContMDiffAt I 𝓘(ℝ, V) ∞ (fun x : M => (eᵣ ⟨x, ν x⟩).2) x₀ :=
    (Bundle.contMDiffAt_section (IB := I) (F := V) (E := F) (s := fun x => ν x)
      x₀).mp (ν.contMDiff_toFun x₀)
  have hd : ContMDiffAt I 𝓘(ℝ, ℝ) ∞ d x₀ :=
    (contMDiffAt_const (c := ev)).clm_apply hνChart
  have hν₀ : ν x₀ ≠ 0 := by
    rw [← hν x₀]
    apply (map_ne_zero_iff _ (covariantExteriorBridge PoleModel r).injective).mpr
    exact (map_ne_zero_iff _ (scale x₀).volume.symm.injective).mpr one_ne_zero
  have hd₀ : d x₀ ≠ 0 := by
    change (eᵣ ⟨x₀, ν x₀⟩).2 b ≠ 0
    apply topForm_apply_basis_ne_zero b
    rw [← Trivialization.continuousLinearMapAt_apply_of_mem ℝ eᵣ
      (mem_baseSet_trivializationAt V F x₀)]
    intro hzero
    apply hν₀
    rw [← eᵣ.symmL_continuousLinearMapAt (R := ℝ) (mem_baseSet_trivializationAt V F x₀) (ν x₀),
      hzero, map_zero]
  let V₄ := PoleModel [⋀^Fin (2 + 2)]→L[ℝ] ℝ
  let ev₄ : V₄ →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ PoleModel ℝ
    (b ∘ finCongr poleWedgeDegree)
  let w := ContinuousAlternatingMap.wedgeProductL (M := PoleModel) (m := 2) (n := 2)
    (ContinuousLinearMap.mul ℝ ℝ)
  let numerator : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
    ((ContinuousLinearMap.compL ℝ PoleTwoForm V₄ ℝ) ev₄).comp w
  refine ((hd.inv₀ hd₀).smul (contMDiffAt_const (c := numerator))).congr_of_eventuallyEq ?_
  filter_upwards [e₂.open_baseSet.mem_nhds
    (mem_baseSet_trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀),
    hd.continuousAt.eventually_ne hd₀] with x hx hdx
  apply ContinuousLinearMap.ext
  intro α
  apply ContinuousLinearMap.ext
  intro β
  let A := (trivializationAt PoleModel (TangentSpace I : M → Type _) x₀).symmL ℝ x
  have hslot (γ : PoleTwoForm) :
      (e₂.symmL ℝ x γ).compContinuousLinearMap A = γ := by
    rw [← DifferentialGeometry.continuousAlternatingMap_trivializationAt_apply
      (IM := I) (M := M) (m := 2) (x₀ := x₀) (x := x) (L := e₂.symmL ℝ x γ)]
    rw [← Trivialization.continuousLinearMapAt_apply_of_mem ℝ e₂ hx]
    exact e₂.continuousLinearMapAt_symmL hx γ
  have hcompare := (scale x).wedgeProduct_eq_smul_volume (e₂.symmL ℝ x α) (e₂.symmL ℝ x β)
  rw [hν x] at hcompare
  have hEval :
      ContinuousAlternatingMap.domDomCongr (finCongr poleWedgeDegree)
        (ContinuousAlternatingMap.wedgeProduct (e₂.symmL ℝ x α) (e₂.symmL ℝ x β)
          (ContinuousLinearMap.mul ℝ ℝ)) (A ∘ b) =
        ((scale x).formWedge (e₂.symmL ℝ x α) (e₂.symmL ℝ x β) • ν x) (A ∘ b) :=
    DFunLike.congr_fun hcompare (A ∘ b)
  simp only [ContinuousAlternatingMap.domDomCongr_apply,
    ContinuousAlternatingMap.smul_apply, smul_eq_mul, Function.comp_assoc] at hEval
  have hDen : (ν x) (A ∘ b) = d x := by
    change (ν x).compContinuousLinearMap A b = (eᵣ ⟨x, ν x⟩).2 b
    rw [DifferentialGeometry.continuousAlternatingMap_trivializationAt_apply
      (IM := I) (M := M) (m := r) (x₀ := x₀) (x := x) (L := ν x)]
  have hPull := DifferentialGeometry.DifferentialForm.wedge_product_compContinuousLinearMap
    (e₂.symmL ℝ x α) (e₂.symmL ℝ x β) A
  rw [hslot α, hslot β] at hPull
  have hNum := DFunLike.congr_fun hPull (b ∘ finCongr poleWedgeDegree)
  change (ContinuousAlternatingMap.wedgeProduct (e₂.symmL ℝ x α) (e₂.symmL ℝ x β)
    (ContinuousLinearMap.mul ℝ ℝ)).compContinuousLinearMap A
      (b ∘ finCongr poleWedgeDegree) = numerator α β at hNum
  rw [ContinuousAlternatingMap.compContinuousLinearMap_apply] at hNum
  rw [hNum, hDen] at hEval
  change (scale x).formWedge (e₂.symmL ℝ x α) (e₂.symmL ℝ x β) =
    (d x)⁻¹ * numerator α β
  rw [hEval, mul_comm (_ : ℝ) (d x), ← mul_assoc, inv_mul_cancel₀ hdx, one_mul]

end Bundle
end SmoothPoincare.MasterTwo
