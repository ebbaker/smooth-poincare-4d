import SmoothPoincare.QAF.TameHermitianDensity
import SmoothPoincare.QAF.RoundRelativeRepair
import Mathlib.MeasureTheory.Function.L2Space

/-! # Square integrability at a finite-volume tame puncture

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The measure is the Hermitian volume on the original punctured ball. All
radii refer to a single curvature and the structure that it strictly tames.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory Set
open SmoothPoincare.MasterTwo
open scoped ContDiff

namespace SmoothPoincare.QAF

local notation "E" => PoleModel
local notation "e" => weightedCartesianTangentBasis
local notation "OneForm" => E [⋀^Fin 1]→L[ℝ] ℝ

/-- Restrict Cartesian volume to the punctured ball and use the Gram density of
the given Hermitian metric. Values assigned at the puncture have no effect. -/
def tamePuncturedVolume (J : E → E →L[ℝ] E) (R : ℝ) : Measure E :=
  (volume.restrict (roundShell 0 R)).withDensity
    fun x => ENNReal.ofReal (tameMetricVolumeDensity (J x) e)

/-- Continuity uses the fixed Cartesian Gram matrix of the averaged metric. -/
theorem continuous_tameMetricVolumeDensity :
    Continuous (fun j : E →L[ℝ] E => tameMetricVolumeDensity j e) := by
  unfold tameMetricVolumeDensity
  apply Real.continuous_sqrt.comp
  apply Continuous.matrix_det
  apply continuous_matrix
  intro i k
  simp only [Matrix.of_apply, tameMetric_eq]
  fun_prop

private theorem continuous_antiSquare :
    Continuous (fun t : (E →L[ℝ] E) × PoleTwoForm =>
      let B := tameAntiInvariantPart t.1 t.2
      (B ∧[ℝ] B) e) := by
  have hp : Continuous (fun t : (E →L[ℝ] E) × PoleTwoForm =>
      (compContinuousLinearMapCLM t.1 : PoleTwoForm →L[ℝ] PoleTwoForm) t.2) :=
    (continuous_compContinuousLinearMapCLM.comp continuous_fst).clm_apply continuous_snd
  have hB : Continuous (fun t : (E →L[ℝ] E) × PoleTwoForm =>
      tameAntiInvariantPart t.1 t.2) := by
    exact (continuous_const (y := (1 / 2 : ℝ))).smul (continuous_snd.sub hp)
  simp only [← wedge_productL_apply]
  fun_prop

