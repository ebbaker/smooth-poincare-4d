import SmoothPoincare.Master3.RealTime.MarkedLeviCivita
import SmoothPoincare.Master3.RealTime.SpinGaugeAlgebra
import SmoothPoincare.Master3.RealTime.SpinRotationDerivative

/-! # The lifted Levi–Civita coefficients on every marked overlap

For Edward B. Baker III with OpenAI Codex, 4 December 2026. F3-RTS-B02,
efd244b627af. Each column derivative uses the given metric and projected
frame. Both logarithmic derivatives come from the actual signed transition.
-/

noncomputable section
set_option autoImplicit false
open DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff Quaternion
namespace SmoothPoincare.Master3.RealTime
open SpinFour
namespace MarkedMetricSection
variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric (𝓡 4) V.Carrier} {U W : Opens V.Carrier}
private abbrev Q := Quaternion.linearIsometryEquivTuple
private abbrev E₄ := EuclideanSpace ℝ (Fin 4)
private abbrev std := EuclideanSpace.basisFun (Fin 4) ℝ

private theorem matrix_of_columns (T : E₄ →ₗ[ℝ] E₄) (A : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ i j, A i j = T (std j) i) : A.toEuclideanLin = T := by
  have he : A = LinearMap.toMatrix std.toBasis std.toBasis T := by
    ext i j
    exact (h i j).trans (by simp [LinearMap.toMatrix_apply, OrthonormalBasis.coe_toBasis_repr_apply,
      std, EuclideanSpace.basisFun_repr])
  rw [he, Matrix.toEuclideanLin_eq_toLin_orthonormal, Matrix.toLin_toMatrix]

theorem rotationMatrix_spinAction (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) (v : ℍ) :
    (a.rotationMatrix b x).toEuclideanLin (Quaternion.linearIsometryEquivTuple v) = Quaternion.linearIsometryEquivTuple (spinAction (a.transition b x) v) := by
  let L := (inCoordinates (rotationProjection (a.transition b x))).val
  rw [matrix_of_columns L.toLinearMap (a.rotationMatrix b x) (fun _ _ => rfl)]
  change Q (spinAction _ (Q.symm (Q v))) = _
  rw [Q.symm_apply_apply]

private def infinitesimal (u w : ℍ) : ℍ →ₗ[ℝ] ℍ :=
  (ContinuousLinearMap.mul ℝ ℍ u - (ContinuousLinearMap.mul ℝ ℍ).flip w).toLinearMap

/-- The entrywise ordinary derivative and the quaternion action derivative
agree on every vector in the same overlap tangent direction. -/
theorem rotationMatrixDerivative_spinAction (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace (𝓡 4) x) (v : ℍ) :
    (a.rotationMatrixDerivative b x X).toEuclideanLin (Quaternion.linearIsometryEquivTuple v) =
      Quaternion.linearIsometryEquivTuple (spinAction (a.transition b x)
        (spinLeftLogDerivative (𝓡 4) (a.transition b) x X * v -
         v * spinRightLogDerivative (𝓡 4) (a.transition b) x X)) := by
  let u := spinLeftLogDerivative (𝓡 4) (a.transition b) x X
  let w := spinRightLogDerivative (𝓡 4) (a.transition b) x X
  let L := Q.toLinearEquiv.toLinearMap ∘ₗ (spinIsometry (a.transition b x)).toLinearMap ∘ₗ
    infinitesimal u w ∘ₗ Q.symm.toLinearMap
  have hc (i j : Fin 4) : a.rotationMatrixDerivative b x X i j = L (std j) i := by
    let q := Q.symm (std j)
    let f (y : ↥(U ⊓ W)) := spinAction (a.transition b y) q
    let E := (PiLp.proj 2 (𝕜 := ℝ) (fun _ : Fin 4 => ℝ) i).comp Q.toContinuousLinearEquiv.toContinuousLinearMap
    have hf : MDifferentiableAt (𝓡 4) 𝓘(ℝ,ℍ) f x := by
      let A := a.restrict (D := U ⊓ W) inf_le_left
      let B := b.restrict (D := U ⊓ W) inf_le_right
      exact ((contMDiff_spinAction_of_metricFrames g
        (fun y => metricSpinFrameProjection s g (A.lift y))
        (fun y => metricSpinFrameProjection s g (B.lift y)) A.base_lift B.base_lift A.columns B.columns
        (a.transition b) (a.transition_projection b) q).contMDiffAt).mdifferentiableAt (by simp)
    change mfderiv (𝓡 4) 𝓘(ℝ,ℝ) (E ∘ f) x X = _
    rw [mfderiv_comp_apply x E.hasMFDerivAt.mdifferentiableAt hf, E.hasMFDerivAt.mfderiv]
    change E (mfderiv (𝓡 4) 𝓘(ℝ,ℍ) (fun y => spinAction (a.transition b y) q) x X) = _
    rw [a.mfderiv_transition_spinAction b x X q]
    exact congrArg E (spinIsometry_apply (a.transition b x) (u*q-q*w)).symm
  rw [matrix_of_columns L (a.rotationMatrixDerivative b x X) hc]
  change Q (spinIsometry _ (u * Q.symm (Q v) - Q.symm (Q v) * w)) = _
  rw [Q.symm_apply_apply, spinIsometry_apply]

/-- Imaginary left/right spin coefficients of the actual metric connection. -/
def leviCivitaLift (a : MarkedMetricSection s g U) (x : U) (X : TangentSpace (𝓡 4) x.val) :
    ℍ × ℍ := quaternionConnectionLift (a.leviCivitaMatrix x X)

/-- In right-frame coordinates the lifted connection changes by
Ad(k⁻¹) applied to the old coefficient plus k⁻¹dk, in both halves. -/
theorem leviCivitaLift_transition (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) (X : TangentSpace (𝓡 4) x) :
    let k := a.transition b x
    let A := a.leviCivitaLift (Set.inclusion inf_le_left x) X
    b.leviCivitaLift (Set.inclusion inf_le_right x) X =
      (((k.1 : ℍ)⁻¹ * A.1 * k.1 + spinLeftLogDerivative (𝓡 4) (a.transition b) x X),
       ((k.2 : ℍ)⁻¹ * A.2 * k.2 + spinRightLogDerivative (𝓡 4) (a.transition b) x X)) := by
  obtain ⟨hu,hw⟩ := a.transition_logDerivatives_imaginary b x X
  exact quaternionConnectionLift_gauge _ _ _ _ _
    (fun i j => congrFun (congrFun (a.leviCivitaMatrix_skew _ X) i) j)
    (fun i j => congrFun (congrFun (b.leviCivitaMatrix_skew _ X) i) j)
    (a.rotationMatrix_mul_leviCivitaMatrix b x X) _ _ hu hw
    (a.rotationMatrix_spinAction b x) (a.rotationMatrixDerivative_spinAction b x X)

end MarkedMetricSection
end SmoothPoincare.Master3.RealTime
