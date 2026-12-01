import SmoothPoincare.MasterTwo.FirstCapLocalizedObservation

/-! # A cap direction coupled to a disjoint exterior direction

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
-/

noncomputable section

open Set
open scoped InnerProductSpace

namespace SmoothPoincare.MasterTwo

/-- The two projected norms for the residual and observation kernel, using
the unnormalized mixed direction's pairings `p` and `q`. -/
def exteriorCoupledObservationRadius (E K N p q : ℝ) : ℝ :=
  Real.sqrt (E ^ 2 - p ^ 2 / N ^ 2) * Real.sqrt (K ^ 2 - q ^ 2 / N ^ 2)

/-- The left side compares the exact projected radius with its centre.
Orthogonal cap and exterior energies split as `N² = a² + b²`. The two
summands on the right are the separate squared Cauchy–Schwarz defects. -/
theorem exteriorCoupledObservation_radiusSq_sub_centreSq {E K N a b p q : ℝ}
    (hN : 0 < N) (hNorm : N ^ 2 = a ^ 2 + b ^ 2)
    (hp : p ^ 2 ≤ E ^ 2 * b ^ 2) (hq : q ^ 2 ≤ K ^ 2 * a ^ 2) :
    exteriorCoupledObservationRadius E K N p q ^ 2 - (p * q / N ^ 2) ^ 2 =
      (K ^ 2 * (E ^ 2 * b ^ 2 - p ^ 2) + E ^ 2 * (K ^ 2 * a ^ 2 - q ^ 2)) / N ^ 2 := by
  have hE : 0 ≤ E ^ 2 - p ^ 2 / N ^ 2 := by
    apply sub_nonneg.mpr
    apply (div_le_iff₀ (sq_pos_of_pos hN)).2
    exact hp.trans (mul_le_mul_of_nonneg_left (by linarith only [hNorm, sq_nonneg a]) (sq_nonneg E))
  have hK : 0 ≤ K ^ 2 - q ^ 2 / N ^ 2 := by
    apply sub_nonneg.mpr
    apply (div_le_iff₀ (sq_pos_of_pos hN)).2
    exact hq.trans (mul_le_mul_of_nonneg_left (by linarith only [hNorm, sq_nonneg b]) (sq_nonneg K))
  unfold exteriorCoupledObservationRadius
  rw [mul_pow, Real.sq_sqrt hE, Real.sq_sqrt hK]
  calc
    _ = (E ^ 2 * K ^ 2 * N ^ 2 - K ^ 2 * p ^ 2 - E ^ 2 * q ^ 2) / N ^ 2 := by
      field_simp [hN.ne']
      ring
    _ = _ := by rw [hNorm]; ring

/-- The projected interval contains zero for every cap-plus-exterior mix
when the residual sees only the exterior piece and the observation sees
only the cap piece. -/
theorem exteriorCoupledObservation_absCentre_le_radius {E K N a b p q : ℝ}
    (hN : 0 < N) (hNorm : N ^ 2 = a ^ 2 + b ^ 2)
    (hp : p ^ 2 ≤ E ^ 2 * b ^ 2) (hq : q ^ 2 ≤ K ^ 2 * a ^ 2) :
    |p * q / N ^ 2| ≤ exteriorCoupledObservationRadius E K N p q := by
  have h := exteriorCoupledObservation_radiusSq_sub_centreSq hN hNorm hp hq
  have hNumerator : 0 ≤ K ^ 2 * (E ^ 2 * b ^ 2 - p ^ 2) + E ^ 2 * (K ^ 2 * a ^ 2 - q ^ 2) :=
    add_nonneg (mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hp)) (mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hq))
  apply abs_le_of_sq_le_sq _ (by unfold exteriorCoupledObservationRadius; positivity)
  linarith only [h, div_nonneg hNumerator (sq_nonneg N)]

