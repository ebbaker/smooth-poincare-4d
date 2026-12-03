import SmoothPoincare

/-! Fixed-structure and change-of-basis controls for Edward B. Baker III, 3 December 2026. -/

noncomputable section

open ContinuousAlternatingMap Module
open SmoothPoincare.MasterTwo SmoothPoincare.QAF

namespace SmoothPoincare.QAF.IntrinsicCutoffReplay

private abbrev b := weightedCartesianTangentBasis

def replayJ : PoleModel →L[ℝ] PoleModel :=
  (b.constr ℝ ![b 1, -b 0, b 3, -b 2]).toContinuousLinearMap

theorem replayJ_apply (i : Fin 4) : replayJ (b i) = ![b 1, -b 0, b 3, -b 2] i := by
  change (b.constr ℝ _) (b i) = _
  rw [Basis.constr_basis]

theorem replayJ_sq (v : PoleModel) : replayJ (replayJ v) = -v := by
  have h : replayJ.toLinearMap.comp replayJ.toLinearMap = -LinearMap.id := by
    apply b.ext
    intro i
    change replayJ (replayJ (b i)) = -(b i)
    have j0 : replayJ (b 0) = b 1 := replayJ_apply 0
    have j1 : replayJ (b 1) = -b 0 := replayJ_apply 1
    have j2 : replayJ (b 2) = b 3 := replayJ_apply 2
    have j3 : replayJ (b 3) = -b 2 := replayJ_apply 3
    fin_cases i
    · exact (congrArg replayJ j0).trans j1
    · exact (congrArg replayJ j1).trans ((map_neg replayJ _).trans (congrArg Neg.neg j0))
    · exact (congrArg replayJ j2).trans j3
    · exact (congrArg replayJ j3).trans ((map_neg replayJ _).trans (congrArg Neg.neg j2))
  exact DFunLike.congr_fun h v

open scoped RealInnerProductSpace

theorem replay_metric (i j : Fin 4) : tameMetric replayJ (b i) (b j) = if i = j then 1 else 0 := by
  rw [tameMetric_eq, replayJ_apply, replayJ_apply]
  fin_cases i <;> fin_cases j <;> norm_num [EuclideanSpace.inner_single_left, PiLp.single_apply]

theorem replay_det : b.det (fun i => (2 : ℝ) • b i) = 16 := by
  have hm : b.toMatrix (fun i => (2 : ℝ) • b i) = (2 : ℝ) • b.toMatrix b := by
    ext i j
    simp only [Basis.toMatrix_apply, Matrix.smul_apply, map_smul, Finsupp.smul_apply]
  rw [Basis.det_apply, hm, Matrix.det_smul, ← Basis.det_apply, Basis.det_self]
  norm_num

/-- Double all four coordinates. Even in a flat metric the resulting volume is 16. -/
example : tameMetricVolumeDensity replayJ (fun i => (2 : ℝ) • b i) = 16 := by
  rw [tameMetricVolumeDensity_eq_det replayJ b replay_metric _ (by rw [replay_det]; norm_num),
    replay_det]

/-- The flat unhalved square is twice the metric volume in these rescaled coordinates. -/
example : (hopfSigma ∧[ℝ] hopfSigma) (fun i => (2 : ℝ) • b i) = 32 := by
  have hflat : (hopfSigma ∧[ℝ] hopfSigma) b = 2 := orientedSquare_hopfSigma
  rw [tame_wedge_square_change_basis _ b, hflat, replay_det]
  norm_num

def replayAnti (p q : ℝ) : PoleTwoForm :=
  flatCoordinateFormEquiv.symm ![0, p, q, q, -p, 0]

theorem replayAnti_coeff (p q : ℝ) (i : Fin 6) :
    replayAnti p q (b ∘ increasingPair i) = ![0, p, q, q, -p, 0] i := by
  have h := congrFun (flatCoordinateFormEquiv.apply_symm_apply ![0, p, q, q, -p, 0]) i
  fin_cases i <;> exact h

/-- The pure anti-invariant coefficient contributes with positive sign and scales by 16. -/
example (p q : ℝ) :
    let B := tameAntiInvariantPart replayJ (replayAnti p q)
    (B ∧[ℝ] B) (fun i => (2 : ℝ) • b i) = 32 * (p ^ 2 + q ^ 2) := by
  dsimp only
  let F := replayAnti p q
  let B := tameAntiInvariantPart replayJ F
  change (B ∧[ℝ] B) (fun i => (2 : ℝ) • b i) = _
  have pair (i j : Fin 4) : (fun k => b (![i,j] k)) = ![b i,b j] := by
    funext k
    fin_cases k <;> rfl
  have h02 : F ![b 0, b 2] = p := by
    rw [← pair 0 2]
    exact replayAnti_coeff p q 1
  have h03 : F ![b 0, b 3] = q := by
    rw [← pair 0 3]
    exact replayAnti_coeff p q 2
  have h12 : F ![b 1, b 2] = q := by
    rw [← pair 1 2]
    exact replayAnti_coeff p q 3
  have h13 : F ![b 1, b 3] = -p := by
    rw [← pair 1 3]
    exact replayAnti_coeff p q 4
  have h1 : replayJ (b 0) = b 1 := replayJ_apply 0
  have h3 : replayJ (b 2) = b 3 := replayJ_apply 2
  have h32 : replayJ (b 3) = -b 2 := replayJ_apply 3
  have hB02 : B ![b 0, b 2] = p := by
    rw [tameAntiInvariantPart_apply, h1, h3, h02, h13]
    ring
  have hB03 : B ![b 0, b 3] = q := by
    have h : F ![b 1, -b 2] = -q := by
      change (F.curryLeft (b 1)).curryLeft (-b 2) ![] = _
      rw [map_neg, ContinuousAlternatingMap.neg_apply]
      exact congrArg Neg.neg h12
    rw [tameAntiInvariantPart_apply, h1, h32, h03, h]
    ring
  rw [tame_wedge_square_change_basis _ b, replay_det,
    tameAntiInvariantPart_wedge_square replayJ F b replayJ_sq h1 h3, hB02, hB03]
  ring


