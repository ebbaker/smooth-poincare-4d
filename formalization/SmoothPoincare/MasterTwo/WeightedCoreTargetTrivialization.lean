import SmoothPoincare.MasterTwo.WeightedPartitionFrames
import SmoothPoincare.MasterTwo.WeightedPhysicalEllipticity

/-! # The smooth negative frame on actual compact core chart supports

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Frozen input `5d8c849` and the returned order-zero frame packet. Actual
serving settings are unavailable. The projection uses the physical signed star. -/

noncomputable section
open Bundle DifferentialGeometry Filter Manifold Matrix Metric Module Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

local notation "Three" => (Fin 3 → ℝ)
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

private def coreChiralRow (t : PoleFibreScale) (ξ : PoleCovector) :
    PoleCovector →ₗ[ℝ] t.negativeForms :=
  (LinearMap.snd ℝ ℝ t.negativeForms).comp (t.physicalGaugePrincipalSymbol ξ)

/-- In every cotangent basis, the normalized negative projections of
`b 0 ∧ b j.succ` form a basis of the physical negative eigenspace. -/
theorem PoleFibreScale.exists_projectedChartFrame (t : PoleFibreScale)
    (b : Basis (Fin 4) ℝ PoleCovector) :
    ∃ E : Three ≃ₗ[ℝ] t.negativeForms, ∀ c : Three,
      (E c : PoleTwoForm) = ∑ j : Fin 3, c j •
        t.normalizedNegativePart (physicalPrincipalWedge (b 0) (b j.succ)) := by
  let f := coreChiralRow t (b 0)
  let L : Three →ₗ[ℝ] t.negativeForms := ∑ j : Fin 3, (LinearMap.proj j).smulRight (f (b j.succ))
  have hL (c : Three) : L c = ∑ j : Fin 3, c j • f (b j.succ) := by
    simp [L, LinearMap.sum_apply]
  have hz : f (b 0) = 0 := by
    apply Subtype.ext
    change ((t.physicalGaugePrincipalSymbol (b 0) (b 0)).2 : PoleTwoForm) = 0
    rw [(t.physicalGaugePrincipalSymbol_rows _ _).2]
    have hw : physicalPrincipalWedge (b 0) (b 0) = 0 := by
      ext v
      rw [physicalPrincipalWedge_apply, mul_comm (b 0 (v 1)), sub_self]
      rfl
    rw [hw]
    simp [PoleFibreScale.normalizedNegativePart]
  have hsurj : Function.Surjective L := by
    intro v
    obtain ⟨a, ha⟩ := (t.physicalGaugePrincipalSymbol_bijective (b.ne_zero 0)).2 ((0 : ℝ), v)
    refine ⟨fun j => b.repr a j.succ, ?_⟩
    rw [hL]
    have he := congrArg f (b.sum_repr a)
    rw [map_sum] at he
    simp_rw [map_smul] at he
    rw [Fin.sum_univ_succ, hz, smul_zero, zero_add] at he
    exact he.trans (congrArg Prod.snd ha)
  have hd : Module.finrank ℝ Three = Module.finrank ℝ t.negativeForms := by
    rw [t.finrank_negativeForms]
    simp
  have hi : Function.Injective L :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (K := ℝ)
      (V := Three) (V₂ := t.negativeForms) (f := L) hd).mpr hsurj
  let E := LinearEquiv.ofBijective L ⟨hi, hsurj⟩
  refine ⟨E, fun c => ?_⟩
  change ((L c : t.negativeForms) : PoleTwoForm) = _
  rw [hL]
  simp only [Submodule.coe_sum, Submodule.coe_smul]
  exact Finset.sum_congr rfl fun j _ =>
    congrArg (c j • ·) (t.physicalGaugePrincipalSymbol_rows _ _).2

section Core

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
  {s : PoleFibreScale}

local notation "X" => poleOpen p

/-- The actual extended core chart, with the original manifold structure. -/
def markedCoreChart (q : X) : PartialDiffeomorph I 𝓘₄ X PoleModel ∞ where
  toPartialEquiv := extChartAt I q
  open_source := isOpen_extChartAt_source q
  open_target := isOpen_extChartAt_target q
  contMDiffOn_toFun := by
    simpa only [extChartAt_source] using (contMDiffOn_extChartAt (I := I) (n := ∞) (x := q))
  contMDiffOn_invFun := contMDiffOn_extChartAt_symm q

