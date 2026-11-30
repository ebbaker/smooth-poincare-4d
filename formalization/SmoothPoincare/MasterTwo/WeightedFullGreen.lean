import SmoothPoincare.MasterTwo.WeightedPrimalDistribution
import DifferentialGeometry.Tensor.Exterior.Leibniz
import DifferentialGeometry.Tensor.Exterior.ZeroForm
import SmoothPoincare.MasterTwo.OrientedHodgeVolume
import DifferentialGeometry.Geometry.Operator.Gradient.NormSquared

/-! # The physical Green transpose on the marked puncture
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849 and the reviewed partition and physical dual argument. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.DivergenceTheorem DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Tensor.Coordinates Filter MeasureTheory Module
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

private abbrev Form (k : ℕ) := PoleModel [⋀^Fin k]→L[ℝ] ℝ
private abbrev TopDegree := finrank ℝ PoleCovector
private theorem four_eq_topDegree : 4 = TopDegree := by simp [PoleModel]
private theorem poleDimension : finrank ℝ PoleModel = 4 := by simp [PoleModel]
private def greenBasis : Basis (Fin 4) ℝ PoleModel :=
  (chartModelBasis PoleModel).reindex (finCongr poleDimension)
private def oneFormEquiv := ContinuousAlternatingMap.ofSubsingletonLIE
  (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)

private def topReindex : Form 4 →ₗ[ℝ] Form TopDegree where
  toFun := ContinuousAlternatingMap.domDomCongr (finCongr four_eq_topDegree)
  map_add' a b := by ext; rfl
  map_smul' c a := by ext; rfl

private def topCoefficient (t : PoleFibreScale) : Form 4 →ₗ[ℝ] ℝ :=
  t.volume.toLinearMap.comp ((covariantExteriorBridge PoleModel TopDegree).symm.toLinearMap.comp
    topReindex)

private theorem topCoefficient_smul (t : PoleFibreScale) (τ : Form 4) :
    ContinuousAlternatingMap.domDomCongr (finCongr four_eq_topDegree) τ =
      topCoefficient t τ • covariantExteriorBridge PoleModel TopDegree (t.volume.symm 1) := by
  apply (covariantExteriorBridge PoleModel TopDegree).symm.injective
  rw [map_smul, LinearEquiv.symm_apply_apply]
  apply t.volume.injective
  simp [topCoefficient, topReindex]

private theorem topCoefficient_wedge (t : PoleFibreScale) (α β : Form 2) :
    topCoefficient t (ContinuousAlternatingMap.wedgeProduct α β (ContinuousLinearMap.mul ℝ ℝ)) =
      t.formWedge α β := by
  apply (LinearEquiv.injective t.volume.symm)
  apply (covariantExteriorBridge PoleModel TopDegree).injective
  have h := t.wedgeProduct_eq_smul_volume α β
  rw [topCoefficient_smul t] at h
  convert h using 1 <;> simp only [← map_smul, smul_eq_mul, mul_one]

private def basisVolume (b : Basis (Fin 4) ℝ PoleModel) : Form 4 :=
  covariantExteriorBridge PoleModel 4 (exteriorPower.ιMulti ℝ 4 b.dualBasis)

private theorem basisVolume_apply (b : Basis (Fin 4) ℝ PoleModel) (v : Fin 4 → PoleModel) :
    basisVolume b v = b.det v := by
  rw [basisVolume, covariantExteriorBridge_apply_ιMulti, Basis.det_apply]
  have hm : (Matrix.of fun i j : Fin 4 => b.dualBasis j (v i)) = (b.toMatrix v).transpose := by
    ext i j
    simp only [Matrix.of_apply, Matrix.transpose_apply, Basis.toMatrix_apply, Basis.dualBasis_apply]
  rw [hm, Matrix.det_transpose]

private def modelVolume : Form 4 := basisVolume greenBasis

private theorem modelVolume_curry (v : PoleModel) (i : Fin 4) :
    modelVolume.curryLeft v (i.removeNth greenBasis) =
      (-1 : ℤ) ^ (i : ℕ) • greenBasis.repr v i := by
  rw [ContinuousAlternatingMap.curryLeft_apply_apply,
    ← ContinuousAlternatingMap.neg_one_pow_smul_map_insertNth, Fin.insertNth_removeNth]
  change (-1 : ℤ) ^ (i : ℕ) • basisVolume greenBasis (Function.update greenBasis i v) = _
  rw [basisVolume_apply]
  congr 1
  rw [Basis.det_apply, Basis.toMatrix_update]
  have hsum (k : Fin 4) : (greenBasis.repr v) k =
      ∑ j, (greenBasis.repr v j) • greenBasis.toMatrix greenBasis k j := by
    simp [Basis.toMatrix_self, Matrix.one_apply, mul_ite]
  have hd := Matrix.det_updateCol_sum (greenBasis.toMatrix greenBasis) i (fun j => greenBasis.repr v j)
  rw [← funext hsum, Basis.toMatrix_self, Matrix.det_one, smul_eq_mul, mul_one] at hd
  simpa only [Basis.toMatrix_self] using hd

private def modelContraction : PoleModel ≃L[ℝ] Form 3 :=
  (LinearEquiv.ofBijective modelVolume.curryLeft.toLinearMap (by
    have hinj : Function.Injective modelVolume.curryLeft := by
      intro v w hvw
      apply greenBasis.repr.injective
      ext i
      have he := DFunLike.congr_fun hvw (i.removeNth greenBasis)
      rw [modelVolume_curry, modelVolume_curry] at he
      have hn : (Int.cast ((-1 : ℤ) ^ (i : ℕ)) : ℝ) ≠ 0 := by
        push_cast
        exact pow_ne_zero _ (by norm_num)
      exact mul_left_cancel₀ hn (by simpa only [zsmul_eq_mul] using he)
    have hd : finrank ℝ PoleModel = finrank ℝ (Form 3) := by
      rw [← (covariantExteriorBridge PoleModel 3).finrank_eq, exteriorPower.finrank_eq,
        show finrank ℝ PoleCovector = 4 from four_eq_topDegree.symm, poleDimension]
      decide
    exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mp hinj⟩)).toContinuousLinearEquiv

private theorem modelContraction_apply (v : PoleModel) :
    modelContraction v = modelVolume.curryLeft v := rfl

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

private abbrev FormBundle {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners ℝ PoleModel H) (k : ℕ) :=
  Bundle.continuousAlternatingMap ℝ (Fin k) PoleModel (TangentSpace I : M → Type _)
    ℝ (Bundle.Trivial M ℝ)

private def formChart {k : ℕ} (a : DifferentialForm I M k) (x₀ x : M) : Form k :=
  (trivializationAt (Form k) (FormBundle I k) x₀ ⟨x, a x⟩).2

private theorem formChart_smooth {k : ℕ} (a : DifferentialForm I M k) (x : M) :
    ContMDiffAt I 𝓘(ℝ, Form k) ∞ (formChart a x) x :=
  (Bundle.contMDiffAt_section (IB := I) (F := Form k) (E := FormBundle I k)
    (s := fun y => a y) x).mp (a.contMDiff_toFun x)

private def chartLift (x₀ x : M) : PoleModel →L[ℝ] TangentSpace I x :=
  (trivializationAt PoleModel (TangentSpace I) x₀).symmL ℝ x

private theorem formChart_eq {k : ℕ} (a : DifferentialForm I M k) (x₀ x : M) :
    formChart a x₀ x = (a x).compContinuousLinearMap (chartLift x₀ x) :=
  DifferentialGeometry.continuousAlternatingMap_trivializationAt_apply
    (IM := I) (M := M) (m := k) (x₀ := x₀) (x := x) (L := a x)

