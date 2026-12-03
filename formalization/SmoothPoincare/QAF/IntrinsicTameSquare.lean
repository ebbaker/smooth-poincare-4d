import SmoothPoincare.QAF.TameHermitianSquare

/-! # The intrinsic tame square in real dimension four

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E07, pointwise component of master R04. Checkout ef772fc2f015.
Independent serving telemetry is unavailable. The argument uses a real continuous
alternating form and an endomorphism squaring to minus the identity. A supplied
basis ordered as two complex pairs fixes the positive orientation.
-/

noncomputable section

open ContinuousAlternatingMap Module

open SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

/-- The invariant component of a real two-form under pullback by the endomorphism. -/
def tameInvariantPart (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm) : PoleTwoForm :=
  (1 / 2 : ℝ) • (F + F.compContinuousLinearMap J)

/-- The anti-invariant component of a real two-form under pullback by the endomorphism. -/
def tameAntiInvariantPart (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm) : PoleTwoForm :=
  (1 / 2 : ℝ) • (F - F.compContinuousLinearMap J)

private theorem tameTwoForm_pullback_apply (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (v w : PoleModel) : (F.compContinuousLinearMap J) ![v, w] = F ![J v, J w] := by
  apply congrArg F
  funext i
  fin_cases i <;> rfl

theorem tameInvariantPart_apply (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (v w : PoleModel) : tameInvariantPart J F ![v, w] = (F ![v, w] + F ![J v, J w]) / 2 := by
  simp only [tameInvariantPart, ContinuousAlternatingMap.smul_apply,
    ContinuousAlternatingMap.add_apply, smul_eq_mul, tameTwoForm_pullback_apply]
  ring

theorem tameAntiInvariantPart_apply (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (v w : PoleModel) : tameAntiInvariantPart J F ![v, w] = (F ![v, w] - F ![J v, J w]) / 2 := by
  simp only [tameAntiInvariantPart, ContinuousAlternatingMap.smul_apply,
    ContinuousAlternatingMap.sub_apply, smul_eq_mul, tameTwoForm_pullback_apply]
  ring

private theorem tameTwoForm_neg_left (F : PoleTwoForm) (v w : PoleModel) :
    F ![-v, w] = -F ![v, w] := by
  change F.curryLeft (-v) ![w] = -(F.curryLeft v) ![w]
  rw [map_neg, ContinuousAlternatingMap.neg_apply]

private theorem tameTwoForm_neg_right (F : PoleTwoForm) (v w : PoleModel) :
    F ![v, -w] = -F ![v, w] := by
  change ((F.curryLeft v).curryLeft (-w)) ![] = -((F.curryLeft v).curryLeft w) ![]
  rw [map_neg, ContinuousAlternatingMap.neg_apply]

private theorem tameTwoForm_add_left (F : PoleTwoForm) (u v w : PoleModel) :
    F ![u + v, w] = F ![u, w] + F ![v, w] := by
  change F.curryLeft (u + v) ![w] = _
  rw [map_add, ContinuousAlternatingMap.add_apply]
  rfl

private theorem tameTwoForm_add_right (F : PoleTwoForm) (u v w : PoleModel) :
    F ![u, v + w] = F ![u, v] + F ![u, w] := by
  change (F.curryLeft u).curryLeft (v + w) ![] = _
  rw [map_add, ContinuousAlternatingMap.add_apply]
  rfl

private theorem tameTwoForm_smul_left (F : PoleTwoForm) (s : ℝ) (v w : PoleModel) :
    F ![s • v, w] = s * F ![v, w] := by
  change F.curryLeft (s • v) ![w] = _
  rw [map_smul, ContinuousAlternatingMap.smul_apply]
  rfl

private theorem tameTwoForm_smul_right (F : PoleTwoForm) (s : ℝ) (v w : PoleModel) :
    F ![v, s • w] = s * F ![v, w] := by
  change (F.curryLeft v).curryLeft (s • w) ![] = _
  rw [map_smul, ContinuousAlternatingMap.smul_apply]
  rfl

private theorem tameTwoForm_swap (F : PoleTwoForm) (v w : PoleModel) :
    F ![w, v] = -F ![v, w] := by
  simpa using F.toAlternatingMap.map_swap (v := ![v, w]) (i := (0 : Fin 2)) (j := 1)
    (by decide)

private theorem tameTwoForm_same (F : PoleTwoForm) (v : PoleModel) :
    F ![v, v] = 0 :=
  F.map_eq_zero_of_eq _ (i := (0 : Fin 2)) (j := 1) rfl (by decide)

private theorem tameTwoForm_ext {F G : PoleTwoForm}
    (h : ∀ v w, F ![v, w] = G ![v, w]) : F = G := by
  apply ContinuousAlternatingMap.ext
  intro m
  have hm : m = ![m 0, m 1] := by
    funext i
    fin_cases i <;> rfl
  rw [hm]
  exact h _ _

/-- The half-sum and half-difference recover the original alternating form. -/
theorem tameInvariantPart_add_antiInvariantPart
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm) :
    tameInvariantPart J F + tameAntiInvariantPart J F = F := by
  apply tameTwoForm_ext
  intro v w
  rw [ContinuousAlternatingMap.add_apply, tameInvariantPart_apply, tameAntiInvariantPart_apply]
  ring

/-- Pullback by a complex structure fixes the invariant component. -/
theorem tameInvariantPart_comp (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) :
    (tameInvariantPart J F).compContinuousLinearMap J = tameInvariantPart J F := by
  apply tameTwoForm_ext
  intro v w
  rw [tameTwoForm_pullback_apply, tameInvariantPart_apply, tameInvariantPart_apply,
    hJ, hJ, tameTwoForm_neg_left, tameTwoForm_neg_right, neg_neg, add_comm]

/-- Pullback by a complex structure negates the anti-invariant component. -/
theorem tameAntiInvariantPart_comp (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) :
    (tameAntiInvariantPart J F).compContinuousLinearMap J = -tameAntiInvariantPart J F := by
  apply tameTwoForm_ext
  intro v w
  rw [tameTwoForm_pullback_apply, ContinuousAlternatingMap.neg_apply,
    tameAntiInvariantPart_apply, tameAntiInvariantPart_apply, hJ, hJ,
    tameTwoForm_neg_left, tameTwoForm_neg_right, neg_neg]
  ring

/-- The invariant component gives the original taming evaluation. -/
theorem tameInvariantPart_apply_pair (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (v : PoleModel) :
    tameInvariantPart J F ![v, J v] = F ![v, J v] := by
  rw [tameInvariantPart_apply, hJ, tameTwoForm_neg_right, tameTwoForm_swap F v (J v), neg_neg]
  ring

/-- The anti-invariant component vanishes on each complex line. -/
theorem tameAntiInvariantPart_apply_pair (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (v : PoleModel) :
    tameAntiInvariantPart J F ![v, J v] = 0 := by
  rw [tameAntiInvariantPart_apply, hJ, tameTwoForm_neg_right, tameTwoForm_swap F v (J v),
    neg_neg, sub_self, zero_div]

/-- The off-diagonal evaluations of an invariant two-form in a complex-paired
basis are determined by its two evaluations on the first basis vector. -/
theorem tameInvariant_coordinates (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3) :
    let H := tameInvariantPart J F
    H ![b 1, b 3] = H ![b 0, b 2] ∧ H ![b 1, b 2] = -H ![b 0, b 3] := by
  let H := tameInvariantPart J F
  have hfix (v w : PoleModel) : H ![J v, J w] = H ![v, w] := by
    rw [← tameTwoForm_pullback_apply, tameInvariantPart_comp J F hJ]
  have hb32 : J (b 3) = -b 2 := by rw [← hb23, hJ]
  constructor
  · simpa only [hb01, hb23] using hfix (b 0) (b 2)
  · have h := hfix (b 0) (b 3)
    rw [hb01, hb32, tameTwoForm_neg_right] at h
    rw [← h, neg_neg]

private theorem tameAntiInvariant_coordinates
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3) :
    let B := tameAntiInvariantPart J F
    B ![b 0, b 1] = 0 ∧ B ![b 2, b 3] = 0 ∧
      B ![b 1, b 3] = -B ![b 0, b 2] ∧ B ![b 1, b 2] = B ![b 0, b 3] := by
  let B := tameAntiInvariantPart J F
  have hneg (v w : PoleModel) : B ![J v, J w] = -B ![v, w] := by
    rw [← tameTwoForm_pullback_apply, tameAntiInvariantPart_comp J F hJ,
      ContinuousAlternatingMap.neg_apply]
  have hb32 : J (b 3) = -b 2 := by rw [← hb23, hJ]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← hb01, tameAntiInvariantPart_apply_pair J F hJ]
  · rw [← hb23, tameAntiInvariantPart_apply_pair J F hJ]
  · simpa only [hb01, hb23] using hneg (b 0) (b 2)
  · have h := hneg (b 0) (b 3)
    rw [hb01, hb32, tameTwoForm_neg_right] at h
    exact neg_injective h

/-- The square of the anti-invariant component equals the sum of its six squared
coefficients in a complex-paired basis, here expressed using its two free coefficients. -/
theorem tameAntiInvariantPart_wedge_square
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3) :
    let B := tameAntiInvariantPart J F
    (B ∧[ℝ] B) b = 2 * (B ![b 0, b 2] ^ 2 + B ![b 0, b 3] ^ 2) := by
  obtain ⟨h01, h23, h13, h12⟩ := tameAntiInvariant_coordinates J F b hJ hb01 hb23
  simpa only [mul_zero, zero_mul, zero_add] using
    tameHermitian_wedge_square (tameAntiInvariantPart J F) b h01 h23 rfl h13 rfl h12

/-- The six squared coefficients are the squared two-form norm when the paired basis is
unitary for the chosen metric. -/
theorem tameAntiInvariantPart_wedge_square_eq_sum_sq
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3) :
    let B := tameAntiInvariantPart J F
    (B ∧[ℝ] B) b = B ![b 0, b 1] ^ 2 + B ![b 0, b 2] ^ 2 + B ![b 0, b 3] ^ 2 +
      B ![b 1, b 2] ^ 2 + B ![b 1, b 3] ^ 2 + B ![b 2, b 3] ^ 2 := by
  dsimp only
  obtain ⟨h01, h23, h13, h12⟩ := tameAntiInvariant_coordinates J F b hJ hb01 hb23
  rw [tameAntiInvariantPart_wedge_square J F b hJ hb01 hb23, h01, h23, h13, h12]
  ring