/-- The covectors dual to the Cartesian coordinate directions in the actual chart. -/
def markedCoreCoframe (q : X) {x : X} (hx : x ∈ (markedCoreChart (I := I) q).source) :
    Basis (Fin 4) ℝ PoleCovector := by
  let T : PoleModel ≃L[ℝ] PoleModel :=
    ((markedCoreChart (I := I) q).isLocalDiffeomorphAt _ _ _ hx).mfderivToContinuousLinearEquiv
      (by simp)
  exact (weightedCartesianTangentBasis.map T.symm.toLinearEquiv).dualBasis

theorem markedCoreCoframe_apply (q : X) {x : X} (hx : x ∈ (markedCoreChart (I := I) q).source)
    (j : Fin 4) (v : PoleModel) :
    markedCoreCoframe q hx j v =
      weightedCartesianTangentBasis.dualBasis j (mfderiv I 𝓘₄ (markedCoreChart (I := I) q) x v) := by
  let T : PoleModel ≃L[ℝ] PoleModel := ((markedCoreChart (I := I) q).isLocalDiffeomorphAt _ _ _ hx).mfderivToContinuousLinearEquiv (by simp)
  change (weightedCartesianTangentBasis.map T.symm.toLinearEquiv).dualBasis j v =
    weightedCartesianTangentBasis.dualBasis j (T v)
  simp only [Basis.dualBasis_apply, Basis.map_repr, LinearEquiv.trans_apply]
  rfl

private theorem exists_coreChartContinuation [SigmaCompactSpace (poleOpen p)] (q : X)
    {K : Set X} (hK : IsClosed K) (hU : K ⊆ (markedCoreChart (I := I) q).source) :
    ∃ κ : C^∞⟮I, X; 𝓘₄, PoleModel⟯, ∀ x ∈ K, κ =ᶠ[𝓝 x] markedCoreChart (I := I) q := by
  let U := (markedCoreChart (I := I) q).source
  have hUo : IsOpen U := (markedCoreChart (I := I) q).open_source
  let : LocallyCompactSpace X := Manifold.locallyCompact_of_finiteDimensional I
  obtain ⟨ψ, h₀, h₁, _⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed I hUo.isClosed_compl hK
    (by exact disjoint_left.mpr (fun _ hx h' => hx (hU h'))) (n := (⊤ : ℕ∞))
  let κ : X → PoleModel := fun x => ψ x • markedCoreChart (I := I) q x
  have hκ : ContMDiff I 𝓘₄ ∞ κ := by
    intro x
    by_cases hx : x ∈ U
    · exact (ψ.contMDiff x).smul
        ((markedCoreChart (I := I) q).contMDiffOn.contMDiffAt (hUo.mem_nhds hx))
    · apply (contMDiffAt_const (c := (0 : PoleModel))).congr_of_eventuallyEq
      filter_upwards [(nhds_le_nhdsSet (show x ∈ Uᶜ from hx)) h₀] with y hy
      simp [κ, hy]
  refine ⟨⟨κ, hκ⟩, fun x hx => ?_⟩
  filter_upwards [(nhds_le_nhdsSet hx) h₁] with y hy
  exact (show ψ y • markedCoreChart (I := I) q y = _ by rw [hy, one_smul])

set_option backward.isDefEq.respectTransparency false in
private def coreConstantForm (u : PoleTwoForm) : DifferentialForm 𝓘₄ PoleModel 2 := by
  refine ⟨fun _ => u, ?_⟩
  intro x
  let E := trivializationAt PoleTwoForm (PoleFormBundle 𝓘₄ (M := PoleModel)) x
  apply (Bundle.Trivialization.contMDiffAt_section_iff E (mem_baseSet_trivializationAt _ _ _)).mpr
  have h (y : PoleModel) : (E ⟨y, u⟩).2 = u := by
    simp only [E, continuousAlternatingMap_trivializationAt_apply]
    let T := trivializationAt PoleModel (TangentSpace 𝓘₄) x
    have hy : y ∈ T.baseSet := by simp [T, TangentBundle.trivializationAt_baseSet]
    have hid : T.symmL ℝ y = ContinuousLinearMap.id ℝ PoleModel := by
      ext v
      rw [T.symmL_apply hy]
      exact congrArg Prod.snd ((trivializationAt_model_space_apply
        (p := ⟨y, T.symm y v⟩) x).symm.trans (T.apply_mk_symm hy v))
    rw [hid]
    ext v
    rfl
  exact (contMDiffAt_const (c := u)).congr_of_eventuallyEq (Eventually.of_forall h)