private theorem chartLift_smooth (x₀ : M) (v : PoleModel) :
    ContMDiffAt I (I.prod 𝓘(ℝ, PoleModel)) ∞
      (fun x => TotalSpace.mk' PoleModel x (chartLift (I := I) x₀ x v)) x₀ := by
  let E := trivializationAt PoleModel (TangentSpace I (M := M)) x₀
  let hx₀ := mem_baseSet_trivializationAt PoleModel (TangentSpace I (M := M)) x₀
  apply (E.contMDiffAt_section_iff hx₀).mpr
  refine (contMDiffAt_const (c := v)).congr_of_eventuallyEq ?_
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  exact (E.continuousLinearMapAt_apply_of_mem ℝ hx _).symm.trans
    (E.continuousLinearMapAt_symmL hx v)

private def flatForm (g : SmoothRiemannianMetric I M) (x : M) (u : TangentSpace I x) : Form 1 :=
  oneFormEquiv (g.inner x u)

private theorem flatForm_apply (g : SmoothRiemannianMetric I M) (x : M)
    (u : TangentSpace I x) (v : Fin 1 → TangentSpace I x) :
    flatForm g x u v = g.inner x u (v 0) := rfl

private theorem flatForm_sharp [T2Space M]
    {p : M} (h : SmoothRiemannianMetric I (poleOpen p))
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    flatForm h x (polePotentialSharp I h a x) = a x := by
  apply ContinuousAlternatingMap.ext
  intro v
  let u : Form 1 := a x
  change h.inner x (metricSharp h x (oneFormEquiv.symm u).toLinearMap) (v 0) = u v
  rw [inner_metricSharp]
  exact (DFunLike.congr_fun (oneFormEquiv.apply_symm_apply u) v)

omit [IsManifold I ∞ M] in
private theorem covector_smooth_of_basis {x₀ : M} {q : M → Form 1}
    (hs : ∀ i, ContMDiffAt I 𝓘(ℝ) ∞ (fun x => q x (fun _ => greenBasis i)) x₀) :
    ContMDiffAt I 𝓘(ℝ, Form 1) ∞ q x₀ := by
  have h (x : M) : q x = ∑ i : Fin 4, q x (fun _ => greenBasis i) •
      oneFormEquiv (greenBasis.coord i).toContinuousLinearMap := by
    apply oneFormEquiv.symm.injective
    rw [map_sum]
    apply ContinuousLinearMap.coe_injective
    apply greenBasis.ext
    intro i
    change oneFormEquiv.symm (q x) (greenBasis i) = _
    rw [show oneFormEquiv.symm (q x) (greenBasis i) = q x (fun _ => greenBasis i) from
      DFunLike.congr_fun (oneFormEquiv.apply_symm_apply (q x)) (fun _ => greenBasis i)]
    simp only [map_smul, oneFormEquiv.symm_apply_apply]
    change _ = (∑ j : Fin 4, q x (fun _ => greenBasis j) •
      (greenBasis.coord j).toContinuousLinearMap) (greenBasis i)
    simp [sum_apply, smul_apply, Basis.coord_apply, Basis.repr_self, Finsupp.single_apply, mul_ite]
  exact (ContMDiffAt.sum (t := Finset.univ) fun i _ => (hs i).smul
    (contMDiffAt_const (c := oneFormEquiv (greenBasis.coord i).toContinuousLinearMap))).congr_of_eventuallyEq
      (Eventually.of_forall h)

private theorem chartFlat_smooth (g : SmoothRiemannianMetric I M) (x₀ : M) (u : PoleModel) :
    ContMDiffAt I 𝓘(ℝ, Form 1) ∞
      (fun x => (flatForm g x (chartLift x₀ x u)).compContinuousLinearMap (chartLift (I := I) x₀ x)) x₀ := by
  apply covector_smooth_of_basis
  intro i
  have hg := g.contMDiff.contMDiffAt (x := x₀)
  have htotal : ContMDiffAt I (I.prod 𝓘(ℝ, ℝ)) ∞
      (fun x : M => TotalSpace.mk' ℝ (E := Bundle.Trivial M ℝ) x
        (g.inner x (chartLift x₀ x u) (chartLift x₀ x (greenBasis i)))) x₀ :=
    ContMDiffAt.clm_bundle_apply₂ (F₁ := PoleModel) (F₂ := PoleModel) hg
      (chartLift_smooth x₀ u) (chartLift_smooth x₀ (greenBasis i))
  exact (contMDiffAt_totalSpace.mp htotal).2

/-- The signed volume coefficient in a fibre, with the normalization used in
the physical Green transpose. -/
def poleVolumeCoefficientAt (t : PoleFibreScale) :
    (PoleModel [⋀^Fin 4]→L[ℝ] ℝ) →ₗ[ℝ] ℝ :=
  topCoefficient t

theorem poleVolumeCoefficientAt_wedge_two_two (t : PoleFibreScale) (a b : PoleTwoForm) :
    poleVolumeCoefficientAt t
      (ContinuousAlternatingMap.wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ)) =
      t.formWedge a b :=
  topCoefficient_wedge t a b

/-- The order-zero signed Hodge map used after differentiating a negative test. -/
def signedThreeFormCovectorAt (g : SmoothRiemannianMetric I M) (t : PoleFibreScale) (x : M) :
    (PoleModel [⋀^Fin 3]→L[ℝ] ℝ) →ₗ[ℝ] (PoleModel [⋀^Fin 1]→L[ℝ] ℝ) where
  toFun γ :=
    let c := (topCoefficient t).comp
      ((ContinuousAlternatingMap.wedgeProductL (M := PoleModel) (m := 1) (n := 3)
        (ContinuousLinearMap.mul ℝ ℝ)).flip γ).toLinearMap
    let L := oneFormEquiv.toLinearIsometry.toContinuousLinearMap.comp (g.inner x)
    oneFormEquiv (-(c.comp L.toLinearMap)).toContinuousLinearMap
  map_add' a b := by
    ext v
    change -topCoefficient t (ContinuousAlternatingMap.wedgeProduct (flatForm g x (v 0))
      (a + b) (ContinuousLinearMap.mul ℝ ℝ)) = _
    change _ = -topCoefficient t (ContinuousAlternatingMap.wedgeProduct
      (flatForm g x (v 0)) a (ContinuousLinearMap.mul ℝ ℝ)) - topCoefficient t
        (ContinuousAlternatingMap.wedgeProduct (flatForm g x (v 0)) b (ContinuousLinearMap.mul ℝ ℝ))
    simp only [← ContinuousAlternatingMap.wedge_productL_apply, map_add, neg_add_rev]
    ring
  map_smul' c a := by
    ext v
    change -topCoefficient t (ContinuousAlternatingMap.wedgeProduct (flatForm g x (v 0))
      (c • a) (ContinuousLinearMap.mul ℝ ℝ)) = _
    change _ = c * -topCoefficient t (ContinuousAlternatingMap.wedgeProduct
      (flatForm g x (v 0)) a (ContinuousLinearMap.mul ℝ ℝ))
    simp only [← ContinuousAlternatingMap.wedge_productL_apply, map_smul, smul_eq_mul, mul_neg]

theorem signedThreeFormCovectorAt_apply (g : SmoothRiemannianMetric I M) (t : PoleFibreScale)
    (x : M) (γ : PoleModel [⋀^Fin 3]→L[ℝ] ℝ) (u : TangentSpace I x) :
    signedThreeFormCovectorAt g t x γ (fun _ => u) = -poleVolumeCoefficientAt t
      (ContinuousAlternatingMap.wedgeProduct (oneFormEquiv (g.inner x u)) γ
        (ContinuousLinearMap.mul ℝ ℝ)) := rfl

private def signedThreeFormCovector (g : SmoothRiemannianMetric I M) (t : M → PoleFibreScale)
    (γ : DifferentialForm I M 3) (x : M) : Form 1 :=
  signedThreeFormCovectorAt g (t x) x (γ x)

private theorem signedThreeFormCovector_apply (g : SmoothRiemannianMetric I M)
    (t : M → PoleFibreScale) (γ : DifferentialForm I M 3) (x : M)
    (v : Fin 1 → TangentSpace I x) :
    signedThreeFormCovector g t γ x v = -topCoefficient (t x)
      (ContinuousAlternatingMap.wedgeProduct (flatForm g x (v 0)) (γ x)
        (ContinuousLinearMap.mul ℝ ℝ)) := by
  rfl

