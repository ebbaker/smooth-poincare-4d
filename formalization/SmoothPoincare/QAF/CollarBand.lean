import SmoothPoincare.QAF.CartesianRadialPrimitive
import SmoothPoincare.QAF.DyadicPerturbation

/-! # A closed two-sided band, uniform in angle and interpolation time
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.QAF

local notation "S³" => Metric.sphere (0 : PoleModel) 1

/-- An open spacetime condition holding on the entire cut persists on one
closed radial band for every time in the closed interpolation interval. -/
theorem exists_closedRadialBand {s : ℝ} (hs : 0 < s) {P : Set (ℝ × PoleModel)}
    (hP : ∀ (t : ℝ), t ∈ Icc (0 : ℝ) 1 → ∀ n : S³,
      P ∈ 𝓝 (t, shellSphereParameter s n)) :
    ∃ d > 0, 2*d < s ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ x : PoleModel,
      |‖x‖ - s| ≤ 2*d → (t, x) ∈ P := by
  let g (z : ℝ × (ℝ × S³)) : ℝ × PoleModel := (z.2.1, z.1 • z.2.2.val)
  have hg : Continuous g := (continuous_fst.comp continuous_snd).prodMk
    (continuous_fst.smul (continuous_subtype_val.comp (continuous_snd.comp continuous_snd)))
  have hmem : ({s} : Set ℝ) ×ˢ (Icc (0 : ℝ) 1 ×ˢ (univ : Set S³)) ⊆
      g ⁻¹' interior P := by
    rintro ⟨r, t, n⟩ ⟨hr, ht, -⟩
    rw [mem_singleton_iff] at hr
    change r = s at hr
    subst r
    exact mem_interior_iff_mem_nhds.mpr (hP t ht n)
  obtain ⟨U,V,hU,_,hsU,hKV,hUV⟩ := generalized_tube_lemma isCompact_singleton
    (isCompact_Icc.prod isCompact_univ) (isOpen_interior.preimage hg) hmem
  obtain ⟨ε,hε,hball⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds (hsU (mem_singleton s)))
  let d := min ε s / 4
  have hd : 0 < d := by dsimp [d]; positivity
  have hε' : 2*d < ε := by dsimp [d]; linarith [min_le_left ε s]
  have hs' : 2*d < s := by dsimp [d]; linarith [min_le_right ε s]
  refine ⟨d, hd, hs', ?_⟩
  intro t ht x hx
  have hn : x ≠ 0 := norm_pos_iff.mp (by linarith [(abs_le.mp hx).1])
  have hnorm : ‖x‖ ∈ U := hball (by simpa [Real.dist_eq] using hx.trans_lt hε')
  have hl := hUV (show (‖x‖, t, cartesianDirection x) ∈ U ×ˢ V from
    ⟨hnorm, hKV ⟨ht, mem_univ _⟩⟩)
  change (t, ‖x‖ • (cartesianDirection x).val) ∈ interior P at hl
  rw [cartesianDirection_val hn, smul_inv_smul₀ (norm_ne_zero_iff.mpr hn)] at hl
  exact interior_subset hl

/-- The straight interpolation between the two actual Cartesian curvatures. -/
def collarInterpolation (F G : PoleModel → PoleTwoForm) (z : ℝ × PoleModel) : PoleTwoForm :=
  (1-z.1) • F z.2 + z.1 • G z.2

theorem collarInterpolation_contDiffAt {F G : PoleModel → PoleTwoForm} {z : ℝ × PoleModel}
    (hF : ContDiffAt ℝ ∞ F z.2) (hG : ContDiffAt ℝ ∞ G z.2) :
    ContDiffAt ℝ ∞ (collarInterpolation F G) z :=
  (contDiffAt_const.sub contDiffAt_fst).smul (hF.comp z contDiffAt_snd) |>.add
    (contDiffAt_fst.smul (hG.comp z contDiffAt_snd))

end SmoothPoincare.QAF
