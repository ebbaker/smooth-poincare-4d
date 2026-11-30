import Mathlib.Geometry.Manifold.LocalDiffeomorph
import Mathlib.LinearAlgebra.ExteriorPower.HodgeStar
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Asymptotics.Lemmas
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-! # Local data for a marked pole: a deliberately partial interface

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
These are genuine smooth-chart and covariant-fibre types. They do not yet
identify the Hodge operation with the smooth differential-form bundle on a
general Riemannian manifold. In particular `quarticGrowthSubmodule` is a space
of coordinate fields, not the manuscript's global space of closed self-dual forms.
-/

noncomputable section
open Manifold Set Filter Asymptotics
open scoped Topology Manifold ContDiff

namespace SmoothPoincare.MasterTwo

abbrev PoleModel := EuclideanSpace ℝ (Fin 4)

/-- The actual complement of the marked point. -/
abbrev MarkedPuncture (M : Type*) (p : M) := {x : M // x ≠ p}

/-- A smooth coordinate centered at the marked pole. Normality and positive
orientation relative to a metric are additional geometric obligations. -/
structure SmoothPoleChart {H : Type*} [TopologicalSpace H]
    (I : ModelWithCorners ℝ PoleModel H) (M : Type*)
    [TopologicalSpace M] [ChartedSpace H M] (p : M) where
  chart : PartialDiffeomorph I 𝓘(ℝ, PoleModel) M PoleModel ∞
  pole_mem : p ∈ chart.source
  pole_eq_zero : chart p = 0

/-- The centered Euclidean coordinate checks that the local chart interface is inhabited. -/
def euclideanPoleChart : SmoothPoleChart 𝓘(ℝ, PoleModel) PoleModel 0 where
  chart := (Diffeomorph.refl 𝓘(ℝ, PoleModel) PoleModel ∞).toPartialDiffeomorph
  pole_mem := Set.mem_univ _
  pole_eq_zero := rfl

/-- A covariant two-tensor in the exterior power of the dual, not a tangent bivector. -/
abbrev PoleCovector := Module.Dual ℝ PoleModel
abbrev CovariantPoleTensor := ⋀[ℝ]^2 PoleCovector

/-- Positive dual metric and normalized volume in one chosen scale. This
finite-fibre data must still be connected to the geometric metric and orientation. -/
structure PoleFibreScale where
  dualMetric : LinearMap.BilinForm ℝ PoleCovector
  symmetric : ∀ u v, dualMetric u v = dualMetric v u
  positive : ∀ u, u ≠ 0 → 0 < dualMetric u u
  nonsingular : Function.Bijective dualMetric
  volume : ⋀[ℝ]^(Module.finrank ℝ PoleCovector) PoleCovector ≃ₗ[ℝ] ℝ
  volume_unit : dualMetric.exteriorPower (Module.finrank ℝ PoleCovector)
    (volume.symm 1) (volume.symm 1) = 1

/-- The exterior-power Hodge star in the supplied covariant metric scale. -/
def PoleFibreScale.star (g : PoleFibreScale) :
    CovariantPoleTensor ≃ₗ[ℝ] CovariantPoleTensor :=
  exteriorPower.hodgeStar g.dualMetric g.nonsingular g.volume (by
    simp [PoleCovector, PoleModel])

/-- The anti-self-dual coefficient fibre in the supplied scale. No solution
or dimension theorem is assumed in this definition. -/
def PoleFibreScale.negativeResidue (g : PoleFibreScale) :
    Submodule ℝ CovariantPoleTensor :=
  LinearMap.ker (g.star.toLinearMap + LinearMap.id)

theorem PoleFibreScale.mem_negativeResidue (g : PoleFibreScale)
    (η : CovariantPoleTensor) : η ∈ g.negativeResidue ↔ g.star η = -η := by
  simp [PoleFibreScale.negativeResidue, LinearMap.mem_ker, add_eq_zero_iff_eq_neg]

/-- All local coordinate fields of quartic growth. Closedness, self-duality
and smoothness are not silently built into this preliminary submodule. -/
def quarticGrowthSubmodule (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F] :
    Submodule ℝ (PoleModel → F) where
  carrier := {f | f =O[𝓝[≠] (0 : PoleModel)] (fun y => (‖y‖ ^ 4)⁻¹)}
  zero_mem' := isBigO_zero _ _
  add_mem' := fun hf hg => hf.add hg
  smul_mem' := fun a _ hf => hf.const_smul_left a

theorem mem_quarticGrowthSubmodule {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] (f : PoleModel → F) :
    f ∈ quarticGrowthSubmodule F ↔
      f =O[𝓝[≠] (0 : PoleModel)] (fun y => (‖y‖ ^ 4)⁻¹) := Iff.rfl

/-- `O_infty(|y|^-2)` means a separate Big-O estimate at every Cartesian
derivative order, with order-dependent constants. Smoothness is asserted only
on some punctured neighborhood; values outside that germ are unconstrained. -/
def PoleRemainderBounds {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (R : PoleModel → F) : Prop :=
  (∀ᶠ y in 𝓝[≠] (0 : PoleModel), ContDiffAt ℝ ∞ R y) ∧
    ∀ j : ℕ, (iteratedFDeriv ℝ j R) =O[𝓝[≠] (0 : PoleModel)]
      (fun y => (‖y‖ ^ (2 + j))⁻¹)

theorem poleRemainderBounds_zero {F : Type*} [NormedAddCommGroup F]
    [NormedSpace ℝ F] : PoleRemainderBounds (fun _ : PoleModel => (0 : F)) := by
  refine ⟨Filter.Eventually.of_forall (fun _ => contDiffAt_const), fun j => ?_⟩
  rw [iteratedFDeriv_fun_zero]
  exact isBigO_zero _ _

end SmoothPoincare.MasterTwo
