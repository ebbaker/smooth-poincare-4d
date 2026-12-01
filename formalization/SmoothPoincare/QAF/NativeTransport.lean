import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Tactic

/-! # North-axis transport in the original minus Miller–Schupp coordinates

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
See the QAF-F08-E01-north return for source pins and the scope of the calculation.
The ordered local coordinates are `(X, Y, ξ, η)`. The projection uses their
Euclidean coframe and the unit anti-self-dual tensor `(db¹² - db³⁴)/√2`.
-/

noncomputable section

namespace SmoothPoincare.QAF

/-- The coefficient of the receiving unit anti-self-dual tensor on the north axis. -/
def nativeNorthAxisCoefficient (h : ℝ) : ℝ :=
  (1 - Real.arcsin h / (h * Real.sqrt (1 - h ^ 2))) / (2 * Real.arcsin h ^ 4)

private theorem northAxisArcsin_gt {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    h < Real.arcsin h := by
  have hs := Real.sin_lt (Real.arcsin_pos.mpr hh)
  rwa [Real.sin_arcsin (by linarith) h₁.le] at hs

private theorem northAxisArcsin_lt_twice {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    Real.arcsin h < 2 * h := by
  have hπ : 0 < Real.pi / 2 := Real.pi_div_two_pos
  have hv : Real.arcsin h < Real.pi / 2 * h := by
    apply (Real.arcsin_lt_iff_lt_sin ⟨by linarith, h₁.le⟩
      ⟨(neg_lt_zero.mpr hπ).le.trans (mul_nonneg hπ.le hh.le),
        (mul_le_mul_of_nonneg_left h₁.le hπ.le).trans_eq (mul_one _)⟩).mpr
    exact Real.lt_sin_mul hh h₁
  exact hv.trans (mul_lt_mul_of_pos_right (by linarith [Real.pi_lt_four]) hh)

/-- Strictly negative for every positive chart height below one. -/
theorem nativeNorthAxisCoefficient_neg {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    nativeNorthAxisCoefficient h < 0 := by
  have hrad : 0 < 1 - h ^ 2 := by
    nlinarith [mul_pos hh (sub_pos.mpr h₁)]
  have hs : Real.sqrt (1 - h ^ 2) ≤ 1 := by
    apply (Real.sqrt_le_iff).2
    constructor
    · norm_num
    · nlinarith [sq_nonneg h]
  have hden : 0 < h * Real.sqrt (1 - h ^ 2) := mul_pos hh (Real.sqrt_pos.2 hrad)
  have hlt : h * Real.sqrt (1 - h ^ 2) < Real.arcsin h := by
    calc
      h * Real.sqrt (1 - h ^ 2) ≤ h * 1 := mul_le_mul_of_nonneg_left hs hh.le
      _ = h := mul_one h
      _ < Real.arcsin h := northAxisArcsin_gt hh h₁
  unfold nativeNorthAxisCoefficient
  exact div_neg_of_neg_of_pos (sub_neg.mpr ((lt_div_iff₀ hden).2 (by simpa using hlt)))
    (mul_pos (by norm_num) (pow_pos (Real.arcsin_pos.mpr hh) 4))

private theorem northAxisEndHeight {R : ℝ} (hR : 32 ≤ R) :
    0 < 1 / (2 * R) ∧ 1 / (2 * R) < 1 := by
  have hpos : 0 < 2 * R := by linarith
  exact ⟨one_div_pos.mpr hpos, (div_lt_iff₀ hpos).2 (by linarith)⟩

/-- Negative at the axis witness for the original prescribed end. -/
theorem nativeNorthAxisCoefficient_end {R : ℝ} (hR : 32 ≤ R) :
    nativeNorthAxisCoefficient (1 / (2 * R)) < 0 :=
  nativeNorthAxisCoefficient_neg (northAxisEndHeight hR).1 (northAxisEndHeight hR).2

/-- The radius `ρ = arcsin h` of the axis witness lies strictly inside the end cut. -/
theorem nativeNorthAxisEndRadius_lt {R : ℝ} (hR : 32 ≤ R) :
    Real.arcsin (1 / (2 * R)) < 1 / R := by
  calc
    Real.arcsin (1 / (2 * R)) < 2 * (1 / (2 * R)) :=
      northAxisArcsin_lt_twice (northAxisEndHeight hR).1 (northAxisEndHeight hR).2
    _ = 1 / R := by ring

/-- The second specified witness and its strict radius bounds. -/
theorem nativeNorthAxisCoefficient_one_eighth :
    nativeNorthAxisCoefficient (1 / 8) < 0 ∧
      1 / 8 < Real.arcsin (1 / 8) ∧ Real.arcsin (1 / 8) < 1 / 4 := by
  refine ⟨nativeNorthAxisCoefficient_neg (by norm_num) (by norm_num),
    northAxisArcsin_gt (by norm_num) (by norm_num), ?_⟩
  convert northAxisArcsin_lt_twice (h := 1 / 8) (by norm_num) (by norm_num) using 1
  norm_num


/-- Ordered coordinates `(X, Y, ξ, η)` on the north face. -/
abbrev NativeNorthCoordinates := Fin 4 → ℝ

/-- The north axis in the ordered coordinates. -/
def nativeNorthAxis (h : ℝ) : NativeNorthCoordinates := ![0, 0, h, 0]

private def coordinate (i : Fin 4) : NativeNorthCoordinates →L[ℝ] ℝ :=
  ContinuousLinearMap.proj i

@[simp] private theorem coordinate_apply (i : Fin 4) (b : NativeNorthCoordinates) :
    coordinate i b = b i := rfl

/-- Sphere height in the north face. -/
def nativeNorthHeight (b : NativeNorthCoordinates) : ℝ :=
  Real.sqrt (b 2 ^ 2 + b 3 ^ 2)

/-- The north logarithm in the sphere factor of the product coordinates. -/
def nativeNorthLog (b : NativeNorthCoordinates) : NativeNorthCoordinates :=
  let h := nativeNorthHeight b
  let k := Real.arcsin h / h
  ![b 0, b 1, k * b 2, k * b 3]

/-- The squared Euclidean radius of the logarithmic coordinates at positive height. -/
def nativeNorthRadiusSq (b : NativeNorthCoordinates) : ℝ :=
  b 0 ^ 2 + b 1 ^ 2 + Real.arcsin (nativeNorthHeight b) ^ 2

/-- Inversion of the logarithmic coordinates, in the region of positive height. -/
def nativeNorthMap (b : NativeNorthCoordinates) : NativeNorthCoordinates :=
  (nativeNorthRadiusSq b)⁻¹ • nativeNorthLog b

theorem nativeNorthRadiusSq_eq (b : NativeNorthCoordinates) (hh : 0 < nativeNorthHeight b) :
    nativeNorthRadiusSq b = ∑ i, nativeNorthLog b i ^ 2 := by
  have hs : nativeNorthHeight b ^ 2 = b 2 ^ 2 + b 3 ^ 2 := by
    unfold nativeNorthHeight
    exact Real.sq_sqrt (by positivity)
  simp [nativeNorthRadiusSq, nativeNorthLog, Fin.sum_univ_four]
  field_simp [hh.ne']
  nlinarith [congrArg (fun x => Real.arcsin (nativeNorthHeight b) ^ 2 * x) hs]

@[simp] private theorem nativeNorthHeight_axis {h : ℝ} (hh : 0 ≤ h) :
    nativeNorthHeight (nativeNorthAxis h) = h := by
  simp [nativeNorthHeight, nativeNorthAxis, Real.sqrt_sq_eq_abs, abs_of_nonneg hh]

@[simp] theorem nativeNorthRadiusSq_axis {h : ℝ} (hh : 0 ≤ h) :
    nativeNorthRadiusSq (nativeNorthAxis h) = Real.arcsin h ^ 2 := by
  unfold nativeNorthRadiusSq
  rw [nativeNorthHeight_axis hh]
  simp [nativeNorthAxis]

@[simp] private theorem nativeNorthLog_axis {h : ℝ} (hh : 0 < h) :
    nativeNorthLog (nativeNorthAxis h) = nativeNorthAxis (Real.arcsin h) := by
  unfold nativeNorthLog
  simp only [nativeNorthHeight_axis hh.le]
  ext i
  fin_cases i <;> simp [nativeNorthAxis, hh.ne']

private theorem northAxisHeight_hasFDerivAt {h : ℝ} (hh : 0 < h) :
    HasFDerivAt nativeNorthHeight (coordinate 2) (nativeNorthAxis h) := by
  let b := nativeNorthAxis h
  have hξ := (coordinate 2).hasFDerivAt (x := b)
  have hη := (coordinate 3).hasFDerivAt (x := b)
  have hsq := (hξ.pow 2).add (hη.pow 2)
  have hpos : (coordinate 2 b) ^ 2 + (coordinate 3 b) ^ 2 ≠ 0 := by
    simp [b, nativeNorthAxis, hh.ne']
  refine (hsq.sqrt hpos).congr_fderiv ?_
  apply ContinuousLinearMap.ext
  intro k
  simp [b, nativeNorthAxis, Real.sqrt_sq_eq_abs, abs_of_pos hh, nsmul_eq_mul]
  field_simp

private theorem northAxisLatitude_hasFDerivAt {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    HasFDerivAt (fun b => Real.arcsin (nativeNorthHeight b))
      ((1 / Real.sqrt (1 - h ^ 2)) • coordinate 2) (nativeNorthAxis h) := by
  have hb := nativeNorthHeight_axis hh.le
  have hv := Real.hasDerivAt_arcsin (x := nativeNorthHeight (nativeNorthAxis h))
    (by rw [hb]; linarith) (by rw [hb]; exact h₁.ne)
  refine (hv.comp_hasFDerivAt (nativeNorthAxis h) (northAxisHeight_hasFDerivAt hh)).congr_fderiv ?_
  rw [hb]

/-- A continuous diagonal linear map in the ordered coordinates. -/
def nativeNorthDiagonal (d : NativeNorthCoordinates) :
    NativeNorthCoordinates →L[ℝ] NativeNorthCoordinates :=
  ContinuousLinearMap.pi (fun i => d i • coordinate i)

@[simp] theorem nativeNorthDiagonal_apply (d b : NativeNorthCoordinates) (i : Fin 4) :
    nativeNorthDiagonal d b i = d i * b i := rfl

private theorem northAxisLog_hasFDerivAt {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    HasFDerivAt nativeNorthLog
      (nativeNorthDiagonal ![1, 1, 1 / Real.sqrt (1 - h ^ 2), Real.arcsin h / h])
      (nativeNorthAxis h) := by
  let b := nativeNorthAxis h
  have hb : nativeNorthHeight b = h := nativeNorthHeight_axis hh.le
  have hv := Real.hasDerivAt_arcsin (x := nativeNorthHeight b)
    (by rw [hb]; linarith) (by rw [hb]; exact h₁.ne)
  have hk := (hv.div (hasDerivAt_id _) (by rw [hb]; exact hh.ne')).comp_hasFDerivAt b
    (northAxisHeight_hasFDerivAt hh)
  have hξ := hk.mul ((coordinate 2).hasFDerivAt (x := b))
  have hη := hk.mul ((coordinate 3).hasFDerivAt (x := b))
  apply hasFDerivAt_pi''
  intro i
  fin_cases i
  · refine ((coordinate 0).hasFDerivAt (x := b)).congr_fderiv ?_
    apply ContinuousLinearMap.ext
    intro u
    simp
  · refine ((coordinate 1).hasFDerivAt (x := b)).congr_fderiv ?_
    apply ContinuousLinearMap.ext
    intro u
    simp
  · refine hξ.congr_fderiv ?_
    apply ContinuousLinearMap.ext
    intro u
    simp [b, nativeNorthAxis, nativeNorthHeight, Real.sqrt_sq_eq_abs, abs_of_pos hh]
    field_simp [hh.ne']
    ring
  · refine hη.congr_fderiv ?_
    apply ContinuousLinearMap.ext
    intro u
    simp [b, nativeNorthAxis, nativeNorthHeight, Real.sqrt_sq_eq_abs, abs_of_pos hh]

/-- The derivative of the explicit four-variable north map. The third entry is
the radial reflection, and the fourth entry is the sphere's tangential scale. -/
theorem hasFDerivAt_nativeNorthMap_axis {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    HasFDerivAt nativeNorthMap
      ((Real.arcsin h ^ 2)⁻¹ •
        nativeNorthDiagonal ![1, 1, -(1 / Real.sqrt (1 - h ^ 2)), Real.arcsin h / h])
      (nativeNorthAxis h) := by
  let b := nativeNorthAxis h
  have hv := Real.arcsin_pos.mpr hh
  have hρ := (((coordinate 0).hasFDerivAt (x := b)).pow 2).add
    (((coordinate 1).hasFDerivAt (x := b)).pow 2)
  have hρ := hρ.add ((northAxisLatitude_hasFDerivAt hh h₁).pow 2)
  have hρne : nativeNorthRadiusSq b ≠ 0 := by
    rw [nativeNorthRadiusSq_axis hh.le]
    exact pow_ne_zero _ hv.ne'
  have hI := (hasDerivAt_inv hρne).comp_hasFDerivAt b hρ
  refine (hI.smul (northAxisLog_hasFDerivAt hh h₁)).congr_fderiv ?_
  apply ContinuousLinearMap.ext
  intro u
  funext i
  simp only [nativeNorthRadiusSq_axis hh.le, nativeNorthLog_axis hh, b]
  fin_cases i <;> simp [nativeNorthAxis, nativeNorthRadiusSq, nativeNorthHeight,
    Real.sqrt_sq_eq_abs, abs_of_pos hh, nsmul_eq_mul]
  field_simp [hv.ne']
  ring

/-- Raw two-form `(dx¹² - dx³⁴)/√2` on the target coordinates. -/
def nativeNorthRawBeta (a b : NativeNorthCoordinates) : ℝ :=
  ((a 0 * b 1 - a 1 * b 0) - (a 2 * b 3 - a 3 * b 2)) / Real.sqrt 2

/-- Coefficient along the unit receiving anti-self-dual tensor, obtained by
pulling the two raw coefficients back along the linear map. -/
def nativeNorthProjectedCoefficient
    (D : NativeNorthCoordinates →L[ℝ] NativeNorthCoordinates) : ℝ :=
  (nativeNorthRawBeta (D (Pi.single 0 1)) (D (Pi.single 1 1)) -
    nativeNorthRawBeta (D (Pi.single 2 1)) (D (Pi.single 3 1))) / Real.sqrt 2

theorem nativeNorthProjectedCoefficient_diagonal (d : NativeNorthCoordinates) :
    nativeNorthProjectedCoefficient (nativeNorthDiagonal d) =
      (d 0 * d 1 + d 2 * d 3) / 2 := by
  simp [nativeNorthProjectedCoefficient, nativeNorthRawBeta]
  rw [← sub_div, div_div, ← pow_two, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  congr 1
  ring

/-- The receiving coefficient calculated from the derivative of the chart map
equals the scalar expression and is strictly negative on the north axis. -/
theorem nativeNorthStarDefect {h : ℝ} (hh : 0 < h) (h₁ : h < 1) :
    nativeNorthProjectedCoefficient (fderiv ℝ nativeNorthMap (nativeNorthAxis h)) =
      nativeNorthAxisCoefficient h ∧ nativeNorthAxisCoefficient h < 0 := by
  refine ⟨?_, nativeNorthAxisCoefficient_neg hh h₁⟩
  rw [(hasFDerivAt_nativeNorthMap_axis hh h₁).fderiv]
  have hdiag (s : ℝ) (d : NativeNorthCoordinates) :
      s • nativeNorthDiagonal d = nativeNorthDiagonal (s • d) := by
    apply ContinuousLinearMap.ext
    intro u
    funext i
    simp [mul_assoc]
  rw [hdiag, nativeNorthProjectedCoefficient_diagonal]
  simp [nativeNorthAxisCoefficient]
  ring

/-- The actual end-axis point satisfies the two open north-chart radius
conditions and the strict prescribed-end cut. -/
theorem nativeNorthEndAxisWitness {R : ℝ} (hR : 32 ≤ R) :
    let h := 1 / (2 * R)
    let ρ := Real.sqrt (nativeNorthRadiusSq (nativeNorthAxis h))
    0 < ρ ∧ ρ < 1 / 4 ∧ R < 1 / ρ ∧
      nativeNorthProjectedCoefficient (fderiv ℝ nativeNorthMap (nativeNorthAxis h)) < 0 := by
  dsimp only
  have hRpos : 0 < R := by linarith
  have ⟨hh, h₁⟩ := northAxisEndHeight hR
  have hv := Real.arcsin_pos.mpr hh
  have hcut := nativeNorthAxisEndRadius_lt hR
  rw [nativeNorthRadiusSq_axis hh.le, Real.sqrt_sq_eq_abs, abs_of_pos hv]
  have hnear : 1 / R < (1 : ℝ) / 4 := (div_lt_iff₀ hRpos).2 (by linarith)
  have hRcut : R < 1 / Real.arcsin (1 / (2 * R)) := by
    apply (lt_div_iff₀ hv).2
    simpa [mul_comm] using (lt_div_iff₀ hRpos).1 hcut
  have ⟨hEq, hNeg⟩ := nativeNorthStarDefect hh h₁
  exact ⟨hv, hcut.trans hnear, hRcut, hEq.trans_lt hNeg⟩

/-- The specified (1/8) axis point and its actual receiving coefficient. -/
theorem nativeNorthOneEighthAxisWitness :
    let b := nativeNorthAxis (1 / 8)
    let ρ := Real.sqrt (nativeNorthRadiusSq b)
    1 / 8 < ρ ∧ ρ < 1 / 4 ∧
      nativeNorthProjectedCoefficient (fderiv ℝ nativeNorthMap b) < 0 := by
  dsimp only
  have hh : (0 : ℝ) < 1 / 8 := by norm_num
  have ⟨_, hlow, hhigh⟩ := nativeNorthAxisCoefficient_one_eighth
  have ⟨hEq, hNeg⟩ := nativeNorthStarDefect hh (by norm_num)
  rw [nativeNorthRadiusSq_axis hh.le, Real.sqrt_sq_eq_abs, abs_of_pos (Real.arcsin_pos.mpr hh)]
  exact ⟨hlow, hhigh, hEq.trans_lt hNeg⟩

end SmoothPoincare.QAF
