import SmoothPoincare.MasterTwo.EnclosingOutwardPrimitive
import SmoothPoincare.MasterTwo.WeightedDeRhamPrimitives

/-! # Boundary trace of a collar primitive
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19bfafd8acd4351a652b9194feb419c966d and the enclosing gauge and frame packets.
Actual serving settings unavailable. -/

noncomputable section

open CategoryTheory CategoryTheory.Limits DifferentialGeometry Manifold MeasureTheory
open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo

open BoundaryAction ContinuousAlternatingMap
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [MetricSpace H] [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]
  [ChartedSpace PoleModel M] [IsManifold (𝓡 4) ∞ M]
  {D : PhysicalBoundary H}

namespace EnclosingBoundaryCollar

variable (C : EnclosingBoundaryCollar (M := M) D)

/-- Two collar primitives of the same form have an exact trace difference on the
identified boundary when its smooth degree-one de Rham object is zero. -/
theorem exists_boundary_primitive_trace
    (hH : IsZero (DifferentialForm.deRhamCohomology (IM := 𝓡 3) (M := H) 1))
    (α : DifferentialForm (𝓡 4) C.collar 1)
    (hα : α.exteriorDerivative = C.primitive.exteriorDerivative) :
    ∃ f : C^∞⟮𝓡 3, H; ℝ⟯,
      DifferentialForm.pullback C.boundary C.boundary_embedding.contMDiff α - D.primitive =
        (DifferentialForm.ofFunctionMap f).exteriorDerivative := by
  let trace := DifferentialForm.pullback C.boundary C.boundary_embedding.contMDiff α
  have hd : trace.exteriorDerivative = D.primitive.exteriorDerivative := by
    rw [← DifferentialForm.exteriorDerivative_pullback C.boundary
      C.boundary_embedding.contMDiff α, hα, C.pullback_exteriorDerivative]
  have hclosed : (trace - D.primitive).exteriorDerivative = 0 := by
    change DifferentialForm.exteriorDerivativeLinearMap 1 (trace - D.primitive) = 0
    rw [map_sub]
    exact sub_eq_zero.mpr hd
  obtain ⟨f, hf⟩ := exists_function_primitive_of_isZero_deRham_one hH _ hclosed
  exact ⟨f, hf.symm⟩

private theorem primitive_eval_of_exact_trace
    (α : DifferentialForm (𝓡 4) C.collar 1) (f : C^∞⟮𝓡 3, H; ℝ⟯)
    (hf : DifferentialForm.pullback C.boundary C.boundary_embedding.contMDiff α - D.primitive =
      (DifferentialForm.ofFunctionMap f).exteriorDerivative) (x : H) :
    α (C.boundary x) (fun _ => C.includedField x) =
      observable D x + generator D f x := by
  have hsum : DifferentialForm.pullback C.boundary C.boundary_embedding.contMDiff α =
      D.primitive + (DifferentialForm.ofFunctionMap f).exteriorDerivative :=
    (sub_eq_iff_eq_add.mp hf).trans (add_comm _ _)
  have he := congrArg (fun a : DifferentialForm (𝓡 3) H 1 => a x (fun _ => D.field x)) hsum
  rw [DifferentialForm.add_apply, ContinuousAlternatingMap.add_apply] at he
  change α (C.boundary x) (fun _ => C.includedField x) =
    observable D x + ((DifferentialForm.ofFunction f f.contMDiff).exteriorDerivative
      x).toFun (fun _ => D.field x) at he
  rw [DifferentialForm.exteriorDerivative_ofFunction_apply] at he
  exact he

end EnclosingBoundaryCollar

namespace EnclosingOutwardFrames

variable {C : EnclosingBoundaryCollar (M := M) D} (S : EnclosingOutwardFrames C)

private abbrev asCovector (α : PoleModel [⋀^Fin 1]→L[ℝ] ℝ) : PoleCovector :=
  ((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ)
    (0 : Fin 1)).symm α).toLinearMap

