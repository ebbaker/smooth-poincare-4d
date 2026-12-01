import DifferentialGeometry.Tensor.Exterior.Defs
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.VectorBundle.MDifferentiable
import Mathlib.Analysis.InnerProductSpace.PiL2

/-! # Smoothing positive tangent frames

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
QAF-F09-E02, component B, uses checkout `5c5ede04` and the framing in
`relative_exterior.tex`, blob `181c26474d7c5067f30dff7da8b2f9e226ef5cf7`.
Actual serving model and effort are unavailable. The input is a continuous
positive frame on the manifold. Each smoothing step preserves its positive volume.
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Filter Function Manifold Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] {k : ℕ}

/-- Evaluation of a smooth differential form at tangent columns continuous at `x₀`. -/
theorem continuousAt_differentialForm_apply (ν : DifferentialForm I M k)
    (column : (x : M) → Fin k → TangentSpace I x) (x₀ : M)
    (h : ∀ i, ContinuousAt (fun x : M => (⟨x, column x i⟩ : TangentBundle I M)) x₀) :
    ContinuousAt (fun x : M => ν x (column x)) x₀ := by
  let e := trivializationAt E (TangentSpace I) x₀
  let A := E [⋀^Fin k]→L[ℝ] ℝ
  let eν := trivializationAt A
    (Bundle.continuousAlternatingMap ℝ (Fin k) E (TangentSpace I) ℝ (Bundle.Trivial M ℝ)) x₀
  let a (x : M) : A := (eν ⟨x, ν x⟩).2
  let v (x : M) (i : Fin k) : E := (e ⟨x, column x i⟩).2
  have ha : ContinuousAt a x₀ :=
    (FiberBundle.continuousAt_section A x₀).mp ν.contMDiff.continuous.continuousAt
  have hv : ContinuousAt v x₀ :=
    continuousAt_pi.mpr (fun i => (FiberBundle.continuousAt_section E x₀).mp (h i))
  have hEval : ContinuousAt (fun x => a x (v x)) x₀ :=
    ((toContinuousMultilinearMapCLM ℝ).continuous.continuousAt.comp ha).eval hv
  refine hEval.congr (eventually_of_mem (e.open_baseSet.mem_nhds ?_) ?_)
  · exact mem_baseSet_trivializationAt E (TangentSpace I) x₀
  · intro x hx
    dsimp only [a, eν]
    rw [continuousAlternatingMap_trivializationAt_apply, compContinuousLinearMap_apply]
    congr 1
    funext i
    change e.symmL ℝ x (e ⟨x, column x i⟩).2 = column x i
    rw [e.symmL_apply hx, e.symm_apply_apply_mk hx]

/-- Evaluation of a smooth differential form at continuous tangent columns is continuous. -/
theorem continuous_differentialForm_apply (ν : DifferentialForm I M k)
    (column : (x : M) → Fin k → TangentSpace I x)
    (h : ∀ i, Continuous (fun x : M => (⟨x, column x i⟩ : TangentBundle I M))) :
    Continuous (fun x : M => ν x (column x)) :=
  continuous_iff_continuousAt.mpr (fun x =>
    continuousAt_differentialForm_apply ν column x (fun i => (h i).continuousAt))

variable [FiniteDimensional ℝ E] [T2Space M] [SigmaCompactSpace M]

