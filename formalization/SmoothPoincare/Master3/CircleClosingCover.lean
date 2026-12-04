import DifferentialGeometry.Topology.VanKampen.Based
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# Group pushouts for the circle closing and the tube refill

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
F3-E02, checkout `0903a26a`, manuscript §3, Lean `v4.35.0-rc3`, Mathlib
`c55e6e786f49`, and DifferentialGeometry `788efe978944`.

The pushout with a simply connected right side is the quotient by the
normal closure of the overlap image. When the inclusion from the overlap
to the right induces an isomorphism, the left side maps isomorphically
onto the pushout.
-/

set_option autoImplicit false

open CategoryTheory Set

namespace SmoothPoincare.Master3.CircleClosingCover

universe u

section GroupPushout

variable {K G R P : GrpCat.{u}} {f : K ⟶ G} {g : K ⟶ R} {i : G ⟶ P} {j : R ⟶ P}

private theorem hom_apply_eq_one_of_subsingleton [Subsingleton R] {W : GrpCat.{u}}
    (a : R ⟶ W) (x : R) : a.hom x = 1 := by
  rw [Subsingleton.elim x 1, map_one]

private theorem isPushout_normalClosureRange [Subsingleton R] (f : K ⟶ G) (g : K ⟶ R) :
    IsPushout f g (GrpCat.ofHom (QuotientGroup.mk' (Subgroup.normalClosure (Set.range f.hom))))
      (GrpCat.ofHom (1 : R →* G ⧸ Subgroup.normalClosure (Set.range f.hom))) := by
  let N := Subgroup.normalClosure (Set.range f.hom)
  apply IsPushout.mk'
  · apply GrpCat.ext
    intro x
    exact (QuotientGroup.eq_one_iff (f.hom x)).mpr (Subgroup.subset_normalClosure ⟨x, rfl⟩)
  · intro W a b h _
    apply GrpCat.ext
    intro x
    obtain ⟨y, rfl⟩ := QuotientGroup.mk'_surjective N x
    exact DFunLike.congr_fun (congrArg GrpCat.Hom.hom h) y
  · intro W a b h
    have hker : N ≤ a.hom.ker := by
      apply Subgroup.normalClosure_le_normal
      rintro _ ⟨k, rfl⟩
      change a.hom (f.hom k) = 1
      exact (DFunLike.congr_fun (congrArg GrpCat.Hom.hom h) k).trans
        (hom_apply_eq_one_of_subsingleton b (g.hom k))
    let d := QuotientGroup.lift N a.hom hker
    refine ⟨GrpCat.ofHom d, ?_, ?_⟩
    · apply GrpCat.ext
      intro x
      exact QuotientGroup.lift_mk' N hker x
    · apply GrpCat.ext
      intro x
      change d 1 = b.hom x
      rw [map_one, hom_apply_eq_one_of_subsingleton b x]

/-- If the right group is trivial, the pushout is the left group modulo the
normal closure of the image of the incoming left map. -/
noncomputable def mulEquivQuotientOfSubsingletonRight [Subsingleton R] (h : IsPushout f g i j) :
    P ≃* G ⧸ Subgroup.normalClosure (Set.range f.hom) :=
  (h.isoIsPushout _ _ (isPushout_normalClosureRange f g)).groupIsoToMulEquiv

/-- The pushout quotient sends the original left map to the quotient map. -/
theorem mulEquivQuotientOfSubsingletonRight_apply_inl [Subsingleton R] (h : IsPushout f g i j)
    (x : G) : mulEquivQuotientOfSubsingletonRight h (i.hom x) =
      QuotientGroup.mk' (Subgroup.normalClosure (Set.range f.hom)) x :=
  DFunLike.congr_fun (congrArg GrpCat.Hom.hom (h.inl_isoIsPushout_hom _ _
    (isPushout_normalClosureRange f g))) x

/-- When the incoming right map is an isomorphism, the left map to the
pushout gives the multiplicative equivalence. -/
noncomputable def mulEquivOfIsoRight (h : IsPushout f g i j) [IsIso g] : G ≃* P :=
  letI := h.isIso_inl_of_isIso
  (asIso i).groupIsoToMulEquiv

@[simp]
theorem mulEquivOfIsoRight_apply (h : IsPushout f g i j) [IsIso g] (x : G) :
    mulEquivOfIsoRight h x = i.hom x := rfl

end GroupPushout

/-- A normal generator in the overlap suffices to generate the entire
normal closure of its image, even when the overlap map is not surjective. -/
theorem normalClosure_range_eq_singleton {K G : Type u} [Group K] [Group G]
    (f : K →* G) (x : K) (hx : Subgroup.normalClosure {x} = ⊤) :
    Subgroup.normalClosure (Set.range f) = Subgroup.normalClosure {f x} := by
  apply le_antisymm
  · apply Subgroup.normalClosure_le_normal
    rintro _ ⟨k, rfl⟩
    have hk := Subgroup.comap_normalClosure_image_ge {x} f
    rw [hx, Set.image_singleton] at hk
    exact hk (Subgroup.mem_top k)
  · apply Subgroup.normalClosure_le_normal
    rw [Set.singleton_subset_iff]
    exact Subgroup.subset_normalClosure ⟨x, rfl⟩

section BasedOpenCover

open DifferentialGeometry.Topology.VanKampen

variable {X : Type u} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = univ)
    {x₀ : X} (hx₀ : x₀ ∈ U ∩ V)
    [PathConnectedSpace U] [PathConnectedSpace (↑(U ∩ V) : Type u)]

/-- With a simply connected right open set, the actual left inclusion maps
to the quotient by the image of a normal generator of the overlap. -/
noncomputable def fundamentalGroupMulEquivQuotientOfSimplyConnectedRight
    [SimplyConnectedSpace V]
    (m : FundamentalGroup (↑(U ∩ V)) (overlapBasepoint U V x₀ hx₀))
    (hm : Subgroup.normalClosure {m} = ⊤) :
    FundamentalGroup X x₀ ≃* FundamentalGroup U (leftBasepoint U x₀ hx₀.1) ⧸
      Subgroup.normalClosure {(fundamentalGroupInterToLeft U V x₀ hx₀).hom m} :=
  (mulEquivQuotientOfSubsingletonRight (fundamentalGroup_isPushout U V hU hV hcover x₀ hx₀)).trans
    (QuotientGroup.quotientMulEquivOfEq
      (normalClosure_range_eq_singleton (fundamentalGroupInterToLeft U V x₀ hx₀).hom m hm))

theorem fundamentalGroupMulEquivQuotientOfSimplyConnectedRight_apply_inl
    [SimplyConnectedSpace V]
    (m : FundamentalGroup (↑(U ∩ V)) (overlapBasepoint U V x₀ hx₀))
    (hm : Subgroup.normalClosure {m} = ⊤) (a : FundamentalGroup U (leftBasepoint U x₀ hx₀.1)) :
    fundamentalGroupMulEquivQuotientOfSimplyConnectedRight hU hV hcover hx₀ m hm
      ((fundamentalGroupLeftToAmbient U x₀ hx₀.1).hom a) =
        QuotientGroup.mk' (Subgroup.normalClosure {(fundamentalGroupInterToLeft U V x₀ hx₀).hom m}) a := by
  unfold fundamentalGroupMulEquivQuotientOfSimplyConnectedRight
  rw [MulEquiv.trans_apply, mulEquivQuotientOfSubsingletonRight_apply_inl
    (fundamentalGroup_isPushout U V hU hV hcover x₀ hx₀)]
  exact QuotientGroup.quotientMulEquivOfEq_mk _ _

/-- If the overlap inclusion induces an isomorphism onto the right group,
the left inclusion induces an isomorphism onto the ambient group. -/
noncomputable def fundamentalGroupMulEquivOfRightBijective [PathConnectedSpace V]
    (hRight : Function.Bijective (fundamentalGroupInterToRight U V x₀ hx₀).hom) :
    FundamentalGroup U (leftBasepoint U x₀ hx₀.1) ≃* FundamentalGroup X x₀ := by
  let e := (MulEquiv.ofBijective (fundamentalGroupInterToRight U V x₀ hx₀).hom hRight).toGrpIso
  have he : e.hom = fundamentalGroupInterToRight U V x₀ hx₀ := rfl
  letI : IsIso (fundamentalGroupInterToRight U V x₀ hx₀) := he ▸ inferInstanceAs (IsIso e.hom)
  exact mulEquivOfIsoRight (fundamentalGroup_isPushout U V hU hV hcover x₀ hx₀)

@[simp]
theorem fundamentalGroupMulEquivOfRightBijective_apply [PathConnectedSpace V]
    (hRight : Function.Bijective (fundamentalGroupInterToRight U V x₀ hx₀).hom)
    (a : FundamentalGroup U (leftBasepoint U x₀ hx₀.1)) :
    fundamentalGroupMulEquivOfRightBijective hU hV hcover hx₀ hRight a =
      (fundamentalGroupLeftToAmbient U x₀ hx₀.1).hom a := rfl

end BasedOpenCover

end SmoothPoincare.Master3.CircleClosingCover
