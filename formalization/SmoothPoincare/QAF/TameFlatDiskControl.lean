import SmoothPoincare.QAF.TameWallPlanes
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.MeasureTheory.Measure.Dirac.Basic

/-! # Flat disk mass and the relative wall atom

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
The controls use the normalization of TAM E13 and E30 on the closed wall.
-/

noncomputable section

open ContinuousAlternatingMap Filter MeasureTheory Metric Set SmoothPoincare.MasterTwo
open scoped Topology

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "Plane" => EuclideanSpace ℝ (Fin 2)
local notation "Alt" k => V [⋀^Fin k]→L[ℝ] ℝ

/-- Area on the Euclidean complex-line disk, with total area normalized to one. -/
def tameFlatDiskMass (R : ℝ) : Measure Plane :=
  ENNReal.ofReal ((Real.pi * R ^ 2)⁻¹) • volume.restrict (closedBall 0 R)

private theorem tameFlatDisk_scaledArea {R s : ℝ} (hR : 0 < R) (hs : 0 ≤ s) (y : Plane) :
    ENNReal.ofReal ((Real.pi * R ^ 2)⁻¹) * volume (closedBall y s) =
      ENNReal.ofReal ((s / R) ^ 2) := by
  rw [EuclideanSpace.volume_closedBall_fin_two, ← ENNReal.ofReal_pow hs,
    ← ENNReal.ofReal_mul (sq_nonneg s), ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  field_simp [ne_of_gt hR, ne_of_gt Real.pi_pos]

/-- A moving-centre ball has the flat quadratic mass bound, including when it
meets the wall of the support disk. -/
theorem tameFlatDiskMass_closedBall_le {R s : ℝ} (hR : 0 < R) (hs : 0 ≤ s) (y : Plane) :
    tameFlatDiskMass R (closedBall y s) ≤ ENNReal.ofReal ((s / R) ^ 2) := by
  rw [tameFlatDiskMass, Measure.smul_apply, smul_eq_mul,
    Measure.restrict_apply measurableSet_closedBall, ← tameFlatDisk_scaledArea hR hs y]
  exact mul_le_mul' le_rfl (measure_mono inter_subset_left)

/-- When the moving-centre ball lies in the support disk the quadratic bound
is attained exactly. -/
theorem tameFlatDiskMass_closedBall_eq_of_subset
    {R s : ℝ} (hR : 0 < R) (hs : 0 ≤ s) (y : Plane)
    (hsub : closedBall y s ⊆ closedBall (0 : Plane) R) :
    tameFlatDiskMass R (closedBall y s) = ENNReal.ofReal ((s / R) ^ 2) := by
  rw [tameFlatDiskMass, Measure.smul_apply, smul_eq_mul,
    Measure.restrict_apply measurableSet_closedBall, inter_eq_left.mpr hsub,
    tameFlatDisk_scaledArea hR hs y]

theorem tameFlatDiskMass_centered {R s : ℝ} (hR : 0 < R) (hs : 0 ≤ s) (hsR : s ≤ R) :
    tameFlatDiskMass R (closedBall 0 s) = ENNReal.ofReal ((s / R) ^ 2) :=
  tameFlatDiskMass_closedBall_eq_of_subset hR hs 0 (closedBall_subset_closedBall hsR)

theorem tameFlatDiskMass_isProbability {R : ℝ} (hR : 0 < R) :
    IsProbabilityMeasure (tameFlatDiskMass R) := by
  constructor
  rw [tameFlatDiskMass, Measure.smul_apply, smul_eq_mul, Measure.restrict_apply_univ,
    tameFlatDisk_scaledArea hR hR.le (0 : Plane)]
  simp [ne_of_gt hR]

/-- The radial pushforward has the same mass on closed inner intervals. -/
theorem tameFlatDiskMass_radial_Icc {R s : ℝ} (hR : 0 < R) (hs : 0 ≤ s) (hsR : s ≤ R) :
    (tameFlatDiskMass R).map (fun x => ‖x‖) (Icc 0 s) = ENNReal.ofReal ((s / R) ^ 2) := by
  rw [Measure.map_apply continuous_norm.measurable measurableSet_Icc]
  have hpre : (fun x : Plane => ‖x‖) ⁻¹' Icc 0 s = closedBall 0 s := by
    ext x
    simp [norm_nonneg]
  rw [hpre, tameFlatDiskMass_centered hR hs hsR]

/-- The same bound after a plane is embedded with a nonexpanding projection
back to the plane. The ball centre can lie off the embedded disk. -/
theorem tameFlatDiskMass_map_closedBall_le {W : Type*} [PseudoMetricSpace W]
    [MeasurableSpace W] [BorelSpace W]
    {R s : ℝ} (hR : 0 < R) (hs : 0 ≤ s) (e : Plane → W) (p : W → Plane)
    (he : Measurable e) (hp : LipschitzWith 1 p) (hpe : Function.LeftInverse p e) (y : W) :
    (tameFlatDiskMass R).map e (closedBall y s) ≤ ENNReal.ofReal ((s / R) ^ 2) := by
  rw [Measure.map_apply he measurableSet_closedBall]
  refine (measure_mono (s := e ⁻¹' closedBall y s) (t := closedBall (p y) s) ?_).trans
    (tameFlatDiskMass_closedBall_le hR hs (p y))
  intro x hx
  have hp' := hp.dist_le_mul (e x) y
  rw [hpe x, NNReal.coe_one, one_mul] at hp'
  exact mem_closedBall.mpr (hp'.trans (mem_closedBall.mp hx))

/-- Centred radial mass after isometric embedding into an ambient chart. -/
theorem tameFlatDiskMass_map_closedBall_centered {W : Type*} [PseudoMetricSpace W]
    [MeasurableSpace W] [BorelSpace W] {R s : ℝ}
    (hR : 0 < R) (hs : 0 ≤ s) (hsR : s ≤ R) (e : Plane → W) (he : Isometry e) :
    (tameFlatDiskMass R).map e (closedBall (e 0) s) = ENNReal.ofReal ((s / R) ^ 2) := by
  rw [Measure.map_apply he.continuous.measurable measurableSet_closedBall]
  have hpre : e ⁻¹' closedBall (e 0) s = closedBall (0 : Plane) s := by
    ext x
    simp only [mem_preimage, mem_closedBall, he.dist_eq]
  rw [hpre, tameFlatDiskMass_centered hR hs hsR]

/-- Normalized area on an isometrically embedded linear disk in the pole
chart, evaluated on balls whose centres can be anywhere in the chart. -/
theorem tameFlatDiskMass_linearIsometry_closedBall_le {R s : ℝ}
    (hR : 0 < R) (hs : 0 ≤ s) (e : Plane →ₗᵢ[ℝ] V) (y : V) :
    (tameFlatDiskMass R).map e (closedBall y s) ≤ ENNReal.ofReal ((s / R) ^ 2) := by
  let K := LinearMap.range e.toLinearMap
  let p : V → Plane := e.equivRange.symm ∘ K.orthogonalProjectionOnto
  have hp : LipschitzWith 1 p := by
    simpa [p] using (e.equivRange.symm.isometry.lipschitzWith.comp
      K.lipschitzWith_orthogonalProjectionOnto)
  refine tameFlatDiskMass_map_closedBall_le hR hs e p e.continuous.measurable hp ?_ y
  intro x
  change e.equivRange.symm (K.orthogonalProjectionOnto (↑(e.equivRange x) : V)) = x
  rw [K.orthogonalProjectionOnto_mem_subspace_eq_self, LinearIsometryEquiv.symm_apply_apply]

/-- The admissible wall atom has zero mass inside the wall and unit mass
on the full closed ball. -/
theorem tameWallPointMass_closedBall {g : TameWallGeometry} (p : TameWallLine g)
    (hp : p.point ∈ sphere 0 g.radius) (s : ℝ) :
    (TameWallTest.wallPointMass p hp).spatialMarginal (closedBall 0 s) =
      if g.radius ≤ s then 1 else 0 := by
  classical
  rw [TameWallTest.spatialMarginal_wallPointMass, Measure.dirac_apply' _ measurableSet_closedBall]
  change (if dist p.point 0 ≤ s then (1 : ENNReal) else 0) = if g.radius ≤ s then 1 else 0
  rw [mem_sphere.mp hp]

/-- The wall action of this admissible atom is positive whenever the
prescribed wall curvature tames the complex structure at its point. -/
theorem tameWallPointMass_wallAction_pos {g : TameWallGeometry} (p : TameWallLine g)
    (hp : p.point ∈ sphere 0 g.radius) (A : V → Alt 1)
    (hF : ∀ v ≠ 0, 0 < extDeriv A p.point ![v, g.J p.point v]) :
    0 < (TameWallTest.wallPointMass p hp).wallAction A := by
  rw [TameWallTest.wallAction, TameWallTest.evaluate_wallPointMass]
  obtain ⟨q, rfl⟩ := g.exists_markPlane p
  rw [TameWallGeometry.normalizedEvaluation_markPlane]
  exact div_pos (hF _ q.vector_ne_zero) (g.reference_pos _ q.point_mem _ q.vector_ne_zero)

end SmoothPoincare.QAF
