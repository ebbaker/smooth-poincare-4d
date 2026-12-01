import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.TietzeExtension

/-! # Neighborhood extensions from a Euclidean neighborhood retraction

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
checkout e4ed8396. Selected lead GPT-6.2 Astra/ultra; independent serving
metadata unavailable. Milnor (1959), §1, Theorem 1(d), uses the separable
metric absolute neighborhood retract condition.
-/

open Set TopologicalSpace Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF

universe u v w

/-- Milnor's absolute neighborhood retract condition in the separable metric
category. The host universe can be chosen independently of the carrier. -/
def IsSeparableMetricANR (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧ TopologicalSpace.SeparableSpace X ∧
    ∀ (Z : Type v) [MetricSpace Z] [TopologicalSpace.SeparableSpace Z]
      (j : X → Z) (_ : IsClosedEmbedding j),
      ∃ (V : Set Z) (_ : IsOpen V) (hj : Set.range j ⊆ V) (r : C(V, X)),
        ∀ x, r ⟨j x, hj (Set.mem_range_self x)⟩ = x

/-- A strict retract of an open Euclidean set has the neighborhood extension
property for any closed embedding in a normal space. The extension agrees with
the original map on every point of the embedded domain. -/
theorem exists_neighborhood_extension_of_euclidean_retract
    {X : Type u} [TopologicalSpace X] {n : ℕ}
    {U : Set (EuclideanSpace ℝ (Fin n))} (hU : IsOpen U)
    (i : C(X, U)) (r : C(U, X)) (hi : Function.LeftInverse r i)
    {A : Type w} [TopologicalSpace A] {Z : Type v} [TopologicalSpace Z] [NormalSpace Z]
    {j : A → Z} (hj : IsClosedEmbedding j) (f : C(A, X)) :
    ∃ (V : Set Z) (_ : IsOpen V) (hV : range j ⊆ V) (g : C(V, X)),
      ∀ a, g ⟨j a, hV (mem_range_self a)⟩ = f a := by
  let : TietzeExtension.{v} (EuclideanSpace ℝ (Fin n)) :=
    TietzeExtension.of_homeo (PiLp.homeomorph 2 (fun _ : Fin n => ℝ))
  let ambient : C(A, EuclideanSpace ℝ (Fin n)) :=
    (⟨Subtype.val, continuous_subtype_val⟩ : C(U, _)).comp (i.comp f)
  obtain ⟨F, hF⟩ := ambient.exists_extension' hj
  have eq_on (a : A) : F (j a) = (i (f a) : EuclideanSpace ℝ (Fin n)) :=
    congrFun hF a
  let V := F ⁻¹' U
  have hV : range j ⊆ V := by
    rintro _ ⟨a, rfl⟩
    change F (j a) ∈ U
    rw [eq_on]
    exact (i (f a)).property
  let lift : C(V, U) :=
    ⟨fun z => ⟨F z, z.property⟩, (F.continuous.comp continuous_subtype_val).subtype_mk _⟩
  refine ⟨V, hU.preimage F.continuous, hV, r.comp lift, fun a => ?_⟩
  exact (congrArg r (Subtype.ext (eq_on a))).trans (hi (f a))

end SmoothPoincare.QAF
