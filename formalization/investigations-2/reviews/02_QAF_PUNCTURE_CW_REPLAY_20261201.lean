import SmoothPoincare.QAF.PunctureCWType
import SmoothPoincare.QAF.PunctureTelescope
import SmoothPoincare.QAF.StandardPunctureCW
import SmoothPoincare.QAF.MarkedClutchSmoothing

/-! F09-E02 verification for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Checkout e4ed8396 and the recorded pins. Selected lead GPT-6.2 Astra/ultra.
Independent serving metadata unavailable. -/

open Set Metric Topology SmoothPoincare.MasterTwo SmoothPoincare.QAF
open scoped ContDiff ContinuousMap Manifold

#check exists_embedding_euclidean_of_compact
#print axioms exists_embedding_euclidean_of_compact
#check DifferentialGeometry.Geometry.exists_smooth_neighborhood_retraction
#print axioms DifferentialGeometry.Geometry.exists_smooth_neighborhood_retraction
#check ContinuousMap.exists_extension'
#print axioms ContinuousMap.exists_extension'
#check poleOpen_exists_euclidean_neighborhood_retract
#print axioms poleOpen_exists_euclidean_neighborhood_retract
#check IsSeparableMetricANR
#print axioms IsSeparableMetricANR
#check exists_neighborhood_extension_of_euclidean_retract
#print axioms exists_neighborhood_extension_of_euclidean_retract
#check SeparableMetricANRHasCWType
#print axioms SeparableMetricANRHasCWType
#check poleOpen_isSeparableMetricANR
#print axioms poleOpen_isSeparableMetricANR
#check poleOpen_hasCWHomotopyType_of_anr
#print axioms poleOpen_hasCWHomotopyType_of_anr
#check closedLatticeCube
#print axioms closedLatticeCube
#check cubicalCarrier
#print axioms cubicalCarrier
#check isCompact_closedLatticeCube
#print axioms isCompact_closedLatticeCube
#check isCompact_cubicalCarrier
#print axioms isCompact_cubicalCarrier
#check exists_finite_cubical_neighborhood
#print axioms exists_finite_cubical_neighborhood
#check MarkedEnd.poleOpen_cubical_domination
#print axioms MarkedEnd.poleOpen_cubical_domination
#check HasCWHomotopyType.of_contractible
#print axioms HasCWHomotopyType.of_contractible
#check standardSphere_poleOpen_hasCWHomotopyType
#print axioms standardSphere_poleOpen_hasCWHomotopyType
#check standardSphere_poleOpen_tangentTrivialization
#print axioms standardSphere_poleOpen_tangentTrivialization
#check MarkedEnd.existsCompactFrame_on_standardSphere
#print axioms MarkedEnd.existsCompactFrame_on_standardSphere
#print poleOpen_exists_euclidean_neighborhood_retract
#print MarkedEnd.poleOpen_cubical_domination
#print standardSphere_poleOpen_tangentTrivialization
#print MarkedEnd.existsCompactFrame_on_standardSphere

universe u
variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)
  (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)

example {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer)
    (milnor : SeparableMetricANRHasCWType.{u}) (whitehead : HomologicalWhiteheadAtPoint.{u}) :
    ContractibleSpace (T.compactSide r) ∧ ContractibleSpace (poleOpen p) :=
  T.compactSide_and_poleOpen_contractible sphereType hheld hr
    (poleOpen_hasCWHomotopyType_of_anr (I := I) milnor) whitehead

example {b r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) (hb : 0 ≤ b) (hbr : b < r)
    (milnor : SeparableMetricANRHasCWType.{u}) (whitehead : HomologicalWhiteheadAtPoint.{u})
    (bundle : ContractibleSpace (poleOpen p) → MarkedEnd.PunctureTangentTrivialization I p) :
    ∃ _G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
      T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set M) :=
  T.existsCompactFrame_of_cw_and_bundle_suppliers sphereType hheld hr hb hbr
    (poleOpen_hasCWHomotopyType_of_anr (I := I) milnor) whitehead bundle

-- Specialize the full marked endpoint to the very frame produced by the
-- round control. The printed type retains the full overlap, both smooth
-- factors, their ordered matrix, and the two equations as inputs.
section
local notation "S₄" => sphere (0 : EuclideanSpace ℝ (Fin 5)) 1
variable {p₀ : S₄} (T₀ : MarkedEnd (𝓡 4) p₀) {a s r : ℝ}
  (ha : T₀.held < a) (has : a < s) (hsr : s < r) (hr : r ≤ T₀.outer)
