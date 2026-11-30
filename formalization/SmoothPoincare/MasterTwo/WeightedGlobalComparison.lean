import SmoothPoincare.MasterTwo.WeightedMarkedPencil
import SmoothPoincare.MasterTwo.WeightedCutoffComparison
import SmoothPoincare.MasterTwo.WeightedPhysicalEllipticity
import SmoothPoincare.MasterTwo.WeightedMidpointCutoffs

/-! # An elliptic cutoff chosen for the actual marked system
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. -/
noncomputable section
open Bundle DifferentialGeometry Filter Set Matrix
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

/-- The top-order part of the patched expression on the elementary jet ξ ⊗ a. -/
theorem markedComparisonSymbol_mulVec (Q : PoleCartesianGram) (χ : ℝ) (ξ a : Fin 4 → ℝ) :
    (markedComparisonSymbol Q χ ξ).mulVec a =
      (1-χ) • markedFramedJet Q (fun ij => ξ ij.1 * a ij.2) +
      χ • markedFramedJet flatCartesianGram (fun ij => ξ ij.1 * a ij.2) := by
  rw [markedComparisonSymbol,Matrix.add_mulVec,Matrix.smul_mulVec,Matrix.smul_mulVec,
    markedFramedSymbol_mulVec,markedFramedJet_flat_rankOne]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}

namespace MarkedCartesianAtlas
/-- Select a cutoff whose entire support lies in the frame/ellipticity region.
The original rescaled operator on its compact core and the exactly frozen
operator on its far tail are identified in the two ComparisonCutoff laws. -/
theorem exists_ellipticComparison (A : MarkedCartesianAtlas C e g) (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F) :
    ∃ (L : ℝ) (B : A.ComparisonCutoff L), ∀ x, L < ‖x‖ →
      let q := A.param x
      let χ := B.χ q
      let Q := invertedCartesianGram g C x
      (∀ ξ : Fin 4 → ℝ, ξ ≠ 0 → (markedComparisonSymbol Q χ ξ).det ≠ 0) ∧
      ∀ a : poleGaugeTests I (p := p),
        let w := A.potentialJet a.val x
        Fin.cons ((B.comparison d a).val.1 q)
          (cartesianNegativeFrameRead Q (A.twoFormCoordinates x ((B.comparison d a).val.2 q))) =
          (1-χ) • markedFourRows Q (fun j => cylindricalGaugeDrift (invertedCartesianGram g C) j x)
            (A.potentialValue a.val x) w + χ • markedFourRows flatCartesianGram 0 (A.potentialValue a.val x) w := by
  have h := (A.eventually_cutoffComparison_rows d F hn ho hpos).and
    (markedComparisonSymbol_eventually_elliptic g C F hn ho)
  obtain ⟨r, hr⟩ := eventually_atTop.mp (eventually_comap.mp h)
  let L := max r A.R
  obtain ⟨B⟩ := A.exists_comparisonCutoff L (le_max_right ..)
  refine ⟨L,B,fun x hx => ?_⟩
  have h' := hr ‖x‖ ((le_max_left ..).trans hx.le) x rfl
  refine ⟨h'.2 _ (B.χ_range _),fun a => ?_⟩
  obtain ⟨h1,h2⟩ := h'.1 L B a
  funext i
  induction i using Fin.cases with
  | zero =>
    change _ = (1-B.χ (A.param x)) * _ + B.χ (A.param x) * _
    have hm : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
    simpa [markedFourRows,markedFramedJet,cartesianCometric,hm,Matrix.one_apply,comparisonFlatScalar] using h1
  | succ i =>
    simpa only [markedFourRows,markedFramedJet,Pi.add_apply,Pi.smul_apply,Fin.cons_succ,Pi.zero_apply, add_zero,
      comparisonFlatChiral] using congrFun h2 i

end MarkedCartesianAtlas
end SmoothPoincare.MasterTwo
