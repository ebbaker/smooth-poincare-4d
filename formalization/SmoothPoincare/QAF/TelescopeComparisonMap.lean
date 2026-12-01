import SmoothPoincare.QAF.TelescopeStagePaths

/-! # Comparison maps for homotopic telescope attachments

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `87c61261`, mathlib `c55e6e786f49`. Actual serving metadata unavailable.
The comparison follows the target cylinder and then traverses the reversed
attaching homotopy at the next bottom. It sends every labelled bottom to the
same labelled bottom of the target telescope.
-/

open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The labelled bottom of a stage in the mapping telescope. -/
def level (f : C(X, X)) (n : ℕ) : C(X, MappingTelescope f) :=
  (stage f n).comp ⟨fun x => (x, 0), continuous_id.prodMk continuous_const⟩

@[simp] theorem level_apply (f : C(X, X)) (n : ℕ) (x : X) :
    level f n x = stage f n (x, 0) := rfl

/-- Move from a bottom up its cylinder. The seam gives the endpoint on the next bottom. -/
def verticalPath (f : C(X, X)) (n : ℕ) :
    Path (level f n) ((level f (n + 1)).comp f) where
  toContinuousMap := ((stage f n).comp ⟨Prod.swap, continuous_swap⟩).curry
  source' := ContinuousMap.ext fun _ => rfl
  target' := ContinuousMap.ext (stage_seam f n)

@[simp] theorem verticalPath_apply (f : C(X, X)) (n : ℕ) (t : unitInterval) (x : X) :
    verticalPath f n t x = stage f n (x, t) := rfl

/-- Postcompose a path in a mapping space by a fixed continuous map. -/
def postPath (k : C(Y, Z)) {a b : C(X, Y)} (p : Path a b) :
    Path (k.comp a) (k.comp b) :=
  p.map (ContinuousMap.continuous_postcomp k)

@[simp] theorem postPath_apply (k : C(Y, Z)) {a b : C(X, Y)} (p : Path a b)
    (t : unitInterval) (x : X) : postPath k p t x = k (p t x) := rfl

variable [LocallyCompactSpace X] {f g : C(X, X)}

/-- Compare the actual quotients by following the target cylinder and then
the reverse of the attaching homotopy on its upper rim. -/
noncomputable def comparison (h : Path f g) :
    C(MappingTelescope f, MappingTelescope g) :=
  pathsLift f (level g) fun n =>
    (verticalPath g n).trans (postPath (level g (n + 1)) h.symm)

@[simp] theorem comparison_stage (h : Path f g) (n : ℕ) (x : X) (t : unitInterval) :
    comparison h (stage f n (x, t)) =
      ((verticalPath g n).trans (postPath (level g (n + 1)) h.symm)) t x :=
  pathsLift_stage f _ _ n x t

@[simp] theorem comparison_level_apply (h : Path f g) (n : ℕ) (x : X) :
    comparison h (level f n x) = level g n x := by
  change comparison h (stage f n (x, 0)) = _
  rw [comparison_stage, Path.source]

@[simp] theorem comparison_level (h : Path f g) (n : ℕ) :
    (comparison h).comp (level f n) = level g n :=
  ContinuousMap.ext (comparison_level_apply h n)

end SmoothPoincare.QAF.MappingTelescope