#print axioms MarkedEnd.existsFrame_of_clutchSpinDegrees
#check T₀.existsFrame_of_clutchSpinDegrees ha has (hsr.trans_le hr)
  (T₀.existsCompactFrame_on_standardSphere (T₀.held_pos.trans (ha.trans has)).le hsr hr).choose
end

#check cwComplex_cubicalCarrier
#print axioms cwComplex_cubicalCarrier
#check finite_cwComplex_cubicalCarrier
#print axioms finite_cwComplex_cubicalCarrier
#check FiniteCWDominationHasCWType
#print axioms FiniteCWDominationHasCWType
#check MarkedEnd.poleOpen_hasCWHomotopyType_of_finite_domination
#print axioms MarkedEnd.poleOpen_hasCWHomotopyType_of_finite_domination
#print MarkedEnd.poleOpen_hasCWHomotopyType_of_finite_domination

example {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer)
    (upgrade : FiniteCWDominationHasCWType.{u, 0}) (whitehead : HomologicalWhiteheadAtPoint.{u}) :
    ContractibleSpace (T.compactSide r) ∧ ContractibleSpace (poleOpen p) :=
  T.compactSide_and_poleOpen_contractible sphereType hheld hr
    (T.poleOpen_hasCWHomotopyType_of_finite_domination sphereType hheld hr upgrade) whitehead

-- The strict split, its topological telescope and the remaining CW supplier.
#check MarkedEnd.exists_poleOpen_radialRetraction
#print axioms MarkedEnd.exists_poleOpen_radialRetraction
#check MarkedEnd.compactSide_cubical_strict_retract
#print axioms MarkedEnd.compactSide_cubical_strict_retract
#check exists_simplicialComplex_cubicalCarrier
#print axioms exists_simplicialComplex_cubicalCarrier
#check exists_piecewiseAffine_cubical_selfmap_homotopic
#print axioms exists_piecewiseAffine_cubical_selfmap_homotopic
#check MappingTelescope.stage_seam
#print axioms MappingTelescope.stage_seam
#check MappingTelescope.lift
#print axioms MappingTelescope.lift
#check MappingTelescope.continuous_iff
#print axioms MappingTelescope.continuous_iff
#check MappingTelescope.identityHomeomorph
#print axioms MappingTelescope.identityHomeomorph
#check MappingTelescope.identityHomotopyEquiv
#print axioms MappingTelescope.identityHomotopyEquiv
#check MappingTelescope.id_homotopic_advance
#print axioms MappingTelescope.id_homotopic_advance
#check MappingTelescope.splitHomotopyEquiv
#print axioms MappingTelescope.splitHomotopyEquiv
#check MappingTelescope.t2Space
#print axioms MappingTelescope.t2Space
#check cwComplex_ulift
#print axioms cwComplex_ulift
#check hasCWHomotopyType_of_small_model
#print axioms hasCWHomotopyType_of_small_model
#check MarkedEnd.poleOpen_splitTelescope
#print axioms MarkedEnd.poleOpen_splitTelescope
#check IdempotentCubicalTelescopesHaveCWType
#print axioms IdempotentCubicalTelescopesHaveCWType
#check MarkedEnd.poleOpen_hasCWHomotopyType_of_idempotentTelescopes
#print axioms MarkedEnd.poleOpen_hasCWHomotopyType_of_idempotentTelescopes
#print MappingTelescope.splitHomotopyEquiv
#print MarkedEnd.poleOpen_hasCWHomotopyType_of_idempotentTelescopes

example {b r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) (hb : 0 ≤ b) (hbr : b < r)
    (telCW : IdempotentCubicalTelescopesHaveCWType) (whitehead : HomologicalWhiteheadAtPoint.{u})
    (bundle : ContractibleSpace (poleOpen p) → MarkedEnd.PunctureTangentTrivialization I p) :
    ∃ _G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
      T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set M) :=
  T.existsCompactFrame_of_cw_and_bundle_suppliers sphereType hheld hr hb hbr
    (T.poleOpen_hasCWHomotopyType_of_idempotentTelescopes sphereType hheld hr telCW) whitehead bundle
