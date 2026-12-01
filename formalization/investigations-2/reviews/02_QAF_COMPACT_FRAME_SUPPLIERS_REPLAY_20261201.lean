import SmoothPoincare.QAF.CompactTangentTrivialization
import SmoothPoincare.QAF.MarkedClutchSmoothing

/-! Public types, axioms and applications on the original complement. For Edward B. Baker III
with OpenAI Codex, 1 December 2026. QAF-F09-E02, input 5c5ede04, selected
GPT-6.2 Astra/ultra, independent serving settings unavailable. -/

noncomputable section

open Bundle DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo SmoothPoincare.QAF
open scoped Bundle ContDiff Manifold Quaternion

-- The actual inclusion, CW model and map to a point
#check HasCWHomotopyType
#print axioms HasCWHomotopyType
#check IntegralHomologyEquivToPoint
#print axioms IntegralHomologyEquivToPoint
#check HomologicalWhiteheadAtPoint
#print axioms HomologicalWhiteheadAtPoint
#check MarkedEnd.compactSide_inclusion_and_homology
#print axioms MarkedEnd.compactSide_inclusion_and_homology
#check MarkedEnd.poleOpen_frame_supplier_base
#print axioms MarkedEnd.poleOpen_frame_supplier_base
#check MarkedEnd.compactSide_inclusion_and_model_acyclic
#print axioms MarkedEnd.compactSide_inclusion_and_model_acyclic
#check MarkedEnd.compactSide_and_poleOpen_contractible
#print axioms MarkedEnd.compactSide_and_poleOpen_contractible

-- Smoothing and orienting ordered tangent columns
#check continuousAt_differentialForm_apply
#print axioms continuousAt_differentialForm_apply
#check continuous_differentialForm_apply
#print axioms continuous_differentialForm_apply
#check exists_smooth_positive_tangent_column
#print axioms exists_smooth_positive_tangent_column
#check exists_smooth_positive_tangent_frame
#print axioms exists_smooth_positive_tangent_frame
#check exists_continuousPositiveColumns_of_trivialization
#print axioms exists_continuousPositiveColumns_of_trivialization
#check exists_contMDiffSection_forall_mem_convex_of_local
#print axioms exists_contMDiffSection_forall_mem_convex_of_local

-- Pushing the same columns onto the open exterior containing K
#check PositiveTangentFrame.ofIntrinsic
#print axioms PositiveTangentFrame.ofIntrinsic
#check PositiveTangentFrame.restrict
#print axioms PositiveTangentFrame.restrict
#check MarkedEnd.existsCompactFrame_of_intrinsic
#print axioms MarkedEnd.existsCompactFrame_of_intrinsic
#check MarkedEnd.outerFrameDomain_mem_iff_on_neighborhood
#print axioms MarkedEnd.outerFrameDomain_mem_iff_on_neighborhood
#check MarkedEnd.PunctureTangentTrivialization
#print axioms MarkedEnd.PunctureTangentTrivialization
#check MarkedEnd.existsCompactFrame_of_tangentTrivialization
#print axioms MarkedEnd.existsCompactFrame_of_tangentTrivialization
#check MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers
#print axioms MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers

-- The ordered smooth factors and both marked open germs
#check clutchFactors_homotopic_of_characteristicNumbers
#print axioms clutchFactors_homotopic_of_characteristicNumbers
#check exists_smoothClutchFactor
#print axioms exists_smoothClutchFactor
#check exists_smoothClutchMatrix_of_factorHomotopies
#print axioms exists_smoothClutchMatrix_of_factorHomotopies
#check MarkedEnd.existsFrame_of_clutchSpinDegrees
#print axioms MarkedEnd.existsFrame_of_clutchSpinDegrees

-- Inspect the proof terms that join the public suppliers.
#print MarkedEnd.compactSide_and_poleOpen_contractible
#print exists_smooth_positive_tangent_frame
#print MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers

namespace CompactFrameRestrictionReplay

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} (T : MarkedEnd I p)

example {b r : ℝ} (hb : 0 ≤ b) (hbr : b < r) (hr : r ≤ T.outer)
    (column : (x : poleOpen p) → Fin 4 → TangentSpace I x)
    (smooth : ∀ i, ContMDiff I I.tangent ∞
      (fun x : poleOpen p => (⟨x, column x i⟩ : TangentBundle I (poleOpen p))))
    (positive : ∀ x : poleOpen p, 0 < restrictSmoothForm (poleOpen p) T.volume x (column x)) :
    ∃ G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
      ∀ (x : M) (hx : x ∈ T.compactSide r) (i : Fin 4),
        G.column ⟨x, T.compactSide_subset_outerFrameDomain hbr hr hx⟩ i =
          mfderiv I I (Subtype.val : poleOpen p → M)
            ⟨x, T.outerFrameDomain_le_poleOpen (hbr.trans_le hr) hb
              (T.compactSide_subset_outerFrameDomain hbr hr hx)⟩
            (column ⟨x, T.outerFrameDomain_le_poleOpen (hbr.trans_le hr) hb
              (T.compactSide_subset_outerFrameDomain hbr hr hx)⟩ i) := by
  obtain ⟨F, G, hF, hG, hK⟩ := T.existsCompactFrame_of_intrinsic hb hbr hr column smooth positive
  refine ⟨G, fun x hx i => ?_⟩
  let z : T.outerFrameDomain b (hbr.le.trans hr) := ⟨x, hK hx⟩
  exact (congrFun (hG z) i).trans (hF _ i)

