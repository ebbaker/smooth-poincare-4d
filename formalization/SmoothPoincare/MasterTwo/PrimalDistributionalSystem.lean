import SmoothPoincare.MasterTwo.PrimalSystemWeakEntry
import DifferentialGeometry.Analysis.Sobolev.Euclidean.Multiplication.SmoothCoefWeakPartialIBP
import DifferentialGeometry.Analysis.Sobolev.Euclidean.WeakDerivative.FiniteSum

/-! # Regularity of a distributional system with scalar principal part

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2fe7e3148bd4. Actual serving settings unavailable.
-/

noncomputable section
open MeasureTheory Set Filter DeGiorgi
open DifferentialGeometry.Analysis.Sobolev.Euclidean
open DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open scoped ContDiff ENNReal InnerProductSpace Topology
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false

variable {d : ℕ} [NeZero d] {ι : Type*} [Fintype ι]
local notation "E" => EuclideanSpace ℝ (Fin d)
local notation "eᵢ" => fun i : Fin d => EuclideanSpace.single i (1 : ℝ)

private def systemSource (c : ι → ι → E → ℝ) (u : ι → E → ℝ) (i : ι) (x : E) :=
  ∑ j, c i j x * u j x

private def systemFlux (b : ι → ι → Fin d → E → ℝ) (u : ι → E → ℝ) (i : ι) (x : E) : E :=
  WithLp.toLp 2 (fun l => ∑ j, b i j l x * u j x)

/-- Tested equation of a scalar-principal system. Its right-hand side consists
of a zeroth-order coupling and the divergence of a vector of measured values. -/
def TransposedScalarPrincipalSystem (Ω : Set E) (B : SmoothEllipticBilinearForm d univ)
    (ρ : ℝ) (b : ι → ι → Fin d → E → ℝ) (c : ι → ι → E → ℝ) (u : ι → E → ℝ) : Prop :=
  ∀ i ψ, IsSmoothTestOn Ω ψ →
    -(ρ * ∫ x in Ω, u i x * scalarDivergence B.a ψ x) =
    (∫ x in Ω, (∑ j, c i j x * u j x) * ψ x) -
      ∫ x in Ω, ∑ l, (∑ j, b i j l x * u j x) * (smoothGradField ψ x l)

omit [NeZero d] in
private theorem smooth_times_memLp {T : Set E} (hT : IsCompact (closure T))
    {a f : E → ℝ} (ha : Continuous a) (hf : MemLp f 2 (volume.restrict T)) :
    MemLp (fun x => a x * f x) 2 (volume.restrict T) := by
  obtain ⟨C, hC⟩ := hT.exists_bound_of_continuousOn ha.continuousOn
  have hat := memLp_top_of_bound (μ := volume.restrict T) ha.aestronglyMeasurable C
    ((ae_restrict_of_ae_restrict_of_subset (subset_closure : T ⊆ closure T)
      ((ae_restrict_mem isClosed_closure.measurableSet).mono (fun x hx => hC x hx))))
  exact hat.fun_mul hf

private theorem restrict_system {Ω T : Set E} (hΩ : MeasurableSet Ω) (hT : T ⊆ Ω)
    {B : SmoothEllipticBilinearForm d univ} {ρ : ℝ}
    {b : ι → ι → Fin d → E → ℝ} {c : ι → ι → E → ℝ} {u : ι → E → ℝ}
    (sys : TransposedScalarPrincipalSystem Ω B ρ b c u) :
    TransposedScalarPrincipalSystem T B ρ b c u := by
  intro i ψ hψ
  have H := sys i ψ ⟨hψ.1, hψ.2.1, hψ.2.2.trans hT⟩
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hΩ hT (fun x hx => by
    rw [scalarDivergence_eq_zero_of_notMem_tsupport _ (fun h => hx.2 (hψ.2.2 h)), mul_zero]),
    setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hΩ hT (fun x hx => by
      rw [image_eq_zero_of_notMem_tsupport (fun h => hx.2 (hψ.2.2 h)), mul_zero]),
    setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hΩ hT (fun x hx => by
      simp [smoothGradField, fderiv_of_notMem_tsupport ℝ (fun h => hx.2 (hψ.2.2 h))])] at H
  exact H

