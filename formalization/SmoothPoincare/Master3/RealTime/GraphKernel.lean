import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Algebra.Module.LinearPMap
import Mathlib.Topology.Sequences

/-! # Sequences for the graph-closure kernel (F3-RTD-E02.graph)

Section 3 of the round transverse gap note uses graph convergence to pass a
core identity to every vector in the kernel of the closed operator.
-/

open Filter Topology

namespace SmoothPoincare.Master3.RealTime

variable {H Y : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-- A vector belongs to the kernel of the graph closure exactly when it is a limit
of domain vectors whose images tend to zero. -/
theorem mem_ker_closure_iff_exists_sequence (T : H →ₗ.[ℝ] Y) (hT : T.IsClosable) (k : H) :
    k ∈ T.closure.ker ↔ ∃ v : ℕ → T.domain,
      Tendsto (fun n => (v n : H)) atTop (𝓝 k) ∧ Tendsto (fun n => T (v n)) atTop (𝓝 0) := by
  have kernel_iff : k ∈ T.closure.ker ↔ (k, (0 : Y)) ∈ T.closure.graph := by
    rw [LinearPMap.mem_ker_iff, LinearPMap.mem_graph_iff]
    exact exists_congr fun _ => and_congr eq_comm Iff.rfl
  rw [kernel_iff, ← hT.graph_closure_eq_closure_graph]
  change (k, (0 : Y)) ∈ closure (T.graph : Set (H × Y)) ↔ _
  rw [mem_closure_iff_seq_limit]
  constructor
  · rintro ⟨points, hgraph, hlim⟩
    choose v hvH hvY using fun n => T.mem_graph_iff.mp (hgraph n)
    obtain ⟨hH, hY⟩ := (Prod.tendsto_iff points (k, (0 : Y))).mp hlim
    exact ⟨v, hH.congr (fun n => (hvH n).symm), hY.congr (fun n => (hvY n).symm)⟩
  · rintro ⟨v, hH, hY⟩
    exact ⟨fun n => ((v n : H), T (v n)), fun n => T.mem_graph (v n), hH.prodMk_nhds hY⟩

end SmoothPoincare.Master3.RealTime
