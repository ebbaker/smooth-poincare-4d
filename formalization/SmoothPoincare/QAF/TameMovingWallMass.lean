import SmoothPoincare.QAF.TameMovingCoordinates
import SmoothPoincare.QAF.TameMovingLowerBound
import SmoothPoincare.QAF.TameWallPlanes

/-! # Uniform quadratic mass of the normalized tests on the original closed ball

Prepared for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The test uses a smooth regularized frozen potential and one fixed interior cutoff.
The test measure may have mass on the boundary and may be singular.
-/
noncomputable section
open Metric Set MeasureTheory Filter ContinuousAlternatingMap DifferentialGeometry
open SmoothPoincare.MasterTwo
open scoped Classical Topology ContDiff RealInnerProductSpace
namespace SmoothPoincare.QAF
local notation "V" => PoleModel
local notation "OneForm" => V [⋀^Fin 1]→L[ℝ] ℝ

/-- Integrate the pointwise lower bound for an admissible variation against the
actual probability on normalized complex lines and project to its spatial marginal. -/
theorem TameWallTest.mass_le_of_variation (g : TameWallGeometry) (T : TameWallTest g)
    {β : V → OneForm} (hβ : TameWallVariation g.radius β) (S : Set V)
    (hS : MeasurableSet S) (b C : ℝ)
    (h : ∀ p : TameWallLine g, (if p.point ∈ S then b else 0) - C ≤
      g.normalizedEvaluation (extDeriv β) p) :
    T.spatialMarginal.real S * b ≤ C := by
  classical
  let U := TameWallLine.point (g := g) ⁻¹' S
  have hU : MeasurableSet U := (TameWallLine.continuous_point g).measurable hS
  have hF := T.integrable_normalizedEvaluation
    ((DifferentialForm.contDiffOn_extDeriv_infty _ hβ.1.contDiffOn isOpen_univ).continuousOn.mono
      (subset_univ (closedBall 0 g.radius)))
  have hcomp : ∀ p, U.indicator (fun _ => b) p - C ≤ g.normalizedEvaluation (extDeriv β) p := by
    intro p
    simpa only [indicator, U, mem_preimage] using h p
  have hineq := integral_mono ((integrable_const b).indicator hU |>.sub (integrable_const C)) hF hcomp
  change (∫ p, U.indicator (fun _ => b) p - C ∂T.measure) ≤ T.evaluate (extDeriv β) at hineq
  rw [integral_sub ((integrable_const b).indicator hU) (integrable_const C), integral_indicator hU,
    setIntegral_const, integral_const, probReal_univ, one_smul, smul_eq_mul, T.evaluate_variation hβ] at hineq
  rw [Measure.real, T.spatialMarginal_apply hS]
  exact sub_nonpos.mp hineq

