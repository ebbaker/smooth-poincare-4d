import SmoothPoincare.Master3.SpinHost
import DifferentialGeometry.Topology.FundamentalGroup.Circle

/-! # The marked diffeomorphism relation on spin cases

Basepoints enter only through free loop membership. Transport of each framed
spin sheet covers the derivative of the same ambient diffeomorphism.
-/

open DifferentialGeometry DifferentialGeometry.Topology
open scoped Manifold ContDiff ContinuousMap

namespace SmoothPoincare.Master3

/-- Read a free circle at the auxiliary basepoint along a path. Both choices of
circle orientation give the same marking because the weight orbit includes inverses. -/
def SpinCase.marksCircle (A : SpinCase) (c : C(Circle, A.host.Carrier)) : Prop :=
  ∃ p : Path (c 1) A.basepoint,
    FundamentalGroup.fundamentalGroupMulEquivOfPath p
      (FundamentalGroup.map c 1 (fundamentalGroupCircleEquivInt.symm
        (Multiplicative.ofAdd (1 : ℤ)))) ∈ A.weight

/-- A diffeomorphism of cases lifts to the given covers above its derivative,
and identifies the marked free loops, with no choice of tube or basing path fixed. -/
def SpinCase.Equivalent (A B : SpinCase) : Prop :=
  ∃ f : A.host.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ B.host.Carrier,
    f.preservesOrientation A.host.orientation B.host.orientation ∧
    (∃ F : A.spin.Total ≃ₜ B.spin.Total, ∀ t i,
      (B.spin.projection (F t)).columns i =
        tangentMap (𝓡 4) (𝓡 4) f ((A.spin.projection t).columns i)) ∧
    ∀ c, A.marksCircle c ↔ B.marksCircle ((⟨f, f.continuous⟩ : C(_, _)).comp c)

def spinCaseSetoid : Setoid SpinCase where
  r := SpinCase.Equivalent
  iseqv := {
    refl := by
      intro A
      refine ⟨Diffeomorph.refl _ _ ∞, Diffeomorph.preservesOrientation_refl _, ?_, fun _ => Iff.rfl⟩
      exact ⟨Homeomorph.refl _, fun t i =>
        congrFun (tangentMap_id (I := 𝓡 4) (M := A.host.Carrier)).symm _⟩
    symm := by
      rintro A B ⟨f, ho, ⟨F, hF⟩, hw⟩
      refine ⟨f.symm, Diffeomorph.preservesOrientation_symm ho, ⟨F.symm, ?_⟩, ?_⟩
      · intro t i
        have he := hF (F.symm t) i
        rw [F.apply_symm_apply] at he
        rw [he, ← tangentMap_comp_at _ (f.symm.mdifferentiable (by simp) _) (f.mdifferentiable (by simp) _)]
        have h : (⇑f.symm ∘ ⇑f) = id := funext f.symm_apply_apply
        rw [h, tangentMap_id]
        rfl
      · intro c
        have h := hw ((⟨f.symm, f.symm.continuous⟩ : C(_, _)).comp c)
        have hc : (⟨f, f.continuous⟩ : C(_, _)).comp ((⟨f.symm, f.symm.continuous⟩ : C(_, _)).comp c) = c :=
          ContinuousMap.ext fun t => f.apply_symm_apply (c t)
        rwa [hc, iff_comm] at h
    trans := by
      rintro A B C ⟨f, hf, ⟨F, hF⟩, wf⟩ ⟨g, hg, ⟨G, hG⟩, wg⟩
      refine ⟨f.trans g, Diffeomorph.preservesOrientation_trans hf hg, ⟨F.trans G, ?_⟩, ?_⟩
      · intro t i
        change (C.spin.projection (G (F t))).columns i = _
        rw [hG, hF]
        exact (tangentMap_comp_at _ (g.mdifferentiable (by simp) _) (f.mdifferentiable (by simp) _)).symm
      · intro c
        exact (wf c).trans (wg _) }

end SmoothPoincare.Master3
