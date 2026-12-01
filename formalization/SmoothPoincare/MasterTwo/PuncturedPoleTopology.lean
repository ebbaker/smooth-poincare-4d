import SmoothPoincare.MasterTwo.MarkedPoleSpace
import DifferentialGeometry.Topology.Manifold.GeneralPosition.ChartDiskComplement

/-! # Simple connectivity at an arbitrary marked point

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 31ec30b9. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

open Set Metric DifferentialGeometry.Topology
open scoped Manifold ContinuousMap

namespace SmoothPoincare.MasterTwo

private theorem simplyConnected_compl_point {M : Type*} [TopologicalSpace M] [T2Space M]
    [ChartedSpace PoleModel M] [SimplyConnectedSpace M] (p : M) :
    SimplyConnectedSpace (poleOpen p) := by
  let φ := chartAt PoleModel p
  have hp : p ∈ φ.source := ChartedSpace.mem_chart_source p
  obtain ⟨r, hr, hsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (φ.open_target.mem_nhds (φ.map_source hp))
  let d (x : Disk 4) := φ.symm (φ p + r • (x : PoleModel))
  have hd : isChartDisk d :=
    ⟨φ, φ p, r, ChartedSpace.chart_mem_atlas p, hr, hsub, fun _ => rfl⟩
  have hc : d (diskCenter 4) = p := by simp [d, φ.left_inv hp]
  let := simplyConnectedSpace_compl_chartDisk (by decide : 3 ≤ 4) hd
  obtain ⟨e, _⟩ := hd.isHomotopyEquivInclusion_compl_diskInterior
  change SimplyConnectedSpace ({p}ᶜ : Set M)
  rw [← hc]
  exact e.symm.simplyConnectedSpace

/-- A topological homotopy equivalence of the closed carrier with the unit four-sphere
supplies simple connectivity of its actual puncture in any boundaryless pole model. -/
theorem poleOpen_simplyConnected_of_homotopySphere {H M : Type*}
    [TopologicalSpace H] [TopologicalSpace M] [T2Space M] [ChartedSpace H M]
    (I : ModelWithCorners ℝ PoleModel H) [I.Boundaryless] (p : M)
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) :
    SimplyConnectedSpace (poleOpen p) := by
  let : ChartedSpace PoleModel H := I.toHomeomorph.symm.chartedSpace
  let : ChartedSpace PoleModel M := ChartedSpace.comp PoleModel H M
  let := simplyConnectedSpace_sphere (by decide : 2 ≤ 4)
  let := sphereType.simplyConnectedSpace
  exact simplyConnected_compl_point p

end SmoothPoincare.MasterTwo
