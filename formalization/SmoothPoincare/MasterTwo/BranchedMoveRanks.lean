import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Nat.Dist
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Branched-cover rank and move counts

M2F-05-E06 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The geometric supplier gives the relative branched trace maps on first homology.
-/

namespace SmoothPoincare.MasterTwo

private instance : Fact (Nat.Prime 3) := ⟨by decide⟩

local notation "𝔽₃" => ZMod 3

section Rank

variable {V W : Type*} [AddCommGroup V] [Module 𝔽₃ V] [FiniteDimensional 𝔽₃ V]
  [AddCommGroup W] [Module 𝔽₃ W] [FiniteDimensional 𝔽₃ W]

omit [FiniteDimensional 𝔽₃ W] in
/-- A tube has a surjection from initial to terminal first homology. -/
theorem branchedRank_tube_of_surjective (f : V →ₗ[𝔽₃] W) (hf : Function.Surjective f)
    (hker : Module.finrank 𝔽₃ f.ker ≤ 1) :
    Module.finrank 𝔽₃ W ≤ Module.finrank 𝔽₃ V ∧
      Module.finrank 𝔽₃ V ≤ Module.finrank 𝔽₃ W + 1 := by
  have h := f.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hf, finrank_top] at h
  omega

omit [FiniteDimensional 𝔽₃ V] in
/-- For a compression the supplied surjection runs from terminal to initial first homology. -/
theorem branchedRank_compression_of_surjective (f : W →ₗ[𝔽₃] V) (hf : Function.Surjective f)
    (hker : Module.finrank 𝔽₃ f.ker ≤ 1) :
    Module.finrank 𝔽₃ V ≤ Module.finrank 𝔽₃ W ∧
      Module.finrank 𝔽₃ W ≤ Module.finrank 𝔽₃ V + 1 :=
  branchedRank_tube_of_surjective f hf hker

end Rank

/-- The genus and first homology rank of the endpoints of a finite relative move path,
together with its counts of tube additions and compressions. -/
inductive BranchedRankPath : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Prop
  | nil (g r : ℕ) : BranchedRankPath g r g r 0 0
  | tube {g r r' q s additions compressions : ℕ} (nonincrease : r' ≤ r) (drop : r ≤ r' + 1)
      (tail : BranchedRankPath (g + 1) r' q s additions compressions) :
      BranchedRankPath g r q s (additions + 1) compressions
  | compression {g r r' q s additions compressions : ℕ} (nondecrease : r ≤ r') (rise : r' ≤ r + 1)
      (tail : BranchedRankPath g r' q s additions compressions) :
      BranchedRankPath (g + 1) r q s additions (compressions + 1)
  | isotopy {g r q s additions compressions : ℕ}
      (tail : BranchedRankPath g r q s additions compressions) :
      BranchedRankPath g r q s additions compressions

/-- Genus balances the two counts. Only tubes can decrease rank and only compressions
can increase rank, each by at most one. -/
theorem BranchedRankPath.balance {g r q s additions compressions : ℕ}
    (path : BranchedRankPath g r q s additions compressions) :
    q + compressions = g + additions ∧ r ≤ s + additions ∧ s ≤ r + compressions := by
  induction path with
  | nil => simp
  | tube nonincrease drop _ ih =>
    obtain ⟨hg, hdrop, hrise⟩ := ih
    omega
  | compression nondecrease rise _ ih =>
    obtain ⟨hg, hdrop, hrise⟩ := ih
    omega
  | isotopy _ ih => exact ih

/-- For equal endpoint genera both counts bound the absolute endpoint rank difference. -/
theorem branchedRank_moveDistance {g r s additions compressions : ℕ}
    (path : BranchedRankPath g r g s additions compressions) :
    additions = compressions ∧ Nat.dist r s ≤ additions ∧ Nat.dist r s ≤ compressions := by
  obtain ⟨hg, hdrop, hrise⟩ := path.balance
  unfold Nat.dist
  omega

/-- Two addition-only paths to the same stabilization bound its genus by the common initial
genus plus the absolute difference of the initial ranks. -/
theorem branchedRank_commonStabilization {g r s q t a b : ℕ}
    (left : BranchedRankPath g r q t a 0) (right : BranchedRankPath g s q t b 0) :
    g + Nat.dist r s ≤ q := by
  obtain ⟨hgL, hdropL, hriseL⟩ := left.balance
  obtain ⟨hgR, hdropR, hriseR⟩ := right.balance
  unfold Nat.dist
  omega

end SmoothPoincare.MasterTwo