/-- On the actual punctured ball, finite unhalved square volume implies
square integrability of the anti-invariant part in the averaged metric.
The scalar in L² is its pointwise Hilbert norm. -/
theorem tameAntiInvariant_memLp_two_of_finiteVolume
    {J : E → E →L[ℝ] E} {a : E → OneForm} {U : Set E} {R : ℝ}
    (hU : IsOpen U) (ha : ContDiffOn ℝ ∞ a U)
    (hdom : roundShell 0 R ⊆ U) (hj : ContinuousOn J (roundShell 0 R))
    (hcomplex : ∀ x ∈ roundShell 0 R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ roundShell 0 R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < extDeriv a x ![v, J x v])
    (hfinite : cartesianCurvatureSquareMeasure a (roundShell 0 R) < ⊤) :
    MemLp (fun x => Real.sqrt (tameAntiInvariantNormSq (J x) (extDeriv a x))) 2
      (tamePuncturedVolume J R) := by
  let S := roundShell 0 R
  let μ := volume.restrict S
  let ρ (x : E) := tameMetricVolumeDensity (J x) e
  let n (x : E) := tameAntiInvariantNormSq (J x) (extDeriv a x)
  have hS : MeasurableSet S := ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)).measurableSet
  have hv : ∀ x ∈ S, 0 < ρ x := fun x hx =>
    tameMetricVolumeDensity_cart_pos _ (hcomplex x hx) (hpos x hx)
  have hρ : ContinuousOn ρ S := continuous_tameMetricVolumeDensity.comp_continuousOn hj
  have hF := (DifferentialForm.contDiffOn_extDeriv_infty a ha hU).continuousOn.mono hdom
  have hn : ContinuousOn n S :=
    (continuous_antiSquare.comp_continuousOn (hj.prodMk hF)).div hρ (fun x hx => (hv x hx).ne')
  have bounds (x : E) (hx : x ∈ S) : 0 ≤ n x ∧ ρ x * n x ≤ cartesianCurvatureSquareDensity a x := by
    obtain ⟨b, h1, h3, hdet⟩ := hpos x hx
    have hp := tameAntiInvariantPart_wedge_square_nonneg _ (extDeriv a x) b
      (hcomplex x hx) h1 h3 e hdet
    have hle := (tame_wedge_square_pos_and_antiInvariant_bound _ (extDeriv a x) b
      (hcomplex x hx) h1 h3 (htame x hx) e hdet).2
    refine ⟨div_nonneg hp (hv x hx).le, ?_⟩
    rw [mul_comm, show n x * ρ x = _ from
      tameAntiInvariantNormSq_mul_volume _ _ (hcomplex x hx) (hpos x hx)]
    exact hle
  have hm : AEStronglyMeasurable (fun x => Real.sqrt (n x)) μ :=
    (Real.continuous_sqrt.comp_continuousOn hn).aestronglyMeasurable hS
  let f := fun x => Real.sqrt (n x)
  have hac : tamePuncturedVolume J R ≪ μ := withDensity_absolutelyContinuous ..
  have hm' : AEStronglyMeasurable f (tamePuncturedVolume J R) := .mono_ac hac hm
  refine (memLp_two_iff_integrable_sq hm').mpr ⟨hm'.pow 2, ?_⟩
  rw [hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall (fun x => sq_nonneg (f x)))]
  change (∫⁻ x, ENNReal.ofReal (f x ^ 2) ∂μ.withDensity (fun x => ENNReal.ofReal (ρ x))) < ⊤
  have hsq : AEMeasurable (fun x => ENNReal.ofReal (f x ^ 2)) μ :=
    (hm.pow 2).aemeasurable.ennreal_ofReal
  rw [lintegral_withDensity_eq_lintegral_mul₀
    ((hρ.aemeasurable hS).ennreal_ofReal) hsq]
  rw [cartesianCurvatureSquareMeasure, withDensity_apply _ hS] at hfinite
  apply lt_of_le_of_lt _ hfinite
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx
  change ENNReal.ofReal (ρ x) * ENNReal.ofReal ((Real.sqrt (n x)) ^ 2) ≤ _
  rw [Real.sq_sqrt (bounds x hx).1, ← ENNReal.ofReal_mul (hv x hx).le]
  exact ENNReal.ofReal_le_ofReal (bounds x hx).2

/-- A common lower bound on arbitrarily small sphere traces gives the same
L² conclusion even when the scalar gauge and its neighborhood vary with the
test sphere. The primitive used by the conclusion is the original one. -/
theorem tameAntiInvariant_memLp_two_of_sparse_gauged_flux
    {J : E → E →L[ℝ] E} {a : E → OneForm} {U : Set E} {R : ℝ}
    (hU : IsOpen U) (hR : 0 < R) (hdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (ha : ContDiffOn ℝ ∞ a U) (hj : ContinuousOn J (roundShell 0 R))
    (hcomplex : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → ∀ v, J x (J x v) = -v)
    (hpos : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → HasPositivePairedBasis (J x))
    (htame : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → ∀ v ≠ 0, 0 < extDeriv a x ![v, J x v])
    (hlower : ∃ L : ℝ, ∀ r, 0 < r → r < R → ∃ s, 0 < s ∧ s ≤ r ∧
      ∃ (V : Set E) (f : E → ℝ), IsOpen V ∧ Metric.sphere 0 s ⊆ V ∧ V ⊆ U ∧
        ContDiffOn ℝ ∞ f V ∧
        L ≤ outwardRoundFlux (cartesianHelicityForm (a - cartesianGaugeDifferential f)) s) :
    MemLp (fun x => Real.sqrt (tameAntiInvariantNormSq (J x) (extDeriv a x))) 2
      (tamePuncturedVolume J R) := by
  apply tameAntiInvariant_memLp_two_of_finiteVolume hU ha (fun x hx => hdom ⟨hx.1,hx.2.le⟩)
    hj (fun x hx => hcomplex x hx.1 hx.2.le) (fun x hx => hpos x hx.1 hx.2.le)
    (fun x hx => htame x hx.1 hx.2.le)
  apply (finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound hU hR hdom ha ?_).mpr
  · obtain ⟨L, hL⟩ := hlower
    refine ⟨L, fun r hr hrR => ?_⟩
    obtain ⟨s, hs, hsr, V, f, hV, hS, hVU, hf, h⟩ := hL r hr hrR
    rw [outwardRoundFlux_cartesianHelicityForm_sub_gauge hV hS (ha.mono hVU) hf] at h
    exact ⟨s, hs, hsr, h⟩
  · intro x hx hxR
    obtain ⟨b,h1,h3,hd⟩ := hpos x hx hxR
    exact (tame_wedge_square_pos_and_antiInvariant_bound _ _ b (hcomplex x hx hxR)
      h1 h3 (htame x hx hxR) e hd).1.le

end SmoothPoincare.QAF
