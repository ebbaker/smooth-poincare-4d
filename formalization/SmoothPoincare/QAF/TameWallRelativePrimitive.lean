import SmoothPoincare.MasterTwo.CompactHodgeChartDescent
import SmoothPoincare.MasterTwo.LocalTwoFormPrimitive
import SmoothPoincare.QAF.CollarGauge

/-! # Compact relative primitives on the Cartesian four-ball

Prepared for Edward B. Baker III on 3 December 2026 with OpenAI Codex assistance.
The construction uses a radial primitive, the real gauge on a simply connected
annular collar, and a smooth cutoff inside that collar.
-/

noncomputable section

open Bundle DifferentialGeometry Filter Manifold Metric Set SmoothPoincare.MasterTwo
  TopologicalSpace
open scoped Bundle ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "Alt" k => PoleModel [⋀^Fin k]→L[ℝ] ℝ

set_option backward.isDefEq.respectTransparency false

private theorem relative_model_trivialization (k : ℕ) (x y : PoleModel) (a : Alt k) :
    (trivializationAt (Alt k) (Bundle.continuousAlternatingMap ℝ (Fin k) PoleModel
      (TangentSpace 𝓘₄) ℝ (Bundle.Trivial PoleModel ℝ)) x ⟨y, a⟩).2 = a := by
  rw [continuousAlternatingMap_trivializationAt_apply, TangentBundle.symmL_model_space]
  ext v
  rfl

private def relativeModelCoeff {k : ℕ} (A : DifferentialForm 𝓘₄ PoleModel k)
    (x : PoleModel) : Alt k := A x

private theorem relative_model_coefficients {k : ℕ} (A : DifferentialForm 𝓘₄ PoleModel k) :
    ContDiff ℝ ∞ (relativeModelCoeff A) ∧
      ∀ x, extDeriv (relativeModelCoeff A) x = relativeModelCoeff A.exteriorDerivative x := by
  constructor
  · have h := DifferentialForm.localRep_contDiffOn A (0 : PoleModel)
    simp only [relative_model_trivialization, extChartAt_model_space_eq_id,
      PartialEquiv.refl_target, contDiffOn_univ] at h
    exact h
  · intro x
    have h := DifferentialForm.exteriorDerivative_localRepresentation A
      (mem_extChartAt_source (I := 𝓘₄) x) BoundarylessManifold.isInteriorPoint
    simp only [relative_model_trivialization, extChartAt_model_space_eq_id,
      PartialEquiv.refl_coe, id_eq] at h
    exact h.symm

private def relativeTopCoeff {k : ℕ} (A : DifferentialForm 𝓘₄ (⊤ : Opens PoleModel) k)
    (x : PoleModel) : Alt k := A ⟨x, trivial⟩

