import SmoothPoincare.MasterTwo.MarkedPoleSpace
import SmoothPoincare.MasterTwo.ConformalHodgeContract
import DifferentialGeometry.Geometry.Metric.Comparison.DistanceScaling
import DifferentialGeometry.Geometry.Metric.Distance.Topology

/-! # Conformal invariance of the marked quartic-growth space

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The deleted submanifold and ambient marked point are fixed. The comparison uses
the length distances of the two metrics and the same smooth form on the puncture.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Metric Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- Rescaling a tangent frame rescales each of the six increasing components by `c ^ 2`. -/
theorem poleFormComponents_smul_frame (c : ℝ) (e : Fin 4 → PoleModel) (α : PoleTwoForm) :
    poleFormComponents (fun i => c • e i) α = c ^ 2 • poleFormComponents e α := by
  apply WithLp.ofLp_injective 2
  funext ij
  change α ![c • e ij.val.1, c • e ij.val.2] = c ^ 2 • α ![e ij.val.1, e ij.val.2]
  have hvec : ![c • e ij.val.1, c • e ij.val.2] =
      fun i : Fin 2 => c • (![e ij.val.1, e ij.val.2] : Fin 2 → PoleModel) i := by
    funext i
    fin_cases i <;> rfl
  rw [hvec]
  simpa only [Fin.prod_univ_two, pow_two] using
    α.map_smul_univ (fun _ => c) ![e ij.val.1, e ij.val.2]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]

private theorem conformalMetric_neg (g : SmoothRiemannianMetric I M)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) :
    conformalMetricOfContDiff (conformalMetricOfContDiff g f hf) (-f) hf.neg = g := by
  apply SmoothRiemannianMetric.ext_inner
  intro x u v
  simp only [conformalMetricOfContDiff_inner, Pi.neg_apply]
  rw [← mul_assoc, ← Real.exp_add, mul_neg, neg_add_cancel, Real.exp_zero, one_mul]

private theorem exp_sq (t : ℝ) : Real.exp t ^ 2 = Real.exp (2 * t) := by
  rw [pow_two, ← Real.exp_add, two_mul]

private theorem conformalDistance_toReal_le [PreconnectedSpace M]
    (g : SmoothRiemannianMetric I M) (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (K : ℝ) (hK : ∀ x, f x ≤ K) (x y : M) :
    (riemannianEDistOf (conformalMetricOfContDiff g f hf) x y).toReal ≤
      Real.exp K * (riemannianEDistOf g x y).toReal := by
  have hquad (z : M) (v : TangentSpace I z) :
      (conformalMetricOfContDiff g f hf).inner z v v ≤ Real.exp (2 * K) * g.inner z v v := by
    rw [conformalMetricOfContDiff_inner]
    refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr ?_) ?_
    · linarith only [hK z]
    · by_cases hv : v = 0
      · simp [hv]
      · exact (g.pos z v hv).le
  have hd := edistOf_le_of_quad g (conformalMetricOfContDiff g f hf)
    (Real.exp_pos (2 * K)) hquad x y
  rw [← exp_sq, Real.sqrt_sq (Real.exp_pos K).le] at hd
  have hfinite : ENNReal.ofReal (Real.exp K) * riemannianEDistOf g x y ≠ ⊤ :=
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top (riemannianEDistOf_ne_top g x y)
  simpa only [ENNReal.toReal_mul, ENNReal.toReal_ofReal (Real.exp_pos K).le] using
    (ENNReal.toReal_le_toReal (riemannianEDistOf_ne_top _ x y) hfinite).mpr hd

variable [T2Space M] [CompactSpace M] [PreconnectedSpace M]

private theorem riemannianDistance_pos (g : SmoothRiemannianMetric I M) {x y : M}
    (hxy : x ≠ y) : 0 < (riemannianEDistOf g x y).toReal := by
  let : PseudoMetricSpace M := g.toPseudoMetricSpace
  let : MetricSpace M := MetricSpace.ofT0PseudoMetricSpace M
  exact dist_pos.mpr hxy

