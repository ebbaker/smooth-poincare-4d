import DifferentialGeometry.Bundle.Hom
import DifferentialGeometry.Topology.Manifold.ClosedOriented

/-! # Constant postcomposition of marked one-forms

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-RTS-E-POST rev. 1 at `efd244b627af`, using Lean `v4.35.0-rc3`, Mathlib
`c55e6e786f49`, and DifferentialGeometry `788efe978944`. The issue specifies
gpt-6.2-sol / ultra. This preserves the coefficient norm and the carrier tangent
fibers of the marked one-form.
-/

set_option autoImplicit false

open Bundle DifferentialGeometry.Topology TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.RealTime

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓘(ℝ, E₄)

/-- A fixed continuous linear map of coefficient spaces preserves smoothness of
a marked one-form on the actual tangent fibers of the carrier. -/
theorem contMDiff_openOneForm_postcomp
    {V : ConnectedClosedOrientedManifold.{0} 4} {U : Opens V.Carrier}
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G] {n : ℕ∞ω}
    {A : ∀ x : U, TangentSpace I₄ x.val →L[ℝ] F}
    (L : F →L[ℝ] G)
    (hA : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] F)) n
      (fun x : U => (⟨x.val, A x⟩ : TotalSpace (E₄ →L[ℝ] F)
        (fun y : V.Carrier => TangentSpace I₄ y →L[ℝ] F)))) :
    ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] G)) n
      (fun x : U => (⟨x.val, L.comp (A x)⟩ : TotalSpace (E₄ →L[ℝ] G)
        (fun y : V.Carrier => TangentSpace I₄ y →L[ℝ] G))) := by
  have hL : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, F →L[ℝ] G)) n
      (fun x : U => (⟨x.val, L⟩ : TotalSpace (F →L[ℝ] G)
        (fun y : V.Carrier => Trivial V.Carrier F y →L[ℝ] Trivial V.Carrier G y))) := by
    intro x
    rw [contMDiffAt_hom_bundle]
    refine ⟨contMDiff_subtype_val.contMDiffAt, ?_⟩
    simpa only [ContinuousLinearMap.inCoordinates, Trivial.fiberBundle_trivializationAt',
      Trivial.continuousLinearMapAt_trivialization, Trivial.symmL_trivialization,
      ContinuousLinearMap.id_comp, ContinuousLinearMap.comp_id] using
        (contMDiffAt_const (I := I₄) (I' := 𝓘(ℝ, F →L[ℝ] G)) (c := L) (x := x) (n := n))
  exact ContMDiff.clm_bundle_comp (I := I₄) (J := I₄)
    (F₁ := E₄) (F₂ := F) (F₃ := G)
    (V₁ := TangentSpace I₄) (V₂ := Trivial V.Carrier F) (V₃ := Trivial V.Carrier G)
    (b := Subtype.val) (ψ := fun _ => L) (φ := A) hL hA

end SmoothPoincare.Master3.RealTime