/-- If at least `ε` of the residual's squared norm lies off the exterior
direction's support, its restricted Cauchy–Schwarz bound gives an explicit
gap between the squared radius and the squared centre. -/
theorem exteriorCoupledObservation_gap_of_unused_energy {E K N a b p q ε : ℝ}
    (hN : 0 < N) (hNorm : N ^ 2 = a ^ 2 + b ^ 2) (hε : 0 ≤ ε)
    (hp : p ^ 2 ≤ (E ^ 2 - ε) * b ^ 2) (hq : q ^ 2 ≤ K ^ 2 * a ^ 2) :
    K ^ 2 * ε * b ^ 2 / N ^ 2 ≤
      exteriorCoupledObservationRadius E K N p q ^ 2 - (p * q / N ^ 2) ^ 2 := by
  have hp' := hp.trans (mul_le_mul_of_nonneg_right (sub_le_self (E ^ 2) hε) (sq_nonneg b))
  rw [exteriorCoupledObservation_radiusSq_sub_centreSq hN hNorm hp' hq]
  apply (div_le_div_iff_of_pos_right (sq_pos_of_pos hN)).2
  have hGap : ε * b ^ 2 ≤ E ^ 2 * b ^ 2 - p ^ 2 := by linarith only [hp]
  have hRest : 0 ≤ E ^ 2 * (K ^ 2 * a ^ 2 - q ^ 2) := mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hq)
  simpa only [mul_assoc] using le_add_of_le_of_nonneg (mul_le_mul_of_nonneg_left hGap (sq_nonneg K)) hRest

