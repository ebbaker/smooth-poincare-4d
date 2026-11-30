import SmoothPoincare.MasterTwo.WeightedPrimalDistribution
import SmoothPoincare.MasterTwo.WeightedMidpointGeometry
import DifferentialGeometry.Geometry.Operator.Gradient.NormSquared

/-! # The physical Green transpose on the marked puncture
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849 and the reviewed partition and physical dual argument. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.DivergenceTheorem DifferentialGeometry.Geometry.Connection
  Filter MeasureTheory Module
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

private abbrev Form (k : ℕ) := PoleModel [⋀^Fin k]→L[ℝ] ℝ
private abbrev TopDegree := finrank ℝ PoleCovector
private theorem four_eq_topDegree : 4 = TopDegree := by simp [PoleModel]
private def greenBasis : Basis (Fin 4) ℝ PoleModel := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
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
    simp only [map_sum, map_smul, oneFormEquiv.symm_apply_apply]
    change _ = (∑ j : Fin 4, q x (fun _ => greenBasis j) •
      (greenBasis.coord j).toContinuousLinearMap) (greenBasis i)
    simp [sum_apply, smul_apply, Basis.repr_self, Basis.coord_apply, mul_ite]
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

private def signedThreeFormCovector (g : SmoothRiemannianMetric I M) (t : M → PoleFibreScale)
    (γ : DifferentialForm I M 3) (x : M) : Form 1 :=
  let c := (topCoefficient (t x)).comp
    ((ContinuousAlternatingMap.wedgeProductL (M := PoleModel) (m := 1) (n := 3)
      (ContinuousLinearMap.mul ℝ ℝ)).flip (γ x)).toLinearMap
  let L := oneFormEquiv.toLinearIsometry.toContinuousLinearMap.comp (g.inner x)
  oneFormEquiv (-(c.comp L.toLinearMap)).toContinuousLinearMap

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
  have hv := DFunLike.congr_fun ha (chartLift q x ∘ chartTopTuple)
  change τ ((chartLift q x ∘ chartTopTuple) ∘ finCongr four_eq_topDegree) =
    topCoefficient (t x) τ * (ν₀ x) (chartLift q x ∘ chartTopTuple) at hv
  have htuple : (chartLift q x ∘ chartTopTuple) ∘ finCongr four_eq_topDegree =
      chartLift q x ∘ greenBasis := by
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
    (chartLift x₀ x)) (formChart γ x₀ x)
  have hw : ContMDiffAt I 𝓘(ℝ, Form 4) ∞ w x₀ :=
    ((contMDiffAt_const (c := W)).clm_apply (chartFlat_smooth g x₀ (greenBasis i))).clm_apply
      (formChart_smooth γ x₀)
  have hd : ContMDiffAt I 𝓘(ℝ) ∞ (fun x => evTop (formChart ν₀ x₀ x)) x₀ :=
    (contMDiffAt_const (c := evTop)).clm_apply (formChart_smooth ν₀ x₀)
  let A := trivializationAt PoleModel (TangentSpace I (M := M)) x₀
  have hx₀ : x₀ ∈ A.baseSet := mem_baseSet_trivializationAt _ _ _
  have hd0 : evTop (formChart ν₀ x₀ x₀) ≠ 0 := topChart_den_ne_zero t ν₀ hν₀ hx₀
  refine (((contMDiffAt_const (c := ev₄)).clm_apply hw).div hd hd0).neg.congr_of_eventuallyEq ?_
  filter_upwards [A.open_baseSet.mem_nhds hx₀] with x hx
  rw [ContinuousAlternatingMap.compContinuousLinearMap_apply, signedThreeFormCovector_apply,
    topCoefficient_chart_eq t ν₀ hν₀ _ hx, DifferentialForm.wedge_product_compContinuousLinearMap,
    ← formChart_eq]
  rfl

