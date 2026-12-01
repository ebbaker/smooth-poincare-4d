import SmoothPoincare.MasterTwo.AnnularCutoffNorm

/-! # Local first-jet estimate for the signed frozen cylinder rows

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 726be8d23549b549f8fafc3fc5456986183eab08, M2F-01 E03. Bounded
execution configured GPT-6.2 Sol/ultra. Independent serving telemetry unavailable.
-/

noncomputable section

open MeasureTheory Set Matrix
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo

private abbrev Col := Fin 4 → ℝ

private def cutoffCovector (χ : PoleModel → ℝ) (x : PoleModel) : Col :=
  fun j => fderiv ℝ χ x (EuclideanSpace.single j 1)

/-- The commutator is the actual signed flat symbol on the cutoff covector. -/
theorem frozenFlat_leibniz (χ : PoleModel → ℝ) (u : AnnularColumn) (x : PoleModel)
    (hχ : DifferentiableAt ℝ χ x) (hu : DifferentiableAt ℝ u x) :
    flatWeightedD0 (annularCut χ u) x =
      (χ x) • flatWeightedD0 u x +
        (flatWeightedSymbol (fun j => fderiv ℝ χ x (EuclideanSpace.single j 1))).mulVec (u x) := by
  have hder : fderiv ℝ (annularCut χ u) x =
      χ x • fderiv ℝ u x + (fderiv ℝ χ x).smulRight (u x) :=
    (hχ.hasFDerivAt.smul hu.hasFDerivAt).fderiv
  have hsymbol : ∑ j : Fin 4, cutoffCovector χ x j • Pi.single j 1 =
      cutoffCovector χ x := by
    ext i
    simp [Pi.single_apply, Pi.smul_apply, smul_eq_mul]
  change flatWeightedD0 (annularCut χ u) x = (χ x) • flatWeightedD0 u x +
    (flatWeightedSymbol (cutoffCovector χ x)).mulVec (u x)
  rw [flatWeightedD0, flatWeightedD0, hder, ← hsymbol, map_sum, sum_mulVec,
    Finset.smul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  simp [ContinuousLinearMap.smulRight_apply, Matrix.mulVec_add, Matrix.mulVec_smul,
    Matrix.smul_mulVec, cutoffCovector, add_comm]

private theorem flatRows_smooth {u : AnnularColumn} (hu : ContDiff ℝ ∞ u) :
    ContDiff ℝ ∞ (flatWeightedD0 u) := by
  unfold flatWeightedD0
  apply ContDiff.sum
  intro j _
  exact (flatWeightedSymbol (Pi.single j 1)).mulVecLin.toContinuousLinearMap.contDiff.comp
    ((hu.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const)

private theorem flatRows_support {u : AnnularColumn} :
    tsupport (flatWeightedD0 u) ⊆ tsupport u := by
  apply closure_minimal _ (isClosed_tsupport _)
  intro x hx
  by_contra h
  exact hx (by simp [flatWeightedD0, fderiv_of_notMem_tsupport ℝ h])

private theorem column_abs_le (a : Col) (i : Fin 4) :
    |a i| ≤ Real.sqrt (cartesianEnergy a) := by
  apply (Real.le_sqrt (abs_nonneg _) (Finset.sum_nonneg fun _ _ => sq_nonneg _)).2
  rw [sq_abs]
  exact Finset.single_le_sum (fun j _ => sq_nonneg (a j)) (Finset.mem_univ i)

private theorem symbol_energy (ξ a : Col) :
    cartesianEnergy ((flatWeightedSymbol ξ).mulVec a) =
      cartesianEnergy ξ * cartesianEnergy a := by
  simp [cartesianEnergy, flatWeightedSymbol_mulVec, Fin.sum_univ_four]
  ring

/-- A first-jet estimate on the fixed Cartesian annuli for the normalized
cylinder equation. The norm of the cut column contains its full first jet. -/
theorem frozenCylinderFirstJet (u f : AnnularColumn)
    (hu : ContDiff ℝ ∞ u) (hf : ∀ x ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ f x)
    (heq : ∀ x ∈ rescaledAnnulus, ‖x‖ • flatWeightedD0 u x = f x)
    (B D : ℝ) (hB : 0 ≤ B) (hD : 0 ≤ D)
    (hχ : ∀ x, |markedAnnularCutoffs 2 x| ≤ B)
    (hder : ∀ x, cartesianEnergy (fun j =>
      fderiv ℝ (markedAnnularCutoffs 2) x (EuclideanSpace.single j 1)) ≤ D ^ 2) :
    annularSobolevNorm 1 univ (annularCut (markedAnnularCutoffs 2) u) ≤
      (4 * B) * annularSobolevNorm 0 rescaledAnnulus f +
        (2 * D + 2 * B) * annularSobolevNorm 0 rescaledAnnulus u := by
  let χ := markedAnnularCutoffs 2
  let w := annularCut χ u
  let v := annularCut χ (flatWeightedD0 u)
  let t := flatWeightedD0 w - v
  have hsχ := markedAnnularCutoffs_spec.1 2
  have hχsub := markedAnnularCutoffs_spec.2.2.1 2
  have ⟨hws, hwc⟩ := fixedAnnularCut_smooth_compact 2 u (fun _ _ => hu.contDiffAt)
  have ⟨hvs, hvc⟩ := fixedAnnularCut_smooth_compact 2 (flatWeightedD0 u)
    (fun _ _ => (flatRows_smooth hu).contDiffAt)
  have hcutSub (a : AnnularColumn) : tsupport (annularCut χ a) ⊆ tsupport χ := by
    apply closure_mono
    intro x hx
    by_contra h
    exact hx (by funext i; simp [annularCut, Function.notMem_support.mp h])
  have htw : ContDiff ℝ ∞ t := (flatRows_smooth hws).sub hvs
  have htcomp : HasCompactSupport (flatWeightedD0 w) :=
    hwc.mono' ((subset_tsupport _).trans flatRows_support)
  have htc : HasCompactSupport t := htcomp.sub hvc
  have htsub : tsupport t ⊆ rescaledAnnulus :=
    (tsupport_sub _ _).trans (union_subset
      (flatRows_support.trans ((hcutSub u).trans hχsub))
      ((hcutSub _).trans hχsub))
  have hcutNorm (a : AnnularColumn) (ha : ∀ x ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ a x) :
      annularSobolevNorm 0 univ (annularCut χ a) ≤
        (2 * B) * annularSobolevNorm 0 rescaledAnnulus a := by
    obtain ⟨hs, hc⟩ := fixedAnnularCut_smooth_compact 2 a ha
    apply annularSobolevNorm_zero_cutoff_le hB (hs.of_le (by simp)) hc
      ((hcutSub a).trans hχsub) ha
    intro i x
    rw [annularJetEnergy_zero, annularCut, abs_mul]
    exact mul_le_mul (hχ x) (column_abs_le (a x) i) (abs_nonneg _) hB
  have hvnorm : annularSobolevNorm 0 univ v ≤
      (4 * B) * annularSobolevNorm 0 rescaledAnnulus f := by
    rw [show 4 * B = 2 * (2 * B) by ring]
    apply annularSobolevNorm_zero_cutoff_le (mul_nonneg (by norm_num) hB)
      (hvs.of_le (by simp)) hvc ((hcutSub _).trans hχsub) hf
    intro i x
    rw [annularJetEnergy_zero]
    change |χ x * flatWeightedD0 u x i| ≤ _
    by_cases hx : x ∈ rescaledAnnulus
    · have hx0 : 0 < ‖x‖ := (by norm_num : (0 : ℝ) < 1/2).trans hx.1
      have hi := congrFun (heq x hx) i
      change ‖x‖ * flatWeightedD0 u x i = f x i at hi
      have hrow : |flatWeightedD0 u x i| ≤ 2 * Real.sqrt (cartesianEnergy (f x)) := by
        have hstep := column_abs_le (f x) i
        rw [← hi, abs_mul, abs_of_pos hx0] at hstep
        have hhalf := mul_le_mul_of_nonneg_right hx.1.le (abs_nonneg (flatWeightedD0 u x i))
        linarith
      rw [abs_mul]
      calc
        _ ≤ B * (2 * Real.sqrt (cartesianEnergy (f x))) :=
          mul_le_mul (hχ x) hrow (abs_nonneg _) hB
        _ = _ := by ring
    · have hzero : χ x = 0 := Function.notMem_support.mp
        (fun hx' => hx (hχsub (subset_tsupport χ hx')))
      simpa only [hzero, zero_mul, abs_zero] using
        mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hB)
          (Real.sqrt_nonneg (cartesianEnergy (f x)))
  have htnorm : annularSobolevNorm 0 univ t ≤
      (2 * D) * annularSobolevNorm 0 rescaledAnnulus u := by
    apply annularSobolevNorm_zero_cutoff_le hD (htw.of_le (by simp)) htc htsub
      (fun _ _ => hu.contDiffAt)
    intro i x
    rw [annularJetEnergy_zero]
    have htx : t x = (flatWeightedSymbol (cutoffCovector χ x)).mulVec (u x) := by
      change flatWeightedD0 w x - χ x • flatWeightedD0 u x = _
      rw [frozenFlat_leibniz χ u x (hsχ.differentiable (by simp) x)
        (hu.differentiable (by simp) x), add_sub_cancel_left]
      rfl
    rw [htx]
    apply (column_abs_le _ i).trans
    have hh : 0 ≤ cartesianEnergy (cutoffCovector χ x) :=
      Finset.sum_nonneg fun _ _ => sq_nonneg _
    rw [symbol_energy, Real.sqrt_mul hh]
    apply mul_le_mul_of_nonneg_right _ (Real.sqrt_nonneg _)
    exact (Real.sqrt_le_sqrt (hder x)).trans_eq (Real.sqrt_sq hD)
  have htadd : flatWeightedD0 w = v + t := by
    change flatWeightedD0 w = v + (flatWeightedD0 w - v)
    abel
  have hgraph := annularFlatGraph 0 w hws hwc ((hcutSub u).trans hχsub)
  change annularSobolevNorm 1 univ w ≤
    1 * (annularSobolevNorm 0 univ (rescaledAnnularFlatOperator w) +
      annularSobolevNorm 0 univ w) at hgraph
  rw [one_mul] at hgraph
  rw [rescaledAnnularFlatOperator_eq_flatWeightedD0 hws, htadd] at hgraph
  have htri := annularSobolevNorm_add_le 0 (hvs.of_le (by simp)) hvc
    (htw.of_le (by simp)) htc
  change annularSobolevNorm 0 univ (v + t) ≤
    annularSobolevNorm 0 univ v + annularSobolevNorm 0 univ t at htri
  change annularSobolevNorm 1 univ w ≤ _
  have hmass : annularSobolevNorm 0 univ w ≤
      (2 * B) * annularSobolevNorm 0 rescaledAnnulus u :=
    hcutNorm u (fun _ _ => hu.contDiffAt)
  linarith only [hgraph, htri, hvnorm, htnorm, hmass]

