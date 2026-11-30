import SmoothPoincare.MasterTwo.GeometricHodgeContract
import SmoothPoincare.MasterTwo.ConformalFibreScale
import DifferentialGeometry.Geometry.Metric.Conformal.OfContDiff

/-! # Conformal change of the marked geometric Hodge contract

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The two metrics live on the same real four-manifold. The four-form and the original
pole scale transform together. No identification of asymptotic residues is used.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Metric
  DifferentialGeometry.Geometry.Operator
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M]
  [ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]

/-- The specified smooth four-form multiplied by the positive conformal volume factor. -/
def conformalTopForm
    (ν : DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) :
    DifferentialForm I M (Module.finrank ℝ PoleCovector) where
  toFun x := Real.exp (4 * f x) • ν x
  contMDiff_toFun := by
    have h : ContMDiff I 𝓘(ℝ) ∞ (fun x => Real.exp (4 * f x)) :=
      Real.contDiff_exp.contMDiff.comp (contMDiff_const.mul hf)
    exact h.smul_section ν.contMDiff_toFun

@[simp] theorem conformalTopForm_apply
    (ν : DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (x : M) :
    conformalTopForm I ν f hf x = Real.exp (4 * f x) • ν x := rfl

/-- The inverse metric in the same physical covector slots. -/
theorem riemannianCometric_conformal (g : SmoothRiemannianMetric I M)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (x : M) :
    riemannianCometric I (conformalMetricOfContDiff g f hf) x =
      Real.exp (-(2 * f x)) • riemannianCometric I g x := by
  apply LinearMap.BilinForm.ext
  intro a b
  change a (metricSharp (conformalMetricOfContDiff g f hf) x b) =
    Real.exp (-(2 * f x)) * a (metricSharp g x b)
  exact (congrArg a (metricSharp_conformalMetricOfContDiff g f hf x b)).trans
    (a.map_smul _ _)

variable {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale}

private theorem contract_cometric (d : RiemannianHodgeContract I g ν p s) (x : M) :
    (d.scale x).dualMetric = riemannianCometric I g x := by
  ext a b
  exact (d.dualMetric_eq x a b).trans (riemannianCometric_apply I g x a b).symm

/-- Conformal transport of the contract, over the same pole and its transformed original scale. -/
def RiemannianHodgeContract.conformal (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) :
    RiemannianHodgeContract I (conformalMetricOfContDiff g f hf) (conformalTopForm I ν f hf)
      p (s.conformal (f p)) := by
  let scale := fun x => (d.scale x).conformal (f x)
  have hB (x : M) (a b : PoleCovector) : (scale x).dualMetric a b =
      (conformalMetricOfContDiff g f hf).inner x
        (metricSharp (conformalMetricOfContDiff g f hf) x a)
        (metricSharp (conformalMetricOfContDiff g f hf) x b) := by
    rw [← riemannianCometric_apply, riemannianCometric_conformal]
    change ((d.scale x).conformal (f x)).dualMetric a b = _
    rw [PoleFibreScale.conformal_dualMetric, contract_cometric I d]
  have hV (x : M) : covariantExteriorBridge PoleModel _ ((scale x).volume.symm 1) =
      conformalTopForm I ν f hf x := by
    change covariantExteriorBridge PoleModel _ (((d.scale x).conformal (f x)).volume.symm 1) = _
    rw [PoleFibreScale.conformal_unitVolume, map_smul, d.unitVolume_eq, conformalTopForm_apply]
    rfl
  exact ⟨scale, hB, hV, congrArg (fun r => r.conformal (f p)) d.at_pole,
    smoothHodgePairings_of_metric_volume I _ _ scale hB hV⟩

@[simp] theorem RiemannianHodgeContract.conformal_scale (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (x : M) :
    (d.conformal I f hf).scale x = (d.scale x).conformal (f x) := rfl

/-- In particular the new smooth top form is unit in the new geometric metric. -/
theorem RiemannianHodgeContract.conformal_isUnit (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) :
    IsRiemannianUnitTopForm I (conformalMetricOfContDiff g f hf) (conformalTopForm I ν f hf) :=
  (d.conformal I f hf).isUnitTopForm I

/-- A second independently specified scale at the same pole is compatible exactly
when it is the conformal transform of the first. -/
theorem RiemannianHodgeContract.conformal_nonempty_iff (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (s' : PoleFibreScale) :
    Nonempty (RiemannianHodgeContract I (conformalMetricOfContDiff g f hf)
      (conformalTopForm I ν f hf) p s') ↔ s' = s.conformal (f p) := by
  constructor
  · rintro ⟨e⟩
    let c := d.conformal I f hf
    rw [← e.at_pole, ← c.at_pole]
    apply PoleFibreScale.ext_metric_unitVolume
    · exact (contract_cometric I e p).trans (contract_cometric I c p).symm
    · apply (covariantExteriorBridge PoleModel _).injective
      exact (e.unitVolume_eq p).trans (c.unitVolume_eq p).symm
  · rintro rfl
    exact ⟨d.conformal I f hf⟩

/-- Transport through the determinant bridge gives equality on continuous two-forms. -/
theorem PoleFibreScale.conformal_formStar (s : PoleFibreScale) (t : ℝ) :
    (s.conformal t).formStar = s.formStar := by
  apply ContinuousLinearEquiv.ext
  funext α
  obtain ⟨η, rfl⟩ := (covariantExteriorBridge PoleModel 2).surjective α
  rw [PoleFibreScale.formStar_bridge, PoleFibreScale.formStar_bridge, s.conformal_star]

/-- The operators agree on all smooth two-forms, for any compatible geometric witnesses. -/
theorem RiemannianHodgeContract.conformal_star (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) {s' : PoleFibreScale}
    (e : RiemannianHodgeContract I (conformalMetricOfContDiff g f hf)
      (conformalTopForm I ν f hf) p s') : e.star I = d.star I := by
  obtain rfl := (d.conformal_nonempty_iff I f hf s').mp ⟨e⟩
  rw [e.star_unique I (d.conformal I f hf)]
  apply LinearMap.ext
  intro α
  apply ContMDiffSection.ext
  intro x
  exact DFunLike.congr_fun ((d.scale x).conformal_formStar (f x)) (α x)

end SmoothPoincare.MasterTwo
