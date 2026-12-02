import SmoothPoincare.QAF.CompactFrameTopology
import DifferentialGeometry.Topology.Homology.HurewiczEquivalences

/-! # The integral point map and the first two Hurewicz steps

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
input `f6277bf5`, selected lead GPT-6.2 Astra/ultra. Independent serving
metadata unavailable. The point case of Hatcher, *Algebraic Topology*,
Corollary 4.33 motivates the criterion. Only the degree-two and degree-three
cases of the absolute Hurewicz theorem enter the homotopy calculation.
-/

open CategoryTheory DifferentialGeometry.Topology

namespace SmoothPoincare.QAF

universe u

/-- A nonempty space is integrally acyclic exactly when its actual map to a point
induces an isomorphism in every degree, including ordinary degree zero. -/
theorem integralHomologyEquivToPoint_iff_acyclic (Y : TopCat.{u}) [Nonempty Y] :
    IntegralHomologyEquivToPoint Y ↔ SingularPair.acyclic SingularPair.integerCoefficients Y := by
  refine ⟨fun h => ?_, integralHomologyEquivToPoint_of_acyclic Y⟩
  let R := SingularPair.integerCoefficients.{u}
  let pt := TopCat.of PUnit.{u+1}
  let f : Y ⟶ pt := TopCat.ofHom (ContinuousMap.const Y PUnit.unit)
  change ∀ n, IsIso (SingularPair.singularHomologyMap R f n) at h
  constructor
  · intro n hn
    let := h n
    have iso := asIso (SingularPair.singularHomologyMap R f n)
    exact (SingularPair.isZero_of_contractible R PUnit.{u+1} n (Nat.ne_of_gt hn)).of_iso iso
  · let := h 0
    have iso := SingularPair.reducedHomologyZeroMapIso R f
    exact (SingularPair.isZero_reducedHomologyZero_of_contractible R PUnit.{u+1}).of_iso iso

/-- For the point-map input to Whitehead, absolute Hurewicz kills the second
and third homotopy groups at the same arbitrary basepoint. -/
theorem homotopyTwoThree_of_integralHomologyEquivToPoint (Y : TopCat.{u})
    [SimplyConnectedSpace Y] (h : IntegralHomologyEquivToPoint Y) (y : Y) :
    Subsingleton (HomotopyGroup (Fin 2) Y y) ∧ Subsingleton (HomotopyGroup (Fin 3) Y y) := by
  have acyclic := (integralHomologyEquivToPoint_iff_acyclic Y).1 h
  let : Subsingleton (integralSingularHomology 2 Y) :=
    ModuleCat.subsingleton_of_isZero (acyclic.1 2 (by decide))
  let : Subsingleton (integralSingularHomology 3 Y) :=
    ModuleCat.subsingleton_of_isZero (acyclic.1 3 (by decide))
  have two := homotopyTwo_subsingleton_of_homologyTwo y
  have inj := (hurewicz_three_isomorphism y two (integralLiftedSphereGenerator 2)
    (integralLiftedSphereGenerator_isGenerator 2)).1.injective
  exact ⟨two, inj.subsingleton⟩

end SmoothPoincare.QAF
