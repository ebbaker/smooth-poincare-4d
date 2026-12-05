import SmoothPoincare.Master3.RealTime.MarkedSpinConnection
import SmoothPoincare.Master3.RealTime.AssociatedChartDerivative
import SmoothPoincare.Master3.RealTime.MarkedSpinorDifferential
import SmoothPoincare.Master3.RealTime.SpinFormRegularity
import SmoothPoincare.Master3.RealTime.AssociatedDerivativeRegularity

/-! # Descended chiral covariant derivatives

For Edward B. Baker III with OpenAI Codex, 4 December 2026. F3-RTS-B02
at efd244b627af. Every differentiable associated section satisfies the
Levi–Civita formula in every marked chart, including the physical section
of a normalized metric–spinor pair.
-/

noncomputable section
set_option autoImplicit false
open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff Quaternion Matrix.Norms.Elementwise
namespace SmoothPoincare.Master3.RealTime
open SpinFour
local notation "I₄" => 𝓡 4
local notation "F" => EuclideanSpace ℂ (Fin 2)

/-- Chirality with self-dual two-forms acting on the positive half. -/
inductive HalfSpinSide | positive | negative

namespace HalfSpinSide
def representation : HalfSpinSide → ContRepresentation ℝ SpinPair F
  | .positive => positiveComplexHalfSpinRepresentation
  | .negative => negativeComplexHalfSpinRepresentation

theorem smoothRepresentation (c : HalfSpinSide) :
    ContMDiff spinPairModel 𝓘(ℝ,F →L[ℝ] F) ∞ (fun p => c.representation p) := by
  cases c
  · exact contMDiff_positiveComplexHalfSpinRepresentation
  · exact contMDiff_negativeComplexHalfSpinRepresentation

def component : HalfSpinSide → (ℍ × ℍ →L[ℝ] ℍ)
  | .positive => ContinuousLinearMap.fst ℝ ℍ ℍ
  | .negative => ContinuousLinearMap.snd ℝ ℍ ℍ

private def factor : HalfSpinSide → SpinPair → UnitQuaternion
  | .positive => Prod.fst
  | .negative => Prod.snd
end HalfSpinSide

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric I₄ V.Carrier} {U W : Opens V.Carrier}

/-- The actual chiral connection one-form in a marked frame. -/
def MarkedMetricSection.halfSpinForm (a : MarkedMetricSection s g U) (c : HalfSpinSide) (x : U) :
    TangentSpace I₄ x.val →L[ℝ] ℍ :=
  (c.component.comp quaternionConnectionLift.toContinuousLinearMap).comp (a.leviCivitaMatrixForm x)

theorem MarkedMetricSection.halfSpinForm_apply (a : MarkedMetricSection s g U) (c : HalfSpinSide)
    (x : U) (X : TangentSpace I₄ x.val) :
    a.halfSpinForm c x X = c.component (a.leviCivitaLift x X) := by
  simp only [halfSpinForm, ContinuousLinearMap.comp_apply, leviCivitaMatrixForm_apply]
  rfl

private def chartDomain (s : SpinLift V) (g : SmoothRiemannianMetric I₄ V.Carrier) (x : V.Carrier) :=
  (exists_markedMetricSection s g x).choose
private theorem chartMem (x : V.Carrier) : x ∈ chartDomain s g x :=
  (exists_markedMetricSection s g x).choose_spec.1
private def selectedChart (s : SpinLift V) (g : SmoothRiemannianMetric I₄ V.Carrier) (x : V.Carrier) :
    MarkedMetricSection s g (chartDomain s g x) :=
  (exists_markedMetricSection s g x).choose_spec.2.some

/-- The induced real covariant derivative on either native complex half-spin bundle. -/
def metricHalfSpinConnection (s : SpinLift V) (g : SmoothRiemannianMetric I₄ V.Carrier)
    (c : HalfSpinSide) :
    letI := metricSpinAssociatedTopology s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedFiberBundle s g c.representation c.smoothRepresentation
    CovariantDerivative I₄ F (metricSpinAssociatedFiber s g c.representation) :=
  associatedChartDerivative c.smoothRepresentation (chartDomain s g) (selectedChart s g) chartMem
    (fun x => (selectedChart s g x).halfSpinForm c ⟨x,chartMem x⟩)

