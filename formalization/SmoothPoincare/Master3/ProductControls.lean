import DifferentialGeometry.Topology.FundamentalGroup.SphericalQuotient
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup

/-!
# Circle-factor controls for Master 3

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The source is §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`), with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`.

These results check the weight condition and the fundamental-group quotient
for the specified circle factor. The binary icosahedral control computes the
surviving group from the supplied continuous free action on the three-sphere.
To apply it to the Poincaré homology sphere, use its classical action. The
abstract group identification is in [Hillman, Chapter 11, p. 222](https://msp.org/gtm/2002/05/gtm-2002-05-002p.pdf#page=94).
The quotient description of the Poincaré sphere appears in
[Lorimer, §2, p. 331](https://msp.org/pjm/1992/156-2/pjm-v156-n2-p08-s.pdf#page=4).
Identifying the quotient with the fundamental group of a surgery output
requires the surgery calculation in §3.
-/

set_option autoImplicit false

open DifferentialGeometry.Topology

namespace SmoothPoincare.Master3

local notation "C" => Multiplicative ℤ
local notation "t" => Multiplicative.ofAdd (1 : ℤ)

/-- Killing the circle generator in a direct product kills exactly the circle factor. -/
theorem productCircle_normalClosure_eq_ker_snd (H : Type*) [Group H] :
    Subgroup.normalClosure ({(t, 1)} : Set (C × H)) = (MonoidHom.snd C H).ker := by
  apply le_antisymm
  · exact Subgroup.normalClosure_le_normal (Set.singleton_subset_iff.mpr rfl)
  · rintro ⟨z, h⟩ hh
    change h = 1 at hh
    subst h
    have ht : (t, (1 : H)) ∈ Subgroup.normalClosure ({(t, 1)} : Set (C × H)) :=
      Subgroup.subset_normalClosure (Set.mem_singleton _)
    have hpow : ((t, (1 : H)) : C × H) ^ z.toAdd = (z, 1) := by
      apply Prod.ext
      · apply Multiplicative.toAdd.injective
        change z.toAdd • (1 : ℤ) = z.toAdd
        simp
      · exact one_zpow _
    exact hpow ▸ (Subgroup.normalClosure ({(t, 1)} : Set (C × H))).zpow_mem ht z.toAdd

/-- Projection to the second factor induces the quotient equivalence. -/
def productCircle_quotientEquiv (H : Type*) [Group H] :
    (C × H) ⧸ Subgroup.normalClosure ({(t, 1)} : Set (C × H)) ≃* H :=
  (QuotientGroup.quotientMulEquivOfEq (productCircle_normalClosure_eq_ker_snd H)).trans
    (QuotientGroup.quotientKerEquivOfRightInverse (MonoidHom.snd C H) (fun h => (1, h))
      (fun _ => rfl))

theorem productCircle_normallyGenerates_iff (H : Type*) [Group H] :
    Subgroup.normalClosure ({(t, 1)} : Set (C × H)) = ⊤ ↔ Subsingleton H :=
  QuotientGroup.subsingleton_iff.symm.trans (productCircle_quotientEquiv H).toEquiv.subsingleton_congr

section FundamentalGroup

variable {P : Type*} [TopologicalSpace P] (p : P)

/-- The based loop class with circle coordinate of winding number `+1` and constant `P`
coordinate. The sign uses `fundamentalGroupCircleEquivInt`. -/
noncomputable def circleFactorClass : FundamentalGroup (Circle × P) (1, p) :=
  (fundamentalGroupProdEquiv (1 : Circle) p).symm (fundamentalGroupCircleEquivInt.symm t, 1)

private noncomputable def circleProdCoordinates :
    FundamentalGroup (Circle × P) (1, p) ≃* C × FundamentalGroup P p :=
  (fundamentalGroupProdEquiv (1 : Circle) p).trans
    (fundamentalGroupCircleEquivInt.prodCongr (MulEquiv.refl _))

theorem circleFactor_normalClosure_eq_ker_snd :
    Subgroup.normalClosure {circleFactorClass p} =
      (FundamentalGroup.map ContinuousMap.snd (1, p)).ker := by
  have hmark : circleProdCoordinates p (circleFactorClass p) = (t, 1) := by
    unfold circleProdCoordinates circleFactorClass
    rw [MulEquiv.trans_apply, MulEquiv.apply_symm_apply]
    change (fundamentalGroupCircleEquivInt (fundamentalGroupCircleEquivInt.symm t), 1) = (t, 1)
    rw [MulEquiv.apply_symm_apply]
  have hpreimage : circleProdCoordinates p ⁻¹' {(t, 1)} = {circleFactorClass p} := by
    ext x
    simp only [Set.mem_preimage, Set.mem_singleton_iff, ← hmark,
      (circleProdCoordinates p).injective.eq_iff]
  rw [← hpreimage, Subgroup.comap_normalClosure, productCircle_normalClosure_eq_ker_snd,
    MonoidHom.comap_ker]
  rfl

/-- The actual based fundamental group modulo the marked circle class, with projection
to the second factor inducing the equivalence. -/
noncomputable def circleFactor_quotientEquiv :
    FundamentalGroup (Circle × P) (1, p) ⧸ Subgroup.normalClosure {circleFactorClass p} ≃*
      FundamentalGroup P p :=
  (QuotientGroup.quotientMulEquivOfEq (circleFactor_normalClosure_eq_ker_snd p)).trans
    (QuotientGroup.quotientKerEquivOfRightInverse
      (FundamentalGroup.map ContinuousMap.snd (1, p))
      (fun g => Path.Homotopic.prod (1 : FundamentalGroup Circle (1 : Circle)) g)
      (fun g => Path.Homotopic.projRight_prod (1 : FundamentalGroup Circle (1 : Circle)) g))

theorem circleFactor_normallyGenerates_iff :
    Subgroup.normalClosure {circleFactorClass p} = ⊤ ↔ Subsingleton (FundamentalGroup P p) :=
  QuotientGroup.subsingleton_iff.symm.trans (circleFactor_quotientEquiv p).toEquiv.subsingleton_congr

theorem circleFactor_normallyGenerates_sphereThree (p : SphereThree) :
    Subgroup.normalClosure {circleFactorClass p} = ⊤ :=
  (circleFactor_normallyGenerates_iff p).mpr inferInstance

theorem circleFactor_notNormallyGenerates [Nontrivial (FundamentalGroup P p)] :
    Subgroup.normalClosure {circleFactorClass p} ≠ ⊤ := by
  intro h
  exact not_subsingleton (FundamentalGroup P p) ((circleFactor_normallyGenerates_iff p).mp h)

end FundamentalGroup

section BinaryIcosahedralQuotient

local notation "Istar" => Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)

/-- The identity and the upper triangular unipotent matrix differ in their `(0, 1)` entry. -/
theorem binaryIcosahedralGroup_nontrivial : Nontrivial Istar := by
  let a : Istar := ⟨!![1, 1; 0, 1], by norm_num [Matrix.det_fin_two]⟩
  refine ⟨1, a, fun h => ?_⟩
  have hEntry : (0 : ZMod 5) = 1 := by
    simpa [a, Matrix.one_apply] using congrArg (fun g : Istar => g 0 1) h
  exact (by decide : (0 : ZMod 5) ≠ 1) hEntry

variable [MulAction Istar SphereThree] [ContinuousConstSMul Istar SphereThree]
  [IsCancelSMul Istar SphereThree]

local notation "P" => MulActionOrbitQuotient Istar SphereThree
local notation "p₀" => Quotient.mk (MulAction.orbitRel Istar SphereThree) sphereThreeNorth

/-- After killing the circle factor, the quotient is the deck group of the supplied
three-sphere action. -/
noncomputable def circleFactor_quotientEquiv_binaryIcosahedralQuotient :
    FundamentalGroup (Circle × P) (1, p₀) ⧸ Subgroup.normalClosure {circleFactorClass p₀} ≃*
      Istar :=
  (circleFactor_quotientEquiv p₀).trans fundamentalGroupFiniteFreeSphereThreeQuotientEquiv

theorem circleFactor_notNormallyGenerates_binaryIcosahedralQuotient :
    Subgroup.normalClosure {circleFactorClass p₀} ≠ ⊤ := by
  have := binaryIcosahedralGroup_nontrivial
  intro h
  exact not_subsingleton Istar
    (circleFactor_quotientEquiv_binaryIcosahedralQuotient.toEquiv.subsingleton_congr.mp
      (QuotientGroup.subsingleton_iff.mpr h))

end BinaryIcosahedralQuotient

end SmoothPoincare.Master3
