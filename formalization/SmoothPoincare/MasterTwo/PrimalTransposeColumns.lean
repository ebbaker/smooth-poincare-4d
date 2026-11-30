import SmoothPoincare.MasterTwo.WeightedPrimalChartTests
import SmoothPoincare.MasterTwo.WeightedPhysicalEllipticity

/-! # First-order transpose on the actual marked test columns

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Actual serving model and effort unavailable. Input checkout `2fe7e31`.
The identities are on the original Riemannian puncture and its ordinary charts.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  ContinuousAlternatingMap Filter Set Module exteriorPower
open DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false

variable {H X : Type*} [TopologicalSpace H] [TopologicalSpace X] [ChartedSpace H X]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ X] [I.Boundaryless]

private abbrev Form (n : ℕ) := PoleModel [⋀^Fin n]→L[ℝ] ℝ
private abbrev oneFormEquiv :=
  ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)

/-- Differentiating a smooth test in an ordinary chart reads its manifold
differential in precisely the chart tangent frame. -/
theorem smoothScalar_fderiv_chart (φ : C^∞⟮I, X; ℝ⟯) {q x : X}
    (hx : x ∈ (extChartAt I q).source) :
    fderiv ℝ (fun y => φ ((extChartAt I q).symm y)) (extChartAt I q x) =
      (mfderiv I 𝓘(ℝ) φ x).comp
        ((trivializationAt PoleModel (TangentSpace I (M := X)) q).symmL ℝ x) := by
  let c := extChartAt I q
  have hd : MDifferentiableWithinAt 𝓘(ℝ, PoleModel) I c.symm (Set.range I) (c x) :=
    mdifferentiableWithinAt_extChartAt_symm (c.map_source hx)
  have h := mfderiv_comp_mfderivWithin_of_eq
    (g := (φ : X → ℝ)) (f := c.symm)
    (φ.contMDiff.mdifferentiable (by simp) x) hd
    ((I.uniqueDiffOn.uniqueDiffWithinAt (mem_range_self _)).uniqueMDiffWithinAt)
    (c.left_inv hx)
  rw [← TangentBundle.symmL_trivializationAt (by simpa only [extChartAt_source] using hx)] at h
  rw [ModelWithCorners.Boundaryless.range_eq_univ (I := I), mfderivWithin_univ,
    mfderiv_eq_fderiv] at h
  exact h

theorem smoothScalar_mfderiv_eq_chart (φ : C^∞⟮I, X; ℝ⟯) {q x : X}
    (hx : x ∈ (extChartAt I q).source) :
    mfderiv I 𝓘(ℝ) φ x =
      (fderiv ℝ (fun y => φ ((extChartAt I q).symm y)) (extChartAt I q x)).comp
        ((trivializationAt PoleModel (TangentSpace I (M := X)) q).continuousLinearMapAt ℝ x) := by
  let E := trivializationAt PoleModel (TangentSpace I (M := X)) q
  have hxE : x ∈ E.baseSet := by
    rw [TangentBundle.trivializationAt_baseSet (I := I)]
    simpa only [extChartAt_source] using hx
  rw [smoothScalar_fderiv_chart φ hx]
  apply ContinuousLinearMap.ext
  intro u
  exact congrArg (mfderiv I 𝓘(ℝ) φ x) (E.symmL_continuousLinearMapAt hxE u).symm

private abbrev Eucl := EuclideanSpace ℝ (Fin (Module.finrank ℝ PoleModel))
private local instance : NeZero (Module.finrank ℝ PoleModel) := ⟨by simp [PoleModel]⟩

