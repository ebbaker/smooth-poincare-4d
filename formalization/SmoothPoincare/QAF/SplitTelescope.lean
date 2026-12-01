import SmoothPoincare.QAF.MappingTelescope
import Mathlib.Topology.Homotopy.Equiv

/-! # Telescopes of strict retracts

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input e4ed8396. Selected lead GPT-6.2 Astra/ultra; independent serving metadata
unavailable. The levelwise retraction and a one-stage-delayed inclusion compare
the actual split endomorphism with the identity on its retract.
-/

open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

variable {P K : Type*} [TopologicalSpace P] [TopologicalSpace K]
  (i : C(K, P)) (r : C(P, K)) (h : r.comp i = ContinuousMap.id K)

/-- Apply the retraction at each stage without changing height. -/
private def retractStages :
    C(MappingTelescope (i.comp r), MappingTelescope (ContinuousMap.id K)) :=
  lift _ (fun n => (stage _ n).comp (r.prodMap (ContinuousMap.id unitInterval))) (by
    intro n x
    change stage (ContinuousMap.id K) n (r x, 1) =
      stage _ (n + 1) (r (i (r x)), 0)
    rw [stage_seam]
    change stage (ContinuousMap.id K) (n + 1) (r x, 0) =
      stage _ (n + 1) ((r.comp i) (r x), 0)
    rw [h]
    rfl)

/-- Include the retract one stage higher so that both round trips are the
unit-time forward slides across one seam. -/
private def includeNextStages :
    C(MappingTelescope (ContinuousMap.id K), MappingTelescope (i.comp r)) :=
  lift _ (fun n => (stage _ (n + 1)).comp (i.prodMap (ContinuousMap.id unitInterval))) (by
    intro n x
    change stage (i.comp r) (n+1) (i x, 1) = stage _ (n+1+1) (i x, 0)
    rw [stage_seam]
    change stage (i.comp r) (n+1+1) (i ((r.comp i) x), 0) = _
    rw [h]
    rfl)

/-- The telescope of the actual strict idempotent has the homotopy type of
its retract. This is a point-set comparison for continuous maps. -/
noncomputable def splitHomotopyEquiv :
    MappingTelescope (i.comp r) ≃ₕ K := by
  let A := retractStages i r h
  let B := includeNextStages i r h
  have hBA : B.comp A = advance (i.comp r) := by
    ext z
    obtain ⟨n, ⟨x,t⟩, rfl⟩ := exists_stage (i.comp r) z
    rw [advance_stage]
    rfl
  have hAB : A.comp B = advance (ContinuousMap.id K) := by
    ext z
    obtain ⟨n, ⟨x,t⟩, rfl⟩ := exists_stage (ContinuousMap.id K) z
    rw [advance_stage]
    change stage (ContinuousMap.id K) (n+1) ((r.comp i) x,t) = _
    rw [h]
  let E : MappingTelescope (i.comp r) ≃ₕ MappingTelescope (ContinuousMap.id K) :=
    ⟨A, B, by rw [hBA]; exact (id_homotopic_advance (i.comp r)).symm,
      by rw [hAB]; exact (id_homotopic_advance (ContinuousMap.id K)).symm⟩
  exact E.trans (identityHomotopyEquiv K)

end SmoothPoincare.QAF.MappingTelescope
