import SmoothPoincare.QAF.IntrinsicTameSquare
import SmoothPoincare.QAF.TameUnitaryFrame
import Mathlib.LinearAlgebra.Matrix.BilinearForm

/-! # Hermitian density at a tame puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E07, metric component of master R04. Checkout ef772fc2f015.
Independent serving telemetry is unavailable. The metric volume is the square root
of the real Gram determinant. It is evaluated in the same positive coordinates
as the unhalved alternating square.
-/

noncomputable section

open ContinuousAlternatingMap Module
open SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

private theorem tame_bilin_gram_det_of_unitary_basis
    (G : LinearMap.BilinForm ℝ PoleModel)
    (b c : Basis (Fin 4) ℝ PoleModel)
    (hb : ∀ i j, G (b i) (b j) = if i = j then 1 else 0) :
    (Matrix.of fun i j => G (c i) (c j)).det = (b.det c) ^ 2 := by
  have hid : LinearMap.BilinForm.toMatrix b G = 1 := by
    ext i j
    rw [LinearMap.BilinForm.toMatrix_apply, hb, Matrix.one_apply]
  have hmat : (Matrix.of fun i j => G (c i) (c j)) = LinearMap.BilinForm.toMatrix c G := by
    ext i j
    rw [Matrix.of_apply, LinearMap.BilinForm.toMatrix_apply]
  rw [hmat, ← LinearMap.BilinForm.toMatrix_mul_basis_toMatrix b c G, hid, Matrix.mul_one,
    Matrix.det_mul, Matrix.det_transpose, Basis.det_apply, pow_two]

private theorem tame_bilin_volume_of_unitary_basis
    (G : LinearMap.BilinForm ℝ PoleModel) (b : Basis (Fin 4) ℝ PoleModel)
    (hb : ∀ i j, G (b i) (b j) = if i = j then 1 else 0)
    (c : Fin 4 → PoleModel) (hc : 0 < b.det c) :
    Real.sqrt (Matrix.of fun i j => G (c i) (c j)).det = b.det c := by
  obtain ⟨hind, hspan⟩ := (b.is_basis_iff_det (v := c)).mpr (isUnit_iff_ne_zero.mpr hc.ne')
  let cb := Basis.mk hind hspan.ge
  have hcb : ⇑cb = c := Basis.coe_mk ..
  have hGram : (Matrix.of fun i j => G (c i) (c j)).det = (b.det c) ^ 2 := by
    simpa only [hcb] using tame_bilin_gram_det_of_unitary_basis G b cb hb
  rw [hGram, Real.sqrt_sq hc.le]

/-- The Hermitian volume density on the given four coordinate vectors. -/
def tameMetricVolumeDensity (J : PoleModel →L[ℝ] PoleModel) (c : Fin 4 → PoleModel) : ℝ :=
  Real.sqrt (Matrix.of fun i j => tameMetric J (c i) (c j)).det

/-- Relative to a unitary frame, the metric density is the determinant of the
positive change of coordinates. -/
theorem tameMetricVolumeDensity_eq_det (J : PoleModel →L[ℝ] PoleModel)
    (b : Basis (Fin 4) ℝ PoleModel)
    (hb : ∀ i j, tameMetric J (b i) (b j) = if i = j then 1 else 0)
    (c : Fin 4 → PoleModel) (hc : 0 < b.det c) :
    tameMetricVolumeDensity J c = b.det c :=
  tame_bilin_volume_of_unitary_basis (tameMetricBilin J) b hb c hc

/-- In an orthonormal basis the six increasing evaluations are the coefficients
in the orthonormal wedge basis of real two-forms. -/
def tameTwoFormBasisNormSq (F : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) : ℝ :=
  F ![b 0, b 1] ^ 2 + F ![b 0, b 2] ^ 2 + F ![b 0, b 3] ^ 2 +
    F ![b 1, b 2] ^ 2 + F ![b 1, b 3] ^ 2 + F ![b 2, b 3] ^ 2

/-- In positive coordinates the actual anti-invariant square is the squared
Hermitian norm times the metric volume density. -/
theorem tameAntiInvariantPart_wedge_square_eq_norm_sq_mul_volume
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3)
    (hb : ∀ i j, tameMetric J (b i) (b j) = if i = j then 1 else 0)
    (c : Fin 4 → PoleModel) (hc : 0 < b.det c) :
    let B := tameAntiInvariantPart J F
    (B ∧[ℝ] B) c = tameTwoFormBasisNormSq B b * tameMetricVolumeDensity J c := by
  dsimp only
  rw [tame_wedge_square_change_basis _ b c,
    tameAntiInvariantPart_wedge_square_eq_sum_sq J F b hJ hb01 hb23,
    tameMetricVolumeDensity_eq_det J b hb c hc, tameTwoFormBasisNormSq]

/-- The Hermitian volume density in the positive Cartesian coordinates is strictly positive. -/
theorem tameMetricVolumeDensity_cart_pos (J : PoleModel →L[ℝ] PoleModel)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J) :
    0 < tameMetricVolumeDensity J weightedCartesianTangentBasis := by
  obtain ⟨b, _, _, hc, hb⟩ := exists_tameUnitaryBasis J hJ hpos
  rwa [tameMetricVolumeDensity_eq_det J b hb _ hc]

/-- The squared Hermitian norm of the anti-invariant component, expressed using
its Cartesian square coefficient and the Hermitian volume density. -/
def tameAntiInvariantNormSq (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm) : ℝ :=
  let B := tameAntiInvariantPart J F
  (B ∧[ℝ] B) weightedCartesianTangentBasis /
    tameMetricVolumeDensity J weightedCartesianTangentBasis

/-- Every positive paired unitary frame gives the same squared norm. -/
theorem tameAntiInvariantNormSq_eq_basis_norm_sq
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3)
    (hb : ∀ i j, tameMetric J (b i) (b j) = if i = j then 1 else 0)
    (hc : 0 < b.det weightedCartesianTangentBasis) :
    tameAntiInvariantNormSq J F = tameTwoFormBasisNormSq (tameAntiInvariantPart J F) b := by
  have hvol := tameMetricVolumeDensity_cart_pos J hJ ⟨b, hb01, hb23, hc⟩
  rw [tameAntiInvariantNormSq,
    tameAntiInvariantPart_wedge_square_eq_norm_sq_mul_volume J F b hJ hb01 hb23 hb _ hc,
    mul_div_cancel_right₀ _ hvol.ne']

/-- Multiplying the squared Hermitian norm by the Cartesian metric density
recovers the actual anti-invariant wedge-square coefficient. -/
theorem tameAntiInvariantNormSq_mul_volume (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J) :
    tameAntiInvariantNormSq J F * tameMetricVolumeDensity J weightedCartesianTangentBasis =
      ((tameAntiInvariantPart J F) ∧[ℝ] (tameAntiInvariantPart J F))
        weightedCartesianTangentBasis := by
  unfold tameAntiInvariantNormSq
  exact div_mul_cancel₀ _ (tameMetricVolumeDensity_cart_pos J hJ hpos).ne'

end SmoothPoincare.QAF