/-- A compact chart test uses the ordinary Euclidean derivative under the
same linear chart identification as the pinned test pullback. -/
theorem smoothScalar_chartTestPullback_mfderiv (φ : C^∞⟮I, X; ℝ⟯) {q x : X}
    (hx : x ∈ (extChartAt I q).source) (ψ : Eucl → ℝ)
    (hφ : (φ : X → ℝ) = chartTestPullback (I := I) q ψ)
    (hψ : DifferentiableAt ℝ ψ (toEuclidean (E := PoleModel) (extChartAt I q x))) :
    mfderiv I 𝓘(ℝ) φ x =
      ((fderiv ℝ ψ (toEuclidean (E := PoleModel) (extChartAt I q x))).comp
        (toEuclidean (E := PoleModel)).toContinuousLinearMap).comp
          ((trivializationAt PoleModel (TangentSpace I (M := X)) q).continuousLinearMapAt ℝ x) := by
  let c := extChartAt I q
  let T : PoleModel ≃L[ℝ] Eucl := toEuclidean
  have hloc : (fun y => φ (c.symm y)) =ᶠ[𝓝 (c x)] (ψ ∘ T) := by
    filter_upwards [(isOpen_extChartAt_target q).mem_nhds (c.map_source hx)] with y hy
    have ht : c.symm y ∈ (extChartAt I q).source := c.map_target hy
    have hsrc : c.symm y ∈ (chartAt H q).source := by
      rwa [extChartAt_source] at ht
    change φ (c.symm y) = ψ (T y)
    rw [show φ (c.symm y) = chartTestPullback (I := I) q ψ (c.symm y)
      from congrFun hφ (c.symm y), chartTestPullback_apply_of_mem q ψ hsrc]
    exact congrArg (ψ ∘ T) (c.right_inv hy)
  rw [smoothScalar_mfderiv_eq_chart φ hx, hloc.fderiv_eq]
  have hcomp : fderiv ℝ (ψ ∘ T) (c x) =
      (fderiv ℝ ψ (T (c x))).comp T.toContinuousLinearMap :=
    (hψ.hasFDerivAt.comp (c x) T.toContinuousLinearMap.hasFDerivAt).fderiv
  rw [hcomp]

private def localForm (b : DifferentialForm I X n) (q x : X) : Form n :=
  (b x).compContinuousLinearMap
    ((trivializationAt PoleModel (TangentSpace I (M := X)) q).symmL ℝ x)

omit [I.Boundaryless] in
private theorem localForm_eq (b : DifferentialForm I X n) (q x : X) :
    (trivializationAt (Form n)
      (Bundle.continuousAlternatingMap ℝ (Fin n) PoleModel (TangentSpace I)
        ℝ (Bundle.Trivial X ℝ)) q ⟨x, b x⟩).2 = localForm b q x :=
  DifferentialGeometry.continuousAlternatingMap_trivializationAt_apply
    (IM := I) (M := X) (m := n) (x₀ := q) (x := x) (L := b x)

private theorem exteriorDerivative_chart (b : DifferentialForm I X n) {q x : X}
    (hx : x ∈ (extChartAt I q).source) :
    localForm b.exteriorDerivative q x =
      extDeriv (fun y => localForm b q ((extChartAt I q).symm y)) (extChartAt I q x) := by
  have he := DifferentialForm.exteriorDerivative_localRepresentation b hx
    (BoundarylessManifold.isInteriorPoint (I := I) (M := X) (x := x))
  change (trivializationAt (Form (n + 1))
      (Bundle.continuousAlternatingMap ℝ (Fin (n + 1)) PoleModel (TangentSpace I)
        ℝ (Bundle.Trivial X ℝ)) q ⟨x, b.exteriorDerivative x⟩).2 = _ at he
  simpa only [localForm_eq] using he

omit [I.Boundaryless] in
private theorem localForm_contDiffOn (b : DifferentialForm I X n) (q : X) :
    ContDiffOn ℝ ∞ (fun y => localForm b q ((extChartAt I q).symm y))
      (extChartAt I q).target := by
  simpa only [localForm_eq] using DifferentialForm.localRep_contDiffOn b q

