import SmoothPoincare.MasterTwo.WeightedMarkedAtlas
import SmoothPoincare.MasterTwo.WeightedOverlapCompletion
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-! # Overlap cutoffs and coordinate energies on the original marked atlas

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `4e46d2c`. Actual serving model and effort are unavailable. -/

noncomputable section
open Bundle DifferentialGeometry Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M V : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M} [T2Space M]
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {g : SmoothRiemannianMetric I M}
  [AddCommGroup V] [Module ℝ V]

/-- A coordinate pairing on one actual exterior gives a core/end pairing of the
same global tests. The cutoff depends on the original smooth radius. Its core
complement has compact support, and its end support lies inside the exterior
where the input comparisons hold. -/
theorem MarkedCartesianAtlas.overlapOfEnd (A : MarkedCartesianAtlas C e g)
    (P : IntegratedTestPairing (poleOpen p) V)
    (L : ℝ) (hL : A.R ≤ L)
    (B : PoleModel → V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (hB : ∀ a b, ContinuousOn (fun x => B x a b) {x | L < ‖x‖})
    (hSymm : ∀ x, L < ‖x‖ → ∀ a b, B x a b = B x b a)
    (K : ℝ) (hK : 1 ≤ K)
    (hcompare : ∀ x, L < ‖x‖ → ∀ a,
      B x a a ≤ K * P.pairing (A.param x) a a ∧
        P.pairing (A.param x) a a ≤ K * B x a a) :
    ∃ (O : OverlapTestPairing P) (T : ℝ), L < T ∧
      ContMDiff I 𝓘(ℝ) ∞ O.cutoff ∧
      tsupport O.cutoff ⊆ A.param '' {x | L < ‖x‖} ∧
      HasCompactSupport (fun q => 1 - O.cutoff q) ∧
      (∀ x, T ≤ ‖x‖ → O.cutoff (A.param x) = 1) ∧
      (∀ x, L < ‖x‖ → O.endPairing (A.param x) = B x) := by
  let U : Set PoleModel := {x | L < ‖x‖}
  let W : Set (poleOpen p) := A.param '' U
  have hsrc : U ⊆ A.param.source := fun x hx => A.source_mem x (hL.trans_lt hx)
  have hleft (x : PoleModel) (hx : x ∈ U) :
      A.param.symm.toPartialEquiv (A.param x) = x := A.param.left_inv (hsrc hx)
  have hWt : W ⊆ A.param.target := image_subset_iff.mpr (fun _ hx => A.param.map_source (hsrc hx))
  have hWinv : MapsTo A.param.symm W U := by
    rintro _ ⟨x, hx, rfl⟩
    rwa [hleft x hx]
  have hW : IsOpen W :=
    image_opens_isOpen A.param (U := ⟨U, isOpen_lt continuous_const continuous_norm⟩) hsrc
  have hr := e.smooth.continuous
  obtain ⟨b, hb⟩ := (A.compact_core L hL).bddAbove_image hr.continuousOn
  let t := max L b + 1
  have htL : L < t := (le_max_left L b).trans_lt (lt_add_one _)
  have htb : b < t := (le_max_right L b).trans_lt (lt_add_one _)
  have hlarge (q : poleOpen p) (hq : t ≤ e.radius q) : q ∈ W := by
    by_contra! hc
    exact (not_lt_of_ge (hb (mem_image_of_mem e.radius hc))) (htb.trans_le hq)
  let χ : poleOpen p → ℝ := fun q => Real.smoothTransition (e.radius q - t)
  have hχ : ContMDiff I 𝓘(ℝ) ∞ χ :=
    Real.smoothTransition.contDiff.contMDiff.comp (e.smooth.sub contMDiff_const)
  have hχW : tsupport χ ⊆ W := by
    refine (closure_minimal ?_ (isClosed_Ici.preimage hr)).trans (fun q hq => hlarge q hq)
    intro q hq
    change t ≤ e.radius q
    by_contra! hh
    exact hq (Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hh.le))
  have hχone (x : PoleModel) (hx : t + 1 ≤ ‖x‖) : χ (A.param x) = 1 := by
    change Real.smoothTransition (e.radius (A.param x) - t) = 1
    have hxr : A.R < ‖x‖ := hL.trans_lt (htL.trans ((lt_add_one t).trans_le hx))
    rw [A.radius_eq x hxr]
    exact Real.smoothTransition.one_of_one_le (by linarith)
  have hKcore : HasCompactSupport (fun q => 1 - χ q) := by
    apply HasCompactSupport.intro (A.compact_core (t + 1) (hL.trans (htL.trans (lt_add_one t)).le))
    intro q hq
    obtain ⟨x, hx, rfl⟩ : q ∈ A.param '' {x | t + 1 < ‖x‖} := by simpa only [mem_compl_iff, not_not] using hq
    rw [hχone x hx.le, sub_self]
  let O : OverlapTestPairing P := {
    cutoff := χ
    cutoff_continuous := hχ.continuous
    cutoff_nonneg := fun _ => Real.smoothTransition.nonneg _
    cutoff_le_one := fun _ => Real.smoothTransition.le_one _
    endPairing := fun q => B (A.param.symm q)
    end_symmetric := by
      intro q hq a b
      exact hSymm _ (hWinv (hχW (subset_tsupport χ hq))) a b
    end_continuous := by
      intro a b
      exact continuous_cutoff_mul_of_tsupport_subset hχ.continuous hW hχW
        ((hB a b).comp (A.param.symm.contMDiffOn.continuousOn.mono hWt) hWinv)
    constant := K
    one_le_constant := hK
    compare := by
      intro q hq a
      have hq' := hχW (subset_tsupport χ hq)
      obtain ⟨x, hx, rfl⟩ := hq'
      simpa only [hleft x hx] using hcompare x hx a }
  exact ⟨O, t + 1, htL.trans (lt_add_one t), hχ, hχW, hKcore, hχone,
    fun x hx => congrArg B (hleft x hx)⟩

end SmoothPoincare.MasterTwo