/-- The sign test uses the characteristic slot of an arbitrary collar one-form.
This allows a trace comparison even when normal evaluations differ. -/
theorem liouville_outward_iff_of_primitive (α : DifferentialForm (𝓡 4) C.collar 1)
    (x : H) (L : PoleModel)
    (hL : C.primitive.exteriorDerivative (C.boundary x) ![L, C.includedField x] =
      α (C.boundary x) (fun _ => C.includedField x)) :
    0 < α (C.boundary x) (fun _ => C.includedField x) ↔
      (0 : ℝ) < mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) L := by
  let Ω := C.primitive.exteriorDerivative (C.boundary x)
  let T := mfderiv (𝓡 3) (𝓡 4) C.boundary x
  have hpull : Ω.compContinuousLinearMap T = D.primitive.exteriorDerivative x :=
    congrArg (fun A : DifferentialForm (𝓡 3) H 2 => A x) C.pullback_exteriorDerivative
  have hclock : Ω.compContinuousLinearMap T = (D.vol x).curryLeft (D.field x) := by
    rw [hpull]
    apply ContinuousAlternatingMap.ext
    intro w
    have hw : w = ![w 0, w 1] := by
      funext i
      fin_cases i <;> rfl
    rw [hw]
    exact (D.clock x (w 0) (w 1)).symm
  have hslots : Ω ![S.b x 1, S.b x 2] = 0 ∧ Ω ![S.b x 1, S.b x 3] = 0 ∧
      0 < Ω ![S.b x 2, S.b x 3] := by
    rw [S.bQ, S.bu, S.bv]
    exact enclosingClock_adaptedFrame Ω T (D.vol x) (D.field x) (S.u x) (S.v x)
      hclock (S.clock_pos x)
  let η := (mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x)).toLinearMap
  have ht (w : TangentSpace (𝓡 3) x) : η (T w) = 0 := by
    change mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) (T w) = 0
    rw [show T = mfderiv (𝓡 3) (𝓡 4) C.boundary x from rfl,
      ← mfderiv_comp_apply x (S.level.contMDiff.mdifferentiableAt (by simp))
        (C.boundary_embedding.contMDiff.mdifferentiableAt (by simp)),
      show (⇑S.level ∘ C.boundary) = fun _ => 0 from funext S.zero_boundary, mfderiv_const]
    rfl
  have hpair : Ω ![L, S.b x 1] = asCovector (α (C.boundary x)) (S.b x 1) := by
    rw [S.bQ]
    exact hL
  have hsign := enclosingLiouville_definingCovector_pos_iff Ω (S.b x) η
    (asCovector (α (C.boundary x))) L
    ((enclosingFramePfaffian_pos_iff_wedge_square Ω (S.b x)).mpr (S.symplectic_pos x))
    hslots.2.2 hslots.1 hslots.2.1 (S.normal_pos x)
    (by rw [S.bQ]; exact ht (D.field x)) (by rw [S.bu]; exact ht (S.u x))
    (by rw [S.bv]; exact ht (S.v x)) hpair
  rw [S.bQ] at hsign
  exact hsign

variable [CompactSpace H] [Nonempty H] [MeasurableSpace H] [BorelSpace H]

/-- Positive action is equivalent to the existence of a collar primitive of the
same two-form with pointwise strictly outward Liouville vectors on the boundary.
For the converse only the degree-one smooth de Rham object of the boundary is assumed zero. -/
theorem positiveAction_iff_exists_outwardCollarPrimitive
    (hH : IsZero (DifferentialForm.deRhamCohomology (IM := 𝓡 3) (M := H) 1)) :
    (∀ μ : invariantProbabilities D.flow, 0 < ∫ x, observable D x ∂(μ.val : Measure H)) ↔
      ∃ α : DifferentialForm (𝓡 4) C.collar 1,
        α.exteriorDerivative = C.primitive.exteriorDerivative ∧
        ∀ x, ∃ L : PoleModel,
          (∀ w, C.primitive.exteriorDerivative (C.boundary x) ![L, w] =
            α (C.boundary x) (fun _ => w)) ∧
          (0 : ℝ) < mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) L := by
  constructor
  · intro h
    obtain ⟨F, hF, hL⟩ := S.positiveAction_iff_exists_outwardPrimitive.mp h
    exact ⟨C.correctedPrimitive F, hF, hL⟩
  · rintro ⟨α, hα, hL⟩
    obtain ⟨f, hf⟩ := C.exists_boundary_primitive_trace hH α hα
    apply (positiveAction_iff_exists_positiveCollarGauge C).mpr
    refine ⟨C.extendGauge f, ?_, C.exteriorDerivative_correctedPrimitive _⟩
    intro x
    obtain ⟨L, hpair, hout⟩ := hL x
    have hpos := (S.liouville_outward_iff_of_primitive α x L (hpair (C.includedField x))).mpr hout
    rw [C.correctedPrimitive_apply_includedField, C.extendGauge_boundary,
      ← C.primitive_eval_of_exact_trace α f hf x]
    exact hpos

end EnclosingOutwardFrames
end SmoothPoincare.MasterTwo
