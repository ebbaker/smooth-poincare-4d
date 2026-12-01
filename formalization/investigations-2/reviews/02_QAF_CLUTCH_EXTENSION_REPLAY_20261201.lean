import SmoothPoincare.QAF.MarkedClutchExtension
import SmoothPoincare.QAF.ClutchDegrees
import SmoothPoincare.QAF.HopfBallFilling
import SmoothPoincare.QAF.TangentialPinchFilling

/-! Public type, axiom and marked application replay for Edward B. Baker III,
1 December 2026, with OpenAI Codex. QAF-F09-E02 and the B03 fixed-cut interfaces.
Run from the pinned formalization package. -/

open SmoothPoincare.QAF SmoothPoincare.QAF.OrdinaryCut
open SmoothPoincare.MasterTwo Metric Manifold Set
open scoped Manifold ContDiff

-- MarkedCompactSide
#check MarkedEnd.compactSide
#print axioms MarkedEnd.compactSide
#check MarkedEnd.compactSide_inclusion_and_homology
#print axioms MarkedEnd.compactSide_inclusion_and_homology

-- ClutchDegrees
#check clutchDegrees_eq_of_characteristicNumbers
#print axioms clutchDegrees_eq_of_characteristicNumbers
#check clutchDegrees_eq_of_reversedCharacteristicNumbers
#print axioms clutchDegrees_eq_of_reversedCharacteristicNumbers
#check reflectedClutchLeftLinear
#print axioms reflectedClutchLeftLinear
#check clutchConjugationLinear
#print axioms clutchConjugationLinear
#check reflectedClutchRightLinear
#print axioms reflectedClutchRightLinear
#check reflectedClutchLeftLinear_apply
#print axioms reflectedClutchLeftLinear_apply
#check clutchConjugationLinear_apply
#print axioms clutchConjugationLinear_apply
#check reflectedClutchRightLinear_apply
#print axioms reflectedClutchRightLinear_apply
#check reflectedClutchLeftLinear_det
#print axioms reflectedClutchLeftLinear_det
#check reflectedClutchRightLinear_det
#print axioms reflectedClutchRightLinear_det
#check clutchConjugationLinear_det
#print axioms clutchConjugationLinear_det
#check ClutchSphere
#print axioms ClutchSphere
#check clutchSphereMap
#print axioms clutchSphereMap
#check clutchSphereMap_coe
#print axioms clutchSphereMap_coe
#check reflectedClutchSphere_spinLift
#print axioms reflectedClutchSphere_spinLift
#check clutchSphereMap_homology
#print axioms clutchSphereMap_homology
#check reflectedClutchSphere_homology
#print axioms reflectedClutchSphere_homology
#check clutchSphereDegree
#print axioms clutchSphereDegree
#check clutchSphereDegree_eq_iff
#print axioms clutchSphereDegree_eq_iff
#check reflectedClutchSphere_degrees
#print axioms reflectedClutchSphere_degrees
#check clutchSphereDegree_comp
#print axioms clutchSphereDegree_comp
#check clutchSphereConjugation_degree
#print axioms clutchSphereConjugation_degree
#check reversedReflectedClutchSphere_spinLift
#print axioms reversedReflectedClutchSphere_spinLift
#check reversedReflectedClutchSphere_degrees
#print axioms reversedReflectedClutchSphere_degrees
#check reflectedClutchSphere_degrees_reversedParameter
#print axioms reflectedClutchSphere_degrees_reversedParameter
#check clutchSphere_homotopic_iff_degree_eq
#print axioms clutchSphere_homotopic_iff_degree_eq
#check clutchSphere_factors_homotopic_to_reflected
#print axioms clutchSphere_factors_homotopic_to_reflected

