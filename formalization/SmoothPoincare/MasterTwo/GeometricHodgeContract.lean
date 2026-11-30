import SmoothPoincare.MasterTwo.GeometricMetricPairing
import SmoothPoincare.MasterTwo.GeometricWedgePairing

/-! # Geometric suppliers retaining the original metric, top form and pole

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
A specified unit top form determines the volume functional without a sign choice.
The pointwise compatibility at the original pole is retained explicitly.
-/

noncomputable section
open Bundle Module exteriorPower
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M]
  [ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]

open DifferentialGeometry.Geometry.Operator

/-- The actual cometric of the supplied Riemannian metric, on algebraic covectors. -/
def riemannianCometric (g : DifferentialGeometry.SmoothRiemannianMetric I M) (x : M) :
    LinearMap.BilinForm ℝ PoleCovector :=
  ((Module.Dual.eval ℝ PoleModel).comp (metricFlatMap g x).symm.toLinearMap).flip

/-- Flat/sharp identifies this pairing with the original metric in both slots. -/
theorem riemannianCometric_apply (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (x : M) (a b : PoleCovector) :
    riemannianCometric I g x a b = g.inner x (metricSharp g x a) (metricSharp g x b) :=
  (inner_metricSharp g x a (metricSharp g x b)).symm

theorem riemannianCometric_symmetric (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (x : M) (a b : PoleCovector) :
    riemannianCometric I g x a b = riemannianCometric I g x b a := by
  rw [riemannianCometric_apply, riemannianCometric_apply]
  exact g.symm x _ _

theorem riemannianCometric_positive (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (x : M) (a : PoleCovector) (ha : a ≠ 0) : 0 < riemannianCometric I g x a a := by
  rw [riemannianCometric_apply]
  apply g.pos
  exact (map_ne_zero_iff _ (metricFlatMap g x).symm.injective).mpr ha

theorem riemannianCometric_bijective (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (x : M) : Function.Bijective (riemannianCometric I g x) := by
  have hinj : Function.Injective (riemannianCometric I g x) := by
    apply LinearMap.ker_eq_bot.mp
    apply eq_bot_iff.mpr
    intro a ha
    change a = 0
    by_contra hne
    have hpos := riemannianCometric_positive I g x a hne
    have hz : riemannianCometric I g x a a = 0 :=
      DFunLike.congr_fun (LinearMap.mem_ker.mp ha) a
    exact (ne_of_gt hpos) hz
  exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (Subspace.dual_finrank_eq.symm)).mp hinj⟩

/-- The algebraic representative of the specified geometric top form. -/
def orientedTopTensor
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)) (x : M) :
    ⋀[ℝ]^(Module.finrank ℝ PoleCovector) PoleCovector :=
  (covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)).symm (ν x)

/-- Unit normalization for that very top form in the metric induced by g. -/
def IsRiemannianUnitTopForm (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)) : Prop :=
  ∀ x, (riemannianCometric I g x).exteriorPower (Module.finrank ℝ PoleCovector)
    (orientedTopTensor I ν x) (orientedTopTensor I ν x) = 1

