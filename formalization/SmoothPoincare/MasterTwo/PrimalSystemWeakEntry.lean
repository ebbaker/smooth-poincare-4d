import SmoothPoincare.MasterTwo.ScalarInteriorTransposition
import SmoothPoincare.MasterTwo.PrimalSystemRegularity

/-! # Transposition with an inhomogeneous energy functional

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2fe7e3148bd4. Actual serving settings unavailable.
-/

noncomputable section
open Set MeasureTheory Filter DeGiorgi
open DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean DifferentialGeometry.Integral.L2
open scoped ContDiff Topology ENNReal InnerProductSpace

namespace SmoothPoincare.MasterTwo
variable {d : ℕ} [NeZero d]
local notation "E" => EuclideanSpace ℝ (Fin d)
local notation "eᵢ" => fun i : Fin d => EuclideanSpace.single i (1 : ℝ)

/-- In the weak form all derivatives may be transferred to the smooth test,
with the coefficient inside the divergence and with the constant scale retained. -/
theorem scalar_bilin_eq_negative_divergence {Ω : Set E} (hΩ : IsOpen Ω)
    (A : EllipticCoeff d Ω) (B : SmoothEllipticBilinearForm d univ) (ρ : ℝ)
    (hA : ∀ x ∈ Ω, ∀ i j, A.a x i j = ρ * B.a x i j)
    {u ψ : E → ℝ} (w : MemW1pWitness 2 u Ω) (hψ : IsSmoothTestOn Ω ψ) :
    bilinFormOfCoeff A w (smoothTestWitness hΩ hψ) =
      -(ρ * ∫ x in Ω, u x * scalarDivergence B.a ψ x) := by
  let Q i (x : E) := matMulE (B.a x) (smoothGradField ψ x) i
  have sm i : ContDiff ℝ ∞ (Q i) :=
    (contDiff_piLp_apply (p := 2) (i := i)).comp (contDiffOn_univ.mp
      (contDiffOn_matMulE_smoothGradField isOpen_univ
        (fun j k => (B.smooth_a j k).contDiffOn) hψ.1.contDiffOn))
  have supp i : tsupport (Q i) ⊆ tsupport ψ := by
    apply closure_minimal _ (isClosed_tsupport _)
    intro x hx
    by_contra hn
    exact hx (by simp [Q, matMulE_apply, Matrix.mulVec, dotProduct, smoothGradField,
      fderiv_of_notMem_tsupport ℝ hn])
  have comp i : HasCompactSupport (Q i) := hψ.2.1.of_isClosed_subset (isClosed_tsupport _) (supp i)
  have dl i := (((sm i).continuous_fderiv (by simp)).clm_apply
    (continuous_const (y := eᵢ i))).memLp_of_hasCompactSupport ((comp i).fderiv_apply ℝ (eᵢ i))
    (μ := volume.restrict Ω) (p := 2)
  have hby i := w.isWeakGrad i (Q i) (sm i) (comp i) ((supp i).trans hψ.2.2)
  have hb : bilinFormOfCoeff A w (smoothTestWitness hΩ hψ) =
      ρ * ∫ x in Ω, ∑ i, w.weakGrad x i * Q i x := by
    rw [← integral_const_mul]
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem hΩ.measurableSet] with x hx
    simp only [bilinFormIntegrandOfCoeff, smoothTestWitness, PiLp.inner_apply, RCLike.inner_apply',
      conj_trivial, Q, matMulE_apply, Matrix.mulVec, dotProduct, hA x hx, Finset.mul_sum,
      Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [B.symm x j i]
    ring
  rw [hb]
  change _ = -(ρ * ∫ x in Ω, u x * ∑ i, fderiv ℝ (Q i) x (eᵢ i))
  simp_rw [Finset.mul_sum]
  have hLeft i : Integrable (fun x => u x * fderiv ℝ (Q i) x (eᵢ i)) (volume.restrict Ω) :=
    w.memLp.integrable_mul (dl i)
  have hRight i : Integrable (fun x => w.weakGrad x i * Q i x) (volume.restrict Ω) :=
    (w.weakGrad_component_memLp i).integrable_mul (q := 2) ((sm i).continuous.memLp_of_hasCompactSupport (comp i))
  rw [integral_finsetSum _ (fun i _ => hLeft i)]
  simp_rw [hby]
  rw [Finset.sum_neg_distrib, integral_finsetSum _ (fun i _ => hRight i)]
  ring

/-- A distributional solution on the outer ball gains one weak derivative on
the inner ball for any linear forcing bounded in the Dirichlet energy norm. -/
theorem scalar_memW1p_of_energy_forcing (hd : 2 ≤ d)
    {z : E} {r R : ℝ} (hr : 0 < r) (hgap : r < R)
    (A : EllipticCoeff d (Metric.ball z R)) (B : SmoothEllipticBilinearForm d univ)
    {ρ : ℝ} (hρ : 0 < ρ) (hA : ∀ x ∈ Metric.ball z R, ∀ i j, A.a x i j = ρ * B.a x i j)
    {u : E → ℝ} (hu : MemLp u 2 (volume.restrict (Metric.ball z R))) (F : (E → ℝ) → ℝ)
    (ha : ∀ a b, MemH01 a (Metric.ball z R) → MemH01 b (Metric.ball z R) →
      F (fun x => a x + b x) = F a + F b)
    (hs : ∀ c a, MemH01 a (Metric.ball z R) → F (fun x => c * a x) = c * F a)
    (hb : ∃ C : ℝ, 0 ≤ C ∧ ∀ a, MemH01 a (Metric.ball z R) →
      ∀ w : MemW1pWitness 2 a (Metric.ball z R),
      |F a| ≤ C * (∫ x in Metric.ball z R, ‖w.weakGrad x‖ ^ (2 : ℝ)) ^ (1/(2 : ℝ)))
    (heq : ∀ ψ : E → ℝ, IsSmoothTestOn (Metric.ball z R) ψ →
      -(ρ * ∫ x in Metric.ball z R, u x * scalarDivergence B.a ψ x) = F ψ) :
    MemW1p 2 u (Metric.ball z r) := by
  let Ω := Metric.ball z R
  obtain ⟨v, hv⟩ := weakProblem_exists hd Metric.isOpen_ball Metric.isBounded_ball A F ha hs hb
  let w := (MemW01p.memW1p hv.1).someWitness
  have diff := scalar_memW1p_on_nested_balls hd B hr hgap A hρ hA (hu.sub w.memLp) (by
    intro ψ hψ
    have hvtest := (scalar_bilin_eq_negative_divergence Metric.isOpen_ball A B ρ hA w hψ).symm.trans
      (hv.2 w ψ (smoothTest_memH01 Metric.isOpen_ball hψ) (smoothTestWitness Metric.isOpen_ball hψ))
    have hcompact : HasCompactSupport (scalarDivergence B.a ψ) :=
      HasCompactSupport.of_support_subset_isCompact hψ.2.1 (fun x hx => by
        by_contra hn
        exact hx (scalarDivergence_eq_zero_of_notMem_tsupport _ hn))
    have hL : MemLp (scalarDivergence B.a ψ) 2 (volume.restrict Ω) :=
      (scalarDivergence_continuous B hψ.1).memLp_of_hasCompactSupport hcompact
    simp only [Pi.sub_apply, sub_mul]
    have huL : Integrable (fun x => u x * scalarDivergence B.a ψ x) (volume.restrict Ω) := hu.integrable_mul hL
    have hvL : Integrable (fun x => v x * scalarDivergence B.a ψ x) (volume.restrict Ω) := w.memLp.integrable_mul hL
    rw [integral_sub huL hvL]
    have h := neg_inj.mp ((heq ψ hψ).trans hvtest.symm)
    exact sub_eq_zero.mpr (mul_left_cancel₀ hρ.ne' h))
  have hsum := diff.someWitness.add (w.restrict Metric.isOpen_ball (Metric.ball_subset_ball hgap.le))
  simpa using hsum.memW1p

/-- Square-integrable divergence and scalar data suffice for the bounded energy
functional. The unknown itself only has the outer-ball value bound. -/
theorem scalar_memW1p_of_divergence_and_scalar_data (hd : 2 ≤ d)
    {z : E} {r R : ℝ} (hr : 0 < r) (hgap : r < R)
    (A : EllipticCoeff d (Metric.ball z R)) (B : SmoothEllipticBilinearForm d univ)
    {ρ : ℝ} (hρ : 0 < ρ) (hA : ∀ x ∈ Metric.ball z R, ∀ i j, A.a x i j = ρ * B.a x i j)
    {u g : E → ℝ} {F : E → E}
    (hu : MemLp u 2 (volume.restrict (Metric.ball z R)))
    (hg : MemLp g 2 (volume.restrict (Metric.ball z R)))
    (hF : MemLp F 2 (volume.restrict (Metric.ball z R)))
    (eqn : ∀ ψ : E → ℝ, IsSmoothTestOn (Metric.ball z R) ψ →
      -(ρ * ∫ x in Metric.ball z R, u x * scalarDivergence B.a ψ x) =
        (∫ x in Metric.ball z R, g x * ψ x) -
          ∫ x in Metric.ball z R, inner ℝ (F x) (smoothGradField ψ x)) :
    MemW1p 2 u (Metric.ball z r) := by
  let Ω := Metric.ball z R
  let μ := volume.restrict Ω
  let rhs (v : E → ℝ) := (∫ x, g x * v x ∂μ) + weakProblemRHSOfField (Ω := Ω) F v
  have hΩ : IsOpen Ω := Metric.isOpen_ball
  obtain ⟨P, hP, hPbound⟩ := DifferentialGeometry.Analysis.Sobolev.Euclidean.exists_poincare_constant hd hΩ Metric.isBounded_ball
  have hgi {v : E → ℝ} (hv : MemH01 v Ω) : Integrable (fun x => g x * v x) μ :=
    hg.integrable_mul hv.1.1
  apply scalar_memW1p_of_energy_forcing hd hr hgap A B hρ hA hu rhs
  · intro v w hv hw
    let v' := hv.1.someWitness
    let w' := hw.1.someWitness
    simp only [rhs, mul_add, integral_add (hgi hv) (hgi hw),
      weakProblemRHSOfField_eq_of_memH01 hΩ (MemW01p.add hv hw) (v'.add w'),
      divergenceRHSOfField_add hF v' w',
      weakProblemRHSOfField_eq_of_memH01 hΩ hv v', weakProblemRHSOfField_eq_of_memH01 hΩ hw w']
    ring
  · intro c v hv
    let v' := hv.1.someWitness
    have hcv : MemH01 (fun x => c * v x) Ω := MemW01p.smul c hv
    simp only [rhs, show (fun x => g x * (c * v x)) = (fun x => c * (g x * v x)) by
      funext x; ring, integral_const_mul, weakProblemRHSOfField_eq_of_memH01 hΩ hcv (v'.smul c),
      divergenceRHSOfField_smul c, weakProblemRHSOfField_eq_of_memH01 hΩ hv v', mul_add]
  · let CF := (∫ x, ‖F x‖ ^ (2 : ℝ) ∂μ) ^ (1 / (2 : ℝ))
    refine ⟨(eLpNorm g 2 μ).toReal * P + CF, by dsimp [CF]; positivity, ?_⟩
    intro v hv w
    have vp : (eLpNorm v 2 μ).toReal ≤ P * ‖gradLpOfWitness w‖ := by
      simpa only [Lp.norm_toLp] using hPbound hv w
    rw [norm_gradLpOfWitness_eq w] at vp
    have val := abs_integral_mul_le_eLpNorm_two hg w.memLp
    have grad := weakProblemRHSOfField_bound hΩ hF v hv w
    apply (abs_add_le _ _).trans
    rw [add_mul, mul_assoc]
    exact add_le_add (val.trans (mul_le_mul_of_nonneg_left vp (by positivity))) grad
  · intro ψ hψ
    rw [eqn ψ hψ]
    simp only [rhs, weakProblemRHSOfField_eq_of_memH01 hΩ (smoothTest_memH01 hΩ hψ)
      (smoothTestWitness hΩ hψ), divergenceRHSOfField, divergenceRHSIntegrandOfField,
      smoothTestWitness, sub_eq_add_neg, μ, Ω]

end SmoothPoincare.MasterTwo