private theorem tsupport_exteriorDerivative_subset [I.Boundaryless] {k : ℕ}
    (a : DifferentialForm I M k) : tsupport (fun x => (a.exteriorDerivative x : Form (k+1))) ⊆ tsupport (fun x => (a x : Form k)) := by
  apply closure_minimal _ (isClosed_tsupport _)
  intro x hx hnx
  apply hx
  have ha : (fun y => (a y : Form k)) =ᶠ[𝓝 x] (fun _ => 0) := notMem_tsupport_iff_eventuallyEq.mp hnx
  have hc : Tendsto (extChartAt I x).symm (𝓝 (extChartAt I x x)) (𝓝 x) := by
    have ht : (extChartAt I x x) ∈ (extChartAt I x).target := by simp
    have hcont := (continuousOn_extChartAt_symm x (I := I)).continuousAt
      ((isOpen_extChartAt_target (I := I) x).mem_nhds ht)
    simpa only [extChartAt_to_inv] using hcont
  have hrep : (fun y => formChart a x ((extChartAt I x).symm y)) =ᶠ[𝓝 (extChartAt I x x)]
      (fun _ => 0) := (ha.comp_tendsto hc).mono fun y hy => by
    rw [formChart_eq]
    change a ((extChartAt I x).symm y) = 0 at hy
    rw [hy, ContinuousAlternatingMap.zero_compContinuousLinearMap]
  have hd : extDeriv (fun y => formChart a x ((extChartAt I x).symm y)) (extChartAt I x x) = 0 := by
    unfold extDeriv
    rw [hrep.fderiv_eq, fderiv_const]
    simp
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

private theorem physicalTopForm_eq (x : poleOpen p) :
    covariantExteriorBridge PoleModel TopDegree ((physicalScale x).volume.symm 1) = physicalTopForm (ν := ν) e x := by
  rw [markedFibreScale, PoleFibreScale.conformal_unitVolume, map_smul, d.unitVolume_eq, physicalTopForm,
    conformalTopForm_apply]
  congr 1
  apply ContinuousAlternatingMap.ext
  intro v
  change ν x.val v = ν x.val (fun i => mfderiv I I Subtype.val x (v i))
  exact congrArg (ν x.val) (funext fun i => (mfderiv_subtype_val_apply (I := I) (poleOpen p) x (v i)).symm)

/-- The signed coefficient against the single physical volume on the puncture. -/
def markedTopCoefficient (τ : DifferentialForm I (poleOpen p) 4) (x : poleOpen p) : ℝ :=
  topCoefficient (physicalScale x) (τ x)

/-- On negative two-forms, the physical codifferential is −*d* = *d. -/
def markedNegativeCodifferential (β : DifferentialForm I (poleOpen p) 2) :
    DifferentialForm I (poleOpen p) 1 :=
  ⟨signedThreeFormCovector h physicalScale β.exteriorDerivative,
    signedThreeFormCovector_smooth h physicalScale (physicalTopForm e) (physicalTopForm_eq d e) _⟩

theorem markedNegativeCodifferential_pair (a : DifferentialForm I (poleOpen p) 1)
    (β : DifferentialForm I (poleOpen p) 2) (x : poleOpen p) :
    (h).inner x (polePotentialSharp I h a x)
      (polePotentialSharp I h (markedNegativeCodifferential d e β) x) =
      -markedTopCoefficient d e (DifferentialForm.wedge a β.exteriorDerivative) x := by
  rw [polePotentialSharp, inner_metricSharp_right]
  exact signedThreeFormCovector_apply_sharp h physicalScale _ a x

private theorem markedNegativeCodifferential_support (β : DifferentialForm I (poleOpen p) 2) :
    tsupport (fun x => (markedNegativeCodifferential d e β x : Form 1)) ⊆ tsupport (fun x => (β x : Form 2)) := by
  apply Set.Subset.trans _ (tsupport_exteriorDerivative_subset β)
  apply closure_mono
  intro x hx
  contrapose! hx
  change _ = 0 at hx ⊢
  apply ContinuousAlternatingMap.ext
  intro v
  change signedThreeFormCovector h physicalScale β.exteriorDerivative x v = 0
  rw [signedThreeFormCovector_apply, hx, ← ContinuousAlternatingMap.wedge_productL_apply,
    map_zero, map_zero, neg_zero]

private def markedScalarDifferential (f : C^∞⟮I, poleOpen p; ℝ⟯) :
    DifferentialForm I (poleOpen p) 1 :=
  (DifferentialForm.ofFunctionMap f).exteriorDerivative

private theorem scalarDifferential_support (f : C^∞⟮I, poleOpen p; ℝ⟯) :
    tsupport (fun x => (markedScalarDifferential f x : Form 1)) ⊆ tsupport (fun x => f x) := by
  apply Set.Subset.trans (tsupport_exteriorDerivative_subset (DifferentialForm.ofFunctionMap f))
  apply closure_mono
  intro x hx
  contrapose! hx
  change f x = 0 at hx
  apply ContinuousAlternatingMap.ext
  intro v
  exact hx

