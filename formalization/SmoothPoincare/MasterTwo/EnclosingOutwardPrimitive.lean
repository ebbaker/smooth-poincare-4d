import SmoothPoincare.MasterTwo.EnclosingBoundaryGauge
import SmoothPoincare.MasterTwo.EnclosingLiouvilleFrame
import Mathlib.Analysis.Calculus.Deriv.Slope

/-! # Outwardness on the actual side defined by a collar level
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19b and the enclosing collar and adapted-frame packets. -/

noncomputable section
open DifferentialGeometry Manifold MeasureTheory Set Filter Module
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.MasterTwo
open BoundaryAction ContinuousAlternatingMap
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [MetricSpace H] [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]
  [ChartedSpace PoleModel M] [IsManifold (𝓡 4) ∞ M]
  {D : PhysicalBoundary H}

/-- A defining function for the original compact side in its open collar and
pointwise outward-first frames compatible with the symplectic and clock volumes.
The two remaining tangent vectors may be chosen separately at each point. -/
structure EnclosingOutwardFrames (C : EnclosingBoundaryCollar (M := M) D) where
  level : C^∞⟮𝓡 4, C.collar; ℝ⟯
  inside_iff : ∀ y : C.collar, y.val ∈ C.inside ↔ level y ≤ 0
  zero_boundary : ∀ x, level (C.boundary x) = 0
  b : H → Basis (Fin 4) ℝ PoleModel
  u : (x : H) → TangentSpace (𝓡 3) x
  v : (x : H) → TangentSpace (𝓡 3) x
  bQ : ∀ x, b x 1 = C.includedField x
  bu : ∀ x, b x 2 = mfderiv (𝓡 3) (𝓡 4) C.boundary x (u x)
  bv : ∀ x, b x 3 = mfderiv (𝓡 3) (𝓡 4) C.boundary x (v x)
  normal_pos : ∀ x, (0 : ℝ) < mfderiv (𝓡 4) 𝓘(ℝ) level (C.boundary x) (b x 0)
  clock_pos : ∀ x, 0 < D.vol x ![D.field x, u x, v x]
  symplectic_pos : ∀ x, let Ω := C.primitive.exteriorDerivative (C.boundary x)
    0 < (Ω ∧[ℝ] Ω) (b x)

namespace EnclosingOutwardFrames
variable {C : EnclosingBoundaryCollar (M := M) D} (S : EnclosingOutwardFrames C)

private theorem tangent_zero (x : H) (w : TangentSpace (𝓡 3) x) :
    mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) (mfderiv (𝓡 3) (𝓡 4) C.boundary x w) = 0 := by
  rw [← mfderiv_comp_apply x (S.level.contMDiff.mdifferentiableAt (by simp))
    (C.boundary_embedding.contMDiff.mdifferentiableAt (by simp))]
  rw [show (⇑S.level ∘ C.boundary) = fun _ => 0 from funext S.zero_boundary, mfderiv_const]
  rfl

private theorem clock_frame (x : H) :
    let Ω := C.primitive.exteriorDerivative (C.boundary x)
    Ω ![S.b x 1, S.b x 2] = 0 ∧ Ω ![S.b x 1, S.b x 3] = 0 ∧ 0 < Ω ![S.b x 2, S.b x 3] := by
  let Ω := C.primitive.exteriorDerivative (C.boundary x)
  let T := mfderiv (𝓡 3) (𝓡 4) C.boundary x
  have pull : Ω.compContinuousLinearMap T = D.primitive.exteriorDerivative x :=
    congrArg (fun B : DifferentialForm (𝓡 3) H 2 => B x) C.pullback_exteriorDerivative
  have clock : Ω.compContinuousLinearMap T = (D.vol x).curryLeft (D.field x) := by
    rw [pull]
    apply ContinuousAlternatingMap.ext
    intro w
    have hw : w = ![w 0, w 1] := by ext i; fin_cases i <;> rfl
    rw [hw]
    exact (D.clock x (w 0) (w 1)).symm
  dsimp only
  rw [S.bQ, S.bu, S.bv]
  exact
    enclosingClock_adaptedFrame Ω T (D.vol x) (D.field x) (S.u x) (S.v x) clock (S.clock_pos x)

/-- A curve with positive derivative of the defining function immediately
leaves this actual inside at positive times. -/
theorem eventually_outside_of_positive_derivative (x : H) (γ : ℝ → C.collar)
    (hγ : γ 0 = C.boundary x) {a : ℝ} (ha : 0 < a) (h : HasDerivAt (S.level ∘ γ) a 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), (γ t).val ∉ C.inside := by
  have hs := (hasDerivAt_iff_tendsto_slope.mp h).mono_left (nhdsGT_le_nhdsNE (0 : ℝ))
  filter_upwards [hs.eventually (eventually_gt_nhds ha), self_mem_nhdsWithin] with t ht hpos
  rw [S.inside_iff, not_le]
  exact pos_of_slope_pos (show 0 < t from hpos) ht (by simp [Function.comp_apply, hγ, S.zero_boundary])

private abbrev formCovector (α : PoleModel [⋀^Fin 1]→L[ℝ] ℝ) : PoleCovector :=
  ((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)).symm α).toLinearMap