example {b : ℝ} (hb : b ≤ T.outer) (x : T.neighborhood) :
    (x.val ∈ T.outerFrameDomain b hb) ↔
      b < ‖T.poleChart.chart x.val‖ ∧ ‖T.poleChart.chart x.val‖ < T.outer := by
  have hx := mem_ball_zero_iff.mp x.property.2.2
  rw [T.outerFrameDomain_mem_iff_on_neighborhood hb x, and_iff_left hx]

end CompactFrameRestrictionReplay

namespace QAFSameFrameClutchReplay

local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "Mat₄" => Matrix (Fin 4) (Fin 4) ℝ
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [CompactSpace M] {p : M} (T : MarkedEnd I p)

example {a s rK : ℝ} (ha : T.held < a) (has : a < s) (hsK : s < rK)
    (hrK : rK ≤ T.outer)
    (e : Trivialization PoleModel (π PoleModel (TangentSpace I : poleOpen p → Type _)))
    [e.IsLinear ℝ] (hbase : e.baseSet = univ) :
    let supply := T.existsCompactFrame_of_tangentTrivialization
      (T.held_pos.trans (ha.trans has)).le hsK hrK e hbase
    (∃ (g : S³ → Mat₄) (left right : C(ClutchSphere, ClutchSphere)),
      (∀ (x : T.neighborhood) (hx : s < ‖T.poleChart.chart x.val‖),
        supply.choose.column ⟨x.val,
          (T.outerFrameDomain_mem_iff_on_neighborhood (hsK.le.trans hrK) x).mpr hx⟩ =
            T.compactClutchColumn g x) ∧
      ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (left (clutchParameter n) : ℍ)) ∧
      ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (right (clutchParameter n) : ℍ)) ∧
      (∀ n, clutchSpinMatrix (left (clutchParameter n)) (right (clutchParameter n)) = g n) ∧
      clutchSphereDegree left - clutchSphereDegree right = 2 ∧
      2 * (clutchSphereDegree left + clutchSphereDegree right) = 0) →
    T.compactSide rK ⊆ (T.outerFrameDomain s (hsK.le.trans hrK) : Set M) ∧
    ∃ F : PositiveTangentFrame T (poleOpen p),
      (∀ (x : T.outerFrameDomain s (hsK.le.trans hrK)) i,
        F.column (Opens.inclusion (T.outerFrameDomain_le_poleOpen (hsK.trans_le hrK)
          (T.held_pos.trans (ha.trans has)).le) x) i = supply.choose.column x i) ∧
      T.heldTail ⊆ (T.innerFrameCollar a : Set M) ∧
      ∀ (x : T.innerFrameCollar a) i,
        F.column (Opens.inclusion (T.innerFrameCollar_le_poleOpen a) x) i =
          mfderiv 𝓘₄ I T.poleChart.chart.symm (T.poleChart.chart x.val)
            (fderiv ℝ poleInversion (poleInversion (T.poleChart.chart x.val))
              (if i = 3 then -(EuclideanSpace.basisFun (Fin 4) ℝ i)
                else EuclideanSpace.basisFun (Fin 4) ℝ i)) := by
  intro supply clutch
  obtain ⟨g, left, right, flat, smoothLeft, smoothRight, lift, euler, pontryagin⟩ := clutch
  obtain ⟨F, hExterior, hHeld, hInner⟩ := T.existsFrame_of_clutchSpinDegrees ha has
    (hsK.trans_le hrK) supply.choose g
    (fun x hx => flat x ((T.outerFrameDomain_mem_iff_on_neighborhood
      (hsK.le.trans hrK) x).mp hx)) left right smoothLeft smoothRight lift euler pontryagin
  refine ⟨supply.choose_spec, F, fun x i => congrFun (hExterior x) i, hHeld, fun x i => ?_⟩
  refine (congrFun (hInner x) i).trans ?_
  simpa [reflectedCartesianColumn, MarkedEnd.invertedCoord] using
    T.reflectedTangentColumn_eq_chart (⟨x.val, x.property.1⟩ : T.neighborhood) i

end QAFSameFrameClutchReplay
