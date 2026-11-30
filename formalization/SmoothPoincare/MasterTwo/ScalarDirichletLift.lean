import DifferentialGeometry.Analysis.Elliptic.Euclidean.Regularity.SmoothRepresentative
import DifferentialGeometry.Analysis.Elliptic.TensorRegularity.Bootstrap.BootstrapStep
import DifferentialGeometry.Analysis.Sobolev.Euclidean.Poincare

/-! # Scalar Dirichlet lift of an interior derivative test

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Frozen input 01ac1ed919b0. Actual serving model and effort are unavailable.
The proof applies to the specified Euclidean divergence-form problem.
-/

noncomputable section

open DeGiorgi MeasureTheory Filter Set
open DifferentialGeometry.Analysis.Sobolev
open DifferentialGeometry.Analysis.Sobolev.Euclidean
open DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open DifferentialGeometry.Analysis.Laplacian.TensorRegularity
open scoped ContDiff ENNReal InnerProductSpace

namespace SmoothPoincare.MasterTwo

variable {d : ℕ} [NeZero d]

local notation "V" => EuclideanSpace ℝ (Fin d)

omit [NeZero d] in
private theorem scalarDirichletRHS_eq_integral {Ω : Set V} (hΩ : IsOpen Ω)
    {ψ w : V → ℝ} (hψ : IsSmoothTestOn Ω ψ) (i : Fin d) (ρ : ℝ)
    (hw₀ : MemH01 w Ω) (hw : MemW1pWitness 2 w Ω) :
    weakProblemRHSOfField (Ω := Ω)
        (fun x => (-(ρ * ψ x)) • EuclideanSpace.single i (1 : ℝ)) w =
      ∫ x in Ω, -(ρ * fderiv ℝ ψ x (EuclideanSpace.single i 1)) * w x := by
  rw [weakProblemRHSOfField_eq_of_memH01 hΩ hw₀ hw]
  simp only [divergenceRHSOfField, divergenceRHSIntegrandOfField, real_inner_smul_left,
    EuclideanSpace.inner_single_left, RCLike.conj_to_real, one_mul, neg_mul,
    integral_neg, neg_neg, mul_assoc, integral_const_mul]
  simpa only [mul_comm, mul_neg, neg_neg] using
    congrArg (fun t : ℝ => -(ρ * t)) (hw.isWeakGrad i ψ hψ.1 hψ.2.1 hψ.2.2).symm

