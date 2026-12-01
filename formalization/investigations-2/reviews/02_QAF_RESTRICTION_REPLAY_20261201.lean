import SmoothPoincare.QAF.CollarPasting
import SmoothPoincare.QAF.FillingApplication
import SmoothPoincare.QAF.GaugeTransport
import SmoothPoincare.QAF.MarkedFilling
import SmoothPoincare.QAF.OrdinaryTrace
import SmoothPoincare.QAF.RealCurvature
import SmoothPoincare.QAF.RelativeFrame
import SmoothPoincare.QAF.ShellEstimate
import SmoothPoincare.QAF.ShellReduction
import SmoothPoincare.QAF.SignedHelicity

/-!
Non-author replay for Edward B. Baker III, 1 December 2026 (America/New_York),
with OpenAI Codex assistance. Actual serving model and effort unavailable.
The reviewed modules were supplied by other authors of this session.

Source: checkout d3a456c74437608f191a2c637e851ba4aa91aa0f, main QAF manuscript
SHA-256 5f055ec9db1f9be3fcf29da75bc5a99f22000d3fdcfcdde86873a16dc8cea2e7
(eq:end and the forward direction of thm:reduction), and ball_filling.tex
SHA-256 089ddc9541a3f53bdc51e43c071a80da7e3a2e41a159db921784aeb7ef478936.
The main working copy later gained characteristic-exit sections. Its diff leaves
eq:end and thm:reduction unchanged.

The original opens are the actual open subtypes X = M ∖ {p} and
V = X ∖ {q}. The same A and ordinary cut C occur in the primitive restriction
and in the forward-shell witness. The center reference is the pullback of
dA at the given q in C. The center square is positive in its positive frame.
The held tail is a punctured closed inner ball with agreement on an open
neighborhood. The ordinary point clears the closure of the fixed enlarged
end. The 2s closed ball clears that same closure and lies in C's target.
The upper bound holds on the entire closed dyadic shell with endpoints.
The explicit ε formulation supplies the manuscript's strict supremum bound.
In the reduced statement the ordinary q, positive chart and given filling
precede the choice of s and ε. Existence of the exterior independently of
a filling and the reverse shell replacement require their separate suppliers.
Pasting applies once two actual open pieces covering X carry positive
primitives with literal agreement on their entire overlap and with the
enlarged end retained. The trace is the pullback on the entire unit angular
sphere. Its estimate uses both tangent slots at every angular point, with
the scale c*s² and Euclidean lengths of the two vectors under the sphere
inclusion. The conditional one-cut application retains exterior values on
and outside the cut sphere. Both actual local replacement suppliers remain
explicit in the application types.
The reflected quaternionic frame is checked at the actual inversion
derivative, with reciprocal scales and the given order of the two factors.
The signed helicity integrand is checked on the original exterior, and the
integrated budget still takes signed Stokes and the outer value as premises.
The real gauge theorem uses a simply connected overlap. The cutoff curvature
retains the signed derivative-of-cutoff term on the original open.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo SmoothPoincare.QAF
open scoped ContDiff Manifold Quaternion Topology

namespace SmoothPoincare.QAF.RestrictionReplay

/-- The original normalized primitive has this signed raw square at every point. -/
theorem raw_end_square (x : PoleModel) :
    (rawLambda.exteriorDerivative.wedge rawLambda.exteriorDerivative) x
      (EuclideanSpace.basisFun (Fin 4) ℝ) = -1 :=
  rawLambda_curvature_wedge_self x

/-- Transporting that same curvature through actual unit inversion reverses the sign. -/
theorem raw_end_inversion_square {y : PoleModel} (hy : y ≠ 0) :
    0 < (rawLambda.exteriorDerivative.wedge rawLambda.exteriorDerivative) (poleInversion y)
      (fun i => fderiv ℝ poleInversion y (EuclideanSpace.basisFun (Fin 4) ℝ i)) := by
  change 0 < wedgeProduct (rawLambda.exteriorDerivative (poleInversion y))
    (rawLambda.exteriorDerivative (poleInversion y)) (ContinuousLinearMap.mul ℝ ℝ) _
  rw [rawLambda_exteriorDerivative]
  exact rawBeta_wedge_self_inversion_pos hy