private theorem signedThreeFormCovector_apply_sharp [T2Space M] {p : M}
    (g : SmoothRiemannianMetric I (poleOpen p)) (t : poleOpen p → PoleFibreScale)
    (γ : DifferentialForm I (poleOpen p) 3) (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    signedThreeFormCovector g t γ x (fun _ => polePotentialSharp I g a x) =
      -topCoefficient (t x) (DifferentialForm.wedge a γ x) := by
  change signedThreeFormCovector g t γ x (fun _ : Fin 1 => polePotentialSharp I g a x) = _
  rw [signedThreeFormCovector_apply, flatForm_sharp]
  rfl

private def chartTopTuple : Fin TopDegree → PoleModel :=
  greenBasis ∘ (finCongr four_eq_topDegree).symm

private theorem topChart_den_ne_zero (t : M → PoleFibreScale)
    (ν₀ : DifferentialForm I M TopDegree)
    (hν₀ : ∀ x, covariantExteriorBridge PoleModel TopDegree ((t x).volume.symm 1) = ν₀ x)
    {q x : M} (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet) :
    formChart ν₀ q x chartTopTuple ≠ 0 := by
  have hzero : ν₀ x ≠ 0 := by
    rw [← hν₀ x]
    exact (map_ne_zero_iff _ (covariantExteriorBridge PoleModel TopDegree).injective).mpr
      ((map_ne_zero_iff _ (t x).volume.symm.injective).mpr one_ne_zero)
  have hbase : (formChart ν₀ q x) ≠ 0 := by
    intro hz
    let E := trivializationAt (Form TopDegree) (FormBundle I TopDegree) q
    have hx' : x ∈ E.baseSet := ⟨hx, Set.mem_univ x⟩
    apply hzero
    rw [← E.symmL_continuousLinearMapAt (R := ℝ) hx' (ν₀ x),
      E.continuousLinearMapAt_apply_of_mem ℝ hx']
    change E.symmL ℝ x (formChart ν₀ q x) = 0
    rw [hz, map_zero]
  let b := greenBasis.reindex (finCongr four_eq_topDegree)
  have hb : (b : Fin TopDegree → PoleModel) = chartTopTuple := by
    funext j
    simp [b, chartTopTuple]
  have he := ((formChart ν₀ q x).toAlternatingMap.map_basis_ne_zero_iff b).mpr
    (fun hz => hbase (ContinuousAlternatingMap.toAlternatingMap_injective hz))
  change (formChart ν₀ q x) b ≠ 0 at he
  rwa [hb] at he

private theorem topCoefficient_chart_eq (t : M → PoleFibreScale)
    (ν₀ : DifferentialForm I M TopDegree)
    (hν₀ : ∀ x, covariantExteriorBridge PoleModel TopDegree ((t x).volume.symm 1) = ν₀ x)
    (τ : Form 4) {q x : M} (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet) :
    topCoefficient (t x) τ =
      (τ.compContinuousLinearMap (chartLift (I := I) q x)) greenBasis /
        formChart ν₀ q x chartTopTuple := by
  have ha := topCoefficient_smul (t x) τ
  rw [hν₀ x] at ha
  have hv := DFunLike.congr_fun ha (chartLift (I := I) q x ∘ chartTopTuple)
  change τ ((chartLift (I := I) q x ∘ chartTopTuple) ∘ finCongr four_eq_topDegree) =
    topCoefficient (t x) τ * (ν₀ x) (chartLift (I := I) q x ∘ chartTopTuple) at hv
  have htuple : (chartLift (I := I) q x ∘ chartTopTuple) ∘ finCongr four_eq_topDegree =
      chartLift (I := I) q x ∘ greenBasis := by
    funext i
    simp [chartTopTuple]
  rw [htuple] at hv
  apply (eq_div_iff (topChart_den_ne_zero t ν₀ hν₀ hx)).mpr
  rw [formChart_eq]
  exact hv.symm

private theorem signedThreeFormCovector_smooth (g : SmoothRiemannianMetric I M) (t : M → PoleFibreScale)
    (ν₀ : DifferentialForm I M TopDegree)
    (hν₀ : ∀ x, covariantExteriorBridge PoleModel TopDegree ((t x).volume.symm 1) = ν₀ x)
    (γ : DifferentialForm I M 3) :
    ContMDiff I (I.prod 𝓘(ℝ, Form 1)) ∞
      (fun x => TotalSpace.mk' (Form 1) (E := FormBundle I 1) x (signedThreeFormCovector g t γ x)) := by
  intro x₀
  apply (Bundle.contMDiffAt_section (IB := I) (F := Form 1) (E := FormBundle I 1) _).mpr
  let E := trivializationAt (Form 1) (FormBundle I 1) x₀
  have hpull (x : M) :
      (E ⟨x, signedThreeFormCovector g t γ x⟩).2 =
        (signedThreeFormCovector g t γ x).compContinuousLinearMap (chartLift x₀ x) :=
    DifferentialGeometry.continuousAlternatingMap_trivializationAt_apply
      (IM := I) (M := M) (m := 1) (x₀ := x₀) (x := x) (L := signedThreeFormCovector g t γ x)
  change ContMDiffAt I 𝓘(ℝ, Form 1) ∞
    (fun x => (E ⟨x, signedThreeFormCovector g t γ x⟩).2) x₀
  simp_rw [hpull]
  apply covector_smooth_of_basis
  intro i
  let ev₄ : Form 4 →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ PoleModel ℝ greenBasis
  let evTop : Form TopDegree →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ PoleModel ℝ chartTopTuple
  let W := ContinuousAlternatingMap.wedgeProductL (M := PoleModel) (m := 1) (n := 3)
    (ContinuousLinearMap.mul ℝ ℝ)
  let w (x : M) := W ((flatForm g x (chartLift x₀ x (greenBasis i))).compContinuousLinearMap
    (chartLift (I := I) x₀ x)) (formChart γ x₀ x)
  have hw : ContMDiffAt I 𝓘(ℝ, Form 4) ∞ w x₀ :=
    ((contMDiffAt_const (c := W)).clm_apply (chartFlat_smooth g x₀ (greenBasis i))).clm_apply
      (formChart_smooth γ x₀)
  have hd : ContMDiffAt I 𝓘(ℝ) ∞ (fun x => evTop (formChart ν₀ x₀ x)) x₀ :=
    (contMDiffAt_const (c := evTop)).clm_apply (formChart_smooth ν₀ x₀)
  let A := trivializationAt PoleModel (TangentSpace I (M := M)) x₀
  have hx₀ : x₀ ∈ A.baseSet := mem_baseSet_trivializationAt _ _ _
  have hd0 : evTop (formChart ν₀ x₀ x₀) ≠ 0 := topChart_den_ne_zero t ν₀ hν₀ hx₀
  refine (((contMDiffAt_const (c := ev₄)).clm_apply hw).div₀ hd hd0).neg.congr_of_eventuallyEq ?_
  filter_upwards [A.open_baseSet.mem_nhds hx₀] with x hx
  rw [ContinuousAlternatingMap.compContinuousLinearMap_apply, signedThreeFormCovector_apply,
    topCoefficient_chart_eq t ν₀ hν₀ _ hx, DifferentialForm.wedge_product_compContinuousLinearMap,
    ← formChart_eq]
  rfl

/-- View the alternating tensor in a tangent fibre as a model alternating map. -/
abbrev poleFormValue {k : ℕ} (a : DifferentialForm I M k) (x : M) :
    PoleModel [⋀^Fin k]→L[ℝ] ℝ := a x

private def formValue {k : ℕ} (a : DifferentialForm I M k) (x : M) : Form k := a x

private theorem topForm_smul_modelVolume (Γ : Form 4) : Γ = Γ greenBasis • modelVolume := by
  apply ContinuousAlternatingMap.ext
  intro v
  have hv := DFunLike.congr_fun (Γ.toAlternatingMap.eq_smul_basis_det greenBasis) v
  change Γ v = Γ greenBasis * basisVolume greenBasis v
  rw [basisVolume_apply]
  exact hv

private def volumeFlux (Γ : Form 4) (τ : Form 3) : PoleModel :=
  (Γ greenBasis)⁻¹ • modelContraction.symm τ

private theorem volumeFlux_repr (Γ : Form 4) (τ : Form 3) (i : Fin 4) :
    greenBasis.repr (volumeFlux Γ τ) i =
      (Γ greenBasis)⁻¹ * ((-1 : ℤ) ^ (i : ℕ) • τ (i.removeNth greenBasis)) := by
  let v := modelContraction.symm τ
  have he := DFunLike.congr_fun (modelContraction.apply_symm_apply τ) (i.removeNth greenBasis)
  rw [modelContraction_apply, modelVolume_curry] at he
  have hs : (-1 : ℤ) ^ (i : ℕ) * (-1 : ℤ) ^ (i : ℕ) = 1 := by
    rw [← pow_add, Even.neg_one_pow (show Even ((i : ℕ) + i) from ⟨i, rfl⟩)]
  have hc : greenBasis.repr v i = (-1 : ℤ) ^ (i : ℕ) • τ (i.removeNth greenBasis) := by
    rw [← he, smul_smul, hs, one_smul]
  simp only [volumeFlux, map_smul, Finsupp.smul_apply, smul_eq_mul]
  exact congrArg ((Γ greenBasis)⁻¹ * ·) hc

private theorem volumeFlux_curry (Γ : Form 4) (τ : Form 3) (hΓ : Γ ≠ 0) :
    Γ.curryLeft (volumeFlux Γ τ) = τ := by
  have hn : Γ greenBasis ≠ 0 := (Γ.toAlternatingMap.map_basis_ne_zero_iff greenBasis).mpr
    (fun hz => hΓ (ContinuousAlternatingMap.toAlternatingMap_injective hz))
  unfold volumeFlux
  rw [show Γ.curryLeft = (Γ greenBasis) • modelVolume.curryLeft by
    conv_lhs => rw [topForm_smul_modelVolume Γ]
    exact ContinuousAlternatingMap.curryLeft_smul _ _]
  rw [smul_apply, map_smul, smul_smul, mul_inv_cancel₀ hn, one_smul,
    ← modelContraction_apply, modelContraction.apply_symm_apply]

private theorem curry_injective_of_volume_ne_zero (Γ : Form 4) (hΓ : Γ ≠ 0) :
    Function.Injective Γ.curryLeft := by
  have hn : Γ greenBasis ≠ 0 := (Γ.toAlternatingMap.map_basis_ne_zero_iff greenBasis).mpr
    (fun hz => hΓ (ContinuousAlternatingMap.toAlternatingMap_injective hz))
  rw [show Γ.curryLeft = (Γ greenBasis) • modelVolume.curryLeft by
    conv_lhs => rw [topForm_smul_modelVolume Γ]
    exact ContinuousAlternatingMap.curryLeft_smul _ _]
  intro u v h
  apply modelContraction.injective
  exact (IsUnit.smul_left_cancel (isUnit_iff_ne_zero.mpr hn)).mp h

private def threeFormFlux (Ω : DifferentialForm I M 4) (τ : DifferentialForm I M 3)
    (x : M) : TangentSpace I x := volumeFlux (formValue Ω x) (formValue τ x)

private theorem threeFormFlux_chart (Ω : DifferentialForm I M 4) (τ : DifferentialForm I M 3)
    (hΩ : ∀ x, formValue Ω x ≠ 0) {q x : M}
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet) :
    (trivializationAt PoleModel (TangentSpace I) q ⟨x, threeFormFlux Ω τ x⟩).2 =
      volumeFlux (formChart Ω q x) (formChart τ q x) := by
  let E := trivializationAt PoleModel (TangentSpace I (M := M)) q
  let A : PoleModel ≃L[ℝ] PoleModel := E.continuousLinearEquivAt ℝ x hx
  have hChart {k : ℕ} (a : DifferentialForm I M k) :
      formChart a q x = (formValue a x).compContinuousLinearMap A.symm.toContinuousLinearMap := by
    have he := formChart_eq a q x
    ext v
    refine (DFunLike.congr_fun he v).trans ?_
    apply congrArg (formValue a x)
    funext i
    exact (congrFun (E.symm_continuousLinearEquivAt_eq hx) (v i)).symm
  have hΩ' : formChart Ω q x ≠ 0 := by
    intro hzero
    have he : (formValue Ω x).compContinuousLinearMap A.symm.toContinuousLinearMap = 0 := by
      exact (hChart Ω).symm.trans hzero
    apply hΩ x
    ext v
    have hv := DFunLike.congr_fun he (A ∘ v)
    change formValue Ω x (A.symm ∘ A ∘ v) = 0 at hv
    have hcomp : (⇑A.symm ∘ ⇑A ∘ v) = v := by funext i; exact A.symm_apply_apply _
    rw [hcomp] at hv
    exact hv
  apply curry_injective_of_volume_ne_zero _ hΩ'
  rw [volumeFlux_curry _ _ hΩ', hChart Ω, ContinuousAlternatingMap.curryLeft_compContinuousLinearMap]
  have hxA : A.symm.toContinuousLinearMap (E ⟨x, threeFormFlux Ω τ x⟩).2 = threeFormFlux Ω τ x :=
    A.symm_apply_apply _
  change ((formValue Ω x).curryLeft
      (A.symm.toContinuousLinearMap (E ⟨x, threeFormFlux Ω τ x⟩).2)).compContinuousLinearMap
      A.symm.toContinuousLinearMap = _
  rw [hxA]
  have hτ := volumeFlux_curry (formValue Ω x) (formValue τ x) (hΩ x)
  exact (congrArg (fun a : Form 3 => a.compContinuousLinearMap A.symm.toContinuousLinearMap) hτ).trans
    (hChart τ).symm

private theorem threeFormFlux_smooth (Ω : DifferentialForm I M 4) (τ : DifferentialForm I M 3)
    (hΩ : ∀ x, formValue Ω x ≠ 0) :
    ContMDiff I (I.prod 𝓘(ℝ, PoleModel)) ∞ (fun x => TotalSpace.mk' PoleModel x (threeFormFlux Ω τ x)) := by
  intro q
  let E := trivializationAt PoleModel (TangentSpace I (M := M)) q
  have hq : q ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  apply (E.contMDiffAt_section_iff hq).mpr
  let ev : Form 4 →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ PoleModel ℝ greenBasis
  have hs := (contMDiffAt_const (c := ev)).clm_apply (formChart_smooth Ω q)
  have hτ := (contMDiffAt_const (c := modelContraction.symm.toContinuousLinearMap)).clm_apply
    (formChart_smooth τ q)
  have hden : ev (formChart Ω q q) ≠ 0 := by
    let B := trivializationAt (Form 4) (FormBundle I 4) q
    have hq' : q ∈ B.baseSet := mem_baseSet_trivializationAt _ _ _
    have hne : formChart Ω q q ≠ 0 := by
      intro hzero
      apply hΩ q
      rw [show formValue Ω q = B.symmL ℝ q (formChart Ω q q) from by
        rw [formChart, ← B.continuousLinearMapAt_apply_of_mem ℝ hq', B.symmL_continuousLinearMapAt hq']
        rfl, hzero, map_zero]
    exact ((formChart Ω q q).toAlternatingMap.map_basis_ne_zero_iff greenBasis).mpr
      (fun hz => hne (ContinuousAlternatingMap.toAlternatingMap_injective hz))
  refine ((hs.inv₀ hden).smul hτ).congr_of_eventuallyEq ?_
  filter_upwards [E.open_baseSet.mem_nhds hq] with x hx
  exact threeFormFlux_chart Ω τ hΩ hx

private theorem threeFormFlux_support (Ω : DifferentialForm I M 4) (τ : DifferentialForm I M 3)
    (hτ : HasCompactSupport (formValue τ)) : HasCompactSupport (threeFormFlux Ω τ) := by
  apply hτ.of_isClosed_subset (isClosed_tsupport _)
  apply closure_mono
  intro x hx
  contrapose! hx
  have hzero := Function.notMem_support.mp hx
  apply Function.notMem_support.mpr
  simp [threeFormFlux, volumeFlux, hzero]

private theorem tsupport_exteriorDerivative_subset [I.Boundaryless] {k : ℕ}
    (a : DifferentialForm I M k) : tsupport (formValue a.exteriorDerivative) ⊆ tsupport (formValue a) := by
  apply closure_minimal _ (isClosed_tsupport _)
  intro x hx
  by_contra hnx
  apply hx
  have ha : formValue a =ᶠ[𝓝 x] (fun _ => 0) := notMem_tsupport_iff_eventuallyEq.mp hnx
  have hc : Tendsto (extChartAt I x).symm (𝓝 (extChartAt I x x)) (𝓝 x) := by
    have ht : (extChartAt I x x) ∈ (extChartAt I x).target := by simp
    have hcont := (continuousOn_extChartAt_symm x (I := I)).continuousAt
      ((isOpen_extChartAt_target (I := I) x).mem_nhds ht)
    simpa only [extChartAt_to_inv] using hcont.tendsto
  have hrep : (fun y => formChart a x ((extChartAt I x).symm y)) =ᶠ[𝓝 (extChartAt I x x)]
      (fun _ => 0) := (ha.comp_tendsto hc).mono fun y hy => by
    change formChart a x ((extChartAt I x).symm y) = 0
    rw [formChart_eq]
    change formValue a ((extChartAt I x).symm y) = 0 at hy
    unfold formValue at hy
    rw [hy]
    ext v
    rfl
  have hd : extDeriv (fun y => formChart a x ((extChartAt I x).symm y)) (extChartAt I x x) = 0 := by
    unfold extDeriv
    rw [hrep.fderiv_eq]
    ext v
    simp [ContinuousAlternatingMap.alternatizeUncurryFin_apply]
  change (trivializationAt (Form (k+1)) (FormBundle I (k+1)) x).symmL ℝ x
    (extDeriv (fun y => formChart a x ((extChartAt I x).symm y)) (extChartAt I x x)) = 0
  rw [hd, map_zero]

private theorem exteriorDerivative_wedge_one_two [I.Boundaryless]
    (a : DifferentialForm I M 1) (b : DifferentialForm I M 2) :
    (DifferentialForm.wedge a b).exteriorDerivative =
      DifferentialForm.wedge a.exteriorDerivative b - DifferentialForm.wedge a b.exteriorDerivative := by
  have h := DifferentialForm.exteriorDerivative_wedge a b
  have hre : Fin.finAddFlipAssoc (m := 1) (p := 1) (n := 2) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  rw [hre, DifferentialForm.reindex_refl] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 4)) _ = _ at h
  rw [DifferentialForm.reindex_refl] at h
  simpa [sub_eq_add_neg] using h

section Puncture

variable [I.Boundaryless] [T2Space M] {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M TopDegree} {s : PoleFibreScale} {C : SmoothPoleChart I M p}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "h" => poleEndMetric I g p e.logFactor e.smooth_logFactor
private def markedFibreScale (x : poleOpen p) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)
local notation "physicalScale" => markedFibreScale d e

private def physicalTopForm : DifferentialForm I (poleOpen p) TopDegree :=
  conformalTopForm I (DifferentialForm.pullback Subtype.val (contMDiff_subtype_val (I := I)) ν)
    e.logFactor e.smooth_logFactor

omit [I.Boundaryless] in
private theorem physicalTopForm_eq (x : poleOpen p) :
    covariantExteriorBridge PoleModel TopDegree ((physicalScale x).volume.symm 1) = physicalTopForm (ν := ν) e x := by
  rw [markedFibreScale, PoleFibreScale.conformal_unitVolume, map_smul, d.unitVolume_eq, physicalTopForm,
    conformalTopForm_apply]
  congr 1
  apply ContinuousAlternatingMap.ext
  intro v
  change ν x.val v = ν x.val (fun i => mfderiv I I Subtype.val x (v i))
  exact congrArg (ν x.val) (funext fun i => (mfderiv_subtype_val_apply (I := I) (poleOpen p) x (v i)).symm)

private def physicalVolumeFour : DifferentialForm I (poleOpen p) 4 :=
  DifferentialForm.reindex (finCongr four_eq_topDegree).symm (physicalTopForm (ν := ν) e)

private def physicalHodgeAt (x : poleOpen p) :
    RiemannianHodgeContract I h (physicalTopForm (ν := ν) e) x (physicalScale x) where
  scale := physicalScale
  dualMetric_eq := poleGaugeConformalScale_cometric I d e
  unitVolume_eq := physicalTopForm_eq d e
  at_pole := rfl
  smoothPairings := poleGaugeConformalScale_smooth I d e

omit [I.Boundaryless] in
include d in
private theorem physicalVolumeFour_ne_zero (x : poleOpen p) :
    formValue (physicalVolumeFour (ν := ν) e) x ≠ 0 := by
  intro hz
  apply (physicalHodgeAt d e x).volume_ne_zero I x
  apply ContinuousAlternatingMap.ext
  intro v
  have he := DFunLike.congr_fun hz (v ∘ (finCongr four_eq_topDegree))
  change (physicalTopForm (ν := ν) e x)
    ((v ∘ (finCongr four_eq_topDegree)) ∘ (finCongr four_eq_topDegree).symm) = 0 at he
  have hv : ((v ∘ (finCongr four_eq_topDegree)) ∘ (finCongr four_eq_topDegree).symm) = v := by
    funext i
    simp
  rw [hv] at he
  exact he

omit [I.Boundaryless] in
private theorem physicalVolumeFour_chart (q x : poleOpen p) :
    formChart (physicalVolumeFour (ν := ν) e) q x greenBasis =
      formChart (physicalTopForm (ν := ν) e) q x chartTopTuple := by
  rw [formChart_eq, formChart_eq]
  rfl

omit [I.Boundaryless] in
include d in
private theorem physicalVolumeFour_abs_eq_chartDensity {q x : poleOpen p}
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet) :
    |formChart (physicalVolumeFour (ν := ν) e) q x greenBasis| =
      DifferentialGeometry.Integral.Measure.chartDensity h q x := by
  let D := physicalHodgeAt d e x
  let O := D.volumeOrientation
  let F := positivePoleFrame h O x
  let b := poleFrameBasis F
  let T := trivializationAt PoleModel (TangentSpace I (M := poleOpen p)) q
  let A := T.continuousLinearEquivAt ℝ x hx
  let B := greenBasis.map A.symm.toLinearEquiv
  let Q := b.toMatrix B
  have htop : formValue (physicalVolumeFour (ν := ν) e) x b = 1 := by
    have hF : poleTopFrameValue (physicalTopForm (ν := ν) e) F = 1 :=
      (D.poleTopFrameValue_eq_one_iff O F (positivePoleFrame_inner h O x)
        (positivePoleFrame_orientation h O x)).mpr (D.volumeOrientation_at_pole).symm
    convert hF using 1
    change (physicalTopForm (ν := ν) e x) (b ∘ (finCongr four_eq_topDegree).symm) =
      (physicalTopForm (ν := ν) e x) (b.reindex (finCongr four_eq_topDegree))
    congr 1
    funext i
    rw [Basis.reindex_apply, Function.comp_apply]
  have hql : formChart (physicalVolumeFour (ν := ν) e) q x greenBasis = Q.det := by
    rw [formChart_eq]
    let Γ := formValue (physicalVolumeFour (ν := ν) e) x
    have he := Γ.toAlternatingMap.eq_smul_basis_det b
    have hq := DFunLike.congr_fun he (B : Fin 4 → TangentSpace I x)
    change Γ B = Γ b * b.det B at hq
    rw [htop, one_mul, Basis.det_apply] at hq
    refine (congrArg Γ ?_).trans hq
    funext i
    exact (congrFun (T.symm_continuousLinearEquivAt_eq hx) (greenBasis i)).symm
  have hb (i j : Fin 4) : (h).inner x (b i) (b j) = if i = j then 1 else 0 := by
    change (h).inner x (F (EuclideanSpace.basisFun (Fin 4) ℝ i))
      (F (EuclideanSpace.basisFun (Fin 4) ℝ j)) = _
    rw [positivePoleFrame_inner h O x]
    exact (EuclideanSpace.basisFun (Fin 4) ℝ).inner_eq_ite i j
  have hxBasis (i : Fin 4) : B i = chartBasisVecFiber (I := I) q ((finCongr poleDimension).symm i) x := by
    change A.symm (greenBasis i) = T.symmL ℝ x (chartModelBasis PoleModel ((finCongr poleDimension).symm i))
    rw [show greenBasis i = chartModelBasis PoleModel ((finCongr poleDimension).symm i) by
      simp [greenBasis]]
    exact congrFun (T.symm_continuousLinearEquivAt_eq hx) _
  have hpairOne (u : TangentSpace I x) (j : Fin 4) : (h).inner x u (b j) = b.repr u j := by
    calc
      _ = (h).inner x (∑ i, b.repr u i • b i) (b j) := by rw [b.sum_repr]
      _ = ∑ i, b.repr u i * (if i = j then 1 else 0) := by
        simp only [map_sum, sum_apply, map_smul, smul_apply, smul_eq_mul, hb]
      _ = _ := by simp [mul_ite]
  have hpair (u v : TangentSpace I x) : (h).inner x u v = ∑ i, b.repr u i * b.repr v i := by
    calc
      _ = (h).inner x u (∑ i, b.repr v i • b i) := by rw [b.sum_repr]
      _ = _ := by
        simp only [map_sum, map_smul, smul_eq_mul, hpairOne]
        exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have hgram : (chartGramMatrix h q x).reindex (finCongr poleDimension) (finCongr poleDimension) =
      Q.transpose * Q := by
    ext i j
    simp only [Matrix.reindex_apply, Matrix.submatrix_apply, chartGramMatrix_apply,
      Matrix.mul_apply, Matrix.transpose_apply, Q, Basis.toMatrix_apply, ← hxBasis]
    exact hpair (B i) (B j)
  rw [hql, DifferentialGeometry.Integral.Measure.chartDensity,
    ← Matrix.det_reindex_self (finCongr poleDimension) (chartGramMatrix h q x),
    hgram, Matrix.det_mul, Matrix.det_transpose, ← pow_two, Real.sqrt_sq_eq_abs]