/-- The initial column is only in L² on the outer ball. An auxiliary
Dirichlet problem gives first derivatives. The product rule for the flux
then gives all orders simultaneously on any strictly smaller ball. -/
theorem transposed_system_smooth_on_nested_balls (hd : 2 ≤ d)
    {z : E} {r R : ℝ} (hr : 0 < r) (hrR : r < R)
    (A : EllipticCoeff d (Metric.ball z R)) (B : SmoothEllipticBilinearForm d univ)
    {ρ : ℝ} (hρ : 0 < ρ) (hA : ∀ x ∈ Metric.ball z R, ∀ i j, A.a x i j = ρ * B.a x i j)
    {b : ι → ι → Fin d → E → ℝ} {c : ι → ι → E → ℝ}
    (hb : ∀ i j l, ContDiff ℝ ∞ (b i j l)) (hc : ∀ i j, ContDiff ℝ ∞ (c i j))
    {u : ι → E → ℝ} (hu : ∀ j, MemLp (u j) 2 (volume.restrict (Metric.ball z R)))
    (sys : TransposedScalarPrincipalSystem (Metric.ball z R) B ρ b c u) :
    ∃ G : E → ι → ℝ, ContDiffOn ℝ ∞ G (Metric.ball z r) ∧
      (fun x j => u j x) =ᵐ[volume.restrict (Metric.ball z r)] G := by
  classical
  let Ω := Metric.ball z R
  let T := Metric.ball z ((r+R)/2)
  have hT : IsOpen T := Metric.isOpen_ball
  have hTΩ : T ⊆ Ω := Metric.ball_subset_ball (by linarith)
  have comp (s : ℝ) : IsCompact (closure (Metric.ball z s)) :=
    (isCompact_closedBall z s).of_isClosed_subset isClosed_closure Metric.closure_ball_subset_closedBall
  have hK : IsCompact (closure T) := comp _
  let g := systemSource c u
  let F := systemFlux b u
  have hg (i : ι) : MemLp (g i) 2 (volume.restrict Ω) :=
    memLp_finsetSum Finset.univ (fun j _ => smooth_times_memLp (comp _) (hc i j).continuous (hu j))
  have hF (i : ι) : MemLp (F i) 2 (volume.restrict Ω) := by
    apply MemLp.of_eval_piLp
    intro l
    exact memLp_finsetSum Finset.univ (fun j _ => smooth_times_memLp (comp _) (hb i j l).continuous (hu j))
  have first (i : ι) : MemW1p 2 (u i) T := by
    apply scalar_memW1p_of_divergence_and_scalar_data hd (by linarith)
      (by linarith) A B hρ hA (hu i) (hg i) (hF i)
    intro ψ hψ
    simpa only [PiLp.inner_apply, RCLike.inner_apply', conj_trivial, F, g, systemSource, systemFlux, WithLp.ofLp_toLp] using sys i ψ hψ
  let w := fun j => (first j).someWitness
  let db i j l (x : E) := fderiv ℝ (b i j l) x (eᵢ l)
  let coeff i j x := c i j x + ∑ l, db i j l x
  have hdb i j l : ContDiff ℝ ∞ (db i j l) :=
    ((hb i j l).fderiv_right (by simp)).clm_apply contDiff_const
  have hcoeff i j : ContDiff ℝ ∞ (coeff i j) :=
    (hc i j).add (ContDiff.sum fun l _ => hdb i j l)
  let U i j l (x : E) := b i j l x * (w j).weakGrad x l + db i j l x * u j x
  have hp : (1 : ℝ≥0∞) ≤ 2 := by norm_num
  have hU i j l : MemLp (U i j l) 2 (volume.restrict T) :=
    (smooth_times_memLp hK (hb i j l).continuous ((w j).weakGrad_component_memLp l)).add
      (smooth_times_memLp hK (hdb i j l).continuous (w j).memLp)
  let Gdiv i (x : E) := ∑ l, ∑ j, U i j l x
  have hdiv i : HasWeakDiv (Gdiv i) (F i) T := by
    apply hasWeakDiv_sum_of_hasWeakPartialDeriv
    · intro l
      exact ((hF i).mono_measure (Measure.restrict_mono_set _ hTΩ) |>.continuousLinearMap_comp
        (EuclideanSpace.proj l : E →L[ℝ] ℝ)).locallyIntegrable hp
    · exact fun l => (memLp_finsetSum Finset.univ fun j _ => hU i j l).locallyIntegrable hp
    · intro l
      apply HasWeakPartialDeriv.finset_sum Finset.univ
      · exact fun j _ => (smooth_times_memLp hK (hb i j l).continuous (w j).memLp).locallyIntegrable hp
      · exact fun j _ => (hU i j l).locallyIntegrable hp
      · exact fun j _ => ((w j).isWeakGrad l).mul_contDiffOn hT (hb i j l).contDiffOn
          ((w j).memLp.locallyIntegrable hp) (((w j).weakGrad_component_memLp l).locallyIntegrable hp)
  have source i x : systemLowerOrder b coeff w i x = g i x + Gdiv i x := by
    simp only [systemLowerOrder, coeff, g, systemSource, Gdiv, U, Finset.sum_add_distrib,
      add_mul, Finset.sum_mul]
    rw [Finset.sum_comm (f := fun l j => b i j l x * (w j).weakGrad x l),
      Finset.sum_comm (f := fun l j => db i j l x * u j x)]
    ring
  have weak i : ∀ v, MemH01 v T → ∀ hv : MemW1pWitness 2 v T,
      bilinFormOfCoeff (A.restrict hTΩ) (w i) hv =
        ∫ x in T, systemLowerOrder b coeff w i x * v x := by
    have hgT := (hg i).mono_measure (Measure.restrict_mono_set _ hTΩ)
    have hGT : MemLp (Gdiv i) 2 (volume.restrict T) :=
      memLp_finsetSum _ (fun l _ => memLp_finsetSum _ fun j _ => hU i j l)
    have hS : MemLp (systemLowerOrder b coeff w i) 2 (volume.restrict T) := by
      rw [funext (source i)]
      exact hgT.add hGT
    apply (bilinFormOfCoeff_eq_integral_iff_hasWeakDiv hT (w i) hS).mpr
    intro ψ hψ hψc hψs
    have test : IsSmoothTestOn T ψ := ⟨hψ, hψc, hψs⟩
    have hsys := restrict_system Metric.isOpen_ball.measurableSet hTΩ sys i ψ test
    have hbyp := scalar_bilin_eq_negative_divergence hT (A.restrict hTΩ) B ρ
      (fun x hx => hA x (hTΩ hx)) (w i) test
    rw [hsys] at hbyp
    change _ = (∫ x in T, g i x * ψ x) -
      ∫ x in T, ∑ l, F i x l * fderiv ℝ ψ x (eᵢ l) at hbyp
    rw [hdiv i ψ hψ hψc hψs, sub_neg_eq_add] at hbyp
    have hψLp := (smoothTestWitness hT test).memLp
    have hgi : Integrable (fun x => g i x * ψ x) (volume.restrict T) := hgT.integrable_mul hψLp
    have hGi : Integrable (fun x => Gdiv i x * ψ x) (volume.restrict T) := hGT.integrable_mul hψLp
    simp only [neg_mul, integral_neg, neg_neg, source, add_mul, integral_add hgi hGi]
    simpa only [bilinFormOfCoeff, bilinFormIntegrandOfCoeff, PiLp.inner_apply,
      RCLike.inner_apply', conj_trivial, smoothTestWitness, smoothGradField] using hbyp
  exact coupled_system_smooth hT (A.restrict hTΩ) B hρ.ne' (fun x hx => hA x (hTΩ hx))
    w (fun i j l => (hb i j l).contDiffOn) (fun i j => (hcoeff i j).contDiffOn) weak
    Metric.isOpen_ball (comp _) (Metric.closure_ball_subset_closedBall.trans
      (Metric.closedBall_subset_ball (by linarith)))

end SmoothPoincare.MasterTwo
