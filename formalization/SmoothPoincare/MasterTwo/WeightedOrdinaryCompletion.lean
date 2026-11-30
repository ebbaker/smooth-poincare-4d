import SmoothPoincare.MasterTwo.WeightedGlobalChartSobolev
import SmoothPoincare.MasterTwo.WeightedGlobalTargetSobolev

/-! # Complex Cauchy sequences in the ordinary atlas Sobolev energies
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602. The finite chart integrals characterize the uniform completion
of the original complex tests at both orders of the marked operator. -/
noncomputable section
open DifferentialGeometry MeasureTheory Filter Set
open scoped Manifold Topology ContDiff ENNReal
namespace SmoothPoincare.MasterTwo
section Abstract
variable {X V : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
  [AddCommGroup V] [Module ℝ V] (P : IntegratedTestPairing X V) (μ : Measure X)
  [IsFiniteMeasureOnCompacts μ] [μ.IsOpenPosMeasure]

/-- The two-sided quadratic comparison on the real tests determines exactly
which sequences of complex tests are Cauchy. Both differences are taken
before localization and integration. -/
theorem complexSobolevTest_cauchy_iff (Q : V → ℝ≥0∞) {K : ℝ} (hK : 1 ≤ K)
    (h : ∀ a : V, let S := ∫⁻ q, ENNReal.ofReal (P.pairing q a a) ∂μ
      S ≤ ENNReal.ofReal K * Q a ∧ Q a ≤ ENNReal.ofReal K * S ∧ Q a < ⊤)
    (t : ℕ → V × V) :
    CauchySeq (fun n => complexSobolevTest P μ (t n)) ↔
      Tendsto (fun n : ℕ × ℕ => (Q ((t n.1).1 - (t n.2).1)).toReal +
        (Q ((t n.1).2 - (t n.2).2)).toReal) atTop (𝓝 0) := by
  let I₀ := complexSobolevTest P μ
  let H := fun a : V => ∫ q, P.pairing q a a ∂μ
  have hreal (a : V) : H a ≤ K*(Q a).toReal ∧ (Q a).toReal ≤ K*H a := by
    have hi := (P.continuous a a).integrable_of_hasCompactSupport (μ:=μ) (P.compact a a)
    have hh := h a
    dsimp only at hh
    rw [← ofReal_integral_eq_lintegral_ofReal hi (Eventually.of_forall fun q => P.nonneg q a)] at hh
    have hn : 0 ≤ H a := integral_nonneg fun q => P.nonneg q a
    change ENNReal.ofReal (H a) ≤ _ ∧ Q a ≤ ENNReal.ofReal K * ENNReal.ofReal (H a) ∧ _ at hh
    have hx := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hh.2.2.ne) hh.1
    have hy := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top ENNReal.ofReal_ne_top) hh.2.1
    simpa only [ENNReal.toReal_mul,ENNReal.toReal_ofReal (zero_le_one.trans hK),
      ENNReal.toReal_ofReal hn] using And.intro hx hy
  have hsub (u v : V × V) : I₀ u - I₀ v = I₀ (u.1-v.1,u.2-v.2) := by
    let J := integratedTestInclusion P μ
    have hu : J (u.1-v.1) = J u.1 - J v.1 := J.map_sub _ _
    have hv : J (u.2-v.2) = J u.2 - J v.2 := J.map_sub _ _
    change hilbertComplexPair (J u.1) (J u.2) - hilbertComplexPair (J v.1) (J v.2) =
      hilbertComplexPair (J (u.1-v.1)) (J (u.2-v.2))
    rw [hu,hv]
    ext x
    simp only [_root_.sub_apply,hilbertComplexPair_apply,inner_sub_left,Complex.ofReal_sub]
    ring
  let D := fun n : ℕ × ℕ => dist (I₀ (t n.1)) (I₀ (t n.2))
  let W := fun n : ℕ × ℕ => (Q ((t n.1).1 - (t n.2).1)).toReal +
        (Q ((t n.1).2 - (t n.2).2)).toReal
  have hn n : 0 ≤ W n := add_nonneg ENNReal.toReal_nonneg ENNReal.toReal_nonneg
  have hd (n : ℕ × ℕ) : 0 ≤ D n := dist_nonneg
  have hb n : W n ≤ (2*K)*(D n)^2 ∧ (D n)^2 ≤ (2*K)*W n := by
    let a := (t n.1).1-(t n.2).1
    let b := (t n.1).2-(t n.2).2
    have hs := complexSobolevTest_energy P μ a b
    change H a + H b ≤ 2*‖I₀ (a,b)‖^2 ∧ ‖I₀ (a,b)‖^2 ≤ 2*(H a + H b) at hs
    have he : D n = ‖I₀ (a,b)‖ := by
      change dist (I₀ (t n.1)) (I₀ (t n.2)) = _
      exact (dist_eq_norm (I₀ (t n.1)) (I₀ (t n.2))).trans (congrArg norm (hsub _ _))
    change (Q a).toReal+(Q b).toReal ≤ (2*K)*(D n)^2 ∧ (D n)^2 ≤ (2*K)*((Q a).toReal+(Q b).toReal)
    rw [he]
    have low := add_le_add (hreal a).2 (hreal b).2
    have high := add_le_add (hreal a).1 (hreal b).1
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left hs.1 (zero_le_one.trans hK),hs.2]
  refine (cauchySeq_iff_tendsto_dist_atTop_0 (u:=fun n => I₀ (t n))).trans ?_
  change Tendsto D atTop (𝓝 0) ↔ Tendsto W atTop (𝓝 0)
  constructor
  · intro ht
    apply squeeze_zero hn (fun n => (hb n).1)
    simpa only [zero_pow (by decide : 2 ≠ 0),mul_zero] using (ht.pow 2).const_mul (2*K)
  · intro ht
    have hv : Tendsto (fun n => Real.sqrt ((2*K)*W n)) atTop (𝓝 0) := by
      simpa only [mul_zero,Real.sqrt_zero] using (ht.const_mul (2*K)).sqrt
    exact squeeze_zero hd (fun n => Real.le_sqrt_of_sq_le (hb n).2) hv