private theorem quarticGrowth_conformal_forward
    (g : SmoothRiemannianMetric I M) (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (p : M) (α : DifferentialForm I (poleOpen p) 2)
    (hg : HasQuarticPoleGrowth I g p α) :
    HasQuarticPoleGrowth I (conformalMetricOfContDiff g f hf) p α := by
  let g' := conformalMetricOfContDiff g f hf
  obtain ⟨q, _, hq⟩ := isCompact_univ.exists_isMaxOn ⟨p, mem_univ p⟩
    hf.continuous.abs.continuousOn
  let K := |f q|
  have hF (z : M) : f z ≤ K := (le_abs_self _).trans (hq (mem_univ z))
  have hnegF (z : M) : -f z ≤ K := (neg_le_abs _).trans (hq (mem_univ z))
  rcases hg with ⟨C, hC, hbound⟩
  refine ⟨Real.exp (2 * K) * C * Real.exp K ^ 4,
    mul_nonneg (mul_nonneg (Real.exp_pos _).le hC) (pow_nonneg (Real.exp_pos _).le _), ?_⟩
  filter_upwards [hbound] with x hx
  intro e he
  let e' : Fin 4 → PoleModel := fun i => Real.exp (f x.val) • e i
  have he' (i j : Fin 4) : g.inner x.val (e' i) (e' j) = if i = j then 1 else 0 := by
    let u : TangentSpace I x.val := e i
    let v : TangentSpace I x.val := e j
    change g.inner x.val (Real.exp (f x.val) • u) (Real.exp (f x.val) • v) = _
    rw [map_smul (g.inner x.val), smul_apply, map_smul, smul_eq_mul,
      smul_eq_mul, ← mul_assoc, ← pow_two, exp_sq, ← conformalMetricOfContDiff_inner g f hf]
    exact he i j
  have hcomp : ‖poleFormComponents e' (α x)‖ =
      Real.exp (2 * f x.val) * ‖poleFormComponents e (α x)‖ := by
    let a : PoleTwoForm := α x
    change ‖poleFormComponents (fun i => Real.exp (f x.val) • e i) a‖ =
      Real.exp (2 * f x.val) * ‖poleFormComponents e a‖
    rw [poleFormComponents_smul_frame, norm_smul, Real.norm_of_nonneg (sq_nonneg _), exp_sq]
  have hnorm : ‖poleFormComponents e (α x)‖ =
      Real.exp (-(2 * f x.val)) * ‖poleFormComponents e' (α x)‖ := by
    rw [hcomp, ← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
  have hweight : Real.exp (-(2 * f x.val)) ≤ Real.exp (2 * K) := by
    apply Real.exp_le_exp.mpr
    linarith only [hnegF x.val]
  let r := (riemannianEDistOf g p x.val).toReal
  let r' := (riemannianEDistOf g' p x.val).toReal
  have hne : p ≠ x.val := Ne.symm x.property
  have hr : 0 < r := riemannianDistance_pos I g hne
  have hr' : 0 < r' := riemannianDistance_pos I g' hne
  have hd : r' ≤ Real.exp K * r := conformalDistance_toReal_le I g f hf K hF p x.val
  have hpow : r' ^ 4 ≤ Real.exp K ^ 4 * r ^ 4 := by
    rw [← mul_pow]
    exact pow_le_pow_left₀ hr'.le hd 4
  have hrad : (r ^ 4)⁻¹ ≤ Real.exp K ^ 4 * (r' ^ 4)⁻¹ := by
    rw [← div_eq_mul_inv, inv_eq_one_div, div_le_div_iff₀ (pow_pos hr _) (pow_pos hr' _),
      one_mul]
    exact hpow
  calc
    ‖poleFormComponents e (α x)‖ =
        Real.exp (-(2 * f x.val)) * ‖poleFormComponents e' (α x)‖ := hnorm
    _ ≤ Real.exp (2 * K) * ‖poleFormComponents e' (α x)‖ :=
      mul_le_mul_of_nonneg_right hweight (norm_nonneg _)
    _ ≤ Real.exp (2 * K) * (C * (r ^ 4)⁻¹) :=
      mul_le_mul_of_nonneg_left (hx e' he') (Real.exp_pos _).le
    _ ≤ Real.exp (2 * K) * C * Real.exp K ^ 4 * (r' ^ 4)⁻¹ := by
      rw [mul_assoc (Real.exp (2 * K) * C), ← mul_assoc (Real.exp (2 * K))]
      exact mul_le_mul_of_nonneg_left hrad (mul_nonneg (Real.exp_pos _).le hC)

/-- The same form on the actual puncture has quartic growth in both conformal scales. -/
theorem hasQuarticPoleGrowth_conformal_iff
    (g : SmoothRiemannianMetric I M) (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (p : M) (α : DifferentialForm I (poleOpen p) 2) :
    HasQuarticPoleGrowth I (conformalMetricOfContDiff g f hf) p α ↔
      HasQuarticPoleGrowth I g p α := by
  constructor
  · intro h
    have h' := quarticGrowth_conformal_forward I (conformalMetricOfContDiff g f hf) (-f) hf.neg p α h
    rwa [conformalMetric_neg I g f hf] at h'
  · exact quarticGrowth_conformal_forward I g f hf p α

variable [I.Boundaryless] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {p : M} {s : PoleFibreScale}

/-- Closedness, self-duality and quartic growth give the same whole submodule after rescaling. -/
theorem poleSpace_conformal (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) :
    poleSpace I (d.conformal I f hf) = poleSpace I d := by
  apply Submodule.ext
  intro α
  simp only [mem_poleSpace, RiemannianHodgeContract.conformal_scale,
    PoleFibreScale.conformal_formStar, hasQuarticPoleGrowth_conformal_iff I g f hf p α]

/-- A supplied compatible conformal contract gives the same space as the canonical one. -/
theorem poleSpace_conformal_of_compatible (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) {s' : PoleFibreScale}
    (e : RiemannianHodgeContract I (conformalMetricOfContDiff g f hf)
      (conformalTopForm I ν f hf) p s') : poleSpace I e = poleSpace I d := by
  obtain rfl := (d.conformal_nonempty_iff I f hf s').mp ⟨e⟩
  calc
    poleSpace I e = poleSpace I (d.conformal I f hf) := by
      apply Submodule.ext
      intro α
      simp only [mem_poleSpace, e.scale_unique I (d.conformal I f hf)]
    _ = poleSpace I d := poleSpace_conformal I d f hf

end SmoothPoincare.MasterTwo