/-- The signed coefficient relative to the Riemannian volume form on the puncture. -/
def markedTopCoefficient (τ : DifferentialForm I (poleOpen p) 4) (x : poleOpen p) : ℝ :=
  topCoefficient (physicalScale x) (τ x)

/-- In every ordinary chart, the coefficient of the exterior derivative is
 the alternating sum of the ordinary directional derivatives divided by the
 signed volume coefficient in that chart. -/
theorem markedTopCoefficient_exteriorDerivative_chart
    (τ : DifferentialForm I (poleOpen p) 3) {q x : poleOpen p}
    (hx : x ∈ (extChartAt I q).source) :
    markedTopCoefficient d e τ.exteriorDerivative x =
      (∑ i : Fin 4, (-1 : ℤ) ^ (i : ℕ) •
        (fderiv ℝ (fun y : PoleModel => formChart τ q ((extChartAt I q).symm y))
          (extChartAt I q x) (greenBasis i)) (i.removeNth greenBasis)) /
        formChart (physicalTopForm (ν := ν) e) q x chartTopTuple := by
  have hb : x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet := by
    rw [TangentBundle.trivializationAt_baseSet (I := I)]
    simpa only [extChartAt_source] using hx
  rw [markedTopCoefficient, topCoefficient_chart_eq physicalScale _ (physicalTopForm_eq d e) _ hb,
    ← formChart_eq]
  have hi := BoundarylessManifold.isInteriorPoint (I := I) (M := poleOpen p) (x := x)
  have he : formChart τ.exteriorDerivative q x =
      extDeriv (fun y => formChart τ q ((extChartAt I q).symm y)) (extChartAt I q x) :=
    DifferentialForm.exteriorDerivative_localRepresentation τ hx hi
  rw [he]
  unfold extDeriv
  rw [ContinuousAlternatingMap.alternatizeUncurryFin_apply]