-- ClutchCollar
#check reflectedClutchMatrix
#print axioms reflectedClutchMatrix
#check reflectedClutchMatrix_mulVec
#print axioms reflectedClutchMatrix_mulVec
#check clutchCollarTime
#print axioms clutchCollarTime
#check clutchCollarTime_contDiff
#print axioms clutchCollarTime_contDiff
#check clutchCollarTime_mem_Icc
#print axioms clutchCollarTime_mem_Icc
#check clutchCollarTime_eq_zero
#print axioms clutchCollarTime_eq_zero
#check clutchCollarTime_eq_one
#print axioms clutchCollarTime_eq_one
#check clutchCollarScale
#print axioms clutchCollarScale
#check clutchCollarScale_contDiff
#print axioms clutchCollarScale_contDiff
#check clutchCollarScale_pos
#print axioms clutchCollarScale_pos
#check clutchCollarMatrix
#print axioms clutchCollarMatrix
#check clutchCollarMatrix_contMDiff
#print axioms clutchCollarMatrix_contMDiff
#check clutchCollarMatrix_det
#print axioms clutchCollarMatrix_det
#check clutchCollarMatrix_det_pos
#print axioms clutchCollarMatrix_det_pos
#check clutchCollarMatrix_isUnit
#print axioms clutchCollarMatrix_isUnit
#check clutchCollarMatrix_eq_inner
#print axioms clutchCollarMatrix_eq_inner
#check clutchCollarMatrix_eq_outer
#print axioms clutchCollarMatrix_eq_outer
#check clutchCollarCartesian
#print axioms clutchCollarCartesian
#check clutchCollarCartesian_contDiffOn
#print axioms clutchCollarCartesian_contDiffOn
#check clutchCollarCartesian_eq_outer
#print axioms clutchCollarCartesian_eq_outer
#check clutchCollarCartesian_mulVec_eq_reflectedTangent
#print axioms clutchCollarCartesian_mulVec_eq_reflectedTangent
#check clutchCollarCartesianColumn
#print axioms clutchCollarCartesianColumn
#check clutchCollarCartesianColumn_contDiffOn
#print axioms clutchCollarCartesianColumn_contDiffOn
#check clutchCollarCartesianColumn_det_pos
#print axioms clutchCollarCartesianColumn_det_pos
#check clutchCollarCartesianColumn_eq_outer
#print axioms clutchCollarCartesianColumn_eq_outer
#check clutchCollarCartesianColumn_eq_reflectedTangent
#print axioms clutchCollarCartesianColumn_eq_reflectedTangent

-- MarkedFramePasting
#check reflectedCartesianColumn
#print axioms reflectedCartesianColumn
#check MarkedEnd.inverseInvertedCoord
#print axioms MarkedEnd.inverseInvertedCoord
#check MarkedEnd.inverseInvertedCoord_invertedCoord
#print axioms MarkedEnd.inverseInvertedCoord_invertedCoord
#check MarkedEnd.reflectedTangentColumn
#print axioms MarkedEnd.reflectedTangentColumn
#check MarkedEnd.reflectedTangentColumn_eq_chart
#print axioms MarkedEnd.reflectedTangentColumn_eq_chart
#check PositiveTangentFrame
#print axioms PositiveTangentFrame
#check PositiveTangentFrame.isBasis
#print axioms PositiveTangentFrame.isBasis
#check existsPositiveTangentFrame_of_open_cover
#print axioms existsPositiveTangentFrame_of_open_cover
#check existsFrame_eq_reflectedOnTail
#print axioms existsFrame_eq_reflectedOnTail

-- MarkedClutchExtension
#check MarkedEnd.innerFrameCollar
#print axioms MarkedEnd.innerFrameCollar
#check MarkedEnd.outerFrameDomain
#print axioms MarkedEnd.outerFrameDomain
#check MarkedEnd.outerFrameDomain_mem_iff
#print axioms MarkedEnd.outerFrameDomain_mem_iff
#check MarkedEnd.compactSide_subset_outerFrameDomain
#print axioms MarkedEnd.compactSide_subset_outerFrameDomain
#check MarkedEnd.outerFrameDomain_le_poleOpen
#print axioms MarkedEnd.outerFrameDomain_le_poleOpen
#check MarkedEnd.innerFrameCollar_le_poleOpen
#print axioms MarkedEnd.innerFrameCollar_le_poleOpen
#check MarkedEnd.chartFrameColumn
#print axioms MarkedEnd.chartFrameColumn
#check MarkedEnd.chartFrameColumn_smooth
#print axioms MarkedEnd.chartFrameColumn_smooth
#check MarkedEnd.chartFrameColumn_positive
#print axioms MarkedEnd.chartFrameColumn_positive
#check MarkedEnd.compactClutchColumn
#print axioms MarkedEnd.compactClutchColumn
#check MarkedEnd.existsFrame_of_clutchHomotopy
#print axioms MarkedEnd.existsFrame_of_clutchHomotopy

-- Fixed-cut public inputs and returns.
#check MarkedPrimitive
#print axioms MarkedPrimitive
#check HasEulerGermFilling
#print axioms HasEulerGermFilling
#check exists_positiveFilling_of_exactHopfTrace
#print axioms exists_positiveFilling_of_exactHopfTrace
#check exists_positiveFilling_of_hopfReebTest
#print axioms exists_positiveFilling_of_hopfReebTest
#check exists_positiveFilling_of_tangentialPinch
#print axioms exists_positiveFilling_of_tangentialPinch
#check hasEulerGermFilling_of_diskBound
#print axioms hasEulerGermFilling_of_diskBound
#check reflectedClutch_spinLift
#print axioms reflectedClutch_spinLift
#check reflectedTangent_eq_fderiv_poleInversion
#print axioms reflectedTangent_eq_fderiv_poleInversion
#check reflectedCoframe_eq_fderiv_poleInversion
#print axioms reflectedCoframe_eq_fderiv_poleInversion
#print MarkedEnd.compactSide_inclusion_and_homology
#print clutchSphereDegree
#print reflectedClutchSphere_degrees
#print clutchSphere_factors_homotopic_to_reflected
#print MarkedEnd.existsFrame_of_clutchHomotopy
#print HasEulerGermFilling
#print hasEulerGermFilling_of_diskBound

