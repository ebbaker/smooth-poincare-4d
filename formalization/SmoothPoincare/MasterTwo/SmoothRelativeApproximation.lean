import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Affine.AddTorsor
import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods

/-! # Relative approximation through an open smooth retract

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Actual serving model and effort are unavailable.
-/

noncomputable section

open Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {P F E H M : Type*}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [FiniteDimensional ℝ P]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H}

/-- A smooth approximation preserving the chosen closed subset, after retraction
from an open tube. The continuous ambient extension `f` is already smooth near
`S`. Its retraction agrees with the given continuous map on the entire compact
parameter set `K`. The output homotopy fixes `S ∩ K` pointwise. -/
theorem smoothRelativeApproximation_of_openRetract
    {K S U : Set P} (hK : IsCompact K) (hS : IsClosed S) (hU : U ∈ 𝓝ˢ S)
    {tube : Set F} (htube : IsOpen tube) (retract : F → M)
    (hretract : ContMDiffOn 𝓘(ℝ, F) I ∞ retract tube)
    (old : C(K, M)) {f : P → F} (hf : Continuous f) (hfU : ContDiffOn ℝ ∞ f U)
    (hfTube : MapsTo f K tube) (hfOld : ∀ x : K, retract (f x) = old x) :
    ∃ (a : P → F) (V : Set P) (smoothed : C(K, M)),
      ContDiff ℝ ∞ a ∧ IsOpen V ∧ K ⊆ V ∧ MapsTo a V tube ∧
      ContMDiffOn 𝓘(ℝ, P) I ∞ (retract ∘ a) V ∧
      (∀ x : K, smoothed x = retract (a x)) ∧
      EqOn smoothed old {x : K | (x : P) ∈ S} ∧
      ∃ hom : old.HomotopyRel smoothed {x : K | (x : P) ∈ S},
        ∀ (t : unitInterval) (x : K),
          hom (t, x) = retract (AffineMap.lineMap (f x) (a x) (t : ℝ)) := by
  obtain ⟨δ, hδ, htδ⟩ := (hK.image hf).exists_thickening_subset_open htube hfTube.image_subset
  obtain ⟨a, ha, hclose, hfixed, -⟩ := hf.exists_contDiff_approx_and_eqOn ⊤
    (ε := fun _ => δ) continuous_const (fun _ => hδ) hS hU hfU
  have haCont := ha.continuous
  have hline (t : unitInterval) (x : K) : AffineMap.lineMap (f x) (a x) (t : ℝ) ∈ tube := by
    apply htδ
    refine Metric.mem_thickening_iff.mpr ⟨f x, ⟨(x : P), x.property, rfl⟩, ?_⟩
    rw [dist_lineMap_left, Real.norm_of_nonneg t.property.1]
    calc
      _ ≤ dist (f x) (a x) := mul_le_of_le_one_left dist_nonneg t.property.2
      _ = dist (a x) (f x) := dist_comm _ _
      _ < δ := hclose x
  let V := a ⁻¹' tube
  have hV : IsOpen V := htube.preimage haCont
  have hKV : K ⊆ V := fun x hx => by
    change a x ∈ tube
    simpa using hline 1 ⟨x, hx⟩
  have haTube : MapsTo a V tube := fun _ hx => hx
  have hsmooth : ContMDiffOn 𝓘(ℝ, P) I ∞ (retract ∘ a) V :=
    hretract.comp ha.contMDiff.contMDiffOn haTube
  let smoothed : C(K, M) := ⟨fun x => retract (a x), (hsmooth.continuousOn.mono hKV).domRestrict⟩
  have hfix : EqOn smoothed old {x : K | (x : P) ∈ S} := by
    intro x hx
    change retract (a x) = old x
    rw [hfixed hx, hfOld]
  let line : unitInterval × K → F := fun p => AffineMap.lineMap (f p.2) (a p.2) (p.1 : ℝ)
  have hlineCont : Continuous line := by
    dsimp [line, AffineMap.lineMap_apply]
    fun_prop
  have hhomCont : Continuous (retract ∘ line) :=
    hretract.continuousOn.comp_continuous hlineCont (fun p => hline p.1 p.2)
  let hom : old.HomotopyRel smoothed {x : K | (x : P) ∈ S} :=
    { toFun := retract ∘ line
      continuous_toFun := hhomCont
      map_zero_left := fun x => by simpa [line, Function.comp_def] using hfOld x
      map_one_left := fun x => by
        change retract (AffineMap.lineMap (f x) (a x) (1 : ℝ)) = retract (a x)
        simp
      prop' := fun t x hx => by
        change retract (AffineMap.lineMap (f x) (a x) (t : ℝ)) = old x
        rw [hfixed hx, AffineMap.lineMap_same_apply, hfOld] }
  exact ⟨a, V, smoothed, ha, hV, hKV, haTube, hsmooth, fun _ => rfl, hfix, hom, fun _ _ => rfl⟩

/-- Relative approximation on the original reduced barycentric simplex.
`embed`, `tube` and `retract` specify the target geometry. The continuous lift
`f` agreeing with the old simplex and smooth near the prescribed closed faces
is separate data. The returned approximation extends smoothly on an open
neighborhood of the whole closed simplex. -/
theorem reducedSimplex_smoothRelativeApproximation {k : ℕ} {S U : Set (Fin k → ℝ)}
    (hS : IsClosed S) (hU : U ∈ 𝓝ˢ S) {tube : Set F} (htube : IsOpen tube)
    (embed : M → F) (retract : F → M) (hembed : range embed ⊆ tube)
    (hleft : Function.LeftInverse retract embed)
    (hretract : ContMDiffOn 𝓘(ℝ, F) I ∞ retract tube)
    (old : C(reducedBarycentricSimplex k, M)) {f : (Fin k → ℝ) → F}
    (hf : Continuous f) (hfU : ContDiffOn ℝ ∞ f U)
    (hfOld : ∀ x : reducedBarycentricSimplex k, f x = embed (old x)) :
    ∃ (V : Set (Fin k → ℝ)) (extension : (Fin k → ℝ) → M)
      (smoothed : C(reducedBarycentricSimplex k, M)),
      IsOpen V ∧ reducedBarycentricSimplex k ⊆ V ∧
      ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ extension V ∧
      (∀ x : reducedBarycentricSimplex k, extension x = smoothed x) ∧
      EqOn smoothed old {x : reducedBarycentricSimplex k | (x : Fin k → ℝ) ∈ S} ∧
      old.HomotopicRel smoothed {x : reducedBarycentricSimplex k | (x : Fin k → ℝ) ∈ S} := by
  have hfTube : MapsTo f (reducedBarycentricSimplex k) tube := fun x hx => by
    rw [hfOld ⟨x, hx⟩]
    exact hembed ⟨old ⟨x, hx⟩, rfl⟩
  have hfRetract : ∀ x : reducedBarycentricSimplex k, retract (f x) = old x := fun x => by
    rw [hfOld, hleft]
  obtain ⟨a, V, smoothed, _, hV, hKV, _, hSmooth, hext, hagree, hom, -⟩ :=
    smoothRelativeApproximation_of_openRetract (isCompact_reducedBarycentricSimplex k)
      hS hU htube retract hretract old hf hfU hfTube hfRetract
  exact ⟨V, retract ∘ a, smoothed, hV, hKV, hSmooth, fun x => (hext x).symm, hagree, ⟨hom⟩⟩

end SmoothPoincare.MasterTwo