/-- On negative two-forms, the physical codifferential is −*d* = *d. -/
def markedNegativeCodifferential (β : DifferentialForm I (poleOpen p) 2) :
    DifferentialForm I (poleOpen p) 1 :=
  ⟨signedThreeFormCovector h physicalScale β.exteriorDerivative,
    signedThreeFormCovector_smooth h physicalScale (physicalTopForm e) (physicalTopForm_eq d e) _⟩

set_option maxRecDepth 1200 in
theorem markedNegativeCodifferential_apply (β : DifferentialForm I (poleOpen p) 2)
    (x : poleOpen p) :
    poleFormValue (markedNegativeCodifferential d e β) x =
      signedThreeFormCovectorAt h ((d.scale x.val).conformal (e.logFactor x)) x
        (poleFormValue β.exteriorDerivative x) := rfl

omit [I.Boundaryless] in
private theorem sharp_pair (a b : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    (h).inner x (polePotentialSharp I h a x) (polePotentialSharp I h b x) =
      formValue b x (fun _ => polePotentialSharp I h a x) := by
  let u := formValue b x
  change (h).inner x (polePotentialSharp I h a x) (metricSharp h x (oneFormEquiv.symm u).toLinearMap) = u _
  rw [inner_metricSharp_right]
  exact DFunLike.congr_fun (oneFormEquiv.apply_symm_apply u) (fun _ => polePotentialSharp I h a x)

theorem markedNegativeCodifferential_pair (a : DifferentialForm I (poleOpen p) 1)
    (β : DifferentialForm I (poleOpen p) 2) (x : poleOpen p) :
    (h).inner x (polePotentialSharp I h a x)
      (polePotentialSharp I h (markedNegativeCodifferential d e β) x) =
      -markedTopCoefficient d e (DifferentialForm.wedge a β.exteriorDerivative) x := by
  rw [sharp_pair e]
  exact signedThreeFormCovector_apply_sharp h physicalScale _ a x

private theorem markedNegativeCodifferential_support (β : DifferentialForm I (poleOpen p) 2) :
    tsupport (formValue (markedNegativeCodifferential d e β)) ⊆ tsupport (formValue β) := by
  apply Set.Subset.trans _ (tsupport_exteriorDerivative_subset β)
  apply closure_mono
  intro x hx
  contrapose! hx
  have hβ := Function.notMem_support.mp hx
  apply Function.notMem_support.mpr
  apply ContinuousAlternatingMap.ext
  intro v
  change signedThreeFormCovector h physicalScale β.exteriorDerivative x v = 0
  change formValue (β.exteriorDerivative) x = 0 at hβ
  let b := formValue β.exteriorDerivative x
  rw [signedThreeFormCovector_apply]
  change -topCoefficient (physicalScale x)
    (ContinuousAlternatingMap.wedgeProduct (flatForm h x (v 0)) b (ContinuousLinearMap.mul ℝ ℝ)) = 0
  rw [show b = 0 from hβ, ← ContinuousAlternatingMap.wedge_productL_apply,
    map_zero, map_zero, neg_zero]

private def markedScalarDifferential (f : C^∞⟮I, poleOpen p; ℝ⟯) :
    DifferentialForm I (poleOpen p) 1 :=
  (DifferentialForm.ofFunctionMap f).exteriorDerivative

private theorem scalarDifferential_support (f : C^∞⟮I, poleOpen p; ℝ⟯) :
    tsupport (formValue (markedScalarDifferential f)) ⊆ tsupport (fun x => f x) := by
  apply Set.Subset.trans (tsupport_exteriorDerivative_subset (DifferentialForm.ofFunctionMap f))
  apply closure_mono
  intro x hx
  contrapose! hx
  have hf := Function.notMem_support.mp hx
  apply Function.notMem_support.mpr
  apply ContinuousAlternatingMap.ext
  intro v
  exact hf

private theorem scalarDifferential_pair (f : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    (h).inner x (polePotentialSharp I h a x) (polePotentialSharp I h (markedScalarDifferential f) x) =
      mvfderiv I f x (polePotentialSharp I h a x) := by
  rw [sharp_pair e]
  exact DifferentialForm.exteriorDerivative_ofFunction_apply f f.contMDiff _ _

/-- Both rows of the smooth compact formal transpose, with no weight-dependent factors. -/
def markedFullTranspose (v : poleGaugeTargetTests I d) : poleGaugeTests I (p := p) := by
  refine ⟨markedScalarDifferential v.val.1 + Real.sqrt 2 • markedNegativeCodifferential d e v.val.2, ?_⟩
  have hc := ((mem_poleGaugeTargetTests I d _).mp v.property).1
  have h1 : HasCompactSupport (fun x => v.val.1 x) := by
    apply IsCompact.of_isClosed_subset hc (isClosed_tsupport _)
    apply closure_mono
    intro x hx hz
    exact hx (congrArg Prod.fst hz)
  have h2 : HasCompactSupport (formValue v.val.2) := by
    apply IsCompact.of_isClosed_subset hc (isClosed_tsupport _)
    apply closure_mono
    intro x hx hz
    exact hx (congrArg Prod.snd hz)
  have hs : HasCompactSupport (formValue (markedScalarDifferential v.val.1)) :=
    h1.of_isClosed_subset (isClosed_tsupport _) (scalarDifferential_support v.val.1)
  have hb : HasCompactSupport (formValue (markedNegativeCodifferential d e v.val.2)) :=
    h2.of_isClosed_subset (isClosed_tsupport _) (markedNegativeCodifferential_support d e v.val.2)
  rw [mem_poleGaugeTests]
  exact hs.add (hb.smul_left (f := fun _ => Real.sqrt 2))

theorem markedFullTranspose_apply (v : poleGaugeTargetTests I d) (x : poleOpen p) :
    poleFormValue (markedFullTranspose d e v).val x =
      (ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel)
        (F := ℝ) (0 : Fin 1)) (mfderiv I 𝓘(ℝ) v.val.1 x) +
        Real.sqrt 2 • poleFormValue (markedNegativeCodifferential d e v.val.2) x := by
  change formValue (markedScalarDifferential v.val.1) x + _ = _
  congr 1
  ext u
  have hu : u = fun _ => u 0 := funext fun i => congrArg u (Subsingleton.elim i 0)
  rw [hu]
  have hscalar := DifferentialForm.exteriorDerivative_ofFunction_apply v.val.1
    v.val.1.contMDiff x (u 0)
  rw [mvfderiv_real_eq_mfderiv] at hscalar
  exact hscalar

/-- Locality of the two-row transpose on the very same compact target test. -/
theorem markedFullTranspose_tsupport_subset (v : poleGaugeTargetTests I d) :
    tsupport (show poleOpen p → PoleModel [⋀^Fin 1]→L[ℝ] ℝ from fun x => (markedFullTranspose d e v).val x) ⊆
      tsupport (fun x : poleOpen p => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm)) := by
  let K := tsupport (fun x : poleOpen p => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm))
  have hs : tsupport (fun x => v.val.1 x) ⊆ K :=
    closure_mono fun _ hx hz => hx (congrArg Prod.fst hz)
  have hb : tsupport (formValue v.val.2) ⊆ K :=
    closure_mono fun _ hx hz => hx (congrArg Prod.snd hz)
  apply closure_minimal _ (isClosed_tsupport _)
  intro x hx
  by_contra hout
  have h₁ := image_eq_zero_of_notMem_tsupport
    (fun hx => hout (hs (scalarDifferential_support v.val.1 hx)))
  have h₂ := image_eq_zero_of_notMem_tsupport
    (fun hx => hout (hb (markedNegativeCodifferential_support d e v.val.2 hx)))
  apply hx
  change formValue (markedScalarDifferential v.val.1) x +
    Real.sqrt 2 • formValue (markedNegativeCodifferential d e v.val.2) x = 0
  rw [h₁, h₂, smul_zero, add_zero]