private theorem scalarDifferential_pair (f : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    (h).inner x (polePotentialSharp I h a x) (polePotentialSharp I h (markedScalarDifferential f) x) =
      mfderiv I 𝓘(ℝ) f x (polePotentialSharp I h a x) := by
  rw [polePotentialSharp, inner_metricSharp_right]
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
  have h2 : HasCompactSupport (fun x => (v.val.2 x : Form 2)) := by
    apply IsCompact.of_isClosed_subset hc (isClosed_tsupport _)
    apply closure_mono
    intro x hx hz
    exact hx (congrArg Prod.snd hz)
  have hs : HasCompactSupport (fun x => (markedScalarDifferential v.val.1 x : Form 1)) :=
    h1.of_isClosed_subset (isClosed_tsupport _) (scalarDifferential_support v.val.1)
  have hb : HasCompactSupport (fun x => (markedNegativeCodifferential d e v.val.2 x : Form 1)) :=
    h2.of_isClosed_subset (isClosed_tsupport _) (markedNegativeCodifferential_support d e v.val.2)
  rw [mem_poleGaugeTests]
  exact hs.add (hb.smul_left (f := fun _ => Real.sqrt 2))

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
  refine (hn.div hd (topChart_den_ne_zero physicalScale ν₀ (physicalTopForm_eq d e) hx₀)).congr_of_eventuallyEq ?_
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  rw [markedTopCoefficient, topCoefficient_chart_eq physicalScale ν₀ (physicalTopForm_eq d e) _ hx,
    ← formChart_eq]
  rfl

private theorem wedge_support_left {k l : ℕ} (a : DifferentialForm I (poleOpen p) k)
    (b : DifferentialForm I (poleOpen p) l) :
    tsupport (fun x => (DifferentialForm.wedge a b x : Form (k+l))) ⊆ tsupport (fun x => (a x : Form k)) := by
  apply closure_mono
  intro x hx
  contrapose! hx
  change ContinuousAlternatingMap.wedgeProduct (a x) (b x) (ContinuousLinearMap.mul ℝ ℝ) = 0
  change a x = 0 at hx
  rw [hx, ← ContinuousAlternatingMap.wedge_productL_apply, map_zero, zero_apply]

private theorem markedChiralGreenDefect (a : DifferentialForm I (poleOpen p) 1)
    (β : DifferentialForm I (poleOpen p) 2)
    (hβ : ∀ x, (d.scale x.val).formStar (β x) = -(β x)) (x : poleOpen p) :
    (physicalScale x).formMetric (a.exteriorDerivative x) (β x) =
      (h).inner x (polePotentialSharp I h a x) (polePotentialSharp I h (markedNegativeCodifferential d e β) x) -
        markedTopCoefficient d e (DifferentialForm.wedge a β).exteriorDerivative x := by
  have hneg : (physicalScale x).formStar (β x) = -(β x) := by
    rw [markedFibreScale, PoleFibreScale.conformal_formStar]
    exact hβ x
  have hw : (physicalScale x).formMetric (a.exteriorDerivative x) (β x) =
      -(physicalScale x).formWedge (a.exteriorDerivative x) (β x) := by
    have hi := DFunLike.congr_fun ((physicalScale x).formMetric_formStar (a.exteriorDerivative x)) (β x)
    rw [(physicalScale x).formStar_symmetric, hneg, map_neg, neg_apply] at hi
    linarith
  rw [hw, markedNegativeCodifferential_pair, exteriorDerivative_wedge_one_two]
  change -_ = -(topCoefficient (physicalScale x) (DifferentialForm.wedge a β.exteriorDerivative x)) -
    topCoefficient (physicalScale x) (DifferentialForm.wedge a.exteriorDerivative β x -
      DifferentialForm.wedge a β.exteriorDerivative x)
  rw [map_sub]
  change -_ = -_ - (topCoefficient (physicalScale x) (ContinuousAlternatingMap.wedgeProduct
    (a.exteriorDerivative x) (β x) (ContinuousLinearMap.mul ℝ ℝ)) - _)
  rw [topCoefficient_wedge]
  ring

private theorem markedFullTranspose_pair (a : poleGaugeTests I (p := p))
    (v : poleGaugeTargetTests I d) (x : poleOpen p) :
    (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h (markedFullTranspose d e v).val x) =
      mfderiv I 𝓘(ℝ) v.val.1 x (polePotentialSharp I h a.val x) + Real.sqrt 2 *
        (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h (markedNegativeCodifferential d e v.val.2) x) := by
  have hp (b : DifferentialForm I (poleOpen p) 1) :
      (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h b x) =
        (b x) (fun _ => polePotentialSharp I h a.val x) := by
    change (h).inner x (polePotentialSharp I h a.val x) (metricSharp h x (oneFormEquiv.symm (b x)).toLinearMap) = _
    rw [inner_metricSharp_right]
    exact DFunLike.congr_fun (oneFormEquiv.apply_symm_apply (b x)) (fun _ => polePotentialSharp I h a.val x)
  rw [← scalarDifferential_pair e, hp, hp, hp]
  rfl

variable [SigmaCompactSpace (poleOpen p)]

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
  apply Set.mem_of_mem_of_subset _ (subset_tsupport (fun y => (a.val y : Form 1)))
  contrapose! hx
  change a.val x = 0 at hx
  change (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h b x) = 0
  unfold polePotentialSharp metricSharp
  rw [hx, map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero, map_zero, zero_apply]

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
  apply Set.mem_of_mem_of_subset _ (subset_tsupport (fun y => (τ y : Form 4)))
  contrapose! hx
  change τ x = 0 at hx
  change topCoefficient (physicalScale x) (τ x) = 0
  rw [hx, map_zero]

/-- The exact defect of Green transposition is the signed integral of one top exterior derivative. -/
theorem markedFullGreen_with_defect (a : poleGaugeTests I (p := p)) (v : poleGaugeTargetTests I d) :
    (∫ x, physicalAdjointTestIntegrand d e a (fun y => v.val.1 y) (fun y => v.val.2 y) x ∂μ) =
    (∫ x, (h).inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h (markedFullTranspose d e v).val x) ∂μ) -
      Real.sqrt 2 * (∫ x, markedTopCoefficient d e (DifferentialForm.wedge a.val v.val.2).exteriorDerivative x ∂μ) := by
  let L (x : poleOpen p) := poleGaugeCodifferential I h a.val x * v.val.1 x
  let F (x : poleOpen p) := mfderiv I 𝓘(ℝ) v.val.1 x (polePotentialSharp I h a.val x)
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
    unfold physicalAdjointTestIntegrand
    rw [markedChiralGreenDefect d e a.val v.val.2 ((mem_poleGaugeTargetTests I d _).mp v.property).2]
  have hr : (fun x => (h).inner x (polePotentialSharp I h a.val x)
      (polePotentialSharp I h (markedFullTranspose d e v).val x)) =
      fun x => F x + Real.sqrt 2 * B x := funext (markedFullTranspose_pair d e a v)
  rw [hl, hr, integral_add hL ((hB.sub hT).const_mul _), integral_add hF (hB.const_mul _),
    integral_const_mul, integral_const_mul, integral_sub hB hT]
  change (∫ x, L x ∂μ) + _ = (∫ x, F x ∂μ) + _ - _
  rw [show (∫ x, L x ∂μ) = ∫ x, F x ∂μ from markedScalarGreen e a v.val.1]
  ring

