import SmoothPoincare.QAF.TameFiniteVolume
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Integral.Bochner.Set
import SmoothPoincare.QAF.CartesianFluxDensity
import SmoothPoincare.QAF.RoundBallSlicing

/-! # Stokes on concentric Euclidean four-balls and shells

For Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
The standard oriented frame fixes the outward trace. Each signed deleted-slot
coefficient is integrated over the two graph hemispheres perpendicular to its
missing axis. The fundamental theorem on each chord yields ball Stokes.
A smooth cutoff equal to one near the closed shell allows singular primitives
at the origin in the shell theorem.
-/

open Metric MeasureTheory Filter Set ContinuousAlternatingMap DifferentialGeometry
open scoped Topology ContDiff
noncomputable section
namespace SmoothPoincare.QAF
local notation "E" => EuclideanSpace ℝ (Fin 4)

local notation "V" => EuclideanSpace ℝ (Fin 3)
local notation "e" => EuclideanSpace.basisFun (Fin 4) ℝ
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

private theorem smoothExtensionOnClosed {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {U K : Set E} (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    {f : E → F} (hf : ContDiffOn ℝ ∞ f U) :
    ∃ g : E → F, ContDiff ℝ ∞ g ∧ ∀ x ∈ K, g =ᶠ[𝓝 x] f := by
  obtain ⟨outer, hV, hKV, hVU⟩ := normal_exists_closure_subset hK hU hKU
  obtain ⟨W, hW, hKW, hWV⟩ := normal_exists_closure_subset hK hV hKV
  obtain ⟨χ, hχ, _, hsupp, hone⟩ :=
    exists_contDiff_support_eq_eq_one_iff (n := ⊤) hV isClosed_closure hWV
  refine ⟨fun y => χ y • f y, contDiff_iff_contDiffAt.mpr fun y => ?_, fun x hx => ?_⟩
  · by_cases hy : y ∈ U
    · exact hχ.contDiffAt.smul (hf.contDiffAt (hU.mem_nhds hy))
    have hy' : y ∉ closure outer := fun h => hy (hVU h)
    refine (contDiffAt_const (c := (0 : F))).congr_of_eventuallyEq ?_
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hy'] with z hz
    have hz' : z ∉ Function.support χ := by rw [hsupp]; exact fun h => hz (subset_closure h)
    simp [Function.notMem_support.mp hz']
  · filter_upwards [hW.mem_nhds (hKW hx)] with y hy
    simp [(hone y).mp (subset_closure hy)]

private theorem roundShell_integral_eq_ball_sub {r R : ℝ} (hrR : r < R)
    {f : E → ℝ} (hf : IntegrableOn f (ball 0 R)) :
    (∫ x in roundShell r R, f x) = (∫ x in ball 0 R, f x) - ∫ x in ball 0 r, f x := by
  rw [← setIntegral_sdiff measurableSet_ball hf (ball_subset_ball hrR.le)]
  apply setIntegral_congr_set
  have away : ∀ᵐ x : E ∂volume, x ∉ sphere (0 : E) r :=
    measure_eq_zero_iff_ae_notMem.mp (Measure.addHaar_sphere (volume : Measure E) (0 : E) r)
  filter_upwards [away] with x hx
  have hne : ‖x‖ ≠ r := by simpa [mem_sphere, dist_zero_right] using hx
  apply propext
  change (r < ‖x‖ ∧ ‖x‖ < R) ↔ x ∈ ball 0 R ∧ x ∉ ball 0 r
  simp only [mem_ball, dist_zero_right, not_lt]
  exact ⟨fun h => ⟨h.2,h.1.le⟩, fun h => ⟨lt_of_le_of_ne h.2 hne.symm,h.1⟩⟩

/-- The integral of a Cartesian three-form on the outward-oriented sphere.
For a deleted-slot coefficient, the upper and lower graph contributions have
opposite orientations. The projected equator is a null set. -/
def outwardRoundFlux (β : E → Alt 3) (R : ℝ) : ℝ :=
  ∑ i, ∫ y in ball (0 : V) R,
    cartesianFluxCoefficient β i (roundCoordInsert i (Real.sqrt (R ^ 2 - ‖y‖ ^ 2)) y) -
    cartesianFluxCoefficient β i (roundCoordInsert i (-Real.sqrt (R ^ 2 - ‖y‖ ^ 2)) y)

/-- Only the trace of the three-form on the test sphere enters its flux. -/
theorem outwardRoundFlux_congr {β γ : E → Alt 3} {R : ℝ}
    (he : EqOn β γ (sphere 0 R)) : outwardRoundFlux β R = outwardRoundFlux γ R := by
  apply Finset.sum_congr rfl
  intro i _
  apply setIntegral_congr_fun measurableSet_ball
  intro y hy
  have hy' : ‖y‖ < R := mem_ball_zero_iff.mp hy
  have hR := lt_of_le_of_lt (norm_nonneg y) hy'
  have hs := Real.sq_sqrt (sub_nonneg.mpr ((sq_lt_sq₀ (norm_nonneg y) hR.le).mpr hy').le)
  have hp (t : ℝ) (ht : t ^ 2 = R ^ 2 - ‖y‖ ^ 2) : roundCoordInsert i t y ∈ sphere 0 R := by
    rw [mem_sphere, dist_zero_right, ← sq_eq_sq₀ (norm_nonneg _) hR.le,
      roundCoordInsert_norm_sq, ht]
    ring
  simp only [cartesianFluxCoefficient]
  rw [he (hp _ hs), he (hp _ (by simpa only [neg_sq] using hs))]

private theorem smoothBallStokes {β : E → Alt 3} (hβ : ContDiff ℝ ∞ β) (R : ℝ) :
    (∫ x in ball 0 R, extDeriv β x e) = outwardRoundFlux β R := by
  have hc (i : Fin 4) : ContDiff ℝ 1 (cartesianFluxCoefficient β i) :=
    contDiff_const.mul ((ContinuousAlternatingMap.apply ℝ E ℝ (i.removeNth e)).contDiff.comp
      (hβ.of_le (by simp)))
  have hint (i : Fin 4) : IntegrableOn (fun x => fderiv ℝ (cartesianFluxCoefficient β i) x (e i))
      (ball 0 R) :=
    ((((hc i).continuous_fderiv one_ne_zero).clm_apply continuous_const).continuousOn.integrableOn_compact
      (isCompact_closedBall 0 R)).mono_set ball_subset_closedBall
  simp_rw [extDeriv_apply_eq_sum_fderiv_cartesianFluxCoefficient (hβ.differentiable (by simp) _)]
  rw [integral_finsetSum _ (fun i _ => hint i)]
  apply Finset.sum_congr rfl
  intro i _
  simpa only [EuclideanSpace.basisFun_apply] using
    integral_ball_fderiv_coord i _ (hc i) R

/-- Ball Stokes needs smoothness only on a neighborhood of the closed ball. -/
theorem integral_ball_extDeriv_eq_outwardRoundFlux {U : Set E} {β : E → Alt 3} {R : ℝ}
    (hU : IsOpen U) (hKU : closedBall (0 : E) R ⊆ U) (hβ : ContDiffOn ℝ ∞ β U) :
    (∫ x in ball 0 R, extDeriv β x e) = outwardRoundFlux β R := by
  obtain ⟨g, hg, he⟩ := smoothExtensionOnClosed hU isClosed_closedBall hKU hβ
  trans ∫ x in ball (0 : E) R, extDeriv g x e
  · apply setIntegral_congr_fun measurableSet_ball
    intro x hx
    change extDeriv β x e = extDeriv g x e
    rw [(he x (ball_subset_closedBall hx)).extDeriv_eq]
  rw [smoothBallStokes hg]
  exact outwardRoundFlux_congr fun x hx => (he x (sphere_subset_closedBall hx)).eq_of_nhds

/-- Shell Stokes with the positively oriented outer trace minus the outward
trace of the inner sphere. The open set can omit the puncture. -/
theorem integral_roundShell_extDeriv_eq_outwardFlux_sub {U : Set E} {β : E → Alt 3} {r R : ℝ}
    (hU : IsOpen U) (_hr : 0 < r) (hrR : r < R)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hβ : ContDiffOn ℝ ∞ β U) :
    (∫ x in roundShell r R, extDeriv β x e) = outwardRoundFlux β R - outwardRoundFlux β r := by
  have hK : IsClosed {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} :=
    (isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const)
  obtain ⟨g, hg, he⟩ := smoothExtensionOnClosed hU hK hKU hβ
  have hd : Continuous (fun x => extDeriv g x e) :=
    (ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp
      (continuousOn_univ.mp
        (DifferentialForm.contDiffOn_extDeriv_infty g hg.contDiffOn isOpen_univ).continuousOn)
  have htrace (s : ℝ) (hrs : r ≤ s) (hsR : s ≤ R) : outwardRoundFlux g s = outwardRoundFlux β s := by
    apply outwardRoundFlux_congr
    intro x hx
    have hnorm : ‖x‖ = s := by simpa only [mem_sphere, dist_zero_right] using hx
    exact (he x ⟨hnorm ▸ hrs, hnorm ▸ hsR⟩).eq_of_nhds
  trans ∫ x in roundShell r R, extDeriv g x e
  · apply setIntegral_congr_fun ((isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)).measurableSet
    intro x hx
    change extDeriv β x e = extDeriv g x e
    rw [(he x ⟨hx.1.le, hx.2.le⟩).extDeriv_eq]
  rw [roundShell_integral_eq_ball_sub hrR
    ((hd.continuousOn.integrableOn_compact (isCompact_closedBall 0 R)).mono_set ball_subset_closedBall),
    smoothBallStokes hg, smoothBallStokes hg, htrace R hrR.le le_rfl, htrace r le_rfl hrR.le]

/-- The differential of a real function viewed as the exact change of primitive. -/
def cartesianGaugeDifferential (f : E → ℝ) : E → Alt 1 :=
  extDeriv (fun x => ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) (f x))

/-- A real gauge defined near a single sphere preserves its outward helicity.
The primitive and the gauge may both be singular inside that sphere. -/
theorem outwardRoundFlux_cartesianHelicityForm_sub_gauge {U : Set E}
    {a : E → Alt 1} {f : E → ℝ} {r : ℝ} (hU : IsOpen U) (hs : sphere (0 : E) r ⊆ U)
    (ha : ContDiffOn ℝ ∞ a U) (hf : ContDiffOn ℝ ∞ f U) :
    outwardRoundFlux (cartesianHelicityForm (a - cartesianGaugeDifferential f)) r =
      outwardRoundFlux (cartesianHelicityForm a) r := by
  let L := ContinuousAlternatingMap.constOfIsEmptyLIE ℝ E ℝ (Fin 0)
  obtain ⟨g, hg, hga⟩ := smoothExtensionOnClosed hU isClosed_sphere hs ha
  obtain ⟨q, hq, hqf⟩ := smoothExtensionOnClosed hU isClosed_sphere hs hf
  have hq₀ : ContDiff ℝ ∞ (fun y => L (q y)) := L.toContinuousLinearEquiv.contDiff.comp hq
  have hdq : ContDiff ℝ ∞ (cartesianGaugeDifferential q) :=
    contDiffOn_univ.mp (DifferentialForm.contDiffOn_extDeriv_infty _ hq₀.contDiffOn isOpen_univ)
  have hneg : ContDiff ℝ ∞ ((-1 : ℝ) • cartesianGaugeDifferential q) := by
    exact hdq.const_smul (-1 : ℝ)
  have hsub : ContDiff ℝ ∞ (g - cartesianGaugeDifferential q) := hg.sub hdq
  have hddq (x : E) : extDeriv (cartesianGaugeDifferential q) x = 0 :=
    extDeriv_extDeriv_apply hq₀.contDiffAt (by simp)
  have hsame (x : E) : extDeriv (g - cartesianGaugeDifferential q) x = extDeriv g x := by
    rw [sub_eq_add_neg, ← neg_one_smul ℝ (cartesianGaugeDifferential q),
      extDeriv_add (hg.differentiable (by simp) x) (hneg.differentiable (by simp) x),
      extDeriv_smul, hddq,
      smul_zero, add_zero]
  have hgauge (x : E) (hx : x ∈ sphere 0 r) :
      g - cartesianGaugeDifferential q =ᶠ[𝓝 x] a - cartesianGaugeDifferential f := by
    have hz : (fun y => L (q y)) =ᶠ[𝓝 x] fun y => L (f y) := (hqf x hx).fun_comp L
    exact (hga x hx).sub hz.extDeriv
  have trace {u v : E → Alt 1} (hh : ∀ x ∈ sphere 0 r, u =ᶠ[𝓝 x] v) :
      outwardRoundFlux (cartesianHelicityForm u) r = outwardRoundFlux (cartesianHelicityForm v) r := by
    apply outwardRoundFlux_congr
    intro x hx
    simp only [cartesianHelicityForm, (hh x hx).eq_of_nhds, (hh x hx).extDeriv_eq]
  rw [← trace hgauge, ← trace hga, ← smoothBallStokes
    (contDiffOn_univ.mp (cartesianHelicityForm_contDiffOn isOpen_univ hsub.contDiffOn)),
    ← smoothBallStokes (contDiffOn_univ.mp (cartesianHelicityForm_contDiffOn isOpen_univ hg.contDiffOn))]
  apply setIntegral_congr_fun measurableSet_ball
  intro x _
  simp only [extDeriv_cartesianHelicityForm isOpen_univ hsub.contDiffOn (Set.mem_univ x),
    extDeriv_cartesianHelicityForm isOpen_univ hg.contDiffOn (Set.mem_univ x), hsame]

end SmoothPoincare.QAF