omit [I.Boundaryless] in
private theorem markedTopCoefficient_smooth (τ : DifferentialForm I (poleOpen p) 4) :
    ContMDiff I 𝓘(ℝ) ∞ (markedTopCoefficient d e τ) := by
  intro x₀
  let E := trivializationAt PoleModel (TangentSpace I (M := poleOpen p)) x₀
  have hx₀ : x₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  let ev₄ : Form 4 →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ PoleModel ℝ greenBasis
  let evTop : Form TopDegree →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ PoleModel ℝ chartTopTuple
  let ν₀ := physicalTopForm (ν := ν) e
  have hn := (contMDiffAt_const (c := ev₄)).clm_apply (formChart_smooth τ x₀)
  have hd := (contMDiffAt_const (c := evTop)).clm_apply (formChart_smooth ν₀ x₀)
  refine (hn.div₀ hd (topChart_den_ne_zero physicalScale ν₀ (physicalTopForm_eq d e) hx₀)).congr_of_eventuallyEq ?_
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  rw [markedTopCoefficient, topCoefficient_chart_eq physicalScale ν₀ (physicalTopForm_eq d e) _ hx,
    ← formChart_eq]
  rfl

omit [I.Boundaryless] in
private theorem wedge_support_left {k l : ℕ} (a : DifferentialForm I (poleOpen p) k)
    (b : DifferentialForm I (poleOpen p) l) :
    tsupport (formValue (DifferentialForm.wedge a b)) ⊆ tsupport (formValue a) := by
  apply closure_mono
  intro x hx
  contrapose! hx
  have ha := Function.notMem_support.mp hx
  apply Function.notMem_support.mpr
  change ContinuousAlternatingMap.wedgeProduct (formValue a x) (formValue b x) (ContinuousLinearMap.mul ℝ ℝ) = 0
  rw [ha, ← ContinuousAlternatingMap.wedge_productL_apply, map_zero, zero_apply]

private theorem markedChiralGreenDefect (a : DifferentialForm I (poleOpen p) 1)
    (β : DifferentialForm I (poleOpen p) 2)
    (hβ : ∀ x, (d.scale x.val).formStar (β x) = -(β x)) (x : poleOpen p) :
    (physicalScale x).formMetric (a.exteriorDerivative x) (β x) =
      (h).inner x (polePotentialSharp I h a x) (polePotentialSharp I h (markedNegativeCodifferential d e β) x) -
        markedTopCoefficient d e (DifferentialForm.wedge a β).exteriorDerivative x := by
  have hneg : (physicalScale x).formStar (β x) = -(β x) := by
    rw [markedFibreScale, PoleFibreScale.conformal_formStar]
    exact hβ x
  let u := formValue a.exteriorDerivative x
  let b := formValue β x
  let q := physicalScale x
  have hw : q.formMetric u b = -q.formWedge u b := by
    have hi := DFunLike.congr_fun (q.formMetric_formStar u) b
    rw [q.formStar_symmetric, show q.formStar b = -b from hneg, map_neg] at hi
    change -(q.formMetric u b) = q.formWedge u b at hi
    linarith
  have hr : markedTopCoefficient d e ((DifferentialForm.wedge a β).exteriorDerivative) x =
      q.formWedge u b - markedTopCoefficient d e (DifferentialForm.wedge a β.exteriorDerivative) x := by
    rw [exteriorDerivative_wedge_one_two]
    let W := formValue (DifferentialForm.wedge a.exteriorDerivative β) x
    let V := formValue (DifferentialForm.wedge a β.exteriorDerivative) x
    have hv : formValue (DifferentialForm.wedge a.exteriorDerivative β -
        DifferentialForm.wedge a β.exteriorDerivative) x = W + (-1 : ℝ) • V :=
      DifferentialForm.sub_apply _ _ x
    change topCoefficient q (formValue (DifferentialForm.wedge a.exteriorDerivative β -
      DifferentialForm.wedge a β.exteriorDerivative) x) = q.formWedge u b - topCoefficient q V
    rw [hv, map_add, map_smul]
    have hW : topCoefficient q W = q.formWedge u b := topCoefficient_wedge q u b
    rw [hW]
    simp [sub_eq_add_neg]
  rw [markedNegativeCodifferential_pair, hr]
  change q.formMetric u b = _
  rw [hw]
  ring

private theorem markedFullTranspose_pair (a : poleGaugeTests I (p := p))
    (v : poleGaugeTargetTests I d) (x : poleOpen p) :
    (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h (markedFullTranspose d e v).val x) =
      mvfderiv I v.val.1 x (polePotentialSharp I h a.val x) + Real.sqrt 2 *
        (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h (markedNegativeCodifferential d e v.val.2) x) := by
  rw [← scalarDifferential_pair e]
  simp only [sharp_pair e]
  rfl

variable [SigmaCompactSpace (poleOpen p)]

omit [I.Boundaryless] in
private theorem pair_integrable (a : poleGaugeTests I (p := p)) (b : DifferentialForm I (poleOpen p) 1) :
    Integrable (fun x => (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h b x)) μ := by
  let A : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨polePotentialSharp I h a.val, contMDiff_polePotentialSharp I h a.val⟩
  let B : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨polePotentialSharp I h b, contMDiff_polePotentialSharp I h b⟩
  apply Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure h
    (contMDiff_g_inner_of_smooth_sections h A B).continuous
  refine HasCompactSupport.of_support_subset_isCompact ((mem_poleGaugeTests I a.val).mp a.property) ?_
  intro x hx
  apply subset_tsupport (formValue a.val)
  contrapose! hx
  have ha := Function.notMem_support.mp hx
  apply Function.notMem_support.mpr
  change (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h b x) = 0
  unfold polePotentialSharp metricSharp
  change (a.val x : Form 1) = 0 at ha
  rw [ha, map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero, map_zero, zero_apply]