/-- Compact Stokes for all smooth compact three-forms in the physical signed volume. -/
def MarkedCompactStokes : Prop :=
  ∀ τ : DifferentialForm I (poleOpen p) 3, HasCompactSupport (fun x => (τ x : Form 3)) →
    ∫ x, markedTopCoefficient d e τ.exteriorDerivative x ∂μ = 0

/-- Only Stokes for the compact form `a ∧ β` is required to remove the Green defect. -/
theorem markedFullTranspose_isMarkedTransposeTest (hstokes : MarkedCompactStokes d e)
    (v : poleGaugeTargetTests I d) : IsMarkedTransposeTest d e v (markedFullTranspose d e v) := by
  intro a
  have ha : HasCompactSupport (fun x => (DifferentialForm.wedge a.val v.val.2 x : Form 3)) :=
    ((mem_poleGaugeTests I a.val).mp a.property).of_isClosed_subset (isClosed_tsupport _)
      (wedge_support_left a.val v.val.2)
  rw [markedFullGreen_with_defect d e a v, hstokes _ ha, mul_zero, sub_zero]

/-- Green pairs for the original completion, supplied by geometric compact Stokes. -/
theorem markedTransposeTests_of_stokes (hstokes : MarkedCompactStokes d e) :
    ∀ v : poleGaugeTargetTests I d, ∃ b, IsMarkedTransposeTest d e v b :=
  fun v => ⟨markedFullTranspose d e v, markedFullTranspose_isMarkedTransposeTest d e hstokes v⟩

end Puncture
end SmoothPoincare.MasterTwo
