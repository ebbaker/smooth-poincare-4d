import SmoothPoincare.MasterTwo.EnclosingOutwardPrimitive
import SmoothPoincare.MasterTwo.BoundaryActionBounds

/-! # The measured trial gauge on the actual enclosing frontier
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19b. The quantitative bound belongs to the characteristic evaluation
on the original clock; the outward defining derivative has the corresponding sign. -/

noncomputable section
open DifferentialGeometry Manifold MeasureTheory
open scoped ContDiff Manifold
namespace SmoothPoincare.MasterTwo
open BoundaryAction

variable {H M : Type*} [MetricSpace H] [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]
  [ChartedSpace PoleModel M] [IsManifold (𝓡 4) ∞ M]
  {D : PhysicalBoundary H} {C : EnclosingBoundaryCollar (M := M) D}

/-- A positive measured lower bound certifies the same trial gauge on the
whole physical boundary as an outward primitive on its given collar. -/
theorem EnclosingOutwardFrames.outward_of_measured_tube (S : EnclosingOutwardFrames C)
    (f : C^∞⟮𝓡 3, H; ℝ⟯) (tube : TransverseTube H) {a slope curvature exterior : ℝ}
    (bounds : TubeBounds tube (fun x => observable D x + generator D f x) a slope curvature exterior)
    (hpos : 0 < min exterior (a - slope ^ 2 / (2 * curvature))) :
    let α := C.correctedPrimitive (C.extendGauge f)
    α.exteriorDerivative = C.primitive.exteriorDerivative ∧
      ∀ x, min exterior (a - slope ^ 2 / (2 * curvature)) ≤
          α (C.boundary x) (fun _ => C.includedField x) ∧
        ∃ L : PoleModel, (∀ w, C.primitive.exteriorDerivative (C.boundary x) ![L,w] =
          α (C.boundary x) (fun _ => w)) ∧
          (0 : ℝ) < mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) L := by
  refine ⟨C.exteriorDerivative_correctedPrimitive _, fun x => ?_⟩
  have hb := bounds.pointwise_lower x
  rw [← C.extendGauge_boundary f, ← C.correctedPrimitive_apply_includedField] at hb
  obtain ⟨L,hL,_⟩ := S.liouville_existsUnique (C.extendGauge f) x
  exact ⟨hb,L,hL,(S.liouville_outward_iff _ x L hL).mp (hpos.trans_le hb)⟩

end SmoothPoincare.MasterTwo