section
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

-- Both observations belong to a single exterior selected after the input data.
-- Recover the original retained primitive through and beyond its own cut.
example (C : OrdinaryCut T q) (D : Set RoundLink) {s c : ℝ} (hs : 0 < s)
    (hb : closedBall 0 (2*s) ⊆ C.freeChart) (hc : 0 < c)
    (select : ∃ E : MarkedPrimitive T (twicePunctured p q),
      (∀ n ∉ D, ∀ u v, C.traceError hs hb E c n u v = 0) ∧
      ∀ n ∈ D, C.TracePinchAt hs hb E c n) :
    ∃ (E : MarkedPrimitive T (twicePunctured p q)) (A : MarkedPrimitive T (poleOpen p)),
      ∀ x : twicePunctured p q, OutsideCut C s x →
        A.form (TopologicalSpace.Opens.inclusion inf_le_left x) = E.form x := by
  obtain ⟨E, hoff, hdisk⟩ := select
  obtain ⟨_, A, _, _, _, _, _, hout, _⟩ := C.hasEulerGermFilling_of_diskBound D hs hb hc E hoff hdisk
  exact ⟨E, A, hout⟩

end

-- Independent readback of the fourth column on the marked inner collar.
noncomputable section

open Bundle DifferentialGeometry Manifold Matrix Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo SmoothPoincare.QAF
open scoped ContDiff Manifold Topology Matrix.Norms.Elementwise

set_option backward.isDefEq.respectTransparency false

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "Mat₄" => Matrix (Fin 4) (Fin 4) ℝ
local notation "𝓘cyl" => ModelWithCorners.prod 𝓘(ℝ, ℝ) 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} (T : MarkedEnd I p)

example {a b : ℝ} (ha : T.held < a) (hab : a < b) (hb : b < T.outer)
    (K : PositiveTangentFrame T (T.outerFrameDomain b hb.le)) (g : S³ → Mat₄)
    (flat : ∀ (x : T.neighborhood) (hx : x.val ∈ T.outerFrameDomain b hb.le),
      K.column ⟨x.val, hx⟩ = T.compactClutchColumn g x)
    (P : ℝ × S³ → Mat₄)
    (smooth : ContMDiffOn 𝓘cyl 𝓘(ℝ, Mat₄) ∞ P (Icc (0 : ℝ) 1 ×ˢ univ))
    (positive : ∀ t ∈ Icc (0 : ℝ) 1, ∀ n, 0 < (P (t,n)).det)
    (start : ∀ n, P (0,n) = reflectedClutchMatrix (quatInclusion n))
    (finish : ∀ n, P (1,n) = g n) :
    ∃ F : PositiveTangentFrame T (poleOpen p),
      (∀ x : poleOpen p, LinearIndependent ℝ (F.column x)) ∧
      (∀ x : T.outerFrameDomain b hb.le, F.column (Opens.inclusion
        (T.outerFrameDomain_le_poleOpen hb (T.held_pos.trans (ha.trans hab)).le) x) = K.column x) ∧
      T.heldTail ⊆ (T.innerFrameCollar a : Set M) ∧
      ∀ x : T.innerFrameCollar a,
        F.column (Opens.inclusion (T.innerFrameCollar_le_poleOpen a) x) 3 =
          mfderiv 𝓘₄ I T.poleChart.chart.symm (T.poleChart.chart x.val)
            (fderiv ℝ poleInversion (poleInversion (T.poleChart.chart x.val))
              (-(EuclideanSpace.basisFun (Fin 4) ℝ 3))) := by
  obtain ⟨F, hK, hheld, hG⟩ := T.existsFrame_of_clutchHomotopy ha hab hb K g flat P smooth positive start finish
  refine ⟨F, fun x => (F.isBasis x).1, hK, hheld, fun x => (congrFun (hG x) 3).trans ?_⟩
  simpa [reflectedCartesianColumn, MarkedEnd.invertedCoord] using
    T.reflectedTangentColumn_eq_chart (⟨x.val, x.property.1⟩ : T.neighborhood) 3

end