/-- Apply the reflected frame identity to the actual tangent inversion with
the ordered two unit-quaternion factors of the source. -/
theorem reflected_frame_tangent {ρ : ℝ} (hρ : 0 < ρ) {u : ℍ} (hu : ‖u‖ = 1) (v : ℍ) :
    fderiv ℝ poleInversion (poleInversion (ρ • u)) (reflectedLastCoordinate v) =
      ρ ^ 2 • ((u * clutchQuaternionK) * v * (-(star u) * clutchQuaternionK)⁻¹) := by
  rw [reflectedTangent_eq_fderiv_poleInversion hρ hu, reflectedClutch_spinLift hu]

section Marked

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

/-- Test positivity in every supplied positive frame on the original twice-punctured open. -/
theorem restriction_positive (C : OrdinaryCut T q) (A : MarkedPrimitive T (poleOpen p))
    (x : twicePunctured p q) (v : Fin 4 → TangentSpace I x.val)
    (hv : 0 < T.volume x.val v) :
    0 < ((restrictMarkedFilling C A).form.exteriorDerivative.wedge
      (restrictMarkedFilling C A).form.exteriorDerivative) x v :=
  (restrictMarkedFilling C A).positive x v hv

/-- Preserve the full held tail and literal open-germ equality for the same form. -/
theorem restriction_primitive_agreement (C : OrdinaryCut T q)
    (A : MarkedPrimitive T (poleOpen p)) :
    ∃ G : Opens M, ∃ he : G ≤ T.neighborhood, ∃ hu : G ≤ twicePunctured p q,
      T.heldTail ⊆ (G : Set M) ∧
        restrictSmoothFormOfLE hu (restrictMarkedFilling C A).form =
          restrictSmoothFormOfLE he T.endPrimitive :=
  (restrictMarkedFilling C A).agreement

/-- The constant is a single alternating two-form, the coordinate value of dA at q. -/
theorem actual_center_value (C : OrdinaryCut T q) (A : MarkedPrimitive T (poleOpen p)) :
    C.fillingCurvature A 0 =
      (A.form.exteriorDerivative ⟨q, C.distinct⟩).compContinuousLinearMap
        (mfderiv 𝓘(ℝ, PoleModel) I C.chart.chart.symm 0) := by
  rw [OrdinaryCut.fillingCurvature, signedChartPullback, C.inv_zero]
  rfl