/-- Lift a coordinate derivative of a compactly supported smooth test to a
smooth solution on a relatively compact subdomain. The sum of the value and
gradient (L^2) norms is bounded by the test's (L^2) norm on the
Dirichlet domain, with one constant for all coordinate directions. -/
theorem scalar_dirichlet_lift (hd : 2 ≤ d) {Ω U : Set V} (hΩ : IsOpen Ω)
    (hΩbdd : Bornology.IsBounded Ω) (hU : IsOpen U)
    (hUcompact : IsCompact (closure U)) (hUΩ : closure U ⊆ Ω)
    (B : SmoothEllipticBilinearForm d univ) (A : EllipticCoeff d Ω)
    {ρ : ℝ} (hρ : 0 < ρ)
    (hcoeff : ∀ x ∈ Ω, ∀ i j : Fin d, A.a x i j = ρ * B.a x i j) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (i : Fin d) (ψ : V → ℝ), IsSmoothTestOn Ω ψ →
      ∃ v : V → ℝ, ContDiffOn ℝ ∞ v U ∧
        MemLp v 2 (volume.restrict U) ∧ MemLp (smoothGradField v) 2 (volume.restrict U) ∧
        (eLpNorm v 2 (volume.restrict U)).toReal +
            (eLpNorm (smoothGradField v) 2 (volume.restrict U)).toReal ≤
          C * (eLpNorm ψ 2 (volume.restrict Ω)).toReal ∧
        ∀ x ∈ U, (∑ j : Fin d,
          fderiv ℝ (fun y => matMulE (B.a y) (smoothGradField v y) j) x
            (EuclideanSpace.single j 1)) = fderiv ℝ ψ x (EuclideanSpace.single i 1) := by
  classical
  obtain ⟨P, hP, hpoincare⟩ := Euclidean.exists_poincare_constant hd hΩ hΩbdd
  have hlam : 0 ≤ A.lam⁻¹ := inv_nonneg.mpr A.hlam.le
  refine ⟨(P + 1) * (A.lam⁻¹ * ρ), by positivity, ?_⟩
  intro i ψ hψ
  let D : V → ℝ := fun x => fderiv ℝ ψ x (EuclideanSpace.single i 1)
  let F : V → V := fun x => (-(ρ * ψ x)) • EuclideanSpace.single i (1 : ℝ)
  let f : V → ℝ := fun x => -(ρ * D x)
  have hψmem := (smoothTestWitness hΩ hψ).memLp
  have hF_cont : Continuous F :=
    (hψ.1.continuous.const_mul ρ).neg.smul continuous_const
  have hFnorm (x : V) : ‖F x‖ = ‖(ρ • ψ) x‖ := by
    change ‖(-(ρ * ψ x)) • (PiLp.single 2 i 1 : V)‖ = ‖ρ * ψ x‖
    rw [norm_smul, norm_neg, PiLp.norm_single, norm_one, mul_one]
  have hF : MemLp F 2 (volume.restrict Ω) :=
    (hψmem.const_smul ρ).of_le hF_cont.aestronglyMeasurable
      (Eventually.of_forall fun x => (hFnorm x).le)
  obtain ⟨w, hwsol⟩ := weakProblem_exists_of_divergenceData hd hΩ hΩbdd A hF
  have hw₀ : MemH01 w Ω := hwsol.1
  let hw := (MemW01p.memW1p hw₀).someWitness
  -- The coordinate basis vector has unit norm, so the datum costs only the
  -- L² norm of the test itself.
  have hFsize : (∫ x in Ω, ‖F x‖ ^ (2 : ℝ)) ^ (1 / (2 : ℝ)) =
      ρ * (eLpNorm ψ 2 (volume.restrict Ω)).toReal := by
    rw [← show (eLpNorm F 2 (volume.restrict Ω)).toReal =
      (∫ x in Ω, ‖F x‖ ^ (2 : ℝ)) ^ (1 / (2 : ℝ)) by
        rw [toReal_eLpNorm]
        simpa using lpNorm_eq_integral_norm_rpow_toReal
          (p := (2 : ℝ≥0∞)) (by norm_num) (by simp) hF.aestronglyMeasurable]
    rw [eLpNorm_congr_norm_ae hF.aestronglyMeasurable
        (hψmem.const_smul ρ).aestronglyMeasurable (Eventually.of_forall hFnorm),
      eLpNorm_const_smul, ENNReal.toReal_mul]
    simp [Real.norm_of_nonneg hρ.le]
  have hgradient :
      (eLpNorm hw.weakGrad 2 (volume.restrict Ω)).toReal ≤
        (A.lam⁻¹ * ρ) * (eLpNorm ψ 2 (volume.restrict Ω)).toReal := by
    have h := weakSolution_stability A hw₀ hw (by positivity)
      (weakProblemRHSOfField_bound hΩ hF) (hwsol.2 hw w hw₀ hw)
    rw [← norm_gradLpOfWitness_eq hw, hFsize, ← mul_assoc] at h
    simpa only [gradLpOfWitness, Lp.norm_toLp] using h
  have hvalue : (eLpNorm w 2 (volume.restrict Ω)).toReal ≤
      P * (eLpNorm hw.weakGrad 2 (volume.restrict Ω)).toReal := by
    simpa only [gradLpOfWitness, Lp.norm_toLp] using hpoincare hw₀ hw
  have hD : ContDiff ℝ ∞ D :=
    (hψ.1.fderiv_right (m := (⊤ : ℕ∞)) (by simp)).clm_apply contDiff_const
  have hf_all (m : ℕ) : MemWkp (d := d) m 2 f Ω :=
    memWkp_of_smooth_compactSupport_anyOpen hΩ (hD.const_smul ρ).neg
      ((hψ.2.1.fderiv_apply (𝕜 := ℝ) (EuclideanSpace.single i 1)).mul_left.neg)
      (by norm_num) m
  have hweak (z : V → ℝ) (hz₀ : MemH01 z Ω) (hz : MemW1pWitness 2 z Ω) :
      bilinFormOfCoeff A hw hz = ∫ x in Ω, f x * z x := by
    rw [hwsol.2 hw z hz₀ hz]
    exact scalarDirichletRHS_eq_integral hΩ hψ i ρ hz₀ hz
  have hw_all (k : ℕ) : MemWkp (d := d) k 2 w U :=
    (memWkp_add_two_of_bilinFormOfCoeff_eq_integral k hΩ hU hUcompact hUΩ
      hw (hf_all k) hweak B hρ.ne' hcoeff).le_of_le (by omega)
  obtain ⟨v, hv, hwv⟩ := EuclideanIteratedEmbedding.exists_contDiffOn_ae_eq_of_forall_memWkp_two
    hU hw_all
  have hUsub : U ⊆ Ω := subset_closure.trans hUΩ
  have hmeasure := Measure.restrict_mono_set (volume : Measure V) hUsub
  let hwU := hw.restrict hU hUsub
  let hvU : MemW1pWitness 2 v U :=
    { memLp := hwU.memLp.ae_eq hwv
      weakGrad := hwU.weakGrad
      weakGrad_component_memLp := hwU.weakGrad_component_memLp
      isWeakGrad := fun j => (hwU.isWeakGrad j).congr_ae hwv EventuallyEq.rfl }
  have hgrad : hw.weakGrad =ᵐ[volume.restrict U] smoothGradField v :=
    hvU.weakGrad_ae_eq_smoothGradField (by norm_num) hU (hv.of_le (by norm_cast))
  have hvbound : (eLpNorm v 2 (volume.restrict U)).toReal ≤
      (eLpNorm w 2 (volume.restrict Ω)).toReal := by
    rw [← eLpNorm_congr_ae hwv]
    exact ENNReal.toReal_mono hw.memLp.eLpNorm_lt_top.ne (eLpNorm_mono_measure _ hmeasure)
  have hgradbound : (eLpNorm (smoothGradField v) 2 (volume.restrict U)).toReal ≤
      (eLpNorm hw.weakGrad 2 (volume.restrict Ω)).toReal := by
    rw [← eLpNorm_congr_ae hgrad]
    exact ENNReal.toReal_mono hw.weakGrad_memLp.eLpNorm_lt_top.ne
      (eLpNorm_mono_measure _ hmeasure)
  have hbound := calc
    (eLpNorm v 2 (volume.restrict U)).toReal +
          (eLpNorm (smoothGradField v) 2 (volume.restrict U)).toReal ≤
        (eLpNorm w 2 (volume.restrict Ω)).toReal +
          (eLpNorm hw.weakGrad 2 (volume.restrict Ω)).toReal := add_le_add hvbound hgradbound
    _ ≤ (P + 1) * (eLpNorm hw.weakGrad 2 (volume.restrict Ω)).toReal := by
      rw [add_mul, one_mul]
      exact add_le_add hvalue le_rfl
    _ ≤ (P + 1) * ((A.lam⁻¹ * ρ) * (eLpNorm ψ 2 (volume.restrict Ω)).toReal) :=
      mul_le_mul_of_nonneg_left hgradient (by positivity)
    _ = ((P + 1) * (A.lam⁻¹ * ρ)) * (eLpNorm ψ 2 (volume.restrict Ω)).toReal :=
      (mul_assoc _ _ _).symm
  have hdiv : HasWeakDiv (fun x => -f x)
      (fun x => matMulE ((A.restrict hUsub).a x) (hw.weakGrad x)) U :=
    (bilinFormOfCoeff_eq_integral_iff_hasWeakDiv hU hwU
      ((hf_all 0).memLp.mono_measure hmeasure)).mp
      (fun _ hz₀ hz => bilinFormOfCoeff_restrict_eq_integral hΩ hU hUsub hw hweak hz₀ hz)
  -- Divide both sides of the weak divergence identity by the coefficient scale.
  have hdivB : HasWeakDiv D (fun x => matMulE (B.a x) (smoothGradField v x)) U := by
    apply (hdiv.const_smul ρ⁻¹).congr_ae
    · filter_upwards with x
      change ρ⁻¹ * -( -(ρ * D x)) = D x
      rw [neg_neg, ← mul_assoc, inv_mul_cancel₀ hρ.ne', one_mul]
    · filter_upwards [ae_restrict_mem hU.measurableSet, hgrad] with x hx hg
      ext j
      simp only [PiLp.smul_apply, smul_eq_mul, matMulE_apply, Matrix.mulVec, dotProduct,
        EllipticCoeff.restrict_a, hcoeff x (hUsub hx), hg]
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro k _
      rw [← mul_assoc, ← mul_assoc, inv_mul_cancel₀ hρ.ne', one_mul]
  have hflux : ContDiffOn ℝ 1 (fun x => matMulE (B.a x) (smoothGradField v x)) U :=
    contDiffOn_matMulE_smoothGradField hU
      (fun j k => (B.smooth_a j k).contDiffOn.of_le (by norm_cast))
      (hv.of_le (by norm_cast))
  refine ⟨v, hv, hvU.memLp, hwU.weakGrad_memLp.ae_eq hgrad, hbound, ?_⟩
  intro x hx
  exact (hdivB.eqOn_sum_fderiv hU hD.continuous.continuousOn
    (fun j => (contDiff_piLp_apply (p := 2) (i := j)).comp_contDiffOn hflux) hx).symm

end SmoothPoincare.MasterTwo