theorem IsRiemannianUnitTopForm.topTensor_ne_zero
    {g : DifferentialGeometry.SmoothRiemannianMetric I M}
    {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    (hν : IsRiemannianUnitTopForm I g ν) (x : M) : orientedTopTensor I ν x ≠ 0 := by
  intro hz
  have h := hν x
  rw [hz, map_zero] at h
  simp at h

private def volumeFromTopTensor
    (θ : ⋀[ℝ]^(Module.finrank ℝ PoleCovector) PoleCovector) (hθ : θ ≠ 0) :
    (⋀[ℝ]^(Module.finrank ℝ PoleCovector) PoleCovector) ≃ₗ[ℝ] ℝ :=
  (LinearEquiv.ofBijective (LinearMap.toSpanSingleton ℝ _ θ) ⟨
    LinearMap.ker_eq_bot.mp (LinearMap.ker_toSpanSingleton ℝ hθ),
    (finrank_eq_one_iff_of_nonzero' θ hθ).mp (by rw [exteriorPower.finrank_eq]; simp)⟩).symm

private theorem volumeFromTopTensor_symm_one
    (θ : ⋀[ℝ]^(Module.finrank ℝ PoleCovector) PoleCovector) (hθ : θ ≠ 0) :
    (volumeFromTopTensor θ hθ).symm 1 = θ := by
  change (1 : ℝ) • θ = θ
  exact one_smul ℝ θ

/-- Construct the normalized scale from the same g and specified ν, without changing its sign. -/
def riemannianPoleScale (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (hν : IsRiemannianUnitTopForm I g ν) (x : M) : PoleFibreScale where
  dualMetric := riemannianCometric I g x
  symmetric := riemannianCometric_symmetric I g x
  positive := riemannianCometric_positive I g x
  nonsingular := riemannianCometric_bijective I g x
  volume := volumeFromTopTensor (orientedTopTensor I ν x) (hν.topTensor_ne_zero I x)
  volume_unit := by rw [volumeFromTopTensor_symm_one]; exact hν x

theorem riemannianPoleScale_dualMetric
    (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (hν : IsRiemannianUnitTopForm I g ν) (x : M) :
    (riemannianPoleScale I g ν hν x).dualMetric = riemannianCometric I g x := rfl

theorem riemannianPoleScale_unitVolume
    (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (hν : IsRiemannianUnitTopForm I g ν) (x : M) :
    covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)
      ((riemannianPoleScale I g ν hν x).volume.symm 1) = ν x := by
  change covariantExteriorBridge PoleModel _
    ((volumeFromTopTensor (orientedTopTensor I ν x) (hν.topTensor_ne_zero I x)).symm 1) = _
  rw [volumeFromTopTensor_symm_one]
  exact (covariantExteriorBridge PoleModel _).apply_symm_apply _

/-- Metric and the oriented unit top tensor determine the entire original scale. -/
theorem PoleFibreScale.ext_metric_unitVolume {s t : PoleFibreScale}
    (hB : s.dualMetric = t.dualMetric)
    (hν : s.volume.symm 1 = t.volume.symm 1) : s = t := by
  have hinv : s.volume.symm = t.volume.symm := by
    apply LinearEquiv.ext
    intro a
    calc
      s.volume.symm a = s.volume.symm (a • (1 : ℝ)) := by rw [smul_eq_mul, mul_one]
      _ = a • s.volume.symm 1 := map_smul _ _ _
      _ = a • t.volume.symm 1 := congrArg (a • ·) hν
      _ = t.volume.symm (a • (1 : ℝ)) := (map_smul _ _ _).symm
      _ = t.volume.symm a := by rw [smul_eq_mul, mul_one]
  have hv : s.volume = t.volume := by
    exact congrArg LinearEquiv.symm hinv
  cases s
  cases t
  cases hB
  cases hv
  rfl

/-- Primitive compatibility identifies the constructed scale with the originally marked one. -/
theorem riemannianPoleScale_at_pole
    (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (hν : IsRiemannianUnitTopForm I g ν) (p : M) (originalScale : PoleFibreScale)
    (hmetric : ∀ a b, originalScale.dualMetric a b =
      g.inner p (metricSharp g p a) (metricSharp g p b))
    (hvolume : covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)
      (originalScale.volume.symm 1) = ν p) :
    riemannianPoleScale I g ν hν p = originalScale := by
  apply PoleFibreScale.ext_metric_unitVolume
  · apply LinearMap.BilinForm.ext
    intro a b
    exact (riemannianCometric_apply I g p a b).trans (hmetric a b).symm
  · apply (covariantExteriorBridge PoleModel _).injective
    exact (riemannianPoleScale_unitVolume I g ν hν p).trans hvolume.symm

/-- A witness necessarily uses a unit top form for the same geometric metric. -/
theorem RiemannianHodgeContract.isUnitTopForm
    {g : DifferentialGeometry.SmoothRiemannianMetric I M}
    {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {p : M} {originalScale : PoleFibreScale}
    (d : RiemannianHodgeContract I g ν p originalScale) : IsRiemannianUnitTopForm I g ν := by
  intro x
  have hB : riemannianCometric I g x = (d.scale x).dualMetric := by
    ext a b
    exact (riemannianCometric_apply I g x a b).trans (d.dualMetric_eq x a b).symm
  have htop : orientedTopTensor I ν x = (d.scale x).volume.symm 1 := by
    apply (covariantExteriorBridge PoleModel _).injective
    exact ((covariantExteriorBridge PoleModel _).apply_symm_apply _).trans
      (d.unitVolume_eq x).symm
  rw [hB, htop]
  exact (d.scale x).volume_unit

/-- The geometric input determines the field of scales; the witness carries no further choice. -/
theorem RiemannianHodgeContract.scale_unique
    {g : DifferentialGeometry.SmoothRiemannianMetric I M}
    {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {p : M} {originalScale : PoleFibreScale}
    (d e : RiemannianHodgeContract I g ν p originalScale) : d.scale = e.scale := by
  funext x
  apply PoleFibreScale.ext_metric_unitVolume
  · apply LinearMap.BilinForm.ext
    intro a b
    exact (d.dualMetric_eq x a b).trans (e.dualMetric_eq x a b).symm
  · apply (covariantExteriorBridge PoleModel _).injective
    exact (d.unitVolume_eq x).trans (e.unitVolume_eq x).symm

/-- In particular the smooth operator is independent of the contract witness. -/
theorem RiemannianHodgeContract.star_unique
    {g : DifferentialGeometry.SmoothRiemannianMetric I M}
    {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {p : M} {originalScale : PoleFibreScale}
    (d e : RiemannianHodgeContract I g ν p originalScale) : d.star I = e.star I := by
  apply LinearMap.ext
  intro α
  apply ContMDiffSection.ext
  intro x
  change (d.scale x).formStar (α x) = (e.scale x).formStar (α x)
  rw [d.scale_unique I e]

/-- Both primitive chart pairings are supplied by the actual metric and specified top form. -/
theorem smoothHodgePairings_of_metric_volume
    (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (scale : M → PoleFibreScale)
    (hmetric : ∀ x a b, (scale x).dualMetric a b =
      g.inner x (metricSharp g x a) (metricSharp g x b))
    (hvolume : ∀ x, covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)
      ((scale x).volume.symm 1) = ν x) : SmoothHodgePairings I scale where
  metric := contMDiffAt_localFormMetric I g scale hmetric
  wedge := contMDiffAt_localFormWedge I ν scale hvolume

/-- A contract constructed from the original geometric input and primitive compatibility.
There is no primitive-pairing-smoothness or smooth-star hypothesis. -/
def riemannianHodgeContract
    (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (hν : IsRiemannianUnitTopForm I g ν) (p : M) (originalScale : PoleFibreScale)
    (hmetric : ∀ a b, originalScale.dualMetric a b =
      g.inner p (metricSharp g p a) (metricSharp g p b))
    (hvolume : covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)
      (originalScale.volume.symm 1) = ν p) :
    RiemannianHodgeContract I g ν p originalScale where
  scale := riemannianPoleScale I g ν hν
  dualMetric_eq := riemannianCometric_apply I g
  unitVolume_eq := riemannianPoleScale_unitVolume I g ν hν
  at_pole := riemannianPoleScale_at_pole I g ν hν p originalScale hmetric hvolume
  smoothPairings := smoothHodgePairings_of_metric_volume I g ν
    (riemannianPoleScale I g ν hν) (riemannianCometric_apply I g)
    (riemannianPoleScale_unitVolume I g ν hν)

/-- Contract existence is exactly unit normalization and compatibility with the original pole
scale. All required geometric pairing regularity follows, rather than being assumed. -/
theorem nonempty_riemannianHodgeContract_iff
    (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (p : M) (originalScale : PoleFibreScale) :
    Nonempty (RiemannianHodgeContract I g ν p originalScale) ↔
      IsRiemannianUnitTopForm I g ν ∧
      (∀ a b, originalScale.dualMetric a b =
        g.inner p (metricSharp g p a) (metricSharp g p b)) ∧
      covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)
        (originalScale.volume.symm 1) = ν p := by
  constructor
  · rintro ⟨d⟩
    refine ⟨d.isUnitTopForm I, ?_, ?_⟩
    · intro a b
      rw [← d.at_pole]
      exact d.dualMetric_eq p a b
    · rw [← d.at_pole]
      exact d.unitVolume_eq p
  · rintro ⟨hν, hmetric, hvolume⟩
    exact ⟨riemannianHodgeContract I g ν hν p originalScale hmetric hvolume⟩

end SmoothPoincare.MasterTwo
