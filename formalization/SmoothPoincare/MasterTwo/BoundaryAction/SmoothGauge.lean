import SmoothPoincare.MasterTwo.BoundaryAction.Basic
import DifferentialGeometry.Analysis.Integration.RadialIntegral.Parametric
import DifferentialGeometry.Bundle.PartialMfderiv.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-! # The smooth finite-time primitive

M2F-06-E01, 30 November 2026. The triangular time weight uses the physical flow.
-/

noncomputable section

open DifferentialGeometry Filter MeasureTheory Set Bundle
open scoped ContDiff Manifold Topology Bundle

namespace SmoothPoincare.MasterTwo.BoundaryAction

variable {H : Type*} [TopologicalSpace H]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H] (D : PhysicalBoundary H)

/-- A one-form and its field are evaluated in the same local tangent frame. -/
theorem observable_contMDiff : ContMDiff (𝓡 3) 𝓘(ℝ, ℝ) ∞ (observable D) := by
  intro x₀
  let E := EuclideanSpace ℝ (Fin 3)
  let e := trivializationAt E (TangentSpace (𝓡 3) : H → Type _) x₀
  let a := trivializationAt (E [⋀^Fin 1]→L[ℝ] ℝ)
    (Bundle.continuousAlternatingMap ℝ (Fin 1) E (TangentSpace (𝓡 3)) ℝ (Bundle.Trivial H ℝ)) x₀
  have ha : ContMDiffAt (𝓡 3) 𝓘(ℝ, E [⋀^Fin 1]→L[ℝ] ℝ) ∞
      (fun x => (a ⟨x, D.primitive x⟩).2) x₀ :=
    (a.contMDiffAt_section_iff (mem_baseSet_trivializationAt _ _ _)).mp (D.primitive.contMDiff x₀)
  have hv : ContMDiffAt (𝓡 3) 𝓘(ℝ, E) ∞ (fun x => (e ⟨x, D.field x⟩).2) x₀ :=
    (e.contMDiffAt_section_iff (by simp [e])).mp (D.field.contMDiff x₀)
  let L := (ContinuousAlternatingMap.ofSubsingletonLIE
    (𝕜 := ℝ) (E := E) (F := ℝ) (0 : Fin 1)).symm.toContinuousLinearEquiv.toContinuousLinearMap
  have hev := ((L.contDiff.contMDiff.contMDiffAt.comp x₀ ha).clm_apply hv)
  refine hev.congr_of_eventuallyEq ?_
  filter_upwards [e.open_baseSet.mem_nhds (by simp [e] : x₀ ∈ e.baseSet)] with x hx
  change D.primitive x (fun _ => D.field x) =
    (a ⟨x, D.primitive x⟩).2 (fun _ => (e ⟨x, D.field x⟩).2)
  dsimp only [a]
  rw [continuousAlternatingMap_trivializationAt_apply]
  change D.primitive x (fun _ => D.field x) =
    D.primitive x (fun _ => e.symmL ℝ x ((e ⟨x, D.field x⟩).2))
  simp only [e.symmL_apply hx, e.symm_apply_apply_mk hx]

theorem generator_continuous (f : C^∞⟮𝓡 3, H; ℝ⟯) : Continuous (generator D f) :=
  (mvfderiv_apply_contMDiff (𝓡 3) f f.contMDiff D.field).continuous

private theorem weightedGauge_contMDiff {g : H → ℝ}
    (hg : ContMDiff (𝓡 3) 𝓘(ℝ, ℝ) ∞ g) (T : ℝ) (hT : 0 < T) :
    ContMDiff (𝓡 3) 𝓘(ℝ, ℝ) ∞ (weightedGauge D.flow g T) := by
  let F : H → ℝ → ℝ := fun x r => (T-r) * g (D.flow r x)
  have hf : ContMDiff ((𝓡 3).prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, ℝ) ∞ (Function.uncurry F) :=
    (contMDiff_const.sub contMDiff_snd).smul
      (hg.comp (D.smooth_flow.comp (contMDiff_snd.prodMk contMDiff_fst)))
  have hr := DifferentialGeometry.Integral.contMDiffOn_radialIntegral_joint
    (⊤ : ℕ∞) 0 (S := Set.univ) (U := Set.univ) isOpen_univ isOpen_univ
    (starConvex_univ _) (f := F) hf.contMDiffOn
  rw [Set.univ_prod_univ, contMDiffOn_univ] at hr
  have hslice := hr.comp (contMDiff_id.prodMk (contMDiff_const (c := T)))
  apply hslice.congr
  intro x
  change (∫ t in 0..T, F x t) / T = ∫ s in (0 : ℝ)..1, s ^ 0 • F x (s • T)
  simp only [pow_zero, smul_eq_mul, intervalIntegral.integral_comp_mul_right _ hT.ne', zero_mul,
    one_mul, div_eq_inv_mul]