private theorem normalized_kernel_peak {M ε z : ℝ} (_hM : 0 ≤ M) (he : 0 < ε)
    (hz : 0 ≤ z) (hh : z ≤ M*ε) :
    (1 / (2*(1+M^2)^2)) / ε^2 ≤ ε^2 / (2*(ε^2+z^2)^2) := by
  have h : ε^2 + z^2 ≤ (1+M^2)*ε^2 := by nlinarith [pow_le_pow_left₀ hz hh 2]
  have h' := pow_le_pow_left₀ (by positivity) h 2
  rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith only [h']

private theorem divide_plane_bound {b C lo hi f w : ℝ} (hb : 0 ≤ b) (hC : 0 ≤ C)
    (hl : 0 < lo) (hw : lo ≤ w) (hw' : w ≤ hi) (hf : b-C ≤ f) :
    b/hi-C/lo ≤ f/w := by
  have hp := hl.trans_le hw
  calc
    _ ≤ b/w-C/w := sub_le_sub (div_le_div_of_nonneg_left hb hp hw')
      (div_le_div_of_nonneg_left hC hl hw)
    _ = (b-C)/w := (sub_div ..).symm
    _ ≤ _ := div_le_div_of_nonneg_right hf hp.le

/-- Every normalized positive interior-closed test satisfies the same moving
closed-ball estimate on any prescribed concentric compact subball of centres. -/
theorem TameWallGeometry.exists_uniform_movingCentre_mass (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    {r : ℝ} (hr : 0 ≤ r) (hrR : r < g.radius) :
    ∃ k C : ℝ, 0 < k ∧ 0 ≤ C ∧ ∀ (T : TameWallTest g) (y : V),
      y ∈ closedBall 0 r → ∀ ε : ℝ, 0 < ε → ε ≤ k →
        T.spatialMarginal.real (closedBall y ε) ≤ C*ε^2 := by
  have ht (x : V) (hx : x ∈ closedBall 0 g.radius) (u : V) : 0 ≤ ⟪j.I u,g.J x u⟫ := by
    by_cases h : u = 0
    · simp [h]
    · rw [← href]; exact (g.reference_pos x hx u h).le
  obtain ⟨M,L,hM,hL,hframe⟩ := j.exists_adapt_bounds g.J hJ g.sq_neg ht
  have hM₀ : 0 ≤ M := by linarith
  obtain ⟨N₀,hN₀⟩ := (isCompact_closedBall (0 : V) g.radius).exists_bound_of_continuousOn g.continuousOn_J
  let N := max N₀ 1
  have hN : 0 < N := lt_of_lt_of_le zero_lt_one (le_max_right ..)
  let w (p : TameWallPlane g.radius) := ⟪j.I p.vector,g.J p.point p.vector⟫
  have hcJ : Continuous (fun p : TameWallPlane g.radius => g.J p.point) :=
    g.continuousOn_J.comp_continuous (TameWallPlane.continuous_point _) fun p => p.point_mem
  have hw : Continuous w := (j.I.continuous.comp (TameWallPlane.continuous_vector _)).inner
    (hcJ.clm_apply (TameWallPlane.continuous_vector _))
  obtain ⟨lo,hlo,hlow⟩ := isCompact_univ.exists_forall_le' hw.continuousOn (a := 0)
    fun p _ => by dsimp [w]; rw [← href]; exact g.reference_pos _ p.point_mem _ p.vector_ne_zero
  let k := (g.radius-r)/4
  have hk : 0 < k := by dsimp [k]; linarith
  let χ : ContDiffBump (0 : V) := ⟨r+2*k, r+3*k, by linarith, by linarith⟩
  obtain ⟨D₀,hD₀⟩ := (χ.hasCompactSupport.fderiv (𝕜 := ℝ)).exists_bound_of_continuous
    ((χ.contDiff.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).continuous_fderiv one_ne_zero)
  let D := max D₀ 0
  have hD : 0 ≤ D := le_max_right ..
  let peak := 1/(2*(1+M^2)^2)
  let cost := L^2+D*M*N/k
  have hpeak : 0 < peak := by dsimp [peak]; positivity
  have hcost : 0 ≤ cost := by dsimp [cost]; positivity
  refine ⟨k,(cost/lo)*(N/peak),hk,by positivity,?_⟩
  intro T y hy ε hε he
  have hyK := (closedBall_subset_closedBall hrR.le) hy
  let P := j.adapt (g.J y)
  obtain ⟨hP,hchange⟩ := hframe y hyK
  let β (x : V) := χ x • j.primitive P y ε x
  have hβ : TameWallVariation g.radius β := by
    have hs : tsupport β ⊆ closedBall (0 : V) (r+3*k) :=
      (tsupport_smul_subset_left (χ : V → ℝ) _).trans (χ.tsupport_eq ▸ subset_rfl)
    refine ⟨χ.contDiff.smul (j.primitive_smooth P y hε),
      (isCompact_closedBall ..).of_isClosed_subset (isClosed_tsupport _) hs,
      hs.trans (closedBall_subset_ball ?_)⟩
    dsimp [k]; linarith
  have bound (p : TameWallPlane g.radius) :
      ((if p.point ∈ closedBall y ε then peak/ε^2 else 0) - cost) ≤
        extDeriv β p.point ![p.vector,g.J p.point p.vector] := by
    let x := p.point
    let u := p.vector
    let v := g.J x u
    let z := P (x-y)
    have hu : ‖u‖ = 1 := p.norm_vector
    have hv : ‖v‖ ≤ N := by
      have h := (g.J x).le_opNorm u
      rw [hu,mul_one] at h
      exact (h.trans (hN₀ _ p.point_mem)).trans (le_max_left ..)
    have hraw := j.primitive_lower P x y u v hε (hu ▸ (hP u).1)
      (hchange x p.point_mem u hu)
    let bulk := ε^2/(2*(ε^2+‖z‖^2)^2)
    have hbulk : 0 ≤ bulk := by dsimp [bulk]; positivity
    have herr : -(D*M*N/k) ≤ (fderiv ℝ (χ : V → ℝ) x u * ⟪j.I z,P v⟫ -
        fderiv ℝ (χ : V → ℝ) x v * ⟪j.I z,P u⟫)/(2*(ε^2+‖z‖^2)) := by
      by_cases hx : ‖x-y‖ ≤ k
      · have hxin : x ∈ ball (0 : V) χ.rIn := by
          rw [mem_ball_zero_iff]
          have hy' := mem_closedBall_zero_iff.mp hy
          have ht := norm_sub_le x y
          have hn := norm_add_le (x-y) y
          rw [sub_add_cancel] at hn
          change ‖x‖ < r+2*k
          linarith
        have hχeq : (χ : V → ℝ) =ᶠ[𝓝 x] fun _ => (1:ℝ) :=
          (isOpen_ball.eventually_mem hxin).mono fun t ht => χ.one_of_mem_closedBall (ball_subset_closedBall ht)
        rw [hχeq.fderiv_eq, fderiv_fun_const]
        change -(D*M*N/k) ≤ (0 * _ - 0 * _) / _
        simp only [zero_mul,sub_zero,zero_div,neg_nonpos]
        positivity
      · exact (abs_le.mp (j.cutoff_error_le P x y u v hε hk
          ((hD₀ x).trans (le_max_left ..)) (fun a => (hP a).2) hu hv
          ((le_of_not_ge hx).trans (hP (x-y)).1) hM₀)).1
    change _ ≤ extDeriv (fun t => χ t • j.primitive P y ε t) x ![u,v]
    rw [j.cutoff_primitive_extDeriv P y x u v hε (χ.contDiff.differentiable (n := ∞) (by simp) x)]
    have hb : χ x * (bulk - L^2) ≤ χ x * extDeriv (j.primitive P y ε) x ![u,v] :=
      mul_le_mul_of_nonneg_left hraw χ.nonneg
    have hχ1 : χ x ≤ 1 := χ.le_one
    have hχ0 : 0 ≤ χ x := χ.nonneg
    by_cases hx : p.point ∈ closedBall y ε
    · simp only [hx, ↓reduceIte]
      have hxy : ‖x-y‖ ≤ ε := by simpa only [mem_closedBall,dist_eq_norm] using hx
      have hxsmall : x ∈ closedBall (0 : V) χ.rIn := by
        rw [mem_closedBall_zero_iff]
        change ‖x‖ ≤ r+2*k
        have hn := norm_add_le (x-y) y
        rw [sub_add_cancel] at hn
        linarith [mem_closedBall_zero_iff.mp hy]
      rw [χ.one_of_mem_closedBall hxsmall,one_mul] at hb
      rw [χ.one_of_mem_closedBall hxsmall,one_mul]
      have hpk := normalized_kernel_peak hM₀ hε (norm_nonneg z)
        ((hP (x-y)).2.trans (mul_le_mul_of_nonneg_left hxy hM₀))
      dsimp only [peak,cost,bulk,z] at *
      linarith only [hpk,hb,herr]
    · simp only [hx, ↓reduceIte]
      dsimp only [cost,z] at *
      nlinarith only [hb,herr,mul_nonneg hχ0 hbulk,mul_nonneg (sub_nonneg.mpr hχ1) (sq_nonneg L)]
  have hmass := T.mass_le_of_variation g hβ (closedBall y ε) measurableSet_closedBall
    (peak/ε^2/N) (cost/lo) (by
      intro p
      obtain ⟨q,rfl⟩ := g.exists_markPlane p
      rw [g.markPlane_point,g.normalizedEvaluation_markPlane,href]
      have hwN : w q ≤ N := by
        calc
          _ ≤ ‖j.I q.vector‖ * ‖g.J q.point q.vector‖ := real_inner_le_norm ..
          _ ≤ N := by rw [j.norm_I,q.norm_vector,one_mul]
                      have h := (g.J q.point).le_opNorm q.vector
                      rw [q.norm_vector,mul_one] at h
                      exact (h.trans (hN₀ _ q.point_mem)).trans (le_max_left ..)
      have hh := divide_plane_bound (b := if q.point ∈ closedBall y ε then peak/ε^2 else 0)
        (by split <;> positivity) hcost hlo (hlow q (mem_univ _)) hwN (bound q)
      split_ifs at hh ⊢ <;> simpa only [zero_div] using hh)
  calc
    _ = (T.spatialMarginal.real (closedBall y ε) * (peak/ε^2/N)) * ((N/peak)*ε^2) := by field_simp
    _ ≤ (cost/lo)*((N/peak)*ε^2) := mul_le_mul_of_nonneg_right hmass (by positivity)
    _ = _ := by ring

end SmoothPoincare.QAF