/-- For positive residual and kernel norms, equality occurs exactly when
both component estimates saturate. -/
theorem exteriorCoupledObservation_radius_eq_absCentre_iff {E K N a b p q : ℝ}
    (hE : 0 < E) (hK : 0 < K) (hN : 0 < N) (hNorm : N ^ 2 = a ^ 2 + b ^ 2)
    (hp : p ^ 2 ≤ E ^ 2 * b ^ 2) (hq : q ^ 2 ≤ K ^ 2 * a ^ 2) :
    exteriorCoupledObservationRadius E K N p q = |p * q / N ^ 2| ↔
      p ^ 2 = E ^ 2 * b ^ 2 ∧ q ^ 2 = K ^ 2 * a ^ 2 := by
  have h := exteriorCoupledObservation_radiusSq_sub_centreSq hN hNorm hp hq
  constructor
  · intro heq
    rw [heq, sq_abs, sub_self] at h
    have hzero := (div_eq_zero_iff.mp h.symm).resolve_right (sq_pos_of_pos hN).ne'
    have hLeft : 0 ≤ K ^ 2 * (E ^ 2 * b ^ 2 - p ^ 2) := mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hp)
    have hRight : 0 ≤ E ^ 2 * (K ^ 2 * a ^ 2 - q ^ 2) := mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hq)
    have hLeftZero : K ^ 2 * (E ^ 2 * b ^ 2 - p ^ 2) = 0 := by linarith only [hzero, hLeft, hRight]
    have hRightZero : E ^ 2 * (K ^ 2 * a ^ 2 - q ^ 2) = 0 := by linarith only [hzero, hLeft, hRight]
    exact ⟨(sub_eq_zero.mp ((mul_eq_zero.mp hLeftZero).resolve_left (sq_pos_of_pos hK).ne')).symm,
      (sub_eq_zero.mp ((mul_eq_zero.mp hRightZero).resolve_left (sq_pos_of_pos hE).ne')).symm⟩
  · rintro ⟨hp', hq'⟩
    rw [hp', hq', sub_self, sub_self, mul_zero, mul_zero, add_zero, zero_div] at h
    apply (sq_eq_sq₀ (by unfold exteriorCoupledObservationRadius; positivity) (abs_nonneg _)).mp
    rw [sq_abs]
    exact sub_eq_zero.mp h

/-- A nonzero exterior pairing and a nonzero cap observation give a
nonzero projected centre for every nonzero mixing coefficient. -/
theorem exteriorCoupledObservation_centre_ne_zero {t P q N : ℝ}
    (hN : 0 < N) (ht : t ≠ 0) (hP : P ≠ 0) (hq : q ≠ 0) :
    -t * P * q / N ^ 2 ≠ 0 :=
  div_ne_zero (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr ht) hP) hq) (sq_pos_of_pos hN).ne'

/-- Apply the one-direction estimate to the sum of two orthogonal vectors
with opposite visibility to the residual and kernel. The interval for the
actual inner product contains zero. Disjoint supports give the three
orthogonality inputs in the physical application. -/
theorem exteriorCoupledObservation_disjointDirections
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (cap ext R K : H) (hCap : cap ≠ 0) (hSep : ⟪cap, ext⟫_ℝ = 0)
    (hResidual : ⟪cap, R⟫_ℝ = 0) (hKernel : ⟪ext, K⟫_ℝ = 0) :
    let N := ‖cap + ext‖
    let p := ⟪ext, R⟫_ℝ
    let q := ⟪cap, K⟫_ℝ
    |⟪K, R⟫_ℝ - p * q / N ^ 2| ≤ exteriorCoupledObservationRadius ‖R‖ ‖K‖ N p q ∧
      |p * q / N ^ 2| ≤ exteriorCoupledObservationRadius ‖R‖ ‖K‖ N p q := by
  let N := ‖cap + ext‖
  let p := ⟪ext, R⟫_ℝ
  let q := ⟪cap, K⟫_ℝ
  have hNorm : N ^ 2 = ‖cap‖ ^ 2 + ‖ext‖ ^ 2 := by
    simp [N, norm_add_sq_real, hSep]
  have hN : 0 < N := by
    apply norm_pos_iff.mpr
    intro h
    have hZero : N = 0 := by simp [N, h]
    linarith only [hNorm, sq_pos_of_pos (norm_pos_iff.mpr hCap), sq_nonneg ‖ext‖,
      show N ^ 2 = 0 by simp [hZero]]
  have hCS (u w : H) : ⟪u, w⟫_ℝ ^ 2 ≤ ‖w‖ ^ 2 * ‖u‖ ^ 2 := by
    calc
      ⟪u, w⟫_ℝ ^ 2 = |⟪u, w⟫_ℝ| ^ 2 := (sq_abs _).symm
      _ ≤ (‖u‖ * ‖w‖) ^ 2 := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm u w) 2
      _ = _ := by ring
  let v := N⁻¹ • (cap + ext)
  have hUnit : ‖v‖ = 1 := by
    change ‖N⁻¹ • (cap + ext)‖ = 1
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr hN.le)]
    exact inv_mul_cancel₀ hN.ne'
  have hp : ⟪v, R⟫_ℝ = p / N := by
    simp [v, p, real_inner_smul_left, inner_add_left, hResidual, div_eq_mul_inv, mul_comm]
  have hq : ⟪v, K⟫_ℝ = q / N := by
    simp [v, q, real_inner_smul_left, inner_add_left, hKernel, div_eq_mul_inv, mul_comm]
  have h := firstCapProjectedObservation_absBound v R K hUnit
  rw [hp, hq, div_mul_div_comm, ← pow_two, div_pow, div_pow] at h
  exact ⟨h, exteriorCoupledObservation_absCentre_le_radius hN hNorm (hCS ext R) (hCS cap K)⟩

/-- Once the computed interval contains zero at each face point, validated
interpolation floors and a uniform radius cannot give a strict signed
margin. The fixed sign is represented by the signed centre in the inputs. -/
theorem exteriorCoupledObservation_noStrictFaceMargin
    {centre radius : PilotProductChart → ℝ} {diskMargin angularMargin charge : ℝ}
    (hCentre : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, |centre z| ≤ radius z)
    (hCharge : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, radius z ≤ charge)
    (hDisk : ∀ z ∈ pilotProperPatchDiskFace, diskMargin ≤ centre z)
    (hAngular : ∀ z ∈ pilotProperPatchAngularFace, angularMargin ≤ centre z)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace) :
    min diskMargin angularMargin - charge - 1/256 < 0 := by
  have hFloor : min diskMargin angularMargin ≤ centre z := by
    rcases hz with hd | ha
    · exact (min_le_left _ _).trans (hDisk z hd)
    · exact (min_le_right _ _).trans (hAngular z ha)
  have hBound := hFloor.trans ((le_abs_self _).trans ((hCentre z hz).trans (hCharge z hz)))
  linarith only [hBound]

end SmoothPoincare.MasterTwo
