import SmoothPoincare.MasterTwo.AnnularFlatGraphInverse
import SmoothPoincare.MasterTwo.AnnularCoefficientProduct

/-! # The marked inverse with its fixed annular coefficient estimate

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `fa997b9` and the same-session original-row product proof.
Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section

open DifferentialGeometry Filter Set CategoryTheory.Limits
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

/-- Remaining Euclidean estimates for the original three cutoffs at tolerance
`1/1600`. The cutoff bound may have its own radius floor. -/
structure MarkedAnnularCutoffEmbeddingInputs where
  cutoffConstant : ℝ
  embedConstant : ℝ
  cutoffFloor : ℝ
  cutoffNonneg : 0 ≤ cutoffConstant
  embedNonneg : 0 ≤ embedConstant
  commutator : ∀ R ≥ cutoffFloor, MarkedAnnularCoefficientClose g C R (1 / 1600) →
    ∀ (n : Fin 3) (u : AnnularColumn), (∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) →
    annularSobolevNorm n.val univ
        (rescaledAnnularOperator g C R (annularCut (markedAnnularCutoffs n) u) -
          annularCut (markedAnnularCutoffs n) (rescaledAnnularOperator g C R u)) +
      annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs n) u) ≤
      cutoffConstant * (if h : 0 < n.val then
        annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs ⟨n.val-1, by omega⟩) u)
        else annularSobolevNorm 0 rescaledAnnulus u)
  innerEmbedding : ∀ (w : AnnularColumn), ContDiff ℝ ∞ w →
    HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
    ∀ y ∈ rescaledInnerAnnulus,
      Real.sqrt (cartesianEnergy (w y)) ≤ embedConstant * annularSobolevNorm 3 univ w

section NormalEnd

variable [hT : T2Space (TangentBundle I M)] (F : PoleModel ≃L[ℝ] TangentSpace I p)
  (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
  (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)

include hn ho hT

/-- One normal-end regularity floor works for every tolerance and every smooth
test supported in the open annulus. Closeness is measured on its closure. -/
theorem eventually_markedAnnularCoefficientProduct :
    ∀ᶠ R : ℝ in atTop, ∀ ε : ℝ, 0 < ε → MarkedAnnularCoefficientClose g C R ε →
      ∀ (n : Fin 3) (w : AnnularColumn), ContDiff ℝ ∞ w → HasCompactSupport w →
        tsupport w ⊆ rescaledAnnulus →
        annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w) ≤
          annularSobolevNorm n.val univ (rescaledAnnularOperator g C R w) +
            (800 * ε) * annularSobolevNorm (n.val+1) univ w := by
  filter_upwards [eventually_rescaledAnnularRow_smooth g C F hn ho 2] with R hreg
  intro ε hε hclose n w hw hc hs
  obtain ⟨hcurved, hcurvedC, hdefect, hdefectC⟩ :=
    rescaledAnnularOperator_smooth_compact g C hw hc hs hreg
  have horder : (n.val : ℕ∞ω) ≤ 2 := by exact_mod_cast Nat.le_of_lt_succ n.isLt
  have comparison := annularSobolevNorm_le_add_defect n.val
    (rescaledAnnularFlatOperator w) (rescaledAnnularOperator g C R w)
    (hcurved.of_le horder) hcurvedC (hdefect.of_le horder) hdefectC
  have defect := annularSobolevNorm_le_of_partial_bound n (B := 80 * ε)
    (mul_nonneg (by norm_num) hε.le) (contDiff_infty.mp hw _) hc
    (hdefect.of_le horder) hdefectC
    (annularOperatorDifference_partial_sq_le g C hw hs hε.le hclose hreg n)
  rw [← mul_assoc 10, show (10:ℝ) * 80 = 800 by norm_num] at defect
  exact comparison.trans (by linarith only [defect])

/-- In the original normal end the actual coefficient test also holds beyond
a radius depending on the positive tolerance, uniformly in the test column. -/
theorem markedAnnularCoefficientProduct_atTop {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ R : ℝ in atTop, ∀ (n : Fin 3) (w : AnnularColumn), ContDiff ℝ ∞ w →
      HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
      annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w) ≤
        annularSobolevNorm n.val univ (rescaledAnnularOperator g C R w) +
          (800 * ε) * annularSobolevNorm (n.val+1) univ w := by
  filter_upwards [eventually_markedAnnularCoefficientProduct g C F hn ho,
    eventually_markedAnnularCoefficientClose g C F hn ho hε] with R hprod hclose
  exact hprod ε hε hclose

/-- Enlarge the cutoff floor once to include the coefficient regularity radius.
The graph constant is one and the coefficient term consumes half its budget. -/
def MarkedAnnularCutoffEmbeddingInputs.toRemainingInputs
    (data : MarkedAnnularCutoffEmbeddingInputs g C) : MarkedAnnularRemainingInputs g C := by
  classical
  let h := eventually_atTop.mp (eventually_markedAnnularCoefficientProduct g C F hn ho)
  let r₀ := Classical.choose h
  exact {
    cutoffConstant := data.cutoffConstant
    embedConstant := data.embedConstant
    coefficientConstant := 800
    radiusFloor := max 1 (max data.cutoffFloor r₀)
    tolerance := 1 / 1600
    cutoffNonneg := data.cutoffNonneg
    embedNonneg := data.embedNonneg
    radiusFloorPos := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
    tolerancePos := by norm_num
    coefficientNonneg := by norm_num
    absorptionSmall := by norm_num
    coefficientProduct := fun R hR => Classical.choose_spec h R
      (le_trans (le_max_right data.cutoffFloor r₀) ((le_max_right _ _).trans hR)) _ (by norm_num)
    commutator := fun R hR => data.commutator R
      (le_trans (le_max_left data.cutoffFloor r₀) ((le_max_right _ _).trans hR))
    innerEmbedding := data.innerEmbedding
  }

end NormalEnd

variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g C} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- The original marked inverse with the fixed cutoffs, flat graph estimate
coefficient product and compact Hodge regularity supplied. -/
theorem MarkedFiniteAtlasNorms.inverse_of_cutoff_embedding_and_global_inputs
    (N₀ : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests (-(3/2) : ℝ))
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularCutoffEmbeddingInputs g C)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_remaining_annular_and_global_inputs δ hl hr fredholm stability F₀ hn ho hpos
    (annular.toRemainingInputs g C F₀ hn ho) h₁ h₂

end SmoothPoincare.MasterTwo