omit [I.Boundaryless] in
private theorem chartLift_self (x : X) :
    (trivializationAt PoleModel (TangentSpace I (M := X)) x).symmL ℝ x =
      (show PoleModel →L[ℝ] TangentSpace I x from ContinuousLinearMap.id ℝ PoleModel) :=
  (TangentBundle.symmL_trivializationAt (mem_chart_source H x)).trans
    mfderivWithin_range_extChartAt_symm

omit [I.Boundaryless] in
private theorem localForm_same (b : DifferentialForm I X n) (x : X) :
    localForm b x x = poleFormValue b x := by
  change (b x).compContinuousLinearMap
    ((trivializationAt PoleModel (TangentSpace I (M := X)) x).symmL ℝ x) = b x
  rw [chartLift_self x]
  exact compContinuousLinearMap_id _

private def covectorWedgeLinear (b : Form n) : (PoleModel →L[ℝ] ℝ) →L[ℝ] Form (n + 1) :=
  ContinuousAlternatingMap.uncurryFinCLM.comp ((ContinuousLinearMap.smulRightL ℝ PoleModel
    (Form n)).flip b)

private theorem covectorWedgeLinear_apply (b : Form n) (ξ : PoleModel →L[ℝ] ℝ) :
    covectorWedgeLinear b ξ = ContinuousAlternatingMap.covectorWedge ξ b := rfl

