import SmoothPoincare.Master3.RealTime.MetricSpinFrames
import SmoothPoincare.Master3.RealTime.SymmetricFrameMatrix
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-! # Symmetric comparison in the tangent fiber (F3-RTS-B02.frameMap)

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. At checkout
`1c7c4dc8b301`, the pointwise comparison is Bourguignon–Gauduchon (1992),
Proposition 1.1, as used before `eq:transport` in `inertial_twistor_energy.tex`
(SHA-256 prefix `8cddb6a89115`). The construction here is pointwise.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Module
open scoped BigOperators Manifold

namespace SmoothPoincare.Master3.RealTime

variable {V : ConnectedClosedOrientedManifold.{0} 4}
variable (g : SmoothRiemannianMetric (𝓡 4) V.Carrier) (a : PositiveFrame V)

/-- The metric Gram matrix in the given positive tangent basis. -/
def metricFrameGram : Matrix (Fin 4) (Fin 4) ℝ :=
  (g.inner a.point).toBilinForm.toMatrix a.basis

@[simp]
theorem metricFrameGram_apply (i j : Fin 4) :
    metricFrameGram g a i j = g.inner a.point (a.basis i) (a.basis j) :=
  LinearMap.BilinForm.toMatrix_apply _ _ _ _

theorem metricFrameGram_posDef : (metricFrameGram g a).PosDef := by
  let inner := (g.inner a.point).toBilinForm
  have hsymm : inner.IsSymm := ⟨g.symm a.point⟩
  exact (LinearMap.BilinForm.posDef_toQuadraticMap_iff_matrix a.basis inner hsymm).mp
    (fun x hx => g.pos a.point x hx)

private def symmetricMetricChange :
    TangentSpace (𝓡 4) a.point ≃ₗ[ℝ] TangentSpace (𝓡 4) a.point :=
  (symmetricFrameMatrix (metricFrameGram g a)).toLinearEquiv a.basis
    (isUnit_iff_ne_zero.mpr (symmetricFrameMatrix_spec _ (metricFrameGram_posDef g a)).2.2.1.ne')

/-- Apply the inverse positive square root of the Gram matrix to the
columns of the given basis. -/
def symmetricMetricFrame : orthonormalPositiveFrames g := by
  let B := symmetricFrameMatrix (metricFrameGram g a)
  have hB := symmetricFrameMatrix_spec _ (metricFrameGram_posDef g a)
  let f := symmetricMetricChange g a
  let c := a.basis.map f
  refine ⟨⟨a.point, c, ?_⟩, ?_⟩
  · apply Eq.trans ((a.basis.orientation_comp_linearEquiv_eq_iff_det_pos f).2 ?_) a.positive
    change 0 < LinearMap.det (Matrix.toLin a.basis a.basis B)
    rw [LinearMap.det_toLin]
    exact hB.2.2.1
  · let inner := (g.inner a.point).toBilinForm
    have hchange : a.basis.toMatrix c = B := by
      calc
        a.basis.toMatrix c =
            LinearMap.toMatrix a.basis a.basis (Matrix.toLin a.basis a.basis B) := by
          ext i j
          rw [Basis.toMatrix_apply, LinearMap.toMatrix_apply]
          rfl
        _ = B := LinearMap.toMatrix_toLin _ _ B
    have hgram := LinearMap.BilinForm.toMatrix_mul_basis_toMatrix a.basis c inner
    rw [hchange] at hgram
    have hnew : inner.toMatrix c = 1 := hgram.symm.trans hB.2.2.2
    intro i j
    simpa only [LinearMap.BilinForm.toMatrix_apply, ContinuousLinearMap.toBilinForm_apply,
      Matrix.one_apply, inner] using congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M i j) hnew

@[simp]
theorem symmetricMetricFrame_point : (symmetricMetricFrame g a).val.point = a.point := rfl

theorem symmetricMetricFrame_basis_apply (j : Fin 4) :
    (symmetricMetricFrame g a).val.basis j =
      ∑ i, symmetricFrameMatrix (metricFrameGram g a) i j • a.basis i := by
  change Matrix.toLin a.basis a.basis (symmetricFrameMatrix (metricFrameGram g a))
    (a.basis j) = _
  exact Matrix.toLin_self _ _ _ _

/-- The comparison fixes a frame that is already orthonormal for the metric. -/
theorem symmetricMetricFrame_eq_of_mem (ha : a ∈ orthonormalPositiveFrames g) :
    (symmetricMetricFrame g a).val = a := by
  have hGram : metricFrameGram g a = 1 := by
    ext i j
    rw [metricFrameGram_apply, Matrix.one_apply]
    exact ha i j
  have hB : symmetricFrameMatrix (metricFrameGram g a) = 1 :=
    hGram ▸ symmetricFrameMatrix_one
  cases a with
  | mk x basis hpos =>
    change PositiveFrame.mk x _ _ = PositiveFrame.mk x basis hpos
    simp only [PositiveFrame.mk.injEq, true_and]
    apply DFunLike.coe_injective
    funext j
    change Matrix.toLin basis basis
      (symmetricFrameMatrix (metricFrameGram g ⟨x, basis, hpos⟩)) (basis j) = basis j
    rw [hB, Matrix.toLin_one, LinearMap.id_apply]

end SmoothPoincare.Master3.RealTime
