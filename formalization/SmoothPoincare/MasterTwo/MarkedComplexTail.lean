import SmoothPoincare.MasterTwo.MarkedTailSmallness
import SmoothPoincare.MasterTwo.WeightedComplexTestClosure

/-! # Tail error on the original complex Sobolev tests

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input checkout 7c644bae2097f30f5104440219840d1a2682b4d7.
Actual serving model and effort unavailable.
-/

noncomputable section

open Bundle DifferentialGeometry MeasureTheory Metric Set
open scoped Manifold ContDiff Topology ENNReal

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] [CompactSpace M] {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {d : RiemannianHodgeContract I g ν p s} {A : MarkedCartesianAtlas C e g}

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g

namespace MarkedFiniteAtlasNorms

set_option maxHeartbeats 1500000 in
set_option backward.isDefEq.respectTransparency false in
/-- Both parts of the same original compact complex test have small weighted
curved-versus-frozen radial error. The right hand side is the squared norm in
the actual finite-atlas complex source. The estimate is on tests. -/
theorem exists_complexSobolevTest_tail_small (N : MarkedFiniteAtlasNorms d A)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) (δ : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ a b : poleGaugeTests I (p := p),
      let tail := fun u : poleGaugeTests I (p := p) =>
        ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
          ENNReal.ofReal (Real.exp (-(2*δ)*z)) *
            ENNReal.ofReal (A.physicalRowsDifferenceEnergy d u (Real.exp z • (θ : PoleModel)))
            ∂volume ∂(volume : Measure PoleModel).toSphere
      tail a + tail b ≤
        ENNReal.ofReal (ε ^ 2 * ‖complexSobolevTest (N.source δ).pairing μ (a,b)‖ ^ 2) := by
  let O := N.sourceModel δ
  let P := (N.source δ).pairing
  let i := integratedTestInclusion P μ
  let j := integratedTestInclusion O.pairing μ
  let J := ((integratedOverlapEquiv (N.source δ) μ).symm.trans
    (integratedOverlapEquiv O μ)).toContinuousLinearMap
  have hJ (u : poleGaugeTests I (p := p)) : J (i u) = j u := by
    change integratedOverlapEquiv O μ
      ((integratedOverlapEquiv (N.source δ) μ).symm
        (integratedTestInclusion (N.source δ).pairing μ u)) = _
    exact (congrArg (integratedOverlapEquiv O μ)
      (integratedOverlapEquiv_symm_apply_test (N.source δ) μ u)).trans
      (integratedOverlapEquiv_apply_test O μ u)
  let η := ε / (2 * (‖J‖ + 1))
  have hη : 0 < η := by positivity
  have hηJ : η * ‖J‖ ≤ ε / 2 := by
    calc
      η * ‖J‖ ≤ η * (‖J‖ + 1) :=
        mul_le_mul_of_nonneg_left (by linarith) hη.le
      _ = ε / 2 := by
        dsimp only [η]
        field_simp
  have hbound (u : poleGaugeTests I (p := p)) :
      η ^ 2 * ‖j u‖ ^ 2 ≤ (ε / 2) ^ 2 * ‖i u‖ ^ 2 := by
    rw [← mul_pow, ← mul_pow, ← hJ u]
    apply pow_le_pow_left₀ (by positivity) _ 2
    calc
      η * ‖J (i u)‖ ≤ η * (‖J‖ * ‖i u‖) :=
        mul_le_mul_of_nonneg_left (J.le_opNorm _) hη.le
      _ = (η * ‖J‖) * ‖i u‖ := by rw [mul_assoc]
      _ ≤ (ε / 2) * ‖i u‖ := mul_le_mul_of_nonneg_right hηJ (norm_nonneg _)
  obtain ⟨R, hR, htail⟩ := A.exists_weightedPhysicalRows_tail_small d F hn ho hpos hη
    (N.sourceModel_spec δ)
  refine ⟨R, hR, fun L hL a b => ?_⟩
  dsimp only
  have hc := (complexSobolevTest_energy P μ a b).1
  rw [← norm_sq_integratedTestInclusion P μ a, ← norm_sq_integratedTestInclusion P μ b] at hc
  change ‖i a‖ ^ 2 + ‖i b‖ ^ 2 ≤ 2 * ‖complexSobolevTest P μ (a,b)‖ ^ 2 at hc
  apply (add_le_add (htail L hL a) (htail L hL b)).trans
  change ENNReal.ofReal (η ^ 2) * ENNReal.ofReal (‖j a‖ ^ 2) +
      ENNReal.ofReal (η ^ 2) * ENNReal.ofReal (‖j b‖ ^ 2) ≤
    ENNReal.ofReal (ε ^ 2 * ‖complexSobolevTest P μ (a,b)‖ ^ 2)
  rw [← ENNReal.ofReal_mul (sq_nonneg η), ← ENNReal.ofReal_mul (sq_nonneg η),
    ← ENNReal.ofReal_add (by positivity) (by positivity)]
  apply ENNReal.ofReal_le_ofReal
  calc
    _ ≤ (ε / 2) ^ 2 * ‖i a‖ ^ 2 + (ε / 2) ^ 2 * ‖i b‖ ^ 2 :=
      add_le_add (hbound a) (hbound b)
    _ = (ε / 2) ^ 2 * (‖i a‖ ^ 2 + ‖i b‖ ^ 2) := by ring
    _ ≤ (ε / 2) ^ 2 * (2 * ‖complexSobolevTest P μ (a,b)‖ ^ 2) :=
      mul_le_mul_of_nonneg_left hc (sq_nonneg _)
    _ = ((ε / 2) ^ 2 * 2) * ‖complexSobolevTest P μ (a,b)‖ ^ 2 := by ring
    _ ≤ ε ^ 2 * ‖complexSobolevTest P μ (a,b)‖ ^ 2 :=
      mul_le_mul_of_nonneg_right (by nlinarith [sq_nonneg ε]) (sq_nonneg _)

end MarkedFiniteAtlasNorms
end SmoothPoincare.MasterTwo