private theorem scalarRow_integrable (a : poleGaugeTests I (p := p)) (v : poleGaugeTargetTests I d) :
    Integrable (fun x => poleGaugeCodifferential I h a.val x * v.val.1 x) μ := by
  let A : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨polePotentialSharp I h a.val, contMDiff_polePotentialSharp I h a.val⟩
  have he (x : poleOpen p) : poleGaugeCodifferential I h a.val x = -divergenceG (I := I) h A x := by
    change -divergence (I := I) (leviCivitaConnectionOfMetric (I := I) h) A x = _
    rw [divergence_g_eq_leviCivita_divergence_of_isInteriorPoint h A (x := x)
      (by rw [I.interior_eq_univ]; trivial)]
  simp_rw [he]
  apply Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure h
    ((divergence_g_contMDiff h A).continuous.neg.mul v.val.1.contMDiff.continuous)
  have hc := ((mem_poleGaugeTargetTests I d _).mp v.property).1
  apply HasCompactSupport.mul_left (f := fun x => -divergenceG (I := I) h A x)
  apply IsCompact.of_isClosed_subset hc (isClosed_tsupport _)
  apply closure_mono
  intro x hx hz
  exact hx (congrArg Prod.fst hz)

private theorem markedGreenDefect_integrable (a : poleGaugeTests I (p := p))
    (v : poleGaugeTargetTests I d) :
    Integrable (markedTopCoefficient d e (DifferentialForm.wedge a.val v.val.2).exteriorDerivative) μ := by
  let τ := (DifferentialForm.wedge a.val v.val.2).exteriorDerivative
  apply Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure h
    (markedTopCoefficient_smooth d e τ).continuous
  refine HasCompactSupport.of_support_subset_isCompact ((mem_poleGaugeTests I a.val).mp a.property) ?_
  apply Set.Subset.trans _ ((tsupport_exteriorDerivative_subset _).trans (wedge_support_left a.val v.val.2))
  intro x hx
  apply subset_tsupport (formValue τ)
  contrapose! hx
  have hτ := Function.notMem_support.mp hx
  apply Function.notMem_support.mpr
  change topCoefficient (physicalScale x) (formValue τ x) = 0
  rw [hτ, map_zero]

/-- The exact defect of Green transposition is the signed integral of one top exterior derivative. -/
theorem markedFullGreen_with_defect (a : poleGaugeTests I (p := p)) (v : poleGaugeTargetTests I d) :
    (∫ x, physicalAdjointTestIntegrand d e a (fun y => v.val.1 y) (fun y => v.val.2 y) x ∂μ) =
    (∫ x, (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h (markedFullTranspose d e v).val x) ∂μ) -
      Real.sqrt 2 * (∫ x, markedTopCoefficient d e (DifferentialForm.wedge a.val v.val.2).exteriorDerivative x ∂μ) := by
  let L (x : poleOpen p) := poleGaugeCodifferential I h a.val x * v.val.1 x
  let F (x : poleOpen p) := mvfderiv I v.val.1 x (polePotentialSharp I h a.val x)
  let B (x : poleOpen p) := (h).inner x (polePotentialSharp I h a.val x)
    (polePotentialSharp I h (markedNegativeCodifferential d e v.val.2) x)
  let T := markedTopCoefficient d e (DifferentialForm.wedge a.val v.val.2).exteriorDerivative
  have hB : Integrable B μ := pair_integrable e a _
  have hT : Integrable T μ := markedGreenDefect_integrable d e a v
  have hL : Integrable L μ := scalarRow_integrable d e a v
  have hF : Integrable F μ := (pair_integrable e a (markedScalarDifferential v.val.1)).congr
    (Eventually.of_forall (scalarDifferential_pair e v.val.1 a.val))
  have hl : physicalAdjointTestIntegrand d e a (fun y => v.val.1 y) (fun y => v.val.2 y) =
      fun x => L x + Real.sqrt 2 * (B x - T x) := by
    funext x
    let P := (physicalScale x).formMetric (formValue a.val.exteriorDerivative x) (formValue v.val.2 x)
    change L x + Real.sqrt 2 * P = L x + Real.sqrt 2 * (B x - T x)
    exact congrArg (fun z : ℝ => L x + Real.sqrt 2 * z)
      (markedChiralGreenDefect d e a.val v.val.2 ((mem_poleGaugeTargetTests I d _).mp v.property).2 x)
  have hr : (fun x => (h).inner x (polePotentialSharp I h a.val x)
      (polePotentialSharp I h (markedFullTranspose d e v).val x)) =
      fun x => F x + Real.sqrt 2 * B x := funext (markedFullTranspose_pair d e a v)
  have hBT : Integrable (fun x => Real.sqrt 2 * (B x - T x)) μ := (hB.sub hT).const_mul _
  rw [hl, hr, integral_add hL hBT, integral_add hF (hB.const_mul (Real.sqrt 2)),
    integral_const_mul, integral_const_mul, integral_sub hB hT]
  change (∫ x, L x ∂μ) + _ = (∫ x, F x ∂μ) + _ - _
  rw [show (∫ x, L x ∂μ) = ∫ x, F x ∂μ from markedScalarGreen e a v.val.1]
  ring

/-- Compact Stokes for all smooth compact three-forms in the physical signed volume. -/
def MarkedCompactStokes : Prop :=
  ∀ τ : DifferentialForm I (poleOpen p) 3, HasCompactSupport (formValue τ) →
    ∫ x, markedTopCoefficient d e τ.exteriorDerivative x ∂μ = 0

/-- The ordinary compact-support divergence theorem proves exterior-form
Stokes once conversion by the oriented volume supplies the vector field and
its pointwise divergence for each compact three-form. -/
theorem markedCompactStokes_of_divergence
    (bridge : ∀ τ : DifferentialForm I (poleOpen p) 3, HasCompactSupport (formValue τ) →
      ∃ X : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯, HasCompactSupport X ∧
        ∀ x, markedTopCoefficient d e τ.exteriorDerivative x = divergenceG (I := I) h X x) :
    MarkedCompactStokes d e := by
  intro τ hτ
  obtain ⟨X, hX, hdiv⟩ := bridge τ hτ
  change (∫ x, _ ∂DifferentialGeometry.Integral.Measure.riemannianVolumeMeasure I (poleOpen p) h) = 0
  rw [integral_congr_ae (Eventually.of_forall hdiv)]
  exact integral_divergence_eq_zero_of_hasCompactSupport h X hX

