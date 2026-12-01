import SmoothPoincare.QAF.MarkedClutchExtension
import SmoothPoincare.MasterTwo.SmoothPrimitiveDescent

/-! # Restricting a positive intrinsic frame on the original marked puncture

For Edward B. Baker III with OpenAI Codex, 1 December 2026, America/New_York.
QAF-F09-E02 compact-frame suppliers, component C. Input `5c5ede04`,
framing in `relative_exterior.tex` (`181c2647`). Actual serving model and
effort are unavailable. The construction takes smooth positive columns as input.
-/

noncomputable section

open Bundle DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M}

namespace PositiveTangentFrame

variable {T : MarkedEnd I p} {U V : Opens M}

/-- Push smooth intrinsic columns on an open submanifold into the ambient tangent
bundle by the inclusion differential. Positivity is measured by the pullback of
the original marked volume. -/
def ofIntrinsic (column : (x : U) → Fin 4 → TangentSpace I x)
    (smooth : ∀ i, ContMDiff I I.tangent ∞
      (fun x : U => (⟨x, column x i⟩ : TangentBundle I U)))
    (positive : ∀ x : U, 0 < restrictSmoothForm U T.volume x (column x)) :
    PositiveTangentFrame T U where
  column x i := mfderiv I I (Subtype.val : U → M) x (column x i)
  smooth i := by
    have h := (contMDiff_subtype_val (I := I) (U := U) (n := ∞)).contMDiff_tangentMap
      (m := ∞) le_rfl
    exact h.comp (smooth i)
  positive x := by
    have hx := positive x
    rw [restrictSmoothForm, DifferentialForm.pullback_apply] at hx
    exact hx

/-- Restrict the ambient-valued columns along the inclusion of two open subsets. -/
def restrict (F : PositiveTangentFrame T U) (h : V ≤ U) : PositiveTangentFrame T V where
  column x := F.column (Opens.inclusion h x)
  smooth i := (F.smooth i).comp (contMDiff_inclusion h)
  positive x := F.positive (Opens.inclusion h x)

end PositiveTangentFrame

namespace MarkedEnd

variable (T : MarkedEnd I p)

/-- On the actual puncture, push the supplied columns into the ambient tangent
bundle and restrict to the open exterior containing the original compact side. -/
theorem existsCompactFrame_of_intrinsic {b r : ℝ} (hb : 0 ≤ b) (hbr : b < r)
    (hr : r ≤ T.outer) (column : (x : poleOpen p) → Fin 4 → TangentSpace I x)
    (smooth : ∀ i, ContMDiff I I.tangent ∞
      (fun x : poleOpen p => (⟨x, column x i⟩ : TangentBundle I (poleOpen p))))
    (positive : ∀ x : poleOpen p, 0 < restrictSmoothForm (poleOpen p) T.volume x (column x)) :
    ∃ F : PositiveTangentFrame T (poleOpen p),
      ∃ G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
        (∀ (x : poleOpen p) i,
          F.column x i = mfderiv I I (Subtype.val : poleOpen p → M) x (column x i)) ∧
        (∀ x : T.outerFrameDomain b (hbr.le.trans hr),
          G.column x = F.column
            (Opens.inclusion (T.outerFrameDomain_le_poleOpen (hbr.trans_le hr) hb) x)) ∧
        T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set M) := by
  let F : PositiveTangentFrame T (poleOpen p) := .ofIntrinsic column smooth positive
  let G := F.restrict (T.outerFrameDomain_le_poleOpen (hbr.trans_le hr) hb)
  exact ⟨F, G, fun _ _ => rfl, fun _ => rfl, T.compactSide_subset_outerFrameDomain hbr hr⟩

/-- Within the enlarged marked neighborhood, membership in the outer frame
domain is exactly the strict lower radial bound. The upper bound is already
part of membership in the enlarged neighborhood. -/
theorem outerFrameDomain_mem_iff_on_neighborhood {b : ℝ} (hb : b ≤ T.outer)
    (x : T.neighborhood) : x.val ∈ T.outerFrameDomain b hb ↔ b < ‖T.poleChart.chart x.val‖ := by
  rw [T.outerFrameDomain_mem_iff, and_iff_right x.property.2.1, not_le]

end MarkedEnd
end SmoothPoincare.QAF