/-- The unique Liouville vector of this corrected primitive on the actual
boundary has positive outward derivative exactly when its characteristic evaluation is positive. -/
theorem liouville_outward_iff (F : C^∞⟮𝓡 4, C.collar; ℝ⟯) (x : H) (L : PoleModel)
    (hL : ∀ w, C.primitive.exteriorDerivative (C.boundary x) ![L, w] =
      C.correctedPrimitive F (C.boundary x) (fun _ => w)) :
    0 < C.correctedPrimitive F (C.boundary x) (fun _ => C.includedField x) ↔
      (0 : ℝ) < mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) L := by
  obtain ⟨hQu,hQv,huv⟩ := S.clock_frame x
  let η := (mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x)).toLinearMap
  let α := formCovector (C.correctedPrimitive F (C.boundary x))
  have ht (w) := S.tangent_zero x w
  have he := enclosingLiouville_definingCovector_pos_iff _ (S.b x) η α L
    ((enclosingFramePfaffian_pos_iff_wedge_square _ _).mpr (S.symplectic_pos x)) huv hQu hQv (S.normal_pos x)
    (by rw [S.bQ]; exact ht (D.field x)) (by rw [S.bu]; exact ht (S.u x))
    (by rw [S.bv]; exact ht (S.v x)) (hL (S.b x 1))
  rw [S.bQ] at he
  exact he

include S in
/-- On the identified boundary the actual two-form determines a unique Liouville
vector for each primitive, before any sign is imposed. -/
theorem liouville_existsUnique (F : C^∞⟮𝓡 4, C.collar; ℝ⟯) (x : H) :
    ∃! L : PoleModel, ∀ w, C.primitive.exteriorDerivative (C.boundary x) ![L,w] =
      C.correctedPrimitive F (C.boundary x) (fun _ => w) := by
  obtain ⟨hQu,hQv,huv⟩ := S.clock_frame x
  exact enclosingLiouville_existsUnique _ (S.b x) (formCovector (C.correctedPrimitive F (C.boundary x)))
    ((enclosingFramePfaffian_pos_iff_wedge_square _ _).mpr (S.symplectic_pos x)) huv hQu hQv

include S in
/-- At a boundary point, any differentiable curve with this outward Liouville
velocity enters the complement of the supplied compact inside at positive times. -/
theorem liouville_curve_eventually_outside (F : C^∞⟮𝓡 4, C.collar; ℝ⟯) (x : H)
    (hpos : 0 < C.correctedPrimitive F (C.boundary x) (fun _ => C.includedField x))
    (γ : ℝ → C.collar) (hγ : γ 0 = C.boundary x) (hd : MDifferentiableAt 𝓘(ℝ) (𝓡 4) γ 0)
    (hL : ∀ w, C.primitive.exteriorDerivative (C.boundary x) ![mfderiv 𝓘(ℝ) (𝓡 4) γ 0 (1 : ℝ), w] =
      C.correctedPrimitive F (C.boundary x) (fun _ => w)) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), (γ t).val ∉ C.inside := by
  apply S.eventually_outside_of_positive_derivative x γ hγ ((S.liouville_outward_iff F x _ hL).mp hpos)
  have hc := (S.level.contMDiff.mdifferentiableAt (by simp)).comp 0 hd
  have he := mfderiv_comp_apply (I := 𝓘(ℝ)) (I' := 𝓡 4) (I'' := 𝓘(ℝ)) 0
    (S.level.contMDiff.mdifferentiableAt (by simp)) hd (1 : ℝ)
  rw [mfderiv_eq_fderiv, hγ] at he
  exact hc.differentiableAt.hasFDerivAt.hasDerivAt.congr_deriv he

variable [CompactSpace H] [Nonempty H] [MeasurableSpace H] [BorelSpace H]

/-- On this cooriented actual frontier, positivity for every invariant
probability is equivalent to an exact collar correction whose Liouville
vector is strictly outward everywhere along the boundary. -/
theorem positiveAction_iff_exists_outwardPrimitive :
    (∀ μ : invariantProbabilities D.flow, 0 < ∫ x, observable D x ∂(μ.val : Measure H)) ↔
    ∃ F : C^∞⟮𝓡 4, C.collar; ℝ⟯,
      (C.correctedPrimitive F).exteriorDerivative = C.primitive.exteriorDerivative ∧
      ∀ x, ∃ L : PoleModel, (∀ w, C.primitive.exteriorDerivative (C.boundary x) ![L,w] =
        C.correctedPrimitive F (C.boundary x) (fun _ => w)) ∧
        (0 : ℝ) < mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) L := by
  rw [positiveAction_iff_exists_positiveCollarGauge C]
  constructor
  · rintro ⟨F,hF,hd⟩
    refine ⟨F,hd,fun x => ?_⟩
    obtain ⟨L,hL,_⟩ := S.liouville_existsUnique F x
    exact ⟨L,hL,(S.liouville_outward_iff F x L hL).mp (hF x)⟩
  · rintro ⟨F,hd,hF⟩
    refine ⟨F,fun x => ?_,hd⟩
    obtain ⟨L,hL,hout⟩ := hF x
    exact (S.liouville_outward_iff F x L hL).mpr hout

end EnclosingOutwardFrames
end SmoothPoincare.MasterTwo