private theorem eval_transport (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (c : HalfSpinSide) (σ : ∀ x, metricSpinAssociatedFiber s g c.representation x)
    (x : ↥(U ⊓ W)) :
    a.spinorValue σ x.val = (c.factor (a.transition b x) : ℍ) * b.spinorValue σ x.val := by
  cases c
  · exact a.spinorValue_positive_transition b σ x
  · exact a.spinorValue_negative_transition b σ x

private theorem localDerivative_transport (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (c : HalfSpinSide)
    (σ : ∀ x, metricSpinAssociatedFiber s g c.representation x)
    (x : ↥(U ⊓ W)) (X : TangentSpace I₄ x)
    (hσ : MDifferentiableAt I₄ 𝓘(ℝ,ℍ) (b.spinorValue σ) x.val) :
    mvfderiv I₄ (a.spinorValue σ) x.val X +
        a.halfSpinForm c (Set.inclusion inf_le_left x) X * a.spinorValue σ x.val =
      (c.factor (a.transition b x) : ℍ) * (mvfderiv I₄ (b.spinorValue σ) x.val X +
        b.halfSpinForm c (Set.inclusion inf_le_right x) X * b.spinorValue σ x.val) := by
  rw [a.halfSpinForm_apply c (Set.inclusion inf_le_left x) X,
      b.halfSpinForm_apply c (Set.inclusion inf_le_right x) X]
  have ht := a.leviCivitaLift_transition b x X
  cases c
  · have h := a.spinorDifferential_positive_transition b σ x X _ _ hσ (congrArg Prod.fst ht)
    simp only [mfderiv_subtype_val_apply] at h
    exact h
  · have h := a.spinorDifferential_negative_transition b σ x X _ _ hσ (congrArg Prod.snd ht)
    simp only [mfderiv_subtype_val_apply] at h
    exact h

/-- Evaluation in *any* marked chart of the given cover. This establishes
chart independence of the derivative on every section differentiable at x. -/
theorem metricHalfSpinConnection_eval (c : HalfSpinSide) (a : MarkedMetricSection s g U)
    (σ : ∀ x, metricSpinAssociatedFiber s g c.representation x) (x : U)
    (X : TangentSpace I₄ x.val) :
    letI := metricSpinAssociatedTopology s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedFiberBundle s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedVectorBundle s g c.representation c.smoothRepresentation
    MDifferentiableAt I₄ ((𝓡 4).prod 𝓘(ℝ,F))
      (fun y => (⟨y,σ y⟩ : TotalSpace F (metricSpinAssociatedFiber s g c.representation))) x.val →
      a.spinorEvaluation x.val (metricHalfSpinConnection s g c σ x.val X) =
        mvfderiv I₄ (a.spinorValue σ) x.val X + a.halfSpinForm c x X * a.spinorValue σ x.val := by
  let := metricSpinAssociatedTopology s g c.representation c.smoothRepresentation
  let := metricSpinAssociatedFiberBundle s g c.representation c.smoothRepresentation
  let := metricSpinAssociatedVectorBundle s g c.representation c.smoothRepresentation
  intro hσ
  let b := selectedChart s g x.val
  let z : ↥(U ⊓ chartDomain s g x.val) := ⟨x.val,x.property,chartMem x.val⟩
  have hb := b.mdifferentiableAt_spinorValue c.smoothRepresentation (chartMem x.val) hσ
  have hD := associatedChartDerivative_eval c.smoothRepresentation (chartDomain s g)
    (selectedChart s g) chartMem (fun y => (selectedChart s g y).halfSpinForm c ⟨y,chartMem y⟩)
    σ x.val X
  let τ (y : V.Carrier) := metricHalfSpinConnection s g c σ y X
  calc
    _ = (c.factor (a.transition b z) : ℍ) * b.spinorValue τ x.val := eval_transport a b c τ z
    _ = _ := (congrArg ((c.factor (a.transition b z) : ℍ) * ·) hD).trans
      (localDerivative_transport a b c σ z X hb).symm

/-- Smoothness holds in the tangent-Hom bundle of the actual carrier. -/
theorem MarkedMetricSection.contMDiff_halfSpinForm (a : MarkedMetricSection s g U)
    (c : HalfSpinSide) :
    ContMDiff I₄ ((𝓡 4).prod 𝓘(ℝ, EuclideanSpace ℝ (Fin 4) →L[ℝ] ℍ)) ∞
      (fun x : U => (⟨x.val, a.halfSpinForm c x⟩ : TotalSpace (EuclideanSpace ℝ (Fin 4) →L[ℝ] ℍ)
        (fun y : V.Carrier => TangentSpace I₄ y →L[ℝ] ℍ))) :=
  contMDiff_openOneForm_postcomp (c.component.comp quaternionConnectionLift.toContinuousLinearMap)
    a.contMDiff_leviCivitaMatrixForm

/-- The descended covariant derivative is smooth on either native associated bundle. -/
theorem metricHalfSpinConnection_smooth (s : SpinLift V) (g : SmoothRiemannianMetric I₄ V.Carrier)
    (c : HalfSpinSide) :
    letI := metricSpinAssociatedTopology s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedFiberBundle s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedVectorBundle s g c.representation c.smoothRepresentation
    CovariantDerivative.ContMDiffCovariantDerivative (metricHalfSpinConnection s g c) ∞ :=
  associatedDerivative_contMDiff c.smoothRepresentation (fun a => a.halfSpinForm c)
    (metricHalfSpinConnection s g c) (fun a => a.contMDiff_halfSpinForm c)
    (fun a => metricHalfSpinConnection_eval c a)

end SmoothPoincare.Master3.RealTime

namespace SmoothPoincare.Master3
open RealTime
variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}

/-- The physical positive derivative uses the normalized pair's own metric,
marking and actual smooth positive spinor. -/
def NormalizedMetricSpinorPair.covariantDerivative (p : NormalizedMetricSpinorPair s)
    (x : M.Carrier) : TangentSpace (𝓡 4) x →L[ℝ] PositiveMetricHalfSpinFiber s p.1 x :=
  metricHalfSpinConnection s p.1.val .positive p.2.val x

theorem NormalizedMetricSpinorPair.covariantDerivative_eval (p : NormalizedMetricSpinorPair s)
    {U : Opens M.Carrier} (a : MarkedMetricSection s p.1.val U) (x : U)
    (X : TangentSpace (𝓡 4) x.val) :
    a.spinorEvaluation x.val (p.covariantDerivative x.val X) =
      mvfderiv (𝓡 4) (a.spinorValue p.2.val) x.val X +
        a.halfSpinForm .positive x X * a.spinorValue p.2.val x.val := by
  apply metricHalfSpinConnection_eval .positive a p.2.val x X
  have hs := p.2.val.2
  exact (hs x.val).mdifferentiableAt (by simp)

/-- The derivative of the physical normalized spinor is a smooth spinor-valued one-form. -/
theorem NormalizedMetricSpinorPair.contMDiff_covariantDerivative (p : NormalizedMetricSpinorPair s) :
    ContMDiff (𝓡 4) ((𝓡 4).prod 𝓘(ℝ, EuclideanSpace ℝ (Fin 4) →L[ℝ] EuclideanSpace ℂ (Fin 2))) ∞
      (fun x => (⟨x, p.covariantDerivative x⟩ :
        TotalSpace (EuclideanSpace ℝ (Fin 4) →L[ℝ] EuclideanSpace ℂ (Fin 2))
          (fun y : M.Carrier => TangentSpace (𝓡 4) y →L[ℝ] PositiveMetricHalfSpinFiber s p.1 y))) := by
  have hs := p.2.val.2
  have h := (metricHalfSpinConnection_smooth s p.1.val .positive).contMDiff.contMDiff
    (σ := p.2.val) (fun y _ => hs y)
  exact fun x => h x (Set.mem_univ x)

end SmoothPoincare.Master3