private theorem relative_top_coefficients {k : ℕ}
    (A : DifferentialForm 𝓘₄ (⊤ : Opens PoleModel) k) :
    ContDiff ℝ ∞ (relativeTopCoeff A) ∧
      ∀ x, extDeriv (relativeTopCoeff A) x = relativeTopCoeff A.exteriorDerivative x := by
  let f (x : PoleModel) : (⊤ : Opens PoleModel) := ⟨x, trivial⟩
  have hf : ContMDiff 𝓘₄ 𝓘₄ ∞ f :=
    (ContMDiff.subtypeVal_comp_iff (⊤ : Opens PoleModel) f).mp contMDiff_id
  have hfd (x : PoleModel) : mfderiv 𝓘₄ 𝓘₄ f x = ContinuousLinearMap.id ℝ PoleModel := by
    have h := mfderiv_comp (I := 𝓘₄) (I' := 𝓘₄) (I'' := 𝓘₄) x
      ((contMDiff_subtype_val (I := 𝓘₄) (U := (⊤ : Opens PoleModel)) (n := ∞)).mdifferentiableAt
        (by simp)) (hf.mdifferentiableAt (by simp))
    change mfderiv 𝓘₄ 𝓘₄ id x =
      (mfderiv 𝓘₄ 𝓘₄ (Subtype.val : (⊤ : Opens PoleModel) → PoleModel) (f x)).comp
        (mfderiv 𝓘₄ 𝓘₄ f x) at h
    rw [mfderiv_id, mfderiv_subtype_val] at h
    ext v
    exact (DFunLike.congr_fun h v).symm
  have hpull {n : ℕ} (C : DifferentialForm 𝓘₄ (⊤ : Opens PoleModel) n) :
      relativeModelCoeff (DifferentialForm.pullback f hf C) = relativeTopCoeff C := by
    funext x
    unfold relativeModelCoeff relativeTopCoeff
    rw [DifferentialForm.pullback_apply, hfd]
    ext v
    rfl
  obtain ⟨hs, hd⟩ := relative_model_coefficients (DifferentialForm.pullback f hf A)
  rw [← DifferentialForm.exteriorDerivative_pullback, hpull, hpull] at hd
  exact ⟨hpull A ▸ hs, hd⟩

/-- A smooth closed Cartesian two-form that vanishes outside the smaller ball
has a smooth primitive with topological support inside the larger ball. -/
theorem exists_compactlySupported_twoFormPrimitive_of_eq_zero {b R : ℝ}
    (hb : 0 < b) (hbR : b < R) (D : PoleModel → PoleTwoForm) (hD : ContDiff ℝ ∞ D)
    (hclosed : ∀ x, extDeriv D x = 0)
    (hzero : ∀ x, b ≤ ‖x‖ → D x = 0) :
    ∃ β : PoleModel → Alt 1, ContDiff ℝ ∞ β ∧
      tsupport β ⊆ ball 0 R ∧ extDeriv β = D := by
  let s := (b + R) / 2
  let a := (R - b) / 4
  have ha : 0 < a := by dsimp [a]; linarith
  have has : a < s := by dsimp [a, s]; linarith
  have hba : b < s - a := by dsimp [a, s]; linarith
  have hr : s + a / 4 < R := by dsimp [a, s]; linarith
  obtain ⟨hRadial, hdRadial⟩ := radialTwoFormPrimitive_spec isOpen_univ (starConvex_univ (0 : PoleModel))
    D hD.contDiffOn (fun x _ => hclosed x)
  let raw := radialTwoFormPrimitive D
  have hRadial₀ : ContDiff ℝ ∞ raw := contDiffOn_univ.mp hRadial
  let A₀ := compactHodgeEuclideanForm raw hRadial₀
  let A := restrictSmoothForm (⊤ : Opens PoleModel) A₀
  have hcurv (x : (⊤ : Opens PoleModel)) :
      relativeTopCoeff A.exteriorDerivative x.val = D x.val := by
    unfold relativeTopCoeff A restrictSmoothForm
    rw [← DifferentialForm.exteriorDerivative_pullback, DifferentialForm.pullback_apply,
      mfderiv_subtype_val]
    change (relativeModelCoeff A₀.exteriorDerivative x.val).compContinuousLinearMap
      (ContinuousLinearMap.id ℝ PoleModel) = _
    have hd : relativeModelCoeff A₀.exteriorDerivative x.val = D x.val :=
      (compactHodgeEuclideanForm_exteriorDerivative raw hRadial₀ x.val).trans
        (hdRadial (mem_univ x.val))
    rw [hd]
    ext v
    rfl
  obtain ⟨P, hP, _, hPzero⟩ := exists_twoSidedCollarGaugeReplacement ha has
    (U := ⊤) (V := ⊤) le_top le_top A 0 (by
      intro x
      change relativeTopCoeff A.exteriorDerivative x.val =
        relativeTopCoeff ((0 : DifferentialForm 𝓘₄ (⊤ : Opens PoleModel) 1).exteriorDerivative) x.val
      rw [hcurv ⟨x.val, trivial⟩, hzero _ (hba.trans x.property.1).le]
      change 0 = relativeTopCoeff (DifferentialForm.exteriorDerivativeLinearMap (IM := 𝓘₄) 1 0) x.val
      rw [map_zero]
      rfl)
  let p := relativeTopCoeff P
  obtain ⟨hp, hdp⟩ := relative_top_coefficients P
  have hcurvp (x : PoleModel) : extDeriv p x = D x := by
    rw [hdp x, hP]
    exact hcurv ⟨x, trivial⟩
  have hpzero (x : PoleModel) (hx : x ∈ collarOpen s (a / 2)) : p x = 0 := by
    have hx' := collarOpen_mono s (show a / 2 ≤ a by linarith) hx
    exact hPzero ⟨x, hx'⟩ hx
  obtain ⟨χ, hχ, _, hsupp, hone⟩ :=
    exists_contDiff_support_eq_eq_one_iff (n := ⊤)
      (show IsOpen (ball (0 : PoleModel) (s + a / 4)) from isOpen_ball)
      isClosed_closedBall (closedBall_subset_ball (show s < s + a / 4 by linarith))
  let β (x : PoleModel) := χ x • p x
  have hχsupp : tsupport χ ⊆ closedBall 0 (s + a / 4) := by
    change closure (Function.support χ) ⊆ _
    rw [hsupp]
    exact closure_minimal ball_subset_closedBall isClosed_closedBall
  refine ⟨β, hχ.smul hp, (tsupport_smul_subset_left χ p).trans
    (hχsupp.trans (closedBall_subset_ball hr)), ?_⟩
  funext x
  by_cases hxs : ‖x‖ < s
  · have he : β =ᶠ[𝓝 x] p := by
      filter_upwards [isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr hxs)] with y hy
      change χ y • p y = p y
      rw [(hone y).mp (ball_subset_closedBall hy), one_smul]
    exact he.extDeriv_eq.trans (hcurvp x)
  · have hDx : D x = 0 := hzero x (by linarith)
    have he : β =ᶠ[𝓝 x] (0 : PoleModel → Alt 1) := by
      by_cases hxρ : ‖x‖ ≤ s + a / 4
      · have hxband : x ∈ collarOpen s (a / 2) := ⟨by linarith, by linarith⟩
        filter_upwards [(collarOpen s (a / 2)).isOpen.mem_nhds hxband] with y hy
        change χ y • p y = 0
        rw [hpzero y hy, smul_zero]
      · filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds (lt_of_not_ge hxρ)]
          with y hy
        have hy' : y ∉ Function.support χ := by
          rw [hsupp, mem_ball_zero_iff]
          exact not_lt_of_ge hy.le
        change χ y • p y = 0
        rw [Function.notMem_support.mp hy', zero_smul]
    rw [he.extDeriv_eq, hDx]
    ext v
    simp [extDeriv, ContinuousAlternatingMap.alternatizeUncurryFin_apply]

/-- Support inside the smaller ball implies the compact relative primitive conclusion. -/
theorem exists_compactlySupported_twoFormPrimitive {b R : ℝ} (hb : 0 < b) (hbR : b < R)
    (D : PoleModel → PoleTwoForm) (hD : ContDiff ℝ ∞ D)
    (hclosed : ∀ x, extDeriv D x = 0) (hsupp : tsupport D ⊆ ball 0 b) :
    ∃ β : PoleModel → Alt 1, ContDiff ℝ ∞ β ∧
      tsupport β ⊆ ball 0 R ∧ extDeriv β = D :=
  exists_compactlySupported_twoFormPrimitive_of_eq_zero hb hbR D hD hclosed fun _x hx =>
    Function.notMem_support.mp fun h =>
      (not_lt_of_ge hx) (mem_ball_zero_iff.mp (hsupp (subset_closure h)))

/-- Add a smooth, closed curvature defect to a locally smooth primitive. The
correction is compactly supported inside the larger ball and the original
primitive is retained on the open complement of that support. -/
theorem exists_primitive_add_compactCurvatureDefect_on {b R : ℝ}
    (hb : 0 < b) (hbR : b < R) (A : PoleModel → Alt 1) {U : Set PoleModel}
    (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U) (D : PoleModel → PoleTwoForm)
    (hD : ContDiff ℝ ∞ D) (hclosed : ∀ x, extDeriv D x = 0)
    (hzero : ∀ x, b ≤ ‖x‖ → D x = 0) :
    ∃ β : PoleModel → Alt 1, ContDiff ℝ ∞ β ∧ HasCompactSupport β ∧ tsupport β ⊆ ball 0 R ∧
      ContDiffOn ℝ ∞ (A + β) U ∧ EqOn (extDeriv (A + β)) (extDeriv A + D) U ∧
      EqOn (A + β) A (tsupport β)ᶜ := by
  obtain ⟨β, hβ, hsupp, hd⟩ :=
    exists_compactlySupported_twoFormPrimitive_of_eq_zero hb hbR D hD hclosed hzero
  have hcompact : HasCompactSupport β :=
    (isCompact_closedBall (0 : PoleModel) R).of_isClosed_subset (isClosed_tsupport _)
      (hsupp.trans ball_subset_closedBall)
  refine ⟨β, hβ, hcompact, hsupp, hA.add hβ.contDiffOn, ?_, ?_⟩
  · intro x hx
    rw [extDeriv_add ((hA.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp))
      (hβ.differentiable (by simp) x), hd]
    rfl
  · intro x hx
    have hβx : β x = 0 := Function.notMem_support.mp fun h => hx (subset_closure h)
    change A x + β x = A x
    rw [hβx, add_zero]

/-- The whole-chart version of the relative curvature correction. -/
theorem exists_primitive_add_compactCurvatureDefect {b R : ℝ}
    (hb : 0 < b) (hbR : b < R) (A : PoleModel → Alt 1) (hA : ContDiff ℝ ∞ A)
    (D : PoleModel → PoleTwoForm) (hD : ContDiff ℝ ∞ D)
    (hclosed : ∀ x, extDeriv D x = 0) (hzero : ∀ x, b ≤ ‖x‖ → D x = 0) :
    ∃ β : PoleModel → Alt 1, ContDiff ℝ ∞ β ∧ tsupport β ⊆ ball 0 R ∧
      ContDiff ℝ ∞ (A + β) ∧ extDeriv (A + β) = extDeriv A + D ∧
      EqOn (A + β) A (tsupport β)ᶜ := by
  obtain ⟨β, hβ, _, hsupp, hAβ, hd, heq⟩ :=
    exists_primitive_add_compactCurvatureDefect_on hb hbR A isOpen_univ hA.contDiffOn
      D hD hclosed hzero
  exact ⟨β, hβ, hsupp, contDiffOn_univ.mp hAβ, funext fun x => hd (mem_univ x), heq⟩

end SmoothPoincare.QAF