private def dual (i : Fin 4) : PoleModel →L[ℝ] ℝ := (b.coord i).toContinuousLinearMap

private theorem dual_basis (i j : Fin 4) : dual i (b j) = if i = j then 1 else 0 := by
  change b.repr (b j) i = _
  rw [Basis.repr_self_apply]
  by_cases h : i = j <;> simp [h, eq_comm]

/-- The flat positive test distinguishes the sign choice in dᶜ. -/
example : let K := tameRadialCutoffForm replayJ (dual 0)
    (hopfSigma ∧[ℝ] K) b = 1 ∧ (hopfSigma ∧[ℝ] (-K)) b = -1 := by
  dsimp only
  have h1 : replayJ (b 0) = b 1 := replayJ_apply 0
  have h3 : replayJ (b 2) = b 3 := replayJ_apply 2
  have hw : tameRadialCutoffVector (dual 0) b = -b 2 := by
    unfold tameRadialCutoffVector
    rw [dual_basis, dual_basis, dual_basis, dual_basis]
    norm_num
  have h : (hopfSigma ∧[ℝ] tameRadialCutoffForm replayJ (dual 0)) b = 1 := by
    rw [tameRadialCutoff_wedge_eq_complexLine replayJ replayJ_sq _ _ b h1 h3, hw, map_neg, h3,
      hopfSigma_apply]
    norm_num [b, weightedCartesianTangentBasis, PiLp.single_apply]
  refine ⟨h, ?_⟩
  simp only [← wedge_productL_apply, map_neg, ContinuousAlternatingMap.neg_apply] at *
  linarith

/-- Add a rank-one semipositive Hermitian form not diagonal in the Cartesian frame.
The off-diagonal product subtracts two from the diagonal-only square eight. -/
example : let α := dual 0 + dual 2
    let F := hopfSigma + tameRadialCutoffForm replayJ α
    (F ∧[ℝ] F) b = 6 := by
  dsimp only
  rw [enclosingFrame_wedge_square]
  simp only [enclosingFramePfaffian, ContinuousAlternatingMap.add_apply,
    tameRadialCutoffForm_apply, hopfSigma_apply, _root_.add_apply, replayJ_apply]
  norm_num [dual_basis, b, weightedCartesianTangentBasis, dual,
    Basis.coord_apply, PiLp.single_apply]


open DifferentialGeometry MeasureTheory Metric Set
open scoped ContDiff Topology

/-- A different positive-square repair at each original sphere suffices for
the weak current identity for the one original punctured primitive. -/
example {A : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ}
    {J : PoleModel → PoleModel →L[ℝ] PoleModel} {U V : Set PoleModel} {R : ℝ}
    (hU : IsOpen U) (hV : IsOpen V) (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J V)
    (hd : {x : PoleModel | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hj : closedBall 0 R ⊆ V)
    (hj2 : ∀ x ∈ closedBall (0 : PoleModel) R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ closedBall (0 : PoleModel) R, HasPositivePairedBasis (J x))
    (horth : ∀ u v, ⟪J 0 u, J 0 v⟫ = ⟪u,v⟫)
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (repairs : ∀ r, 0 < r → r < R →
      ∃ (P : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ) (W : Set PoleModel),
        IsOpen W ∧ closedBall 0 r ⊆ W ∧ ContDiffOn ℝ ∞ P W ∧
          (∀ x ∈ sphere 0 r, P =ᶠ[𝓝 x] A) ∧
          (∀ x ∈ ball 0 r, 0 < cartesianCurvatureSquareDensity P x))
    (α : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ) (hα : ContDiff ℝ ∞ α)
    (hc : HasCompactSupport α) (hs : tsupport α ⊆ ball 0 R) :
    (∫ x in ball 0 R, ((extDeriv A x) ∧[ℝ] (extDeriv α x)) b) = 0 := by
  have nn (x : PoleModel) (hx : 0 < ‖x‖) (hR' : ‖x‖ ≤ R) :
      0 ≤ cartesianCurvatureSquareDensity A x := by
    have hk := mem_closedBall_zero_iff.mpr hR'
    obtain ⟨c, h1, h3, hc⟩ := hpos x hk
    exact (tame_wedge_square_pos_and_antiInvariant_bound _ _ c (hj2 x hk) h1 h3
      (ht x hx hR') b hc).1.le
  have mass := roundShell_finiteVolume_of_relativeRepairs hU hR hd hA nn repairs
  have result := finiteVolume_tameCoefficientExtension hU hV hR hA hJ hd hj hj2 hpos horth
    (fun x hx => ht x hx.1 hx.2.le) mass
  exact (result.2.2 (extDeriv A) (fun _ _ => rfl)).2 α hα hc hs

end SmoothPoincare.QAF.IntrinsicCutoffReplay
