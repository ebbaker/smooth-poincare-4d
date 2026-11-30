import SmoothPoincare.MasterTwo.BoundaryAction
import DifferentialGeometry.Tensor.Exterior.Pullback
import DifferentialGeometry.Tensor.Exterior.ZeroForm
import Mathlib.Geometry.Manifold.SmoothEmbedding

/-! # Exact gauge on the specified enclosing collar

M2F-02-E04 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The geometric supplier identifies the given boundary and the collar of the given compact inside.
-/

noncomputable section

open DifferentialGeometry Manifold MeasureTheory Set TopologicalSpace
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

open BoundaryAction

variable {H M : Type*} [MetricSpace H] [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]
  [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M]

/-- An actual compact inside and a local ambient primitive on its supplied open collar.
The geometric boundary orientation is supplied in the identified physical boundary `D`. -/
structure EnclosingBoundaryCollar (D : PhysicalBoundary H) where
  inside : Set M
  inside_compact : IsCompact inside
  collar : Opens M
  boundary : H → collar
  boundary_embedding : IsSmoothEmbedding (𝓡 3) (𝓡 4) ∞ boundary
  boundary_image : Set.range (fun x => (boundary x : M)) = frontier inside
  projection : C^∞⟮𝓡 4, collar; 𝓡 3, H⟯
  projection_leftInverse : Function.LeftInverse projection boundary
  primitive : DifferentialForm (𝓡 4) collar 1
  primitive_pullback :
    DifferentialForm.pullback boundary boundary_embedding.contMDiff primitive = D.primitive

namespace EnclosingBoundaryCollar

variable {D : PhysicalBoundary H} (C : EnclosingBoundaryCollar (M := M) D)

/-- The supplied embedding considered as a smooth map to the open collar. -/
def boundaryMap : C^∞⟮𝓡 3, H; 𝓡 4, C.collar⟯ :=
  ⟨C.boundary, C.boundary_embedding.contMDiff⟩

/-- A boundary scalar extends by pullback along the supplied collar projection. -/
def extendGauge (f : C^∞⟮𝓡 3, H; ℝ⟯) : C^∞⟮𝓡 4, C.collar; ℝ⟯ :=
  f.comp C.projection

theorem extendGauge_boundary (f : C^∞⟮𝓡 3, H; ℝ⟯) :
    (C.extendGauge f).comp C.boundaryMap = f := by
  apply ContMDiffMap.ext
  intro x
  change f (C.projection (C.boundary x)) = f x
  rw [C.projection_leftInverse x]

/-- The vector used to test the local primitive is the pushforward of the original
physical characteristic vector. -/
def includedField (x : H) : TangentSpace (𝓡 4) (C.boundary x) :=
  mfderiv (𝓡 3) (𝓡 4) C.boundary x (D.field x)

/-- The exact correction is taken on all of the supplied open collar. -/
def correctedPrimitive (F : C^∞⟮𝓡 4, C.collar; ℝ⟯) : DifferentialForm (𝓡 4) C.collar 1 :=
  C.primitive + (DifferentialForm.ofFunctionMap F).exteriorDerivative

theorem exteriorDerivative_correctedPrimitive (F : C^∞⟮𝓡 4, C.collar; ℝ⟯) :
    (C.correctedPrimitive F).exteriorDerivative = C.primitive.exteriorDerivative := by
  rw [correctedPrimitive, DifferentialForm.exteriorDerivative_add,
    DifferentialForm.exteriorDerivative_sq, add_zero]

theorem pullback_exteriorDerivative :
    DifferentialForm.pullback C.boundary C.boundary_embedding.contMDiff
      C.primitive.exteriorDerivative = D.primitive.exteriorDerivative := by
  rw [DifferentialForm.exteriorDerivative_pullback, C.primitive_pullback]