/-- Transport the unhalved square by the determinant of the new ordered vectors. -/
theorem tame_wedge_square_change_basis (F : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel)
    (c : Fin 4 → PoleModel) : (F ∧[ℝ] F) c = (F ∧[ℝ] F) b * b.det c := by
  let square := (F ∧[ℝ] F).toAlternatingMap
  have hdet := congrArg (fun w : PoleModel [⋀^Fin 4]→ₗ[ℝ] ℝ => w c)
    (square.eq_smul_basis_det b)
  exact hdet

/-- In a complex-paired basis the square is the sum of the intrinsic invariant and
anti-invariant squares. The identity holds after evaluation in any ordered frame. -/
theorem tame_wedge_square_eq_invariant_add_antiInvariant
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3) (c : Fin 4 → PoleModel) :
    let H := tameInvariantPart J F
    let B := tameAntiInvariantPart J F
    (F ∧[ℝ] F) c = (H ∧[ℝ] H) c + (B ∧[ℝ] B) c := by
  dsimp only
  let H := tameInvariantPart J F
  let B := tameAntiInvariantPart J F
  change (F ∧[ℝ] F) c = (H ∧[ℝ] H) c + (B ∧[ℝ] B) c
  obtain ⟨hh13, hh12⟩ := tameInvariant_coordinates J F b hJ hb01 hb23
  obtain ⟨hb01', hb23', hb13, hb12⟩ := tameAntiInvariant_coordinates J F b hJ hb01 hb23
  change H ![b 1, b 3] = H ![b 0, b 2] at hh13
  change H ![b 1, b 2] = -H ![b 0, b 3] at hh12
  change B ![b 0, b 1] = 0 at hb01'
  change B ![b 2, b 3] = 0 at hb23'
  change B ![b 1, b 3] = -B ![b 0, b 2] at hb13
  change B ![b 1, b 2] = B ![b 0, b 3] at hb12
  rw [tame_wedge_square_change_basis F b c, tame_wedge_square_change_basis H b c,
    tame_wedge_square_change_basis B b c]
  suffices h : (F ∧[ℝ] F) b = (H ∧[ℝ] H) b + (B ∧[ℝ] B) b by rw [h, add_mul]
  have hsum (v w : PoleModel) : F ![v, w] = H ![v, w] + B ![v, w] := by
    rw [← ContinuousAlternatingMap.add_apply, tameInvariantPart_add_antiInvariantPart]
  simp only [enclosingFrame_wedge_square, enclosingFramePfaffian, hsum, hh13, hh12,
    hb01', hb23', hb13, hb12, add_zero, zero_mul]
  ring

