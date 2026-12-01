import SmoothPoincare.MasterTwo.SmoothRelativeApproximation
import SmoothPoincare.MasterTwo.RelativeBoundaryCollar
import SmoothPoincare.MasterTwo.ClosedSimplexBoundaryExtension

/-! # Relative approximation when only the boundary values admit a smooth extension

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
-/

noncomputable section

open Set
open scoped ContDiff Manifold Topology ContinuousMap

namespace SmoothPoincare.MasterTwo

variable {P F E H M : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [FiniteDimensional ℝ P]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ E H}

/-- A continuous lift into an open smooth retract on a compact set can be smoothed
relative to a prescribed closed set if its trace there has a smooth vector extension.
The lift may be nonsmooth arbitrarily close to the prescribed set. -/
theorem smoothRelativeApproximation_of_boundary_trace
    {K B : Set P} (hK : IsCompact K) (hB : IsClosed B)
    {U : Set F} (hU : IsOpen U) (r : F → M) (hr : ContMDiffOn 𝓘(ℝ,F) I ∞ r U)
    (old : C(K,M)) {f g : P → F} (hf : Continuous f) (htube : MapsTo f K U)
    (hold : ∀ x : K, r (f x) = old x) (hg : ContDiff ℝ ∞ g) (htrace : EqOn g f B) :
    ∃ (V : Set P) (G : P → M) (s : C(K,M)), IsOpen V ∧ K ⊆ V ∧
      ContMDiffOn 𝓘(ℝ,P) I ∞ G V ∧ (∀ x : K, G x = s x) ∧
      EqOn s old {x : K | (x : P) ∈ B} ∧ old.HomotopicRel s {x : K | (x : P) ∈ B} := by
  obtain ⟨W,f₁,hW,hBW,hf₁,hs₁,_,hfix,hmem,hline,hstat⟩ :=
    exists_continuous_smoothNear_boundary_in_tube hK hB hU hf hg htrace htube
  let mid : C(K,M) := ⟨fun x => r (f₁ x),
    (hr.continuousOn.comp hf₁.continuousOn hmem).domRestrict⟩
  obtain ⟨a,V,s,_,hV,hKV,_,ha,heq,hrel,H₂,-⟩ :=
    smoothRelativeApproximation_of_openRetract hK hB (hW.mem_nhdsSet.mpr hBW) hU r hr mid
      hf₁ hs₁ hmem (fun _ => rfl)
  let line (p : unitInterval × K) := AffineMap.lineMap (f p.2) (f₁ p.2) (p.1 : ℝ)
  have hl : Continuous line := by dsimp [line, AffineMap.lineMap_apply]; fun_prop
  have hmaps : MapsTo line univ U := fun x _ => hline x.2 x.2.property x.1 x.1.property
  let H₁ : old.HomotopyRel mid {x : K | (x : P) ∈ B} := {
    toFun := r ∘ line
    continuous_toFun := continuousOn_univ.mp (hr.continuousOn.comp hl.continuousOn hmaps)
    map_zero_left := fun x => by simpa [line, Function.comp_def] using hold x
    map_one_left := fun x => by
      change r (AffineMap.lineMap (f x) (f₁ x) (1 : ℝ)) = r (f₁ x)
      simp
    prop' := fun t x hx => by
      change r (AffineMap.lineMap (f x) (f₁ x) (t : ℝ)) = old x
      rw [hstat _ hx, hold] }
  refine ⟨V,r ∘ a,s,hV,hKV,ha,fun x => (heq x).symm,?_,⟨H₁.trans H₂⟩⟩
  intro x hx
  rw [hrel hx]
  change r (f₁ x) = old x
  rw [hfix hx, hold]

end SmoothPoincare.MasterTwo
