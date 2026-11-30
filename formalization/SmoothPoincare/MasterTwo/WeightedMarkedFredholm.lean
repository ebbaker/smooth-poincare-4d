import SmoothPoincare.MasterTwo.WeightedPunctureCompletionChiral
import SmoothPoincare.MasterTwo.WeightedScalarResolutionDirect
import SmoothPoincare.MasterTwo.WeightedFredholmCriterion

/-! # Analytic hypotheses for the actual marked gauge family
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The end-pencil comparison and the Fredholm/stability imports remain explicit,
as do the two independent midpoint vanishing statements. -/
noncomputable section
open DifferentialGeometry Set MeasureTheory
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- A genuine nonzero complex homogeneous solution of the frozen first-order system. -/
def HasFlatGaugeMode (q : ℂ) : Prop :=
  ∃ a : PoleModel → Fin 4 → ℂ, (∀ j, FlatScalarHomogeneous q (fun x => a x j)) ∧
    (∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).re) x) ∧
    (∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).im) x) ∧
    (∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).re) x = 0) ∧
    (∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).im) x = 0) ∧
    ∃ x, x ≠ 0 ∧ a x ≠ 0

theorem noFlatGaugeMode {q : ℂ} (hlo : -3 < q.re) (hhi : q.re < 0) : ¬ HasFlatGaugeMode q := by
  rintro ⟨a, hhom, hr, hi, hDr, hDi, x, hx, hn⟩
  exact hn (flatIndicial_openStrip hlo hhi a hhom hr hi hDr hDi x hx)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- The unique bounded realization of the marked geometric differential at each weight. -/
def markedGaugeRealization (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) :
    PoleGaugeSobolevCompletion I e g δ →L[ℝ] PoleGaugeL2Completion I d e δ :=
  (existsUnique_poleGaugeBoundedRealization I d e δ).exists.choose

theorem markedGaugeRealization_test (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) (a : poleGaugeTests I (p := p)) :
    markedGaugeRealization d e δ (integratedTestInclusion (poleGaugePotentialPairing I e g δ)
      (poleGaugeVolume I e g) a) = integratedTestInclusion (poleGaugeTargetPairing I d e δ)
        (poleGaugeVolume I e g) (poleGaugeDifferential I d e a) :=
  (existsUnique_poleGaugeBoundedRealization I d e δ).exists.choose_spec a

/-- Conditional application on the closed segment from the midpoint to δ.
The pencil supplier uses the frequency in exp(iλz). The stability supplier
concerns the primal kernel and the orthogonal annihilator in the Hilbert target. -/
theorem markedGaugeInverse_of_pencil_stability_midpoint
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (δ : ℝ) (hlo : -3 < δ) (hhi : δ < 0)
    (exceptional : Set ℝ)
    (pencil : ∀ t ∈ exceptional, ∃ freq : ℂ, t = -freq.im ∧ HasFlatGaugeMode (Complex.I * freq))
    (fredholm : ∀ t, t ∉ exceptional → (markedGaugeRealization d e t).IsFredholm)
    (stability : (∀ t ∈ uIcc (-(3/2) : ℝ) δ, t ∉ exceptional) →
      ((markedGaugeRealization d e (-(3/2))).ker = ⊥ → (markedGaugeRealization d e δ).ker = ⊥) ∧
      ((markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥ → (markedGaugeRealization d e δ).rangeᗮ = ⊥))
    (primalMid : (markedGaugeRealization d e (-(3/2))).ker = ⊥)
    (adjointMid : (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ := by
  have hav (t : ℝ) (ht : t ∈ uIcc (-(3/2) : ℝ) δ) : t ∉ exceptional := by
    intro hex
    obtain ⟨freq, hfreq, hm⟩ := pencil t hex
    have ht' : min (-(3/2) : ℝ) δ ≤ t ∧ t ≤ max (-(3/2) : ℝ) δ := ht
    have htl : -3 < t := (lt_min (by norm_num) hlo).trans_le ht'.1
    have htr : t < 0 := ht'.2.trans_lt (max_lt (by norm_num) hhi)
    have hRe : (Complex.I * freq).re = t := by simp [Complex.mul_re, hfreq]
    exact noFlatGaugeMode (hRe.symm ▸ htl) (hRe.symm ▸ htr) hm
  obtain ⟨hk, ha⟩ := stability hav
  have hf := fredholm δ (hav δ right_mem_uIcc)
  have hs : (markedGaugeRealization d e δ).range = ⊤ := by
    rw [← hf.isClosed_range.submodule_topologicalClosure_eq,
      ← Submodule.orthogonal_orthogonal_eq_closure, ha adjointMid, Submodule.bot_orthogonal_eq_top]
  exact ⟨ContinuousLinearEquiv.ofBijective _ (hk primalMid) hs, rfl⟩

end SmoothPoincare.MasterTwo