private theorem poleWedge_ιMulti_append {k l : ℕ}
    (f : Fin k → PoleCovector) (g : Fin l → PoleCovector) :
    exteriorPower.wedge ℝ PoleCovector k l (ιMulti ℝ k f) (ιMulti ℝ l g) =
      ιMulti ℝ (k + l) (Fin.append f g) := by
  apply Subtype.ext
  simp only [DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul, ιMulti_apply_coe,
    ExteriorAlgebra.ιMulti_apply, List.ofFn_add, List.prod_append, Fin.append_left', Fin.append_right]

private theorem poleOneForm_bridge (ξ : PoleModel →L[ℝ] ℝ) :
    covariantExteriorBridge PoleModel 1
      (ιMulti ℝ 1 (fun _ => ξ.toLinearMap)) = oneFormEquiv ξ := by
  apply ContinuousAlternatingMap.ext
  intro v
  rw [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_one]
  rfl

private theorem covectorWedge_eq_wedgeProduct (ξ : PoleModel →L[ℝ] ℝ) (b : PoleTwoForm) :
    ContinuousAlternatingMap.covectorWedge ξ b =
      ContinuousAlternatingMap.wedgeProduct (oneFormEquiv ξ) b (ContinuousLinearMap.mul ℝ ℝ) := by
  let A : Form 2 →L[ℝ] Form 3 :=
    ContinuousAlternatingMap.uncurryFinCLM.comp (ContinuousLinearMap.smulRightL ℝ PoleModel (Form 2) ξ)
  let B : Form 2 →L[ℝ] Form 3 :=
    (ContinuousAlternatingMap.wedgeProductL (m := 1) (n := 2) (ContinuousLinearMap.mul ℝ ℝ))
      (oneFormEquiv ξ)
  let L := (covariantExteriorBridge PoleModel 2).toLinearMap
  have h : A.toLinearMap.comp L = B.toLinearMap.comp L := by
    apply ((Module.finBasis ℝ PoleCovector).exteriorPower 2).ext
    intro i
    simp only [LinearMap.comp_apply, exteriorPower.basis_apply, exteriorPower.ιMulti_family]
    let u : Fin 2 → PoleCovector :=
      (Module.finBasis ℝ PoleCovector) ∘ (Set.powersetCard.ofFinEmbEquiv.symm i)
    change ContinuousAlternatingMap.covectorWedge ξ
        (covariantExteriorBridge PoleModel 2 (ιMulti ℝ 2 u)) =
      ContinuousAlternatingMap.wedgeProduct (oneFormEquiv ξ)
        (covariantExteriorBridge PoleModel 2 (ιMulti ℝ 2 u)) (ContinuousLinearMap.mul ℝ ℝ)
    rw [← poleOneForm_bridge ξ, ← covariantExteriorBridge_wedge, poleWedge_ιMulti_append]
    apply ContinuousAlternatingMap.ext
    intro v
    rw [ContinuousAlternatingMap.covectorWedge, uncurryFin_apply, covariantExteriorBridge_apply_ιMulti,
      Matrix.det_succ_column_zero]
    apply Finset.sum_congr rfl
    intro j _
    rw [ContinuousLinearMap.smulRight_apply, ContinuousAlternatingMap.smul_apply,
      covariantExteriorBridge_apply_ιMulti, zsmul_eq_mul]
    have hminor :
        (Matrix.of (fun r c => u c (j.removeNth v r))) =
          (Matrix.of (fun r c => (Fin.append (fun _ : Fin 1 => ξ.toLinearMap) u) c (v r))).submatrix
            j.succAbove Fin.succ := by
      ext r c
      rw [Matrix.of_apply, Matrix.submatrix_apply, Matrix.of_apply]
      rw [show c.succ = Fin.natAdd 1 c from Fin.ext (by simp [Nat.add_comm]), Fin.append_right]
      rfl
    rw [hminor]
    change (↑(((-1 : ℤ) ^ j.val)) : ℝ) * (ξ (v j) * _) =
      (-1 : ℝ) ^ j.val * (Fin.append (fun _ : Fin 1 => ξ.toLinearMap) u 0 (v j)) * _
    rw [show (0 : Fin 3) = Fin.castAdd 2 (0 : Fin 1) from rfl, Fin.append_left]
    push_cast
    ring
  obtain ⟨u, rfl⟩ := (covariantExteriorBridge PoleModel 2).surjective b
  exact DFunLike.congr_fun h u

/-- Wedge of two one-slot covectors with the physical determinant normalization. -/
theorem wedge_oneForms_eq_physicalPrincipalWedge (ξ η : PoleModel →L[ℝ] ℝ) :
    ContinuousAlternatingMap.wedgeProduct
      (ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1) ξ)
      (ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1) η) (ContinuousLinearMap.mul ℝ ℝ) =
      physicalPrincipalWedge ξ.toLinearMap η.toLinearMap := by
  rw [← poleOneForm_bridge ξ, ← poleOneForm_bridge η, ← covariantExteriorBridge_wedge,
    poleWedge_ιMulti_append]
  apply ContinuousAlternatingMap.ext
  intro v
  rw [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two, physicalPrincipalWedge_apply]
  have h0 : (Fin.append (fun _ : Fin 1 => ξ.toLinearMap) (fun _ : Fin 1 => η.toLinearMap)) 0 =
      ξ.toLinearMap := by
    rw [show (0 : Fin 2) = Fin.castAdd 1 (0 : Fin 1) from rfl, Fin.append_left]
  have h1 : (Fin.append (fun _ : Fin 1 => ξ.toLinearMap) (fun _ : Fin 1 => η.toLinearMap)) 1 =
      η.toLinearMap := by
    rw [show (1 : Fin 2) = Fin.natAdd 1 (0 : Fin 1) from rfl, Fin.append_right]
  simp only [Matrix.of_apply, h0, h1, ContinuousLinearMap.coe_coe]
  ring

private theorem wedge_one_one_swap (ξ η : PoleModel →L[ℝ] ℝ) :
    physicalPrincipalWedge η.toLinearMap ξ.toLinearMap =
      -physicalPrincipalWedge ξ.toLinearMap η.toLinearMap := by
  apply ContinuousAlternatingMap.ext
  intro v
  rw [ContinuousAlternatingMap.neg_apply, physicalPrincipalWedge_apply, physicalPrincipalWedge_apply]
  ring

/-- Multiplication of an actual smooth form by a smooth scalar. -/
def markedTestFormMul (φ : C^∞⟮I, X; ℝ⟯) (b : DifferentialForm I X n) :
    DifferentialForm I X n :=
  ⟨fun x => φ x • b x, φ.contMDiff.smul_section b.contMDiff_toFun⟩

