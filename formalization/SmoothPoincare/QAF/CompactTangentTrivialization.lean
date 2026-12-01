import DifferentialGeometry.Bundle.Homotopy
import DifferentialGeometry.Topology.Manifold.CountableAtlas
import SmoothPoincare.QAF.CompactFrameRestriction
import SmoothPoincare.QAF.CompactFrameTopology
import SmoothPoincare.QAF.SmoothPositiveFrame

/-! # The positive tangent frame near the actual compact complement

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
input 5c5ede04, relative_exterior.tex blob 181c2647. Selected lead
GPT-6.2 Astra/ultra. Independent serving metadata unavailable.
The remaining external suppliers have explicit types in the final theorem.
-/

noncomputable section

open Bundle DifferentialGeometry Manifold Set TopologicalSpace SmoothPoincare.MasterTwo
open scoped Bundle ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

universe u

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

/-- Orient the inverse images of the Cartesian basis using the given nowhere-zero volume. -/
theorem exists_continuousPositiveColumns_of_trivialization
    (ν : DifferentialForm I M 4) (hν : ∀ x, ν x ≠ 0)
    (e : Trivialization PoleModel (π PoleModel (TangentSpace I : M → Type _)))
    [e.IsLinear ℝ] (hbase : e.baseSet = univ) :
    ∃ c : (x : M) → Fin 4 → TangentSpace I x,
      (∀ i, Continuous (fun x : M => (⟨x, c x i⟩ : TangentBundle I M))) ∧
      ∀ x, 0 < ν x (c x) := by
  classical
  have hall (x : M) : x ∈ e.baseSet := by simp [hbase]
  let basis (x : M) := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.map
    (e.continuousLinearEquivAt ℝ x (hall x)).symm.toLinearEquiv
  let col (x : M) (i : Fin 4) := basis x i
  have cols (i : Fin 4) : Continuous (fun x : M => (⟨x, col x i⟩ : TangentBundle I M)) := by
    have h := e.toOpenPartialHomeomorph.continuousOn_symm.comp_continuous
      (continuous_id.prodMk (continuous_const (y := EuclideanSpace.basisFun (Fin 4) ℝ i)))
      (fun x => e.mem_target.mpr (hall x))
    exact h.congr (fun x => e.symm_apply_eq_mk_continuousLinearEquivAt_symm (R := ℝ) x (hall x) _)
  let d (x : M) := ν x (col x)
  have hd : Continuous d := continuous_differentialForm_apply ν col cols
  have hn (x : M) : d x ≠ 0 := by
    intro hz
    apply hν x
    apply ContinuousAlternatingMap.toAlternatingMap_injective
    have h := (ν x).toAlternatingMap.eq_smul_basis_det (basis x)
    change ν x (basis x) = 0 at hz
    rw [show (ν x).toAlternatingMap (basis x) = 0 from hz, zero_smul] at h
    exact h
  refine ⟨fun x => Function.update (col x) 0 (d x • col x 0), ?_, ?_⟩
  · intro i
    by_cases hi : i = 0
    · subst i
      simp only [Function.update_self]
      exact
        (VectorBundle.continuous_totalSpace_smul (𝕜 := ℝ) (F := PoleModel)
          (V := (TangentSpace I : M → Type _))).comp (hd.prodMk (cols 0))
    · simpa only [Function.update_of_ne hi] using cols i
  · intro x
    change 0 < (ν x).toAlternatingMap _
    rw [(ν x).toAlternatingMap.map_update_smul, Function.update_eq_self, smul_eq_mul]
    exact mul_self_pos.mpr (hn x)

namespace MarkedEnd

variable [T2Space M] [CompactSpace M] {p : M} (T : MarkedEnd I p)

omit [IsManifold I ∞ M] in
include I in
/-- The actual puncture satisfies the base hypotheses of the CW-type and bundle theorems. -/
theorem poleOpen_frame_supplier_base :
    MetrizableSpace (poleOpen p) ∧ SeparableSpace (poleOpen p) ∧
      ParacompactSpace (poleOpen p) ∧ SigmaCompactSpace (poleOpen p) := by
  let : SecondCountableTopology H := I.secondCountableTopology
  let : SecondCountableTopology M :=
    DifferentialGeometry.Topology.Manifold.secondCountableTopology_of_compact (E := H)
  let : LocallyCompactSpace H := I.locallyCompactSpace
  let : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace H M
  let : LocallyCompactSpace (poleOpen p) := (poleOpen p).isOpen.locallyCompactSpace
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- A global continuous fiberwise linear trivialization of the original puncture tangent bundle. -/
def PunctureTangentTrivialization (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]
    (p : M) : Prop :=
  ∃ e : Trivialization PoleModel (π PoleModel (TangentSpace I : poleOpen p → Type _)),
    e.IsLinear ℝ ∧ e.baseSet = univ

/-- A continuous linear tangent trivialization on the original puncture gives a smooth
positive frame on an open neighborhood of the original compact side. -/
theorem existsCompactFrame_of_tangentTrivialization {b r : ℝ}
    (hb : 0 ≤ b) (hbr : b < r) (hr : r ≤ T.outer)
    (e : Trivialization PoleModel (π PoleModel (TangentSpace I : poleOpen p → Type _)))
    [e.IsLinear ℝ] (hbase : e.baseSet = univ) :
    ∃ _G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
      T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set M) := by
  let : SigmaCompactSpace (poleOpen p) := (poleOpen_frame_supplier_base (I := I) (p := p)).2.2.2
  let ν := restrictSmoothForm (poleOpen p) T.volume
  have hν (x : poleOpen p) : ν x ≠ 0 := by
    change restrictSmoothForm (poleOpen p) T.volume x ≠ 0
    rw [restrictSmoothForm_apply]
    exact T.volume_ne x.val
  obtain ⟨c, hc, hpos⟩ := exists_continuousPositiveColumns_of_trivialization ν hν e hbase
  obtain ⟨v, hv, hvpos⟩ := exists_smooth_positive_tangent_frame ν c hc hpos
  obtain ⟨_, G, _, _, cover⟩ := T.existsCompactFrame_of_intrinsic hb hbr hr v hv hvpos
  exact ⟨G, cover⟩

/-- Apply the CW model, the point case of homological Whitehead, and the real vector
bundle theorem on the contractible puncture. The produced frame is unflattened. -/
theorem existsCompactFrame_of_cw_and_bundle_suppliers [I.Boundaryless]
    (sphereType : M ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {b r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) (hb : 0 ≤ b) (hbr : b < r)
    (cwModel : HasCWHomotopyType (TopCat.of (poleOpen p)))
    (whitehead : HomologicalWhiteheadAtPoint.{u})
    (bundle : ContractibleSpace (poleOpen p) → PunctureTangentTrivialization I p) :
    ∃ _G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
      T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set M) := by
  obtain ⟨_, hX⟩ := T.compactSide_and_poleOpen_contractible sphereType hheld hr cwModel whitehead
  obtain ⟨e, he, hbase⟩ := bundle hX
  let := he
  exact T.existsCompactFrame_of_tangentTrivialization hb hbr hr e hbase

end MarkedEnd
end SmoothPoincare.QAF
