import SmoothPoincare.QAF.MarkedFilling
import SmoothPoincare.MasterTwo.PuncturedPoleTopology

/-! # The compact side of the original marked pole ball

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
R01–R09, relative exterior §2, checkout 413b66d1. Apply the pinned chart-disk
homotopy and integral homology theorems to the actual ball in the supplied chart.
-/

noncomputable section

open DifferentialGeometry.Topology Metric Set
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff ContinuousMap

namespace SmoothPoincare.QAF.MarkedEnd

universe u
variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- All points outside the open coordinate ball, including its linking sphere. -/
def compactSide (r : ℝ) : Set M :=
  (T.poleChart.chart.source ∩ T.poleChart.chart ⁻¹' ball 0 r)ᶜ

/-- The linking sphere and its compact complement are in the original marking.
The equivalence of the complement with the puncture is induced by inclusion. -/
theorem compactSide_inclusion_and_homology [CompactSpace M]
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) :
    IsCompact (T.compactSide r) ∧ Disjoint (T.compactSide r) T.heldTail ∧
    isHomotopyEquivInclusion (T.compactSide r) ({p}ᶜ : Set M) ∧
    SimplyConnectedSpace (T.compactSide r) ∧
    SingularPair.acyclic SingularPair.integerCoefficients.{u} (TopCat.of (T.compactSide r)) := by
  let φ := T.poleChart.chart.toOpenPartialHomeomorph
  have hpos := T.held_pos.trans hheld
  have hball : closedBall 0 r ⊆ φ.target :=
    (closedBall_subset_closedBall hr).trans T.ball_in_chart
  let d (v : Disk 4) := φ.symm (0 + r • (v : PoleModel))
  -- The topological chart-disk API asks for atlas membership. Include this
  -- particular open chart, keeping the preferred charts and the topology.
  let : ChartedSpace PoleModel H := I.toHomeomorph.symm.chartedSpace
  let charts := ChartedSpace.comp PoleModel H M
  let : ChartedSpace PoleModel M := { charts with
    atlas := insert φ charts.atlas
    chart_mem_atlas := fun x => Or.inr (charts.chart_mem_atlas x) }
  have hd : isChartDisk d := ⟨φ, 0, r, Or.inl rfl, hpos, hball, fun _ => rfl⟩
  have hside : T.compactSide r = (d '' diskInterior 4)ᶜ := by
    apply congrArg compl
    ext x
    rw [mem_image_diskInterior_iff hpos hball (fun v => (rfl : d v = _))]
    simp [φ]
  have hcenter : d (diskCenter 4) = p := by
    change T.poleChart.chart.symm (0 + r • (0 : PoleModel)) = p
    rw [smul_zero, add_zero, ← T.poleChart.pole_eq_zero]
    exact T.poleChart.chart.left_inv T.poleChart.pole_mem
  have hdisj : Disjoint (T.compactSide r) T.heldTail := by
    refine Set.disjoint_left.mpr fun x hx hh => hx ⟨hh.1.2, ?_⟩
    exact closedBall_subset_ball hheld hh.2
  rw [hside]
  exact ⟨hd.isOpen_image_diskInterior.isClosed_compl.isCompact, hside ▸ hdisj,
    hcenter ▸ hd.isHomotopyEquivInclusion_compl_diskInterior,
    simplyConnected_acyclic_compl_chartDisk_of_homotopy_sphere (by decide : 3 ≤ 4) sphereType hd⟩

end SmoothPoincare.QAF.MarkedEnd