private def coreRawColumn (κ : C^∞⟮I, X; 𝓘₄, PoleModel⟯) (j : Fin 3) :
    DifferentialForm I X 2 :=
  DifferentialForm.pullback κ κ.contMDiff (coreConstantForm
    (physicalPrincipalWedge (weightedCartesianTangentBasis.dualBasis 0)
      (weightedCartesianTangentBasis.dualBasis j.succ)))

private def coreProjectedColumn (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (κ : C^∞⟮I, X; 𝓘₄, PoleModel⟯) (j : Fin 3) :
    DifferentialForm I X 2 :=
  (Real.sqrt 2 / 2 : ℝ) •
    (coreRawColumn κ j - (poleGaugeConformalScale_smooth I d e).star I (coreRawColumn κ j))

set_option backward.isDefEq.respectTransparency false in
private theorem coreRawColumn_apply {κ : C^∞⟮I, X; 𝓘₄, PoleModel⟯}
    {q x : X} (hx : x ∈ (markedCoreChart (I := I) q).source)
    (hκ : κ =ᶠ[𝓝 x] markedCoreChart (I := I) q) (j : Fin 3) :
    (coreRawColumn κ j x : PoleTwoForm) =
      physicalPrincipalWedge (markedCoreCoframe q hx 0) (markedCoreCoframe q hx j.succ) := by
  have hd : (mfderiv I 𝓘₄ κ x : PoleModel →L[ℝ] PoleModel) =
      mfderiv I 𝓘₄ (markedCoreChart (I := I) q) x := by
    ext v
    exact DFunLike.congr_fun (hκ.mfderiv_eq (I := I) (I' := 𝓘₄)) v
  rw [coreRawColumn, DifferentialForm.pullback_apply]
  ext v
  change physicalPrincipalWedge (weightedCartesianTangentBasis.dualBasis 0)
    (weightedCartesianTangentBasis.dualBasis j.succ) (fun k => mfderiv I 𝓘₄ κ x (v k)) =
      physicalPrincipalWedge (markedCoreCoframe q hx 0) (markedCoreCoframe q hx j.succ)
        (show Fin 2 → PoleModel from v)
  simp only [physicalPrincipalWedge_apply, hd, markedCoreCoframe_apply]
  rfl

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem coreProjectedColumn_apply (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (κ : C^∞⟮I, X; 𝓘₄, PoleModel⟯) (j : Fin 3) (x : X) :
    (coreProjectedColumn d e κ j x : PoleTwoForm) =
      ((d.scale x.val).conformal (e.logFactor x)).normalizedNegativePart
        (coreRawColumn κ j x) := by
  rw [coreProjectedColumn, DifferentialForm.smul_apply, DifferentialForm.sub_apply,
    SmoothHodgePairings.star_apply, PoleFibreScale.normalizedNegativePart]
  congr 1
  let u : PoleTwoForm := coreRawColumn κ j x
  let t := (d.scale x.val).conformal (e.logFactor x)
  change u + (-1 : ℝ) • t.formStar u = u - t.formStar u
  exact (congrArg (u + ·) (neg_one_smul ℝ (t.formStar u))).trans (sub_eq_add_neg _ _).symm

/-- On a neighbourhood of each compact chart support, smooth physical
negative columns are obtained by projecting the actual three coordinate wedges. -/
theorem exists_markedCoreProjectedFrame [SigmaCompactSpace (poleOpen p)]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C) (q : X)
    {K : Set X} (hK : IsClosed K) (hU : K ⊆ (markedCoreChart (I := I) q).source) :
    ∃ (V : Set X) (_ : IsOpen V) (_ : K ⊆ V) (hVchart : V ⊆ (markedCoreChart (I := I) q).source)
      (b : Fin 3 → DifferentialForm I X 2),
      (∀ x j, (b j x : PoleTwoForm) ∈ ((d.scale x.val).conformal (e.logFactor x)).negativeForms) ∧
      (∀ x (hx : x ∈ V) (j : Fin 3), (b j x : PoleTwoForm) =
        ((d.scale x.val).conformal (e.logFactor x)).normalizedNegativePart
          (physicalPrincipalWedge (markedCoreCoframe q (hVchart hx) 0)
            (markedCoreCoframe q (hVchart hx) j.succ))) ∧
      ∀ x ∈ V, ∃ E : Three ≃ₗ[ℝ] ((d.scale x.val).conformal (e.logFactor x)).negativeForms,
        ∀ c : Three, (E c : PoleTwoForm) = ∑ j, c j • (b j x : PoleTwoForm) := by
  obtain ⟨κ, hκ⟩ := exists_coreChartContinuation q hK hU
  let U := (markedCoreChart (I := I) q).source
  let V := interior {x : X | κ x = markedCoreChart (I := I) q x} ∩ U
  have hV : IsOpen V := isOpen_interior.inter (markedCoreChart (I := I) q).open_source
  have hKV : K ⊆ V := fun x hx => ⟨mem_interior_iff_mem_nhds.mpr (hκ x hx), hU hx⟩
  refine ⟨V, hV, hKV, inter_subset_right, coreProjectedColumn d e κ, ?_, ?_, ?_⟩
  · intro x j
    let t := (d.scale x.val).conformal (e.logFactor x)
    rw [coreProjectedColumn_apply]
    let u : PoleTwoForm := coreRawColumn κ j x
    change t.normalizedNegativePart u ∈ t.negativeForms
    apply (t.mem_negativeForms _).2
    rw [PoleFibreScale.normalizedNegativePart, map_smul, map_sub, t.formStar_formStar,
      ← neg_sub, smul_neg]
  · intro x hx j
    have hE : κ =ᶠ[𝓝 x] markedCoreChart (I := I) q := mem_interior_iff_mem_nhds.mp hx.1
    rw [coreProjectedColumn_apply, coreRawColumn_apply hx.2 hE]
  · intro x hx
    have hE : κ =ᶠ[𝓝 x] markedCoreChart (I := I) q := mem_interior_iff_mem_nhds.mp hx.1
    obtain ⟨E, hspan⟩ := ((d.scale x.val).conformal (e.logFactor x)).exists_projectedChartFrame
      (markedCoreCoframe q hx.2)
    refine ⟨E, fun c => ?_⟩
    rw [hspan]
    apply Finset.sum_congr rfl
    intro j _
    rw [coreProjectedColumn_apply, coreRawColumn_apply hx.2 hE]
    rfl

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem contMDiff_coreFormMetric (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (a b : DifferentialForm I X 2) :
    ContMDiff I 𝓘(ℝ) ∞ (fun x : X =>
      ((d.scale x.val).conformal (e.logFactor x)).formMetric (a x) (b x)) := by
  intro x₀
  let t : X → PoleFibreScale := fun x => (d.scale x.val).conformal (e.logFactor x)
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := X)) x₀
  have hx₀ : x₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have ha := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (a.contMDiff_toFun x₀)
  have hb := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (b.contMDiff_toFun x₀)
  have h := (((poleGaugeConformalScale_smooth I d e).metric x₀).clm_apply ha).clm_apply hb
  apply h.congr_of_eventuallyEq
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  symm
  change localFormMetric I t x₀ x (E ⟨x, a x⟩).2 (E ⟨x, b x⟩).2 =
    (t x).formMetric (a x) (b x)
  have he (w : PoleFormBundle I x) : E.symmL ℝ x (E ⟨x, w⟩).2 = w := by
    rw [E.symmL_apply hx]
    exact E.symm_apply_apply_mk hx w
  rw [localFormMetric, pullPairing_apply]
  change (t x).formMetric (E.symmL ℝ x (E ⟨x, a x⟩).2)
    (E.symmL ℝ x (E ⟨x, b x⟩).2) = _
  rw [he, he]

variable (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  (b : Fin 3 → DifferentialForm I (poleOpen p) 2)

private def corePhysicalScale (x : X) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)

/-- The physical negative Gram in the proposed columns. -/
def markedCoreTargetGram (x : X) : Matrix (Fin 3) (Fin 3) ℝ :=
  fun i j => (corePhysicalScale d e x).formMetric (b i x) (b j x)

omit [I.Boundaryless] in
theorem markedCoreTargetGram_smooth (i j : Fin 3) :
    ContMDiff I 𝓘(ℝ) ∞ (fun x : X => markedCoreTargetGram d e b x i j) :=
  contMDiff_coreFormMetric d e (b i) (b j)

omit [I.Boundaryless] in
private theorem coreGram_energy (x : X) (c : Three) :
    (corePhysicalScale d e x).formMetric (∑ j, c j • (b j x : PoleTwoForm)) (∑ j, c j • (b j x : PoleTwoForm)) =
      cartesianContraction (markedCoreTargetGram d e b x) c := by
  let B := (corePhysicalScale d e x).formMetric.toContinuousLinearMap
  let w : Fin 3 → PoleTwoForm := fun j => b j x
  change B (∑ j, c j • w j) (∑ j, c j • w j) = ∑ i, ∑ j, B (w i) (w j) * c i * c j
  simp only [map_sum, map_smul, _root_.sum_apply, _root_.smul_apply, smul_eq_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

omit [I.Boundaryless] in
/-- On the rank-three physical negative frame the Gram is strictly positive. -/
theorem markedCoreTargetGram_posDef (x : X)
    (E : Three ≃ₗ[ℝ] (corePhysicalScale d e x).negativeForms)
    (hE : ∀ c : Three, (E c : PoleTwoForm) = ∑ j, c j • (b j x : PoleTwoForm)) :
    (markedCoreTargetGram d e b x).PosDef := by
  apply Matrix.posDef_iff_dotProduct_mulVec.mpr
  constructor
  · ext i j
    exact (corePhysicalScale d e x).formMetric_symm _ _
  · intro c hc
    have hcn : (E c : PoleTwoForm) ≠ 0 := by
      intro h
      apply hc
      apply E.injective
      apply Subtype.ext
      simpa only [map_zero, Submodule.coe_zero] using h
    have h := (corePhysicalScale d e x).formMetric_pos _ hcn
    rw [hE] at h
    change 0 < (corePhysicalScale d e x).formMetric
      (∑ j, c j • (b j x : PoleTwoForm)) (∑ j, c j • (b j x : PoleTwoForm)) at h
    rw [coreGram_energy d e b] at h
    convert h using 1
    simp only [star_trivial, dotProduct, Matrix.mulVec, cartesianContraction, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring

/-- Readout is obtained by the inverse physical Gram applied to the pairings
with the same smooth columns. -/
def markedCoreProjectedRead (a : DifferentialForm I X 2) (x : X) : Three :=
  (markedCoreTargetGram d e b x)⁻¹.mulVec (fun j => (corePhysicalScale d e x).formMetric (b j x) (a x))

omit [I.Boundaryless] in
theorem markedCoreProjectedRead_reconstructs (a : DifferentialForm I X 2) (x : X)
    (E : Three ≃ₗ[ℝ] (corePhysicalScale d e x).negativeForms)
    (hE : ∀ c : Three, (E c : PoleTwoForm) = ∑ j, c j • (b j x : PoleTwoForm))
    (ha : (a x : PoleTwoForm) ∈ (corePhysicalScale d e x).negativeForms) :
    ∑ j, markedCoreProjectedRead d e b a x j • (b j x : PoleTwoForm) = a x := by
  let u : PoleTwoForm := a x
  let w : Fin 3 → PoleTwoForm := fun j => b j x
  let c := E.symm ⟨u, ha⟩
  let G := markedCoreTargetGram d e b x
  have hs : u = ∑ j, c j • w j := by
    have hEu : (E c : PoleTwoForm) = u := congrArg Subtype.val (E.apply_symm_apply ⟨u, ha⟩)
    exact hEu.symm.trans (hE c)
  have hslot : (fun j => (corePhysicalScale d e x).formMetric (w j) u) = G.mulVec c := by
    funext j
    let B : PoleTwoForm →L[ℝ] ℝ := (corePhysicalScale d e x).formMetric (w j)
    change B u = ∑ k, B (w k) * c k
    rw [hs, map_sum]
    simp only [map_smul, smul_eq_mul]
    exact Finset.sum_congr rfl fun _ _ => mul_comm ..
  have hG : IsUnit G.det := (isUnit_iff_ne_zero).mpr
    (markedCoreTargetGram_posDef d e b x E hE).det_pos.ne'
  have hr : markedCoreProjectedRead d e b a x = c := by
    change G⁻¹.mulVec (fun j => (corePhysicalScale d e x).formMetric (w j) u) = _
    rw [hslot, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul G hG, Matrix.one_mulVec]
  rw [hr]
  exact hs.symm

omit [IsManifold I ∞ M] [I.Boundaryless] in
private theorem contMDiffAt_coreMatrixInv {G : X → Matrix (Fin 3) (Fin 3) ℝ} {x : X}
    (hG : ∀ i j, ContMDiffAt I 𝓘(ℝ) ∞ (fun y => G y i j) x)
    (hn : (G x).det ≠ 0) (i j : Fin 3) :
    ContMDiffAt I 𝓘(ℝ) ∞ (fun y => (G y)⁻¹ i j) x := by
  classical
  have hdet (A : X → Matrix (Fin 3) (Fin 3) ℝ)
      (hA : ∀ k l, ContMDiffAt I 𝓘(ℝ) ∞ (fun y => A y k l) x) :
      ContMDiffAt I 𝓘(ℝ) ∞ (fun y => (A y).det) x := by
    simp only [Matrix.det_apply, Units.smul_def, zsmul_eq_mul]
    exact ContMDiffAt.sum fun σ _ => contMDiffAt_const.mul (ContMDiffAt.prod fun k _ => hA (σ k) k)
  have hAdj : ContMDiffAt I 𝓘(ℝ) ∞ (fun y => (G y).adjugate i j) x := by
    simp only [Matrix.adjugate_apply]
    refine hdet _ fun k l => ?_
    by_cases h : k = j
    · subst k
      simpa only [Matrix.updateRow_self] using
        (contMDiffAt_const (c := (Pi.single i (1 : ℝ) : Fin 3 → ℝ) l))
    · simpa only [Matrix.updateRow_ne h] using hG k l
  simp only [Matrix.inv_def, Matrix.smul_apply, smul_eq_mul, Ring.inverse_eq_inv']
  exact ((hdet G hG).inv₀ hn).mul hAdj

omit [I.Boundaryless] in
/-- Every smooth negative field has smooth readout on the open rank-three patch. -/
theorem markedCoreProjectedRead_smoothOn (a : DifferentialForm I X 2) {U : Set X}
    (hU : ∀ x ∈ U, (markedCoreTargetGram d e b x).det ≠ 0) (j : Fin 3) :
    ContMDiffOn I 𝓘(ℝ) ∞ (fun x => markedCoreProjectedRead d e b a x j) U := by
  intro x hx
  apply ContMDiffAt.contMDiffWithinAt
  simp only [markedCoreProjectedRead, Matrix.mulVec, dotProduct]
  exact ContMDiffAt.sum fun i _ =>
    (contMDiffAt_coreMatrixInv (fun k l => (markedCoreTargetGram_smooth d e b k l).contMDiffAt)
      (hU x hx) j i).mul ((contMDiff_coreFormMetric d e (b i) a).contMDiffAt)

omit [I.Boundaryless] in
/-- A rank-three physical frame has uniform positive Gram bounds on each
compact subset of its domain, including the support of every core cutoff. -/
theorem markedCoreTargetGram_compact_bounds {K : Set X} (hK : IsCompact K)
    (hframe : ∀ x ∈ K, ∃ E : Three ≃ₗ[ℝ] (corePhysicalScale d e x).negativeForms,
      ∀ c : Three, (E c : PoleTwoForm) = ∑ j, c j • (b j x : PoleTwoForm)) :
    ∃ m M : ℝ, 0 < m ∧ 0 < M ∧ ∀ x ∈ K, ∀ c : Three,
      m * cartesianEnergy c ≤ cartesianContraction (markedCoreTargetGram d e b x) c ∧
      cartesianContraction (markedCoreTargetGram d e b x) c ≤ M * cartesianEnergy c := by
  let E := EuclideanSpace ℝ (Fin 3)
  let S : Set (X × E) := K ×ˢ sphere 0 1
  let F : X × E → ℝ := fun y => cartesianContraction (markedCoreTargetGram d e b y.1) y.2.ofLp
  have hS : IsCompact S := hK.prod (isCompact_sphere _ _)
  have hp (j : Fin 3) : Continuous (fun y : X × E => y.2.ofLp j) :=
    (show Continuous (fun z : E => z.ofLp j) from
      PiLp.continuous_apply 2 (fun _ : Fin 3 => ℝ) j).comp continuous_snd
  have hc : Continuous F :=
    continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ =>
      (((markedCoreTargetGram_smooth d e b i j).continuous.comp continuous_fst).mul (hp i)).mul (hp j)
  have hpos (y : X × E) (hy : y ∈ S) : 0 < F y := by
    obtain ⟨T, hT⟩ := hframe y.1 hy.1
    have hn : y.2 ≠ 0 := by
      intro hz
      have he := mem_sphere_zero_iff_norm.mp hy.2
      simp [hz] at he
    have hnc : y.2.ofLp ≠ 0 := fun h => hn (WithLp.ofLp_injective _ h)
    have hnT : (T y.2.ofLp : PoleTwoForm) ≠ 0 := by
      intro h
      apply hnc
      apply T.injective
      apply Subtype.ext
      simpa only [map_zero, Submodule.coe_zero] using h
    have h := (corePhysicalScale d e y.1).formMetric_pos _ hnT
    rw [hT] at h
    change 0 < (corePhysicalScale d e y.1).formMetric
      (∑ j, y.2.ofLp j • (b j y.1 : PoleTwoForm)) (∑ j, y.2.ofLp j • (b j y.1 : PoleTwoForm)) at h
    rwa [coreGram_energy d e b] at h
  obtain ⟨m, hm, hmin⟩ := hS.exists_forall_le' hc.continuousOn hpos
  obtain ⟨M, hM⟩ := hS.bddAbove_image hc.continuousOn
  refine ⟨m, max 1 M, hm, zero_lt_one.trans_le (le_max_left ..), ?_⟩
  intro x hx c
  by_cases hz : c = 0
  · simp [hz, cartesianEnergy, cartesianContraction]
  let u : E := WithLp.toLp 2 c
  have hu0 : 0 < ‖u‖ := norm_pos_iff.mpr fun h => hz (WithLp.toLp_injective 2 h)
  let v : E := ‖u‖⁻¹ • u
  have hv : v ∈ sphere 0 1 := by
    rw [mem_sphere_zero_iff_norm, show v = ‖u‖⁻¹ • u from rfl,
      norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hu0), inv_mul_cancel₀ hu0.ne']
  have hF : F (x,v) = ‖u‖⁻¹ ^ 2 * F (x,u) := by
    have hs (i : Fin 3) : v.ofLp i = ‖u‖⁻¹ * u.ofLp i := rfl
    simp only [F, cartesianContraction, hs, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hnorm : ‖u‖^2 = cartesianEnergy c := EuclideanSpace.real_norm_sq_eq u
  have heq : ‖u‖^2 * F (x,v) = cartesianContraction (markedCoreTargetGram d e b x) c := by
    rw [hF, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hu0.ne', one_pow, one_mul]
  have hlo := mul_le_mul_of_nonneg_left (hmin (x,v) ⟨hx,hv⟩) (sq_nonneg ‖u‖)
  have hhi := mul_le_mul_of_nonneg_left
    ((hM (mem_image_of_mem F (show (x,v) ∈ S from ⟨hx,hv⟩))).trans (le_max_right 1 M))
    (sq_nonneg ‖u‖)
  rw [heq, hnorm, mul_comm (cartesianEnergy c)] at hlo hhi
  exact ⟨hlo, hhi⟩

omit [I.Boundaryless] in
/-- The physical squared negative-form norm equals the Gram contraction of
the smooth coefficients that reconstruct the same form. -/
theorem markedCoreProjectedRead_energy (a : DifferentialForm I X 2) (x : X)
    (E : Three ≃ₗ[ℝ] (corePhysicalScale d e x).negativeForms)
    (hE : ∀ c : Three, (E c : PoleTwoForm) = ∑ j, c j • (b j x : PoleTwoForm))
    (ha : (a x : PoleTwoForm) ∈ (corePhysicalScale d e x).negativeForms) :
    (corePhysicalScale d e x).formMetric (a x) (a x) =
      cartesianContraction (markedCoreTargetGram d e b x) (markedCoreProjectedRead d e b a x) := by
  let t := corePhysicalScale d e x
  let c := markedCoreProjectedRead d e b a x
  let w : PoleTwoForm := ∑ j, c j • (b j x : PoleTwoForm)
  have hw : w = (a x : PoleTwoForm) := markedCoreProjectedRead_reconstructs d e b a x E hE ha
  calc
    t.formMetric (a x) (a x) = t.formMetric w w :=
      congrArg (fun v : PoleTwoForm => t.formMetric v v) hw.symm
    _ = _ := coreGram_energy d e b x c

omit [I.Boundaryless] in
/-- Each core patch support gives a two-sided comparison of its smooth
scalar/three-coefficient readout with the physical target energy on the
same original tests. -/
theorem markedCoreProjectedScalarEnergy_bounds {K : Set X} (hK : IsCompact K)
    (hframe : ∀ x ∈ K, ∃ E : Three ≃ₗ[ℝ] (corePhysicalScale d e x).negativeForms,
      ∀ c : Three, (E c : PoleTwoForm) = ∑ j, c j • (b j x : PoleTwoForm)) :
    ∃ m M : ℝ, 0 < m ∧ 0 < M ∧ ∀ x ∈ K, ∀ u : poleGaugeTargetTests I d,
      let physical := (u.val.1 x)^2 + (corePhysicalScale d e x).formMetric (u.val.2 x) (u.val.2 x)
      let coordinate := (u.val.1 x)^2 + cartesianEnergy (markedCoreProjectedRead d e b u.val.2 x)
      m * coordinate ≤ physical ∧ physical ≤ M * coordinate := by
  obtain ⟨m, M, hm, hM, hB⟩ := markedCoreTargetGram_compact_bounds d e b hK hframe
  refine ⟨min 1 m, max 1 M, lt_min zero_lt_one hm, zero_lt_one.trans_le (le_max_left ..), ?_⟩
  intro x hx u
  let t := corePhysicalScale d e x
  let a := u.val.2
  let c := markedCoreProjectedRead d e b a x
  let z := u.val.1 x
  have hneg : (a x : PoleTwoForm) ∈ t.negativeForms := by
    apply (t.mem_negativeForms _).2
    change (((d.scale x.val).conformal (e.logFactor x)).formStar (a x)) = -(a x : PoleTwoForm)
    rw [PoleFibreScale.conformal_formStar]
    exact (((mem_poleGaugeTargetTests I d _).mp u.property).2 x)
  obtain ⟨E, hE⟩ := hframe x hx
  have hphys := markedCoreProjectedRead_energy d e b a x E hE hneg
  have hE₀ : 0 ≤ cartesianEnergy c := Finset.sum_nonneg fun _ _ => sq_nonneg _
  obtain ⟨hl, hu⟩ := hB x hx c
  change min 1 m * (z^2 + cartesianEnergy c) ≤ z^2 + t.formMetric (a x) (a x) ∧
    z^2 + t.formMetric (a x) (a x) ≤ max 1 M * (z^2 + cartesianEnergy c)
  rw [hphys]
  constructor
  · rw [mul_add]
    exact add_le_add (mul_le_of_le_one_left (sq_nonneg z) (min_le_left ..))
      ((mul_le_mul_of_nonneg_right (min_le_right ..) hE₀).trans hl)
  · rw [mul_add]
    exact add_le_add (le_mul_of_one_le_left (sq_nonneg z) (le_max_left ..))
      (hu.trans (mul_le_mul_of_nonneg_right (le_max_right ..) hE₀))

end Core

end SmoothPoincare.MasterTwo