private theorem exteriorDerivative_markedTestFormMul (φ : C^∞⟮I, X; ℝ⟯)
    (b : DifferentialForm I X n) (x : X) :
    poleFormValue (markedTestFormMul φ b).exteriorDerivative x =
      φ x • poleFormValue b.exteriorDerivative x +
        covectorWedgeLinear (poleFormValue b x) (mfderiv I 𝓘(ℝ) φ x) := by
  let c := extChartAt I x
  let F := fun y : PoleModel => φ (c.symm y)
  let B := fun y : PoleModel => localForm b x (c.symm y)
  have hx : x ∈ c.source := mem_extChartAt_source x
  have hy : c x ∈ c.target := c.map_source hx
  have hφ : DifferentiableAt ℝ F (c x) := by
    have hφu : ContMDiffOn I 𝓘(ℝ) ∞ φ Set.univ := φ.contMDiff.contMDiffOn
    have hsm : ContMDiffOn 𝓘(ℝ, PoleModel) 𝓘(ℝ) ∞ F c.target :=
      hφu.comp (contMDiffOn_extChartAt_symm x) (mapsTo_univ _ _)
    exact ((contMDiffOn_iff_contDiffOn.mp hsm).contDiffAt
      ((isOpen_extChartAt_target x).mem_nhds hy)).differentiableAt (by simp)
  have hB : DifferentiableAt ℝ B (c x) :=
    ((localForm_contDiffOn b x).contDiffAt
      ((isOpen_extChartAt_target x).mem_nhds hy)).differentiableAt (by simp)
  have hf : fderiv ℝ F (c x) = mfderiv I 𝓘(ℝ) φ x := by
    rw [show fderiv ℝ F (c x) = _ from smoothScalar_fderiv_chart φ hx,
      chartLift_self x]
    exact ContinuousLinearMap.comp_id _
  have hv : F (c x) = φ x := congrArg φ (c.left_inv hx)
  have hb : B (c x) = poleFormValue b x := by
    change localForm b x (c.symm (c x)) = poleFormValue b x
    rw [c.left_inv hx, localForm_same]
  rw [← localForm_same ((markedTestFormMul φ b).exteriorDerivative) x,
    exteriorDerivative_chart _ hx, ← localForm_same (b.exteriorDerivative) x,
    exteriorDerivative_chart _ hx]
  have hmul : (fun y => localForm (markedTestFormMul φ b) x (c.symm y)) =
      fun y => F y • B y := by
    funext y
    apply ContinuousAlternatingMap.compContinuousLinearMap_smul
  rw [hmul]
  change extDeriv (fun y => F y • B y) (c x) = _
  unfold extDeriv
  rw [fderiv_fun_smul hφ hB, alternatizeUncurryFin_add, alternatizeUncurryFin_smul,
    hf, hv, hb, covectorWedgeLinear_apply]
  congr 1
  ext v
  rw [ContinuousAlternatingMap.alternatizeUncurryFin_apply, covectorWedge, uncurryFin_apply]

section Puncture