/-- A single constant for every smooth column satisfying the rescaled
frozen equation. The constant depends only on the fixed cutoff. -/
theorem exists_frozenCylinderFirstJet :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ u f : AnnularColumn,
      ContDiff ℝ ∞ u →
      (∀ x ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ f x) →
      (∀ x ∈ rescaledAnnulus, ‖x‖ • flatWeightedD0 u x = f x) →
      annularSobolevNorm 1 univ (annularCut (markedAnnularCutoffs 2) u) ≤
        K * (annularSobolevNorm 0 rescaledAnnulus f + annularSobolevNorm 0 rescaledAnnulus u) := by
  let χ := markedAnnularCutoffs 2
  have hχs : ContDiff ℝ ∞ χ := markedAnnularCutoffs_spec.1 2
  have hχc : HasCompactSupport χ := markedAnnularCutoffs_spec.2.1 2
  obtain ⟨B, hB⟩ := hχc.exists_bound_of_continuous hχs.continuous
  have hB₀ : 0 ≤ B := (norm_nonneg (χ 0)).trans (hB 0)
  have hcont : Continuous (cutoffCovector χ) := by
    apply continuous_pi
    intro j
    exact ((hχs.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const).continuous
  have hdcomp : HasCompactSupport (cutoffCovector χ) := by
    apply hχc.mono'
    intro x hx
    by_contra h
    exact hx (by ext j; simp [cutoffCovector, fderiv_of_notMem_tsupport ℝ h])
  have henergy : Continuous (cartesianEnergy : Col → ℝ) := by
    unfold cartesianEnergy
    exact continuous_finsetSum _ fun _ _ => (continuous_apply _).pow _
  obtain ⟨C, hC⟩ := (hdcomp.comp_left (by simp [cartesianEnergy])).exists_bound_of_continuous
    (henergy.comp hcont)
  have hC₀ : 0 ≤ C := (norm_nonneg _).trans (hC 0)
  let D := Real.sqrt C
  have hD₀ : 0 ≤ D := Real.sqrt_nonneg C
  have hder (x : PoleModel) : cartesianEnergy (cutoffCovector χ x) ≤ D ^ 2 := by
    rw [show D ^ 2 = C from Real.sq_sqrt hC₀]
    exact (le_abs_self _).trans (hC x)
  refine ⟨4 * B + 2 * D, by positivity, ?_⟩
  intro u f hu hf heq
  have h := frozenCylinderFirstJet u f hu hf heq B D hB₀ hD₀ hB hder
  refine h.trans ?_
  have hfu := mul_nonneg (show 0 ≤ 2 * D by positivity)
    (show 0 ≤ annularSobolevNorm 0 rescaledAnnulus f from Real.sqrt_nonneg _)
  have huu := mul_nonneg (show 0 ≤ 2 * B by positivity)
    (show 0 ≤ annularSobolevNorm 0 rescaledAnnulus u from Real.sqrt_nonneg _)
  linarith only [hfu, huu]

end SmoothPoincare.MasterTwo