/-- The corrected collar primitive gives exactly the E01 gauge evaluation on the boundary. -/
theorem correctedPrimitive_apply_includedField (F : C^∞⟮𝓡 4, C.collar; ℝ⟯) (x : H) :
    (C.correctedPrimitive F) (C.boundary x) (fun _ => C.includedField x) =
      observable D x + generator D (F.comp C.boundaryMap) x := by
  have ha := congrArg (fun a : DifferentialForm (𝓡 3) H 1 => a x (fun _ => D.field x))
    C.primitive_pullback
  change C.primitive (C.boundary x) (fun _ => C.includedField x) = observable D x at ha
  rw [correctedPrimitive, DifferentialForm.add_apply, ContinuousAlternatingMap.add_apply, ha]
  change _ + (DifferentialForm.exteriorDerivative (DifferentialForm.ofFunction F F.contMDiff)
    (C.boundary x)).toFun (fun _ => C.includedField x) = _
  rw [DifferentialForm.exteriorDerivative_ofFunction_apply]
  congr 1
  change mfderiv (𝓡 4) 𝓘(ℝ, ℝ) F (C.boundary x)
      (mfderiv (𝓡 3) (𝓡 4) C.boundary x (D.field x)) =
    mfderiv (𝓡 3) 𝓘(ℝ, ℝ) (F ∘ C.boundary) x (D.field x)
  exact (mfderiv_comp_apply x (F.contMDiff.mdifferentiableAt (by simp))
    (C.boundary_embedding.contMDiff.mdifferentiableAt (by simp)) (D.field x)).symm

end EnclosingBoundaryCollar

variable [CompactSpace H] [Nonempty H] [MeasurableSpace H] [BorelSpace H]
  {D : PhysicalBoundary H} (C : EnclosingBoundaryCollar (M := M) D)

/-- Apply the common-time theorem to the specified physical boundary and realize its
weighted gauge on the whole of the given open collar. -/
theorem exists_weightedCollarGauge_of_positiveAction
    (hpos : ∀ μ : invariantProbabilities D.flow, 0 < ∫ x, observable D x ∂(μ.val : Measure H)) :
    ∃ T : ℝ, 0 < T ∧ ∃ F : C^∞⟮𝓡 4, C.collar; ℝ⟯,
      (∀ x, F (C.boundary x) = weightedGauge D.flow (observable D) T x) ∧
      (∀ x, 0 < (C.correctedPrimitive F) (C.boundary x) (fun _ => C.includedField x)) ∧
      (C.correctedPrimitive F).exteriorDerivative = C.primitive.exteriorDerivative := by
  obtain ⟨T, hT, hsegment⟩ := (boundaryAction_commonTimeAndGauge D).1.mp hpos
  obtain ⟨hsmooth, heval⟩ := (boundaryAction_commonTimeAndGauge D).2 T hT
  let f : C^∞⟮𝓡 3, H; ℝ⟯ := ⟨weightedGauge D.flow (observable D) T, hsmooth⟩
  refine ⟨T, hT, C.extendGauge f, ?_, ?_, C.exteriorDerivative_correctedPrimitive _⟩
  · intro x
    exact congrArg (fun g : C^∞⟮𝓡 3, H; ℝ⟯ => g x) (C.extendGauge_boundary f)
  · intro x
    rw [C.correctedPrimitive_apply_includedField, C.extendGauge_boundary f]
    change 0 < observable D x + generator D (weightedGauge D.flow (observable D) T) x
    rw [heval x]
    exact div_pos (hsegment x) hT

/-- Positive physical action is equivalent to a smooth exact correction on the supplied
collar with positive evaluation on the included characteristic vector. -/
theorem positiveAction_iff_exists_positiveCollarGauge :
    (∀ μ : invariantProbabilities D.flow, 0 < ∫ x, observable D x ∂(μ.val : Measure H)) ↔
      ∃ F : C^∞⟮𝓡 4, C.collar; ℝ⟯,
        (∀ x, 0 < (C.correctedPrimitive F) (C.boundary x) (fun _ => C.includedField x)) ∧
        (C.correctedPrimitive F).exteriorDerivative = C.primitive.exteriorDerivative := by
  constructor
  · intro hpos
    obtain ⟨_, _, F, _, hF, hd⟩ := exists_weightedCollarGauge_of_positiveAction C hpos
    exact ⟨F, hF, hd⟩
  · rintro ⟨F, hF, _⟩ μ
    let f := F.comp C.boundaryMap
    have hcorrected (x : H) : 0 < observable D x + generator D f x := by
      rw [← C.correctedPrimitive_apply_includedField]
      exact hF x
    obtain ⟨x, hx⟩ := (boundaryAction_spatialMinima D ⟨1, zero_lt_one⟩ f).2
    have hg := (observable_contMDiff D).continuous.add (generator_continuous D f)
    have hmean := spatial_inf_le_integral hg μ.val
    rw [← (gauge_segment_and_mean D f μ).2]
    exact (hcorrected x).trans_le (hx.le.trans hmean)

end SmoothPoincare.MasterTwo