variable [T2Space X] {p : X} {C : SmoothPoleChart I X p}
  {g : SmoothRiemannianMetric I X} {ν : DifferentialForm I X (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "Y" => poleOpen p

/-- The linear map of the differentiating covector in the transpose on a scalar
and two-form column. The scalar derivative has the positive sign of the
transpose of negative divergence. The negative term is the signed Hodge map
applied to a rank-one exterior derivative. -/
def markedTransposePrincipal (x : Y) (k : ℝ) (b : PoleTwoForm) :
    (TangentSpace I x →L[ℝ] ℝ) →ₗ[ℝ] Form 1 :=
  k • oneFormEquiv.toLinearEquiv.toLinearMap +
    Real.sqrt 2 • ((signedThreeFormCovectorAt hₑ ((d.scale x.val).conformal (e.logFactor x)) x).comp
      (covectorWedgeLinear b).toLinearMap)

omit [I.Boundaryless] in
set_option maxRecDepth 1200 in
theorem markedTransposePrincipal_apply (x : Y) (k : ℝ) (b : PoleTwoForm)
    (ξ : TangentSpace I x →L[ℝ] ℝ) :
    markedTransposePrincipal d e x k b ξ =
      k • oneFormEquiv ξ + Real.sqrt 2 •
        signedThreeFormCovectorAt hₑ ((d.scale x.val).conformal (e.logFactor x)) x
          (ContinuousAlternatingMap.covectorWedge ξ b) := rfl

omit [I.Boundaryless] in
/-- The column action is the negative fibre transpose of the original primal
symbol. The pairing uses the physical cometric and the actual negative fibre. -/
theorem markedTransposePrincipal_pair (x : Y) (k : ℝ) (b : PoleTwoForm)
    (hb : (d.scale x.val).formStar b = -b) (ξ : TangentSpace I x →L[ℝ] ℝ)
    (V : TangentSpace I x) :
    let α := ((hₑ).inner x V).toLinearMap
    let σ := markedGaugePrincipalSymbol d e x ξ.toLinearMap α
    let t := (d.scale x.val).conformal (e.logFactor x)
    markedTransposePrincipal d e x k b ξ (fun _ => V) =
      -(k * σ.1 + t.formMetric (σ.2 : PoleTwoForm) b) := by
  let η : PoleModel →L[ℝ] ℝ := (hₑ).inner x V
  let t := (d.scale x.val).conformal (e.logFactor x)
  let σ := markedGaugePrincipalSymbol d e x ξ.toLinearMap η.toLinearMap
  have he : metricSharp hₑ x η.toLinearMap = V := by
    exact (metricFlatMap hₑ x).symm_apply_apply V
  have ht : t.formStar b = -b := by
    rw [show t = (d.scale x.val).conformal (e.logFactor x) from rfl,
      PoleFibreScale.conformal_formStar, hb]
  have ha := ContinuousAlternatingMap.wedge_mul_assoc (oneFormEquiv η) (oneFormEquiv ξ) b
  have hf : (Fin.finAssoc (m := 1) (n := 1) (p := 2)).symm = Equiv.refl (Fin 4) := by
    ext i
    rfl
  rw [hf, ContinuousAlternatingMap.domDomCongr_refl] at ha
  have hch : t.formMetric (σ.2 : PoleTwoForm) b =
      -Real.sqrt 2 * t.formWedge (physicalPrincipalWedge ξ.toLinearMap η.toLinearMap) b := by
    rw [show (σ.2 : PoleTwoForm) = t.normalizedNegativePart
        (physicalPrincipalWedge ξ.toLinearMap η.toLinearMap) from
      (t.physicalGaugePrincipalSymbol_rows ξ.toLinearMap η.toLinearMap).2]
    exact midpoint_normalized_pairing_eq_wedge _ _ _ ht
  change markedTransposePrincipal d e x k b ξ (fun _ => V) =
    -(k * σ.1 + t.formMetric (σ.2 : PoleTwoForm) b)
  rw [markedTransposePrincipal_apply, ContinuousAlternatingMap.add_apply,
    ContinuousAlternatingMap.smul_apply, ContinuousAlternatingMap.smul_apply,
    signedThreeFormCovectorAt_apply, covectorWedge_eq_wedgeProduct]
  change k * ξ V + Real.sqrt 2 * -poleVolumeCoefficientAt t
    (ContinuousAlternatingMap.wedgeProduct (oneFormEquiv η)
      (ContinuousAlternatingMap.wedgeProduct (oneFormEquiv ξ) b (ContinuousLinearMap.mul ℝ ℝ))
      (ContinuousLinearMap.mul ℝ ℝ)) = _
  rw [ha, wedge_oneForms_eq_physicalPrincipalWedge, wedge_one_one_swap (ξ : PoleModel →L[ℝ] ℝ) η,
    ← ContinuousAlternatingMap.wedge_productL_apply, map_neg, _root_.neg_apply,
    ContinuousAlternatingMap.wedge_productL_apply, map_neg, neg_neg,
    poleVolumeCoefficientAt_wedge_two_two, hch,
    show σ.1 = -ξ (metricSharp hₑ x η.toLinearMap) from
      (markedGaugePrincipalSymbol_rows d e x ξ.toLinearMap η.toLinearMap).1, he]
  ring

/-- Exact product rule for the actual compact transpose. The derivative of
the smooth negative column itself supplies the entire order-zero term. -/
theorem markedFullTranspose_testColumn_apply (φ : C^∞⟮I, Y; ℝ⟯)
    (k : ℝ) (b : DifferentialForm I Y 2) (v : poleGaugeTargetTests I d)
    (hcol : ∀ x : Y, (v.val.1 x, v.val.2 x) = (φ x * k, φ x • (b x : PoleTwoForm)))
    (x : Y) :
    poleFormValue (markedFullTranspose d e v).val x =
      φ x • (Real.sqrt 2 • poleFormValue (markedNegativeCodifferential d e b) x) +
        markedTransposePrincipal d e x k (b x) (mfderiv I 𝓘(ℝ) φ x) := by
  have hs : (v.val.1 : Y → ℝ) = fun y => φ y * k := funext fun y => congrArg Prod.fst (hcol y)
  have hb : v.val.2 = markedTestFormMul φ b := by
    apply ContMDiffSection.ext
    intro y
    exact congrArg Prod.snd (hcol y)
  have hφ : MDifferentiableAt I 𝓘(ℝ) φ x := φ.contMDiff.mdifferentiable (by simp) x
  have hk : MDifferentiableAt I 𝓘(ℝ) (fun _ : Y => k) x := mdifferentiableAt_const
  have hm (f : Y → ℝ) : mvfderiv I f x =
      (show TangentSpace I x →L[ℝ] ℝ from mfderiv I 𝓘(ℝ) f x) :=
    ContinuousLinearMap.ext (mvfderiv_real_eq_mfderiv I f x)
  have hd := mvfderiv_fun_mul hφ hk
  rw [hm, hm, hm, mfderiv_const, smul_zero, zero_add] at hd
  have hds : oneFormEquiv (mfderiv I 𝓘(ℝ) (fun y : Y => φ y * k) x) =
      k • oneFormEquiv (mfderiv I 𝓘(ℝ) φ x) := by
    rw [← map_smul]
    exact congrArg oneFormEquiv hd
  rw [markedFullTranspose_apply, mfderiv_congr hs]
  change oneFormEquiv (mfderiv I 𝓘(ℝ) (fun y : Y => φ y * k) x) + _ = _
  rw [hds, hb,
    markedNegativeCodifferential_apply, exteriorDerivative_markedTestFormMul,
    map_add, map_smul, markedNegativeCodifferential_apply,
    markedTransposePrincipal_apply, covectorWedgeLinear_apply]
  module

/-- Pull an ordinary Euclidean coordinate covector back along the chart. -/
def markedChartCoordinateCovector (q x : Y) (j : Fin (Module.finrank ℝ PoleModel)) :
    TangentSpace I x →L[ℝ] ℝ :=
  (((EuclideanSpace.basisFun (Fin (Module.finrank ℝ PoleModel)) ℝ).toBasis.coord j).toContinuousLinearMap.comp
    (toEuclidean (E := PoleModel)).toContinuousLinearMap).comp
      ((trivializationAt PoleModel (TangentSpace I (M := Y)) q).continuousLinearMapAt ℝ x)

/-- The first-order coefficient for a Euclidean gradient component, as a
one-form in the physical fibre. -/
def markedTransposeChartCoefficient (q x : Y) (k : ℝ) (b : PoleTwoForm)
    (j : Fin (Module.finrank ℝ PoleModel)) : Form 1 :=
  markedTransposePrincipal d e x k b (markedChartCoordinateCovector q x j)

private theorem euclCovector_sum (ξ : Eucl →L[ℝ] ℝ) :
    ξ = ∑ j : Fin (Module.finrank ℝ PoleModel),
      ξ (EuclideanSpace.basisFun _ ℝ j) •
        ((EuclideanSpace.basisFun _ ℝ).toBasis.coord j).toContinuousLinearMap := by
  let b := (EuclideanSpace.basisFun (Fin (Module.finrank ℝ PoleModel)) ℝ).toBasis
  apply ContinuousLinearMap.ext
  intro u
  change ξ u = (∑ j, ξ (b j) • (b.coord j).toContinuousLinearMap) u
  conv_lhs => rw [← b.sum_repr u]
  simp only [_root_.map_sum, map_smul, _root_.sum_apply, _root_.smul_apply,
    LinearMap.coe_toContinuousLinearMap', Basis.coord_apply, smul_eq_mul, mul_comm]

/-- The actual compact transpose in an ordinary chart has exactly one
zeroth-order coefficient and four Euclidean differential coefficients. -/
theorem markedFullTranspose_testColumn_chart_apply (φ : C^∞⟮I, Y; ℝ⟯)
    (k : ℝ) (b : DifferentialForm I Y 2) (v : poleGaugeTargetTests I d)
    (hcol : ∀ x : Y, (v.val.1 x, v.val.2 x) = (φ x * k, φ x • (b x : PoleTwoForm)))
    {q x : Y} (hx : x ∈ (extChartAt I q).source) (ψ : Eucl → ℝ)
    (hφ : (φ : Y → ℝ) = chartTestPullback (I := I) q ψ)
    (hψ : DifferentiableAt ℝ ψ (toEuclidean (E := PoleModel) (extChartAt I q x))) :
    poleFormValue (markedFullTranspose d e v).val x =
      ψ (toEuclidean (E := PoleModel) (extChartAt I q x)) •
        (Real.sqrt 2 • poleFormValue (markedNegativeCodifferential d e b) x) +
      ∑ j : Fin (Module.finrank ℝ PoleModel),
        (fderiv ℝ ψ (toEuclidean (E := PoleModel) (extChartAt I q x))
          (EuclideanSpace.basisFun _ ℝ j)) •
        markedTransposeChartCoefficient d e q x k (b x) j := by
  have hv : φ x = ψ (toEuclidean (E := PoleModel) (extChartAt I q x)) :=
    (congrFun hφ x).trans (chartTestPullback_apply_of_mem q ψ
      (by simpa only [extChartAt_source] using hx))
  rw [markedFullTranspose_testColumn_apply d e φ k b v hcol, hv,
    smoothScalar_chartTestPullback_mfderiv φ hx ψ hφ hψ]
  congr 1
  let ξ := fderiv ℝ ψ (toEuclidean (E := PoleModel) (extChartAt I q x))
  let T := (toEuclidean (E := PoleModel)).toContinuousLinearMap
  let E := (trivializationAt PoleModel (TangentSpace I (M := Y)) q).continuousLinearMapAt ℝ x
  change markedTransposePrincipal d e x k (b x) ((ξ.comp T).comp E) = _
  have he : ((ξ.comp T).comp E) =
      ∑ j : Fin (Module.finrank ℝ PoleModel),
        ξ (EuclideanSpace.basisFun _ ℝ j) • markedChartCoordinateCovector q x j := by
    conv_lhs => rw [euclCovector_sum ξ]
    apply ContinuousLinearMap.ext
    intro u
    simp only [markedChartCoordinateCovector, ContinuousLinearMap.comp_apply,
      _root_.sum_apply, _root_.smul_apply, T, E]
  rw [he, _root_.map_sum]
  exact Finset.sum_congr rfl fun j _ => map_smul _ _ _

end Puncture

end SmoothPoincare.MasterTwo