/-- Translate both endpoints of an orbit integral before differentiating in the initial time. -/
private theorem hasDerivAt_weightedGauge_orbit {g : H → ℝ} (hg : Continuous g)
    (T : ℝ) (x : H) :
    HasDerivAt (fun s => weightedGauge D.flow g T (D.flow s x))
      ((segmentAction D.flow g T x - T * g x) / T) 0 := by
  let u : ℝ → ℝ := fun r => g (D.flow r x)
  let v : ℝ → ℝ := fun r => r * u r
  have hu : Continuous u := hg.comp (D.flow.continuous continuous_id continuous_const)
  have hv : Continuous v := continuous_id.mul hu
  let U : ℝ → ℝ := fun s => ∫ r in 0..s, u r
  let V : ℝ → ℝ := fun s => ∫ r in 0..s, v r
  have hU (s : ℝ) : HasDerivAt U (u s) s := intervalIntegral.integral_hasDerivAt_right
    (hu.intervalIntegrable 0 s) hu.stronglyMeasurable.stronglyMeasurableAtFilter hu.continuousAt
  have hV (s : ℝ) : HasDerivAt V (v s) s := intervalIntegral.integral_hasDerivAt_right
    (hv.intervalIntegrable 0 s) hv.stronglyMeasurable.stronglyMeasurableAtFilter hv.continuousAt
  have hshift (s : ℝ) :
      weightedGauge D.flow g T (D.flow s x) =
        ((T+s) * (U (T+s) - U s) - (V (T+s) - V s)) / T := by
    unfold weightedGauge
    apply congrArg (fun z : ℝ => z / T)
    calc
      (∫ r in 0..T, (T-r) * g (D.flow r (D.flow s x))) =
          ∫ r in 0..T, (fun y => (T+s) * u y - v y) (r+s) := by
        apply intervalIntegral.integral_congr
        intro t _
        dsimp [v, u]
        rw [D.flow.map_add]
        ring
      _ = ∫ r in s..(T+s), (T+s) * u r - v r := by
        simpa only [zero_add] using
          (intervalIntegral.integral_comp_add_right (a := 0) (b := T) (fun y => (T+s)*u y - v y) s)
      _ = (T+s) * (U (T+s) - U s) - (V (T+s) - V s) := by
        rw [intervalIntegral.integral_sub (f := fun r => (T+s) * u r) ((continuous_const.mul hu).intervalIntegrable _ _)
            (hv.intervalIntegrable _ _), intervalIntegral.integral_const_mul]
        simp only [U, V, intervalIntegral.integral_interval_sub_left
          (hu.intervalIntegrable 0 _) (hu.intervalIntegrable 0 _),
          intervalIntegral.integral_interval_sub_left (hv.intervalIntegrable 0 _) (hv.intervalIntegrable 0 _)]
  have ht : HasDerivAt (fun s : ℝ => T+s) 1 0 := by simpa using (hasDerivAt_id (0 : ℝ)).const_add T
  have hd := ((ht.mul (((hU (T+0)).comp 0 ht).sub (hU 0))).sub
    (((hV (T+0)).comp 0 ht).sub (hV 0))).div_const T
  rw [show (fun s => weightedGauge D.flow g T (D.flow s x)) =
      (fun s => ((T+s) * (U (T+s) - U s) - (V (T+s) - V s)) / T) from funext hshift]
  convert hd using 1
  · rfl
  · simp only [Pi.sub_apply, Function.comp_apply, add_zero, one_mul, mul_one, U,
      intervalIntegral.integral_same, sub_zero, v, zero_mul, u, D.flow.map_zero, id_eq, segmentAction]
    ring

theorem weightedGauge_spec (T : ℝ) (hT : 0 < T) :
    let f := weightedGauge D.flow (observable D) T
    ContMDiff (𝓡 3) 𝓘(ℝ, ℝ) ∞ f ∧
      ∀ x, observable D x + generator D f x = segmentAction D.flow (observable D) T x / T := by
  let f := weightedGauge D.flow (observable D) T
  have hg := observable_contMDiff D
  have hf := weightedGauge_contMDiff D hg T hT
  refine ⟨hf, ?_⟩
  intro x
  have h₁ := hasDerivAt_orbit D (⟨f, hf⟩ : C^∞⟮𝓡 3, H; ℝ⟯) x 0
  have h₂ := hasDerivAt_weightedGauge_orbit D hg.continuous T x
  have hid := h₁.unique h₂
  simp only [D.flow.map_zero] at hid
  change generator D f x = _ at hid
  change observable D x + generator D f x = _
  rw [hid]
  field_simp
  ring

end SmoothPoincare.MasterTwo.BoundaryAction
