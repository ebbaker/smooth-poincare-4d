import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-! # Smooth inversion of primitive pairings

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
In fixed local coordinates, the metric pairing and wedge pairing take values
in continuous linear maps to the same target, typically the continuous dual.
-/

noncomputable section
open scoped Manifold

namespace SmoothPoincare.MasterTwo

variable {F D : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup D] [NormedSpace ℝ D]

/-- The inverse of the metric pairing composed with the wedge pairing.
The inverse is the totalized mathlib inverse, which agrees with the inverse
of a continuous linear equivalence at every invertible metric pairing. -/
def pairingInverse (G W : F →L[ℝ] D) : F →L[ℝ] F :=
  G.inverse.comp W

/-- The pairing equation determines the operator at each invertible metric pairing. -/
theorem eq_pairingInverse_of_pairing_eq {G W : F →L[ℝ] D} {S : F →L[ℝ] F}
    (hInv : G.IsInvertible) (hS : ∀ a, G (S a) = W a) : S = pairingInverse G W := by
  ext a
  change S a = G.inverse (W a)
  exact (hInv.inverse_apply_eq.mpr (hS a).symm).symm

section Smoothness

variable [CompleteSpace F]
  {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} {n : WithTop ℕ∞} {s : Set M} {x : M}
  {G W : M → F →L[ℝ] D} {a : M → F}

/-- Smoothness within a set at a point where the metric pairing is invertible. -/
theorem contMDiffWithinAt_pairingInverse
    (hG : ContMDiffWithinAt I 𝓘(ℝ, F →L[ℝ] D) n G s x)
    (hW : ContMDiffWithinAt I 𝓘(ℝ, F →L[ℝ] D) n W s x)
    (hInv : (G x).IsInvertible) :
    ContMDiffWithinAt I 𝓘(ℝ, F →L[ℝ] F) n
      (fun y => pairingInverse (G y) (W y)) s x :=
  (hInv.contDiffAt_map_inverse.comp_contMDiffWithinAt hG).clm_comp hW

/-- Smoothness at a point where the metric pairing is invertible. -/
theorem contMDiffAt_pairingInverse
    (hG : ContMDiffAt I 𝓘(ℝ, F →L[ℝ] D) n G x)
    (hW : ContMDiffAt I 𝓘(ℝ, F →L[ℝ] D) n W x)
    (hInv : (G x).IsInvertible) :
    ContMDiffAt I 𝓘(ℝ, F →L[ℝ] F) n (fun y => pairingInverse (G y) (W y)) x :=
  (hInv.contDiffAt_map_inverse.comp_contMDiffAt hG).clm_comp hW

/-- Smoothness on a chart domain with a pointwise invertible metric pairing. -/
theorem contMDiffOn_pairingInverse
    (hG : ContMDiffOn I 𝓘(ℝ, F →L[ℝ] D) n G s)
    (hW : ContMDiffOn I 𝓘(ℝ, F →L[ℝ] D) n W s)
    (hInv : ∀ y ∈ s, (G y).IsInvertible) :
    ContMDiffOn I 𝓘(ℝ, F →L[ℝ] F) n (fun y => pairingInverse (G y) (W y)) s :=
  fun y hy => contMDiffWithinAt_pairingInverse (hG y hy) (hW y hy) (hInv y hy)

/-- Application to a varying smooth vector within a set. -/
theorem contMDiffWithinAt_pairingInverse_apply
    (hG : ContMDiffWithinAt I 𝓘(ℝ, F →L[ℝ] D) n G s x)
    (hW : ContMDiffWithinAt I 𝓘(ℝ, F →L[ℝ] D) n W s x)
    (hInv : (G x).IsInvertible) (ha : ContMDiffWithinAt I 𝓘(ℝ, F) n a s x) :
    ContMDiffWithinAt I 𝓘(ℝ, F) n (fun y => pairingInverse (G y) (W y) (a y)) s x :=
  (contMDiffWithinAt_pairingInverse hG hW hInv).clm_apply ha

/-- Application to a varying smooth vector at a point. -/
theorem contMDiffAt_pairingInverse_apply
    (hG : ContMDiffAt I 𝓘(ℝ, F →L[ℝ] D) n G x)
    (hW : ContMDiffAt I 𝓘(ℝ, F →L[ℝ] D) n W x)
    (hInv : (G x).IsInvertible) (ha : ContMDiffAt I 𝓘(ℝ, F) n a x) :
    ContMDiffAt I 𝓘(ℝ, F) n (fun y => pairingInverse (G y) (W y) (a y)) x :=
  (contMDiffAt_pairingInverse hG hW hInv).clm_apply ha

/-- Application to a varying smooth vector on a chart domain. -/
theorem contMDiffOn_pairingInverse_apply
    (hG : ContMDiffOn I 𝓘(ℝ, F →L[ℝ] D) n G s)
    (hW : ContMDiffOn I 𝓘(ℝ, F →L[ℝ] D) n W s)
    (hInv : ∀ y ∈ s, (G y).IsInvertible) (ha : ContMDiffOn I 𝓘(ℝ, F) n a s) :
    ContMDiffOn I 𝓘(ℝ, F) n (fun y => pairingInverse (G y) (W y) (a y)) s :=
  (contMDiffOn_pairingInverse hG hW hInv).clm_apply ha

end Smoothness

end SmoothPoincare.MasterTwo
