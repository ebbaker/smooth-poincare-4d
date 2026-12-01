import SmoothPoincare.QAF.MappingTelescope
import Mathlib.Topology.Homotopy.Path

/-! # Stage paths and homotopies on a mapping telescope

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `87c61261`, mathlib `c55e6e786f49`. Actual serving metadata unavailable.
Compact-open evaluation realizes the stage paths as cylinder maps. Relative
path homotopies agree at the seams and descend through the quotient times
the homotopy parameter.
-/

open Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

variable {X Y : Type*} [TopologicalSpace X] [LocallyCompactSpace X] [TopologicalSpace Y]
  (f : C(X, X)) (a : ℕ → C(X, Y))
  (p q : ∀ n, Path (a n) ((a (n + 1)).comp f))

/-- A path on each stage from its bottom map to the next bottom map composed
with the attaching map defines a continuous map on the telescope. -/
def pathsLift : C(MappingTelescope f, Y) :=
  lift f (fun n => ⟨fun z => p n z.2 z.1,
    continuous_eval.comp (((p n).continuous.comp continuous_snd).prodMk continuous_fst)⟩)
    (by intro n x; simp)

@[simp] theorem pathsLift_stage (n : ℕ) (x : X) (t : unitInterval) :
    pathsLift f a p (stage f n (x, t)) = p n t x := rfl

/-- Stage homotopies relative to the two rims give a homotopy of the maps
defined on the telescope. -/
theorem pathsLift_homotopic (h : ∀ n, (p n).Homotopic (q n)) :
    (pathsLift f a p).Homotopic (pathsLift f a q) := by
  let H (n : ℕ) := (h n).some
  refine ⟨{ toFun := fun z => pathsLift f a (fun n => (H n).eval z.1) z.2
            continuous_toFun := ?_
            map_zero_left := ?_
            map_one_left := ?_ }⟩
  · apply (isQuotientMap_quot_mk (r := TelescopeSeam f)).continuous_lift_prod_right
    change Continuous (fun z : unitInterval × (ℕ × X × unitInterval) =>
      H z.2.1 (z.1, z.2.2.2) z.2.2.1)
    have hc : Continuous (fun z : ℕ × (unitInterval × X × unitInterval) =>
        H z.1 (z.2.1, z.2.2.2) z.2.2.1) := by
      apply continuous_prod_of_discrete_left.mpr
      intro n
      exact continuous_eval.comp (((H n).continuous.comp
        (continuous_fst.prodMk continuous_snd.snd)).prodMk continuous_snd.fst)
    exact hc.comp (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd))
  · intro z
    change pathsLift f a (fun n => (H n).eval 0) z = _
    simp only [Path.Homotopy.eval_zero]
  · intro z
    change pathsLift f a (fun n => (H n).eval 1) z = _
    simp only [Path.Homotopy.eval_one]

end SmoothPoincare.QAF.MappingTelescope
