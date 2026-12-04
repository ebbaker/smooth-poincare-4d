import SmoothPoincare.Master3.PriorResults
import DifferentialGeometry.Topology.FundamentalGroup.Sphere
import DifferentialGeometry.Topology.Homology.EulerCharacteristic
import DifferentialGeometry.Topology.Manifold.ClosedOriented
import Mathlib.Geometry.Manifold.SmoothEmbedding
import Mathlib.GroupTheory.QuotientGroup.Basic

/-! # The belt marking and the fundamental-group test in §3

The pair remembers a smooth embedded image. The test for a proposed closing
takes the fundamental-group and Euler calculations as geometric inputs.
-/

open DifferentialGeometry DifferentialGeometry.Topology FirstOrderTwistor
open scoped Manifold ContDiff ContinuousMap

namespace SmoothPoincare.Master3

private local instance sphereTwoDimension :
    Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 2 + 1) := ⟨by simp⟩

/-- A smooth sphere image in the prescribed oriented homotopy sphere. -/
structure BeltPair where
  sphere : OrientedHomotopyFourSphere.{0}
  belt : Set sphere.Carrier
  embedded : ∃ k : SphereTwo → sphere.Carrier,
    Manifold.IsSmoothEmbedding (𝓡 2) (𝓡 4) ∞ k ∧ Set.range k = belt

/-- The ambient diffeomorphism preserves orientation and carries the entire belt image. -/
def BeltPair.Equivalent (A B : BeltPair) : Prop :=
  ∃ f : A.sphere.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ B.sphere.Carrier,
    f.preservesOrientation A.sphere.orientation B.sphere.orientation ∧ f '' A.belt = B.belt

def beltPairSetoid : Setoid BeltPair where
  r := BeltPair.Equivalent
  iseqv := {
    refl := fun A => ⟨Diffeomorph.refl _ _ ∞,
      Diffeomorph.preservesOrientation_refl A.sphere.orientation, Set.image_id _⟩
    symm := by
      rintro A B ⟨f, ho, hb⟩
      exact ⟨f.symm, Diffeomorph.preservesOrientation_symm ho,
        hb ▸ f.toEquiv.symm_image_image A.belt⟩
    trans := by
      rintro A B C ⟨f, hf, hAB⟩ ⟨g, hg, hBC⟩
      refine ⟨f.trans g, Diffeomorph.preservesOrientation_trans hf hg, ?_⟩
      change (g ∘ f) '' A.belt = C.belt
      exact (Set.image_image (⇑g) (⇑f) A.belt).symm.trans (hAB ▸ hBC) }

/-- Given the two surgery calculations, killing the marked class and adding two to
the Euler characteristic give precisely the group and Euler tests on a closing. -/
theorem circleSurgery_groupEuler_iff
    (V X : ConnectedClosedOrientedManifold.{0} 4) (v : V.Carrier) (x : X.Carrier)
    (g : FundamentalGroup V.Carrier v)
    (πsurgery : FundamentalGroup X.Carrier x ≃*
      FundamentalGroup V.Carrier v ⧸ Subgroup.normalClosure {g})
    (χsurgery : Homology.eulerChar ℚ (TopCat.of X.Carrier) =
      Homology.eulerChar ℚ (TopCat.of V.Carrier) + 2) :
    (Subsingleton (FundamentalGroup X.Carrier x) ∧ Homology.eulerChar ℚ (TopCat.of X.Carrier) = 2) ↔
      (Subgroup.normalClosure {g} = ⊤ ∧ Homology.eulerChar ℚ (TopCat.of V.Carrier) = 0) := by
  rw [πsurgery.toEquiv.subsingleton_congr, QuotientGroup.subsingleton_iff, χsurgery]
  exact and_congr_right fun _ => by omega

/-- A nontrivial based fundamental group rules out the homotopy-equivalence
field required of a belt pair, even when the homology groups have sphere ranks. -/
theorem noSphereHomotopyEquiv_of_nontrivial_piOne {X : Type*} [TopologicalSpace X]
    (x : X) [Nontrivial (FundamentalGroup X x)] : ¬ Nonempty (X ≃ₕ StandardFourSphere) := by
  let v : EuclideanSpace ℝ (Fin 5) := EuclideanSpace.single 0 1
  have hv : ‖v‖ = 1 := by simp [v]
  let : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 5)) = 4 + 1) := ⟨by simp⟩
  let : SimplyConnectedSpace StandardFourSphere :=
    simplyConnectedSpace_sphere_of_orthogonal_rank_gt_one v hv <| by
      have hdim : Module.finrank ℝ ((ℝ ∙ v)ᗮ) = 4 :=
        Submodule.finrank_orthogonal_span_singleton (n := 4) (by simp [v])
      exact Module.one_lt_rank_of_one_lt_finrank (by rw [hdim]; decide)
  rintro ⟨e⟩
  let := e.simplyConnectedSpace
  exact not_subsingleton (FundamentalGroup X x) inferInstance

end SmoothPoincare.Master3
