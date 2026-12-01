import SmoothPoincare.QAF.CompactTangentTrivialization
import SmoothPoincare.QAF.NeighborhoodExtension
import SmoothPoincare.QAF.PunctureNeighborhoodRetract

/-! # Applying the separable metric ANR criterion on the marked puncture

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
checkout e4ed8396. Selected lead GPT-6.2 Astra/ultra; independent serving
metadata unavailable. Milnor (1959), Theorem 1(d) ⇒ (a), remains an explicit
general supplier. The ANR condition for this puncture is proved below.
-/

open Set TopologicalSpace Topology SmoothPoincare.MasterTwo
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

universe u v

/-- The implication of Milnor's Theorem 1 from the separable metric ANR
condition to CW homotopy type. Only the existence of a CW model is requested. -/
def SeparableMetricANRHasCWType : Prop :=
  ∀ Y : TopCat.{u}, IsSeparableMetricANR.{u, u} Y → HasCWHomotopyType Y

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M}

include I

/-- Every closed embedding of the actual puncture into a separable metric host
admits a continuous retraction from a neighborhood of its image. -/
theorem poleOpen_isSeparableMetricANR :
    IsSeparableMetricANR.{u, v} (poleOpen p) := by
  obtain ⟨metrizable, separable, _, _⟩ := MarkedEnd.poleOpen_frame_supplier_base (I := I) (p := p)
  obtain ⟨n, U, i, r, _, hri⟩ := poleOpen_exists_euclidean_neighborhood_retract (I := I) p
  refine ⟨metrizable, separable, fun Z _ _ j hj => ?_⟩
  exact exists_neighborhood_extension_of_euclidean_retract U.isOpen i r
    (fun x => DFunLike.congr_fun hri x) hj (ContinuousMap.id (poleOpen p))

/-- The remaining ANR-to-CW implication produces the CW supplier on this
specific carrier, in the universe of the original manifold. -/
theorem poleOpen_hasCWHomotopyType_of_anr
    (milnor : SeparableMetricANRHasCWType.{u}) :
    HasCWHomotopyType (TopCat.of (poleOpen p)) :=
  milnor _ (poleOpen_isSeparableMetricANR (I := I) (p := p))

end SmoothPoincare.QAF