/-- Replace one continuous tangent column by a smooth column while preserving positivity.
The allowed vectors in that slot are a convex half-space in each tangent fiber. -/
theorem exists_smooth_positive_tangent_column (ν : DifferentialForm I M k)
    (column : (x : M) → Fin k → TangentSpace I x) (i : Fin k)
    (h : ∀ j, Continuous (fun x : M => (⟨x, column x j⟩ : TangentBundle I M)))
    (hpos : ∀ x, 0 < ν x (column x)) :
    ∃ smoothColumn : (x : M) → TangentSpace I x,
      ContMDiff I I.tangent ∞ (fun x : M => (⟨x, smoothColumn x⟩ : TangentBundle I M)) ∧
      ∀ x, 0 < ν x (Function.update (column x) i (smoothColumn x)) := by
  let allowed (x : M) : Set (TangentSpace I x) :=
    {v | 0 < ν x (Function.update (column x) i v)}
  have hConvex (x : M) : Convex ℝ (allowed x) := by
    let L := (ν x).toContinuousMultilinearMap.toMultilinearMap.toLinearMap (column x) i
    exact convex_halfSpace_gt L.isLinear 0
  have hLocal (x₀ : M) : ∃ U ∈ 𝓝 x₀, ∃ localColumn : (x : M) → TangentSpace I x,
      ContMDiffOn I I.tangent ∞ (fun x : M => (⟨x, localColumn x⟩ : TangentBundle I M)) U ∧
      ∀ x ∈ U, localColumn x ∈ allowed x := by
    let localColumn := FiberBundle.extend E (column x₀ i)
    have hSmooth : ContMDiffAt I I.tangent ∞
        (fun x : M => (⟨x, localColumn x⟩ : TangentBundle I M)) x₀ :=
      FiberBundle.contMDiffAt_extend I E (column x₀ i)
    let newColumn (x : M) := Function.update (column x) i (localColumn x)
    have hNew : ∀ j, ContinuousAt (fun x : M => (⟨x, newColumn x j⟩ : TangentBundle I M)) x₀ := by
      intro j
      by_cases hij : j = i
      · subst j
        simpa [newColumn] using hSmooth.continuousAt
      · simpa [newColumn, Function.update_of_ne hij] using (h j).continuousAt (x := x₀)
    have hAt : newColumn x₀ = column x₀ := by simp [newColumn, localColumn]
    have hAtPositive : (0 : ℝ) < ν x₀ (newColumn x₀) := by
      rw [hAt]
      exact hpos x₀
    have hNear : ∀ᶠ x in 𝓝 x₀, 0 < ν x (newColumn x) :=
      (continuousAt_differentialForm_apply ν newColumn x₀ hNew).tendsto.eventually
        (lt_mem_nhds hAtPositive)
    obtain ⟨W, hW, hW_smooth⟩ :=
      FiberBundle.exists_contMDiffOn_extend (k := ∞) I E (column x₀ i)
    refine ⟨W ∩ {x | 0 < ν x (newColumn x)}, inter_mem hW hNear, localColumn,
      hW_smooth.mono inter_subset_left, ?_⟩
    exact fun x hx => hx.2
  obtain ⟨s, hs⟩ := exists_contMDiffSection_forall_mem_convex_of_local I (n := ⊤)
    (TangentSpace I) allowed hConvex hLocal
  exact ⟨s, s.contMDiff, hs⟩

/-- On a Hausdorff σ-compact smooth four-manifold, four continuous tangent columns with
positive volume yield four smooth tangent columns with positive volume. -/
theorem exists_smooth_positive_tangent_frame
    {I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H} [IsManifold I ∞ M]
    (ν : DifferentialForm I M 4) (column : (x : M) → Fin 4 → TangentSpace I x)
    (h : ∀ i, Continuous (fun x : M => (⟨x, column x i⟩ : TangentBundle I M)))
    (hpos : ∀ x, 0 < ν x (column x)) :
    ∃ smoothColumn : (x : M) → Fin 4 → TangentSpace I x,
      (∀ i, ContMDiff I I.tangent ∞ (fun x : M => (⟨x, smoothColumn x i⟩ : TangentBundle I M))) ∧
      (∀ x, 0 < ν x (smoothColumn x)) := by
  have allSlots (slots : Finset (Fin 4)) : ∃ c : (x : M) → Fin 4 → TangentSpace I x,
      (∀ i, Continuous (fun x : M => (⟨x, c x i⟩ : TangentBundle I M))) ∧
      (∀ i ∈ slots, ContMDiff I I.tangent ∞ (fun x : M => (⟨x, c x i⟩ : TangentBundle I M))) ∧
      (∀ x, 0 < ν x (c x)) := by
    induction slots using Finset.induction_on with
    | empty => exact ⟨column, h, by simp, hpos⟩
    | @insert i slots hi ih =>
      obtain ⟨c, hc, hSmooth, hPositive⟩ := ih
      obtain ⟨s, hs, hNewPositive⟩ := exists_smooth_positive_tangent_column ν c i hc hPositive
      refine ⟨fun x => Function.update (c x) i (s x), ?_, ?_, hNewPositive⟩
      · intro j
        by_cases hij : j = i
        · subst j
          simpa using hs.continuous
        · simpa only [Function.update_of_ne hij] using hc j
      · intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · simpa using hs
        · have hij : j ≠ i := fun he => hi (he ▸ hj)
          simpa only [Function.update_of_ne hij] using hSmooth j hj
  obtain ⟨c, _, hc, hcpos⟩ := allSlots Finset.univ
  exact ⟨c, fun i => hc i (Finset.mem_univ i), hcpos⟩

end SmoothPoincare.QAF
