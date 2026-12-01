import SmoothPoincare.QAF.TelescopeComparisonMap
import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic

/-! # Homotopy equivalence of telescopes with homotopic attaching maps

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `87c61261`, mathlib `c55e6e786f49`. Actual serving metadata unavailable.
This gives the repeated self-map case of Hatcher, *Algebraic Topology*,
Appendix, Proposition A.11, fact (1), by cancellation of stage paths
relative to their endpoints.
-/

open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

variable {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X] {f g : C(X, X)}

private noncomputable def roundTripPath (h : Path f g) (n : ℕ) :
    Path (level f n) ((level f (n + 1)).comp f) :=
  let q := postPath (level f (n + 1)) h
  ((verticalPath f n).trans q).trans q.symm

private theorem comparison_roundTrip (h : Path f g) :
    (comparison h.symm).comp (comparison h) = pathsLift f (level f) (roundTripPath h) := by
  apply ContinuousMap.ext
  intro z
  obtain ⟨n, ⟨x, t⟩, rfl⟩ := exists_stage f z
  rw [ContinuousMap.comp_apply, comparison_stage, pathsLift_stage, roundTripPath]
  rw [Path.trans_apply, Path.trans_apply]
  split_ifs
  · rw [verticalPath_apply, comparison_stage, Path.symm_symm]
  · change comparison h.symm (level g (n + 1) (h.symm _ x)) = _
    rw [comparison_level_apply]
    rfl

private theorem pathsLift_verticalPath (f : C(X, X)) :
    pathsLift f (level f) (verticalPath f) = ContinuousMap.id _ := by
  apply ContinuousMap.ext
  intro z
  obtain ⟨n, ⟨x, t⟩, rfl⟩ := exists_stage f z
  rfl

private theorem comparison_roundTrip_homotopic (h : Path f g) :
    ((comparison h.symm).comp (comparison h)).Homotopic (ContinuousMap.id _) := by
  rw [comparison_roundTrip, ← pathsLift_verticalPath f]
  apply pathsLift_homotopic
  intro n
  let p := verticalPath f n
  let q := postPath (level f (n + 1)) h
  exact (Path.Homotopic.trans_assoc p q q.symm).trans
    (((Path.Homotopic.refl p).hcomp (Path.Homotopic.trans_symm q)).trans
      (Path.Homotopic.trans_refl p))

/-- Homotopic attaching maps give a homotopy equivalence of the actual telescopes,
with comparison maps that preserve each labelled bottom. -/
noncomputable def homotopyEquivOfPath (h : Path f g) :
    MappingTelescope f ≃ₕ MappingTelescope g where
  toFun := comparison h
  invFun := comparison h.symm
  left_inv := comparison_roundTrip_homotopic h
  right_inv := by simpa only [Path.symm_symm] using comparison_roundTrip_homotopic h.symm

end SmoothPoincare.QAF.MappingTelescope