/-- The public forward implication on the specified A and q-chart, with both
closed radial endpoints and every point of the same exterior. -/
theorem forward_shell (C : OrdinaryCut T q) (A : MarkedPrimitive T (poleOpen p)) :
    let F₀ := C.fillingCurvature A 0
    let E := restrictMarkedFilling C A
    ∃ s > 0, 0 < orientedSquare F₀ ∧
      Metric.closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart ∧
      ∃ ε ≥ 0, (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀ ∧
        ∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
          s ≤ ‖z‖ → ‖z‖ ≤ 2 * s →
            ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε :=
  existsQualifyingShell_of_markedFilling C A

/-- The reverse assembly keeps the cap and the retained part of the specified
exterior on their literal open domains, given an actual replacement. -/
theorem paste_same_exterior (E : MarkedPrimitive T (twicePunctured p q))
    (R : CollarReplacement T q E) :
    ∃ A : MarkedPrimitive T (poleOpen p),
      restrictSmoothFormOfLE R.cap_in A.form = R.primitive ∧
        restrictSmoothFormOfLE (R.retained_in.trans inf_le_left) A.form =
          restrictSmoothFormOfLE R.retained_in E.form :=
  existsMarkedFilling_of_collarReplacement E R

local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- The pulled-back angular primitive at radius s has the actual exterior's
curvature everywhere on the unit sphere. -/
theorem whole_trace_exact (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s)
    (hb : Metric.closedBall 0 (2 * s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) :
    (C.tracePrimitive hs hb E).exteriorDerivative = C.wholeTrace hs hb E :=
  C.tracePrimitive_curvature hs hb E

/-- Recover the pointwise pinch at an arbitrary angular point from the full
cut hypothesis, retaining the prescribed normalization and round metric. -/
theorem full_trace_point (C : OrdinaryCut T q) {s c : ℝ} (hs : 0 < s)
    (hb : Metric.closedBall 0 (2 * s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (h : C.WholeTracePinch hs hb E c)
    (n : S³) (u v : TangentSpace 𝓘₃ n) :
    let J := mfderiv 𝓘₃ 𝓘(ℝ, PoleModel) (Subtype.val : S³ → PoleModel) n
    let a : PoleModel := J u
    let b : PoleModel := J v
    |C.wholeTrace hs hb E n ![u, v] / (c * s ^ 2) -
        (a 0 * b 1 - a 1 * b 0 + (a 2 * b 3 - a 3 * b 2))| ≤
      (1 / 10 : ℝ) * ‖a‖ * ‖b‖ :=
  h.2 n u v

/-- Combine the free disk bound with exact comparison on its complement for
one actual exterior and a common scale, including the boundary of the disk. -/
theorem same_exterior_disk_and_complement (C : OrdinaryCut T q) {s c : ℝ} (hs : 0 < s)
    (hb : Metric.closedBall 0 (2 * s) ⊆ C.freeChart) (D : Set S³) (hc : 0 < c)
    (E : MarkedPrimitive T (twicePunctured p q))
    (hoff : ∀ n ∉ D, ∀ u v, C.traceError hs hb E c n u v = 0)
    (hdisk : ∀ n ∈ D, C.TracePinchAt hs hb E c n) :
    C.WholeTracePinch hs hb E c :=
  C.wholeTracePinch_of_disk_bound hs hb D hc E hoff hdisk

/-- Take the supplied one-cut replacement on the same exterior and recover
literal agreement at every exterior point, including the gluing sphere. -/
theorem conditional_cut_paste (C : OrdinaryCut T q) {s c : ℝ} (hs : 0 < s)
    (hb : Metric.closedBall 0 (2 * s) ⊆ C.freeChart) (D : Set S³) (hc : 0 < c)
    (E : MarkedPrimitive T (twicePunctured p q))
    (hoff : ∀ n ∉ D, ∀ u v, C.traceError hs hb E c n u v = 0)
    (hdisk : ∀ n ∈ D, C.TracePinchAt hs hb E c n)
    (fill : C.WholeTracePinch hs hb E c → Nonempty (LocalBallReplacement C s E)) :
    ∃ A : MarkedPrimitive T (poleOpen p),
      ∀ x : twicePunctured p q, OutsideCut C s x →
        A.form (Opens.inclusion inf_le_left x) = E.form x :=
  fillFromDiskBound_of_localReplacement C hs hb D hc E hoff hdisk fill

/-- The signed boundary identity applies to the smooth form on its original open. -/
theorem original_exterior_helicity_derivative (E : MarkedPrimitive T (twicePunctured p q)) :
    (E.form.wedge E.form.exteriorDerivative).exteriorDerivative =
      E.form.exteriorDerivative.wedge E.form.exteriorDerivative :=
  exteriorDerivative_helicity E.form

/-- Gauge-adjustment of the given exterior leaves the derivative-of-cutoff
cross term in the actual curvature. -/
theorem exterior_cutoff_keeps_cross_term (E : MarkedPrimitive T (twicePunctured p q))
    (B : DifferentialForm I (twicePunctured p q) 1)
    (χ : DifferentialForm I (twicePunctured p q) 0)
    (f : C^∞⟮I, twicePunctured p q; ℝ⟯) :
    (cutoffPrimitive E.form B χ f).exteriorDerivative =
      E.form.exteriorDerivative +
        χ.exteriorDerivative.wedge (B + (DifferentialForm.ofFunctionMap f).exteriorDerivative - E.form) +
        χ.wedge (B.exteriorDerivative - E.form.exteriorDerivative) :=
  cutoffCurvature E.form B χ f

end Marked

end SmoothPoincare.QAF.RestrictionReplay

#check MarkedEnd.heldTail_subset
#check MarkedEnd.invertedCoord_smooth
#check MarkedEnd.endPrimitive
#check OrdinaryCut.end_le
#check curvature_restrict
#check restrictMarkedFilling
#check restrictMarkedFilling_curvature
#check OrdinaryCut.exteriorCurvature_restrict
#check OrdinaryCut.fillingCurvature_positive
#check rawBeta_coefficients
#check rawLambda_apply
#check rawLambda_exteriorDerivative
#check rawBeta_wedge_self
#check rawBeta_wedge_self_inversion_pos
#check curvature_pullback_gauge
#check cutoffCurvature
#check cutoffPrimitive_apply_of_zero
#check cutoffPrimitive_apply_of_one
#check minSkewSingularValue_attained
#check contraction_ne_zero_of_orientedSquare_pos
#check minSkewSingularValue_pos
#check exists_dyadicShell_estimate
#check existsQualifyingShell_of_markedFilling
#check existsMarkedFilling_of_collarReplacement
#check LocalBallReplacement.paste
#check markedFilling_iff_qualifyingShell_of_localReplacement
#check fillFromDiskBound_of_localReplacement
#check OrdinaryCut.sphereMap_smooth
#check OrdinaryCut.tracePrimitive_curvature
#check OrdinaryCut.WholeTracePinch
#check OrdinaryCut.wholeTracePinch_of_disk_bound
#check reflectedClutch_spinLift
#check reflectedClutch_spinLift_unit
#check reflectedTangent_eq_fderiv_poleInversion
#check reflectedCoframe_eq_fderiv_poleInversion
#check apertureDistortionLowerBound
#check exteriorDerivative_helicity
#check helicity_eq_outerFlux_sub_volume_of_signedStokes

#print axioms MarkedEnd.heldTail_subset
#print axioms MarkedEnd.invertedCoord_smooth
#print axioms MarkedEnd.endPrimitive
#print axioms OrdinaryCut.end_le
#print axioms curvature_restrict
#print axioms restrictMarkedFilling
#print axioms restrictMarkedFilling_curvature
#print axioms OrdinaryCut.exteriorCurvature_restrict
#print axioms OrdinaryCut.fillingCurvature_positive
#print axioms rawBeta_coefficients
#print axioms rawLambda_exteriorDerivative
#print axioms rawBeta_wedge_self_inversion_pos
#print axioms curvature_pullback_gauge
#print axioms cutoffCurvature
#print axioms cutoffPrimitive_apply_of_zero
#print axioms cutoffPrimitive_apply_of_one
#print axioms minSkewSingularValue_attained
#print axioms contraction_ne_zero_of_orientedSquare_pos
#print axioms minSkewSingularValue_pos
#print axioms exists_dyadicShell_estimate
#print axioms existsQualifyingShell_of_markedFilling
#print axioms existsMarkedFilling_of_collarReplacement
#print axioms LocalBallReplacement.paste
#print axioms markedFilling_iff_qualifyingShell_of_localReplacement
#print axioms fillFromDiskBound_of_localReplacement
#print axioms OrdinaryCut.sphereMap_smooth
#print axioms OrdinaryCut.tracePrimitive_curvature
#print axioms OrdinaryCut.WholeTracePinch
#print axioms OrdinaryCut.wholeTracePinch_of_disk_bound
#print axioms reflectedClutch_spinLift
#print axioms reflectedClutch_spinLift_unit
#print axioms reflectedTangent_eq_fderiv_poleInversion
#print axioms reflectedCoframe_eq_fderiv_poleInversion
#print axioms apertureDistortionLowerBound
#print axioms exteriorDerivative_helicity
#print axioms helicity_eq_outerFlux_sub_volume_of_signedStokes
#print axioms RestrictionReplay.raw_end_inversion_square
#print axioms RestrictionReplay.reflected_frame_tangent
#print axioms RestrictionReplay.restriction_positive
#print axioms RestrictionReplay.restriction_primitive_agreement
#print axioms RestrictionReplay.actual_center_value
#print axioms RestrictionReplay.forward_shell
#print axioms RestrictionReplay.paste_same_exterior
#print axioms RestrictionReplay.whole_trace_exact
#print axioms RestrictionReplay.full_trace_point
#print axioms RestrictionReplay.same_exterior_disk_and_complement
#print axioms RestrictionReplay.conditional_cut_paste
#print axioms RestrictionReplay.original_exterior_helicity_derivative
#print axioms RestrictionReplay.exterior_cutoff_keeps_cross_term