/-- The invariant square is twice the Hermitian determinant in a complex-paired
basis. The two off-diagonal evaluations can be nonzero. -/
theorem tameInvariantPart_wedge_square
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3) :
    let H := tameInvariantPart J F
    (H ∧[ℝ] H) b = 2 * (H ![b 0, b 1] * H ![b 2, b 3] -
      H ![b 0, b 2] ^ 2 - H ![b 0, b 3] ^ 2) := by
  dsimp only
  obtain ⟨h13, h12⟩ := tameInvariant_coordinates J F b hJ hb01 hb23
  rw [enclosingFrame_wedge_square, enclosingFramePfaffian, h13, h12]
  ring

/-- Strict taming gives a positive invariant square in the complex orientation. -/
theorem tameInvariantPart_wedge_square_pos
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3)
    (htame : ∀ v ≠ 0, 0 < F ![v, J v]) (c : Fin 4 → PoleModel) (hc : 0 < b.det c) :
    let H := tameInvariantPart J F
    0 < (H ∧[ℝ] H) c := by
  let H := tameInvariantPart J F
  change 0 < (H ∧[ℝ] H) c
  let a := H ![b 0, b 1]
  let d := H ![b 2, b 3]
  let p := H ![b 0, b 2]
  let q := H ![b 0, b 3]
  have hH (v : PoleModel) (hv : v ≠ 0) : 0 < H ![v, J v] := by
    rw [tameInvariantPart_apply_pair J F hJ]
    exact htame v hv
  have hd : 0 < d := by
    rw [show d = H ![b 2, b 3] from rfl, ← hb23]
    exact hH (b 2) (b.ne_zero 2)
  obtain ⟨h13, h12⟩ := tameInvariant_coordinates J F b hJ hb01 hb23
  change H ![b 1, b 3] = p at h13
  change H ![b 1, b 2] = -q at h12
  have h21 : H ![b 2, b 1] = q := by rw [tameTwoForm_swap, h12, neg_neg]
  have h31 : H ![b 3, b 1] = -p := by rw [tameTwoForm_swap, h13]
  have h32 : H ![b 3, b 2] = -d := tameTwoForm_swap H (b 2) (b 3)
  have hb32 : J (b 3) = -b 2 := by rw [← hb23, hJ]
  -- Complete the Hermitian square using the positive last diagonal entry.
  let u := d • b 0 + (-q) • b 2 + p • b 3
  have huCoord : b.coord 0 u = d := by simp [u]
  have hu : u ≠ 0 := by
    intro hz
    rw [hz, _root_.map_zero] at huCoord
    exact hd.ne' huCoord.symm
  have hJu : J u = d • b 1 + (-q) • b 3 + (-p) • b 2 := by
    simp [u, hb01, hb23, hb32]
  have heval : H ![u, J u] = d * (a * d - p ^ 2 - q ^ 2) := by
    rw [hJu]
    simp only [u, tameTwoForm_add_left, tameTwoForm_add_right, tameTwoForm_smul_left,
      tameTwoForm_smul_right, tameTwoForm_same, h21, h31, h32]
    ring
  have hdet : 0 < a * d - p ^ 2 - q ^ 2 :=
    (mul_pos_iff_of_pos_left hd).mp (heval ▸ hH u hu)
  rw [tame_wedge_square_change_basis H b c, tameInvariantPart_wedge_square J F b hJ hb01 hb23]
  exact mul_pos (mul_pos (by norm_num : (0 : ℝ) < 2) hdet) hc

