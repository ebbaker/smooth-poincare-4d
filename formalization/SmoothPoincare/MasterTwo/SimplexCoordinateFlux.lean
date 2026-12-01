import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-! # Coordinate flux through the reduced barycentric simplex

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 6945e9e. Selected lead GPT-6.2 Astra/ultra. Exact serving settings unavailable.
-/

open MeasureTheory Set
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo

private theorem mem_insertNth_simplex {n : ℕ} (i : Fin (n+1)) (x : Fin n → ℝ) (t : ℝ) :
    i.insertNth t x ∈ reducedBarycentricSimplex (n+1) ↔
      x ∈ reducedBarycentricSimplex n ∧ t ∈ Icc 0 (1 - ∑ j, x j) := by
  change ((∀ j, 0 ≤ i.insertNth (α := fun _ => ℝ) t x j) ∧ ∑ j, i.insertNth (α := fun _ => ℝ) t x j ≤ 1) ↔ _
  rw [i.forall_iff_succAbove, Fin.sum_univ_succAbove _ i]
  simp only [Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove]
  change _ ↔ ((∀ j, 0 ≤ x j) ∧ ∑ j, x j ≤ 1) ∧ 0 ≤ t ∧ t ≤ 1 - ∑ j, x j
  constructor
  · rintro ⟨⟨ht, hx⟩, hs⟩
    exact ⟨⟨hx, by linarith⟩, ht, by linarith⟩
  · rintro ⟨⟨hx, _⟩, ht, hs⟩
    exact ⟨⟨ht, hx⟩, by linarith⟩

/-- Fubini in any one of the ordered barycentric coordinates. Both measures are the
original Lebesgue volumes and the sloping endpoint is included. -/
theorem integral_reducedSimplex_slice {n : ℕ} (i : Fin (n+1)) (g : (Fin (n+1) → ℝ) → ℝ)
    (hg : IntegrableOn g (reducedBarycentricSimplex (n+1))) :
    (∫ z in reducedBarycentricSimplex (n+1), g z) =
      ∫ x in reducedBarycentricSimplex n, ∫ t in Icc 0 (1 - ∑ j, x j), g (i.insertNth t x) := by
  classical
  let D := reducedBarycentricSimplex (n+1)
  let h := D.indicator g
  have hm := (isCompact_reducedBarycentricSimplex (n+1)).measurableSet
  have hD : Integrable h volume := (integrable_indicator_iff hm).mpr hg
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n+1) => ℝ) i
  have he := (volume_preserving_piFinSuccAbove (fun _ : Fin (n+1) => ℝ) i).symm
  have hi : Integrable (h ∘ e.symm) volume := (he.integrable_comp_emb e.symm.measurableEmbedding).mpr hD
  rw [← integral_indicator hm, ← he.integral_comp' h]
  change (∫ p, (h ∘ e.symm) p ∂(volume.prod volume)) = _
  rw [integral_prod_symm _ hi, ← integral_indicator (isCompact_reducedBarycentricSimplex n).measurableSet]
  apply integral_congr_ae
  filter_upwards with x
  by_cases hx : x ∈ reducedBarycentricSimplex n
  · rw [indicator_of_mem hx, ← integral_indicator measurableSet_Icc]
    apply integral_congr_ae
    filter_upwards with t
    change D.indicator g (i.insertNth t x) = _
    by_cases ht : t ∈ Icc 0 (1 - ∑ j, x j)
    · rw [indicator_of_mem ((mem_insertNth_simplex i x t).mpr ⟨hx, ht⟩), indicator_of_mem ht]
    · rw [indicator_of_notMem (mt (fun hz => ((mem_insertNth_simplex i x t).mp hz).2) ht),
        indicator_of_notMem ht]
  · rw [indicator_of_notMem hx]
    apply integral_eq_zero_of_ae
    filter_upwards with t
    change D.indicator g (i.insertNth t x) = 0
    exact indicator_of_notMem (mt (fun hz => ((mem_insertNth_simplex i x t).mp hz).1) hx) _

set_option backward.isDefEq.respectTransparency false in
private theorem insertNth_hasDeriv {n : ℕ} (i : Fin (n+1)) (x : Fin n → ℝ) (t : ℝ) :
    HasDerivAt (fun s : ℝ => i.insertNth (α := fun _ => ℝ) s x) (Pi.single i 1) t := by
  apply hasDerivAt_pi.mpr
  rw [i.forall_iff_succAbove]
  constructor
  · simp only [Fin.insertNth_apply_same, Pi.single_eq_same]
    exact hasDerivAt_id t
  · intro j
    simpa [Pi.single_eq_of_ne (i.succAbove_ne j)] using (hasDerivAt_const t (x j))

/-- One signed flux component on an arbitrary simplex. The upper graph uses coordinate
`i` as its dependent variable; the lower face is parametrized with that coordinate zero. -/
theorem integral_partial_reducedSimplex {n : ℕ} (i : Fin (n+1)) (f : (Fin (n+1) → ℝ) → ℝ)
    (hf : ContDiffOn ℝ 1 f (reducedBarycentricSimplex (n+1))) :
    (∫ z in reducedBarycentricSimplex (n+1),
      fderivWithin ℝ f (reducedBarycentricSimplex (n+1)) z (Pi.single i 1)) =
      ∫ x in reducedBarycentricSimplex n,
        f (i.insertNth (1 - ∑ j, x j) x) - f (i.insertNth 0 x) := by
  let D := reducedBarycentricSimplex (n+1)
  let g := fun z => fderivWithin ℝ f D z (Pi.single i 1)
  have hc : ContinuousOn g D :=
    (hf.continuousOn_fderivWithin (uniqueDiffOn_reducedBarycentricSimplex _) le_rfl).clm_apply
      continuousOn_const
  have hcomp := isCompact_reducedBarycentricSimplex (n+1)
  rw [integral_reducedSimplex_slice i g (hc.integrableOn_compact hcomp)]
  apply setIntegral_congr_fun (isCompact_reducedBarycentricSimplex n).measurableSet
  intro x hx
  let b := 1 - ∑ j, x j
  have hb : 0 ≤ b := sub_nonneg.mpr hx.2
  let c := fun s : ℝ => i.insertNth (α := fun _ => ℝ) s x
  have hmaps : MapsTo c (Icc 0 b) D := fun s hs => (mem_insertNth_simplex i x s).mpr ⟨hx, hs⟩
  have cc : Continuous c := continuous_iff_continuousAt.mpr fun s => (insertNth_hasDeriv i x s).continuousAt
  change (∫ t in Icc 0 b, g (c t)) = f (c b) - f (c 0)
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hb]
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hb (hf.continuousOn.comp cc.continuousOn hmaps)
  · intro t ht
    have hder := (hf.differentiableOn (by decide) (c t) (hmaps (Ioo_subset_Icc_self ht))).hasFDerivWithinAt
    exact hder.comp_hasDerivAt t (insertNth_hasDeriv i x t)
      (Filter.mem_of_superset (Icc_mem_nhds ht.1 ht.2) hmaps)
  · exact ContinuousOn.intervalIntegrable_of_Icc hb (hc.comp cc.continuousOn hmaps)

end SmoothPoincare.MasterTwo