omit [SigmaCompactSpace (poleOpen p)] in
private theorem markedExteriorDerivative_eq_fluxDivergence
    (τ : DifferentialForm I (poleOpen p) 3) (x : poleOpen p) :
    markedTopCoefficient d e τ.exteriorDerivative x = divergenceG (I := I) h
      (⟨threeFormFlux (physicalVolumeFour (ν := ν) e) τ,
        threeFormFlux_smooth _ _ (physicalVolumeFour_ne_zero d e)⟩ :
        Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯) x := by
  let Ω := physicalVolumeFour (ν := ν) e
  let X : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨threeFormFlux Ω τ, threeFormFlux_smooth Ω τ (physicalVolumeFour_ne_zero d e)⟩
  let c := extChartAt I x
  let y₀ := c x
  let signedDensity (z : PoleModel) := formChart Ω x (c.symm z) greenBasis
  let R (z : PoleModel) := formChart τ x (c.symm z)
  let ρ := chartDensityOnE (I := I) h x
  let E := trivializationAt PoleModel (TangentSpace I (M := poleOpen p)) x
  have hx₀ : x ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have htarget : c.target ∈ 𝓝 y₀ := (isOpen_extChartAt_target (I := I) x).mem_nhds (by simp [c, y₀])
  have hy₀ : c.symm y₀ = x := extChartAt_to_inv x
  have hchart : ContMDiffAt 𝓘(ℝ, PoleModel) I ∞ c.symm y₀ :=
    (contMDiffOn_extChartAt_symm (I := I) x).contMDiffAt htarget
  have hsignedDensity : ContinuousAt signedDensity y₀ := by
    have he := (contMDiffAt_const (c := ContinuousAlternatingMap.apply ℝ PoleModel ℝ greenBasis)).clm_apply
      (formChart_smooth Ω x)
    have hc : ContinuousAt (fun y => formChart Ω x y greenBasis) (c.symm y₀) := by
      rw [hy₀]
      exact he.continuousAt
    exact hc.comp hchart.continuousAt
  have hR : DifferentiableAt ℝ R y₀ := by
    have ht := formChart_smooth τ x
    have hr : ContMDiffAt 𝓘(ℝ, PoleModel) 𝓘(ℝ, Form 3) ∞ R y₀ := by
      have hc : ContMDiffAt I 𝓘(ℝ, Form 3) ∞ (formChart τ x) (c.symm y₀) := by
        rwa [hy₀]
      exact hc.comp y₀ hchart
    exact (contMDiffAt_iff_contDiffAt.mp hr).differentiableAt (by simp)
  have habs : ∀ᶠ z in 𝓝 y₀, |signedDensity z| = ρ z := by
    filter_upwards [htarget] with z hz
    apply physicalVolumeFour_abs_eq_chartDensity d e
    rw [TangentBundle.trivializationAt_baseSet (I := I)]
    have hc : c.symm z ∈ (extChartAt I x).source := c.map_target hz
    rwa [extChartAt_source] at hc
  have hsignedDensity₀ : signedDensity y₀ ≠ 0 := by
    have hh := habs.self_of_nhds
    have hpos := DifferentialGeometry.Integral.Measure.chartDensity_pos h x hx₀
    change |signedDensity y₀| = DifferentialGeometry.Integral.Measure.chartDensity h x (c.symm y₀) at hh
    rw [hy₀] at hh
    exact abs_pos.mp (hh.symm ▸ hpos)
  obtain ⟨ε, hε, hsign⟩ : ∃ ε : ℝ, ε ≠ 0 ∧ ∀ᶠ z in 𝓝 y₀, ρ z = ε * signedDensity z := by
    rcases lt_or_gt_of_ne hsignedDensity₀ with hneg | hpos
    · refine ⟨-1, by norm_num, ?_⟩
      filter_upwards [habs, hsignedDensity.eventually (isOpen_Iio.mem_nhds hneg)] with z hz hneg'
      rw [← hz, abs_of_neg hneg', neg_one_mul]
    · refine ⟨1, by norm_num, ?_⟩
      filter_upwards [habs, hsignedDensity.eventually (isOpen_Ioi.mem_nhds hpos)] with z hz hpos'
      rw [← hz, abs_of_pos hpos', one_mul]
  let re := finCongr poleDimension
  have hcoeff (i : Fin 4) :
      (fun z => chartCoeffOnE (I := I) x X (re.symm i) z * ρ z) =ᶠ[𝓝 y₀]
        (fun z => ε * ((-1 : ℤ) ^ (i : ℕ) • R z (i.removeNth greenBasis))) := by
    filter_upwards [htarget, hsign, hsignedDensity.eventually_ne hsignedDensity₀] with z hz hsign' hne
    have hm : c.symm z ∈ E.baseSet := by
      rw [TangentBundle.trivializationAt_baseSet (I := I)]
      have hc : c.symm z ∈ (extChartAt I x).source := c.map_target hz
      rwa [extChartAt_source] at hc
    have hvec := threeFormFlux_chart Ω τ (physicalVolumeFour_ne_zero d e) hm
    have hh := congrArg (fun v : PoleModel => greenBasis.repr v i) hvec
    rw [volumeFlux_repr _ _ i] at hh
    have hleft : chartCoeffOnE (I := I) x X (re.symm i) z =
        greenBasis.repr (E ⟨c.symm z, X (c.symm z)⟩).2 i := by
      rw [chartCoeffOnE, chartCoeff_def, greenBasis, Basis.repr_reindex_apply]
    rw [hleft]
    change greenBasis.repr (E ⟨c.symm z, threeFormFlux Ω τ (c.symm z)⟩).2 i * ρ z = _
    rw [hh, hsign']
    change (signedDensity z)⁻¹ * ((-1 : ℤ) ^ (i : ℕ) • R z (i.removeNth greenBasis)) * (ε * signedDensity z) = _
    field_simp
  have hder (i : Fin 4) :
      partialDeriv (E := PoleModel) (re.symm i)
        (fun z => chartCoeffOnE (I := I) x X (re.symm i) z * ρ z) y₀ =
      ε * ((-1 : ℤ) ^ (i : ℕ) • fderiv ℝ R y₀ (greenBasis i) (i.removeNth greenBasis)) := by
    let L := ContinuousAlternatingMap.apply ℝ PoleModel ℝ (i.removeNth greenBasis)
    unfold partialDeriv
    rw [(hcoeff i).fderiv_eq]
    have hdL := L.hasFDerivAt.comp y₀ hR.hasFDerivAt
    let k : ℝ := ε * (((-1 : ℤ) ^ (i : ℕ) : ℤ) : ℝ)
    have hf : (fun z : PoleModel => ε * ((-1 : ℤ) ^ (i : ℕ) • R z (i.removeNth greenBasis))) =
        fun z => k * L (R z) := by
      funext z
      change ε * ((-1 : ℤ) ^ (i : ℕ) • R z (i.removeNth greenBasis)) =
        (ε * (((-1 : ℤ) ^ (i : ℕ) : ℤ) : ℝ)) * R z (i.removeNth greenBasis)
      rw [zsmul_eq_mul, mul_assoc]
    have hD : HasFDerivAt (fun z : PoleModel => k * L (R z))
        (k • L.comp (fderiv ℝ R y₀)) y₀ := hdL.const_mul k
    rw [hf, hD.fderiv]
    have hb : chartModelBasis PoleModel (re.symm i) = greenBasis i := by
      simp only [greenBasis, Basis.reindex_apply, re]
    rw [hb]
    change (ε * (((-1 : ℤ) ^ (i : ℕ) : ℤ) : ℝ)) * fderiv ℝ R y₀ (greenBasis i) (i.removeNth greenBasis) = _
    rw [zsmul_eq_mul, mul_assoc]
  rw [markedTopCoefficient_exteriorDerivative_chart d e τ (q := x) (mem_extChartAt_source x),
    ← physicalVolumeFour_chart, divergence_g_def, localDivergence_def]
  let u (i : Fin 4) := (-1 : ℤ) ^ (i : ℕ) • fderiv ℝ R y₀ (greenBasis i) (i.removeNth greenBasis)
  let V (j : Fin (finrank ℝ PoleModel)) :=
    partialDeriv (E := PoleModel) j (fun z => chartCoeffOnE (I := I) x X j z * ρ z) y₀
  change (∑ i, u i) / formChart Ω x x greenBasis =
    (∑ j, V j) / DifferentialGeometry.Integral.Measure.chartDensity h x x
  have hs : signedDensity y₀ = formChart Ω x x greenBasis := by
    change formChart Ω x (c.symm y₀) greenBasis = _
    rw [hy₀]
  rw [← hs, ← Equiv.sum_comp re.symm V]
  have hV (i : Fin 4) : V (re.symm i) = ε * u i := hder i
  simp only [hV]
  have ρeq : chartDensityOnE (I := I) h x y₀ = DifferentialGeometry.Integral.Measure.chartDensity h x x := by
    change DifferentialGeometry.Integral.Measure.chartDensity h x (c.symm y₀) = _
    rw [hy₀]
  rw [← ρeq]
  change (∑ i, u i) / signedDensity y₀ = (∑ i, ε * u i) / ρ y₀
  rw [show ρ y₀ = ε * signedDensity y₀ from hsign.self_of_nhds, ← Finset.mul_sum]
  field_simp

/-- Compact exterior-form Stokes on the physical puncture, using the
canonical volume contraction and the compact-support divergence theorem. -/
theorem markedCompactStokes : MarkedCompactStokes d e := by
  apply markedCompactStokes_of_divergence d e
  intro τ hτ
  let Ω := physicalVolumeFour (ν := ν) e
  let X : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨threeFormFlux Ω τ, threeFormFlux_smooth Ω τ (physicalVolumeFour_ne_zero d e)⟩
  exact ⟨X, threeFormFlux_support Ω τ hτ, markedExteriorDerivative_eq_fluxDivergence d e τ⟩

/-- Vanishing for the specific compact forms `a ∧ β` is exactly the condition
for the constructed test to satisfy the full Green identity. -/
theorem markedFullTranspose_isMarkedTransposeTest_iff (v : poleGaugeTargetTests I d) :
    IsMarkedTransposeTest d e v (markedFullTranspose d e v) ↔
      ∀ a : poleGaugeTests I (p := p),
        ∫ x, markedTopCoefficient d e (DifferentialForm.wedge a.val v.val.2).exteriorDerivative x ∂μ = 0 := by
  unfold IsMarkedTransposeTest
  apply forall_congr'
  intro a
  rw [markedFullGreen_with_defect d e a v, sub_eq_self, mul_eq_zero]
  simp [Real.sqrt_ne_zero'.mpr (by norm_num : (0 : ℝ) < 2)]

/-- Compact Stokes removes the defect for every original potential test. -/
theorem markedFullTranspose_isMarkedTransposeTest (hstokes : MarkedCompactStokes d e)
    (v : poleGaugeTargetTests I d) : IsMarkedTransposeTest d e v (markedFullTranspose d e v) := by
  apply (markedFullTranspose_isMarkedTransposeTest_iff d e v).mpr
  intro a
  have ha : HasCompactSupport (formValue (DifferentialForm.wedge a.val v.val.2)) :=
    ((mem_poleGaugeTests I a.val).mp a.property).of_isClosed_subset (isClosed_tsupport _)
      (wedge_support_left a.val v.val.2)
  exact hstokes _ ha

/-- Green pairs for the original completion, supplied by geometric compact Stokes. -/
theorem markedTransposeTests_of_stokes (hstokes : MarkedCompactStokes d e) :
    ∀ v : poleGaugeTargetTests I d, ∃ b, IsMarkedTransposeTest d e v b :=
  fun v => ⟨markedFullTranspose d e v, markedFullTranspose_isMarkedTransposeTest d e hstokes v⟩

/-- Full physical Green transposition for every original compact scalar and negative test. -/
theorem markedFullTranspose_green (v : poleGaugeTargetTests I d) :
    IsMarkedTransposeTest d e v (markedFullTranspose d e v) :=
  markedFullTranspose_isMarkedTransposeTest d e (markedCompactStokes d e) v

/-- The compact Green family required for transposing represented primal null equations. -/
theorem markedTransposeTests : ∀ v : poleGaugeTargetTests I d, ∃ b, IsMarkedTransposeTest d e v b :=
  fun v => ⟨markedFullTranspose d e v, markedFullTranspose_green d e v⟩

/-- The represented primal null equation can be tested against the single
explicit transpose assigned to each original target test. -/
theorem RepresentsMarkedValue.ker_iff_fullTranspose
    (δ : ℝ) {z : PoleGaugeSobolevCompletion I e g δ}
    {A : (x : poleOpen p) → TangentSpace I x} (rep : RepresentsMarkedValue e δ z A) :
    z ∈ (markedGaugeRealization d e δ).ker ↔ ∀ v : poleGaugeTargetTests I d,
      ∫ x, (h).inner x (A x) (polePotentialSharp I h (markedFullTranspose d e v).val x) ∂μ = 0 := by
  rw [← markedWeakDifferential_zero_iff]
  apply forall_congr'
  intro v
  rw [rep.transpose d e δ v (markedFullTranspose d e v)
    (markedFullTranspose_green d e v)]

end Puncture
end SmoothPoincare.MasterTwo