/-- The anti-invariant square is nonnegative in positively oriented coordinates. -/
theorem tameAntiInvariantPart_wedge_square_nonneg
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3)
    (c : Fin 4 → PoleModel) (hc : 0 < b.det c) :
    let B := tameAntiInvariantPart J F
    0 ≤ (B ∧[ℝ] B) c := by
  dsimp only
  rw [tame_wedge_square_change_basis _ b c, tameAntiInvariantPart_wedge_square J F b hJ hb01 hb23]
  positivity

/-- The unhalved square of a strictly taming form is positive and dominates the
actual anti-invariant square in positively oriented coordinates. -/
theorem tame_wedge_square_pos_and_antiInvariant_bound
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (b : Basis (Fin 4) ℝ PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hb01 : J (b 0) = b 1) (hb23 : J (b 2) = b 3)
    (htame : ∀ v ≠ 0, 0 < F ![v, J v]) (c : Fin 4 → PoleModel) (hc : 0 < b.det c) :
    let B := tameAntiInvariantPart J F
    0 < (F ∧[ℝ] F) c ∧ (B ∧[ℝ] B) c ≤ (F ∧[ℝ] F) c := by
  dsimp only
  rw [tame_wedge_square_eq_invariant_add_antiInvariant J F b hJ hb01 hb23 c]
  have hH := tameInvariantPart_wedge_square_pos J F b hJ hb01 hb23 htame c hc
  have hB := tameAntiInvariantPart_wedge_square_nonneg J F b hJ hb01 hb23 c hc
  exact ⟨add_pos_of_pos_of_nonneg hH hB, le_add_of_nonneg_left hH.le⟩

end SmoothPoincare.QAF
