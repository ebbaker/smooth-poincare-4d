import SmoothPoincare.Variational.RecognitionFromAttainment

/-! # Self-dual Weyl energy on a specified surgery region (Master 3, §7) -/

open DifferentialGeometry DifferentialGeometry.Integral.Measure
open FirstOrderTwistor MeasureTheory SectionsAndConnections
open scoped Manifold ContDiff

namespace SmoothPoincare.Master3

variable (M : OrientedHomotopyFourSphere)
private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/-- Localization for the same metric, its positive Weyl block and its Riemannian
volume. The application must prove that the block vanishes on the retained exterior. -/
theorem chiralEnergy_eq_surgeryRegion
    (g : SmoothRiemannianMetric (𝓡 4) M.Carrier)
    (frame : ∀ x, OrientedOrthonormalFrameAt g M.orientation x)
    (U : Set M.Carrier) (hU : MeasurableSet U)
    (hout : ∀ x ∉ U, geometricChiralBlock g M.orientation x (frame x) = 0) :
    chiralFrameEnergy g (fun x => geometricChiralBlock g M.orientation x (frame x)) =
      ∫ x in U, hilbertSchmidtSq (geometricChiralBlock g M.orientation x (frame x))
        ∂riemannianVolumeMeasure (𝓡 4) M.Carrier g := by
  unfold chiralFrameEnergy
  rw [← integral_indicator hU]
  apply integral_congr_ae
  filter_upwards with x
  by_cases hx : x ∈ U
  · rw [Set.indicator_of_mem hx]
  · simp [Set.indicator_of_notMem hx, hout x hx, hilbertSchmidtSq]

end SmoothPoincare.Master3