end Abstract
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {d : RiemannianHodgeContract I g ν p s}
  {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
namespace MarkedFiniteAtlasNorms
variable (N : MarkedFiniteAtlasNorms d A)

/-- The complex source completion uses exactly the Cauchy sequences for
the ordinary localized first derivatives and values. -/
theorem ordinarySourceCauchy_iff (δ : ℝ) (t : ℕ → poleGaugeTests I (p:=p) × poleGaugeTests I (p:=p)) :
    let Q := fun a => ∫⁻ q, ENNReal.ofReal (N.ordinarySourceDensity δ q a) ∂μ
    CauchySeq (fun n => complexSobolevTest (N.source δ).pairing μ (t n)) ↔
      Tendsto (fun n : ℕ × ℕ => (Q ((t n.1).1 - (t n.2).1)).toReal +
        (Q ((t n.1).2 - (t n.2).2)).toReal) atTop (𝓝 0) := by
  obtain ⟨K,hK,h⟩ := N.ordinarySourceLIntegral_compare δ
  exact complexSobolevTest_cauchy_iff _ _ _ hK (fun a =>
    ⟨(h a).1,(h a).2,N.ordinarySourceLIntegral_lt_top δ a⟩) t

/-- One smooth core frame before all weights yields the ordinary order-zero
Cauchy criterion for the complex target completion. -/
theorem ordinaryTargetCauchy_iff :
    ∃ b : N.core.centers → Fin 3 → DifferentialForm I (poleOpen p) 2,
      (∀ i, ∃ U : Set (poleOpen p), IsOpen U ∧ tsupport (N.cutoff (.inl i)) ⊆ U ∧
        ∀ (a : DifferentialForm I (poleOpen p) 2) j, ContMDiffOn I 𝓘(ℝ) ∞
          (fun q => markedCoreProjectedRead d e (b i) a q j) U) ∧
      ∀ η (t : ℕ → poleGaugeTargetTests I d × poleGaugeTargetTests I d),
        let Q := fun u => ∫⁻ q, ENNReal.ofReal (N.ordinaryTargetDensity b η q u) ∂μ
        CauchySeq (fun n => complexSobolevTest (N.target η).pairing μ (t n)) ↔
          Tendsto (fun n : ℕ × ℕ => (Q ((t n.1).1 - (t n.2).1)).toReal +
            (Q ((t n.1).2 - (t n.2).2)).toReal) atTop (𝓝 0) := by
  obtain ⟨b,hb,K,hK,h⟩ := N.ordinaryTargetLIntegral_compare
  exact ⟨b,hb,fun η t => complexSobolevTest_cauchy_iff _ _ _ hK (h η) t⟩
end MarkedFiniteAtlasNorms
end SmoothPoincare.MasterTwo
