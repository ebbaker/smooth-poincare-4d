import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Topology.Order.IntermediateValue

/-! # The vertical diffeomorphism of a rounded carve

This is the vertical step in CRV E01, between the shear and its inverse.
It uses the nonnegative height and the increasing smooth cutoff with the
two plateaus in that calculation. The inverse function theorem applies
to the joint map, so the inverse depends smoothly on both coordinates.
-/

open Filter Set
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- The properties of the two CRV E01 profiles used by the vertical map. -/
structure RoundedCarveProfile (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  height : E → ℝ
  cutoff : ℝ → ℝ
  smooth_height : ContDiff ℝ ∞ height
  smooth_cutoff : ContDiff ℝ ∞ cutoff
  height_nonneg : ∀ u, 0 ≤ height u
  cutoff_mono : Monotone cutoff
  cutoff_deep : ∀ τ ≤ -(1 / 16 : ℝ), cutoff τ = 0
  cutoff_upper : ∀ τ ≥ -(1 / 32 : ℝ), cutoff τ = 1

namespace RoundedCarveProfile

noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable (P : RoundedCarveProfile E)

theorem cutoff_nonneg (τ : ℝ) : 0 ≤ P.cutoff τ := by
  rw [← P.cutoff_deep (min τ (-(1 / 16 : ℝ))) (min_le_right _ _)]
  exact P.cutoff_mono (min_le_left _ _)

theorem cutoff_le_one (τ : ℝ) : P.cutoff τ ≤ 1 := by
  rw [← P.cutoff_upper (max τ (-(1 / 32 : ℝ))) (le_max_right _ _)]
  exact P.cutoff_mono (le_max_left _ _)

/-- The normal-coordinate expansion along the fiber over `u`. -/
def fiber (u : E) (τ : ℝ) : ℝ :=
  τ + P.cutoff τ * P.height u

theorem le_fiber (u : E) (τ : ℝ) : τ ≤ P.fiber u τ :=
  le_add_of_nonneg_right (mul_nonneg (P.cutoff_nonneg τ) (P.height_nonneg u))

theorem fiber_le_add_height (u : E) (τ : ℝ) : P.fiber u τ ≤ τ + P.height u := by
  unfold fiber
  exact add_le_add (le_refl τ) (mul_le_of_le_one_left (P.height_nonneg u) (P.cutoff_le_one τ))

theorem hasDerivAt_fiber (u : E) (τ : ℝ) :
    HasDerivAt (P.fiber u) (1 + deriv P.cutoff τ * P.height u) τ :=
  (hasDerivAt_id' τ).add
    (((P.smooth_cutoff.differentiable (by simp)) τ).hasDerivAt.mul_const (P.height u))

theorem fiber_deriv_ge_one (u : E) (τ : ℝ) : 1 ≤ deriv (P.fiber u) τ := by
  rw [(P.hasDerivAt_fiber u τ).deriv]
  exact le_add_of_nonneg_right (mul_nonneg P.cutoff_mono.deriv_nonneg (P.height_nonneg u))

theorem fiber_strictMono (u : E) : StrictMono (P.fiber u) := by
  intro a b hab
  unfold fiber
  exact add_lt_add_of_lt_of_le hab (mul_le_mul_of_nonneg_right (P.cutoff_mono hab.le)
    (P.height_nonneg u))

theorem fiber_eq_self_of_deep (u : E) {τ : ℝ} (hτ : τ ≤ -(1 / 16 : ℝ)) : P.fiber u τ = τ := by
  simp [fiber, P.cutoff_deep τ hτ]

theorem fiber_eq_add_of_upper (u : E) {τ : ℝ} (hτ : -(1 / 32 : ℝ) ≤ τ) :
    P.fiber u τ = τ + P.height u := by
  simp [fiber, P.cutoff_upper τ hτ]

@[simp] theorem fiber_zero (u : E) : P.fiber u 0 = P.height u := by
  rw [P.fiber_eq_add_of_upper u (by norm_num), zero_add]

theorem fiber_surjective (u : E) : Function.Surjective (P.fiber u) := by
  intro t
  let a := min t (-(1 / 16 : ℝ))
  let b := max t 0
  have ha : a ≤ t := min_le_left _ _
  have hb : t ≤ b := le_max_left _ _
  have hcont : Continuous (P.fiber u) :=
    continuous_id.add (P.smooth_cutoff.continuous.mul continuous_const)
  have hleft : P.fiber u a ≤ t := by
    rwa [P.fiber_eq_self_of_deep u (min_le_right _ _)]
  have hright : t ≤ P.fiber u b := by
    rw [P.fiber_eq_add_of_upper u ((by norm_num : -(1 / 32 : ℝ) ≤ 0).trans (le_max_right _ _))]
    exact hb.trans (le_add_of_nonneg_right (P.height_nonneg u))
  obtain ⟨τ, _, hτ⟩ :=
    intermediate_value_Icc (ha.trans hb) hcont.continuousOn (show t ∈ Icc _ _ from ⟨hleft, hright⟩)
  exact ⟨τ, hτ⟩

theorem fiber_bijective (u : E) : Function.Bijective (P.fiber u) :=
  ⟨(P.fiber_strictMono u).injective, P.fiber_surjective u⟩

/-- Expansion from the flat collar coordinates to the rounded collar. -/
def forward (p : E × ℝ) : E × ℝ := (p.1, P.fiber p.1 p.2)

theorem forward_bijective : Function.Bijective P.forward := by
  constructor
  · rintro ⟨u, s⟩ ⟨v, t⟩ hp
    have huv : u = v := congrArg Prod.fst hp
    subst v
    have hst : s = t := (P.fiber_strictMono u).injective (congrArg Prod.snd hp)
    exact Prod.ext rfl hst
  · rintro ⟨u, t⟩
    obtain ⟨s, hs⟩ := P.fiber_surjective u t
    exact ⟨(u, s), Prod.ext rfl hs⟩

/-- The single joint inverse of the vertical map, obtained from its bijectivity. -/
def flatten : E × ℝ → E × ℝ := (Equiv.ofBijective P.forward P.forward_bijective).symm

@[simp] theorem forward_flatten (p : E × ℝ) : P.forward (P.flatten p) = p :=
  (Equiv.ofBijective P.forward P.forward_bijective).apply_symm_apply p

@[simp] theorem flatten_forward (p : E × ℝ) : P.flatten (P.forward p) = p :=
  (Equiv.ofBijective P.forward P.forward_bijective).symm_apply_apply p

@[simp] theorem flatten_fst (p : E × ℝ) : (P.flatten p).1 = p.1 := by
  change (P.forward (P.flatten p)).1 = p.1
  exact congrArg Prod.fst (P.forward_flatten p)

/-- The inverse normal coordinate is the unique solution of the fiber equation. -/
theorem fiber_flatten_snd (p : E × ℝ) : P.fiber p.1 (P.flatten p).2 = p.2 := by
  have hp := congrArg Prod.snd (P.forward_flatten p)
  simpa only [forward, P.flatten_fst] using hp

theorem flatten_snd_eq_iff (p : E × ℝ) (τ : ℝ) :
    (P.flatten p).2 = τ ↔ p.2 = P.fiber p.1 τ := by
  rw [← P.fiber_flatten_snd p]
  exact ⟨congrArg (P.fiber p.1), fun h => (P.fiber_strictMono p.1).injective h⟩

theorem flatten_snd_le_target (p : E × ℝ) : (P.flatten p).2 ≤ p.2 := by
  rw [← P.fiber_flatten_snd p]
  exact P.le_fiber p.1 (P.flatten p).2

theorem target_sub_height_le_flatten_snd (p : E × ℝ) :
    p.2 - P.height p.1 ≤ (P.flatten p).2 := by
  rw [← P.fiber_flatten_snd p, sub_le_iff_le_add]
  exact P.fiber_le_add_height p.1 (P.flatten p).2

/-- On the upper plateau the inverse has an explicit translation formula. -/
theorem flatten_snd_eq_sub_of_upper (p : E × ℝ)
    (hp : -(1 / 32 : ℝ) + P.height p.1 ≤ p.2) :
    (P.flatten p).2 = p.2 - P.height p.1 := by
  rw [P.flatten_snd_eq_iff, P.fiber_eq_add_of_upper p.1 ((le_sub_iff_add_le).2 hp)]
  exact (sub_add_cancel _ _).symm

theorem contDiff_forward : ContDiff ℝ ∞ P.forward :=
  contDiff_fst.prodMk (contDiff_snd.add
    ((P.smooth_cutoff.comp contDiff_snd).mul (P.smooth_height.comp contDiff_fst)))

/-- The derivative is block lower triangular with invertible diagonal. -/
private theorem forward_hasFDerivAt_equiv (p : E × ℝ) :
    ∃ D : (E × ℝ) ≃L[ℝ] (E × ℝ),
      HasFDerivAt P.forward (D : (E × ℝ) →L[ℝ] (E × ℝ)) p := by
  let a := 1 + deriv P.cutoff p.2 * P.height p.1
  have ha : 0 < a := by
    dsimp only [a]
    rw [← (P.hasDerivAt_fiber p.1 p.2).deriv]
    exact zero_lt_one.trans_le (P.fiber_deriv_ge_one p.1 p.2)
  let D := (ContinuousLinearEquiv.refl ℝ E).skewProd
    (ContinuousLinearEquiv.unitsEquivAut ℝ (Units.mk0 a ha.ne'))
    (P.cutoff p.2 • fderiv ℝ P.height p.1)
  use D
  have hh := ((P.smooth_height.differentiable (by simp)) p.1).hasFDerivAt.comp p
    (hasFDerivAt_fst (𝕜 := ℝ) (p := p))
  have hχ := ((P.smooth_cutoff.differentiable (by simp)) p.2).hasDerivAt.comp_hasFDerivAt p
    (hasFDerivAt_snd (𝕜 := ℝ) (p := p))
  have hd := (hasFDerivAt_fst (𝕜 := ℝ) (p := p)).prodMk
    ((hasFDerivAt_snd (𝕜 := ℝ) (p := p)).add (hχ.mul hh))
  change HasFDerivAt P.forward _ p at hd
  convert hd using 1
  apply ContinuousLinearMap.ext
  intro v
  apply Prod.ext
  · simp [D]
  · simp [D, a, smul_eq_mul]
    ring

/-- The normal inverse is smooth jointly in the horizontal and vertical coordinates. -/
theorem contDiff_flatten [CompleteSpace E] : ContDiff ℝ ∞ P.flatten := by
  rw [contDiff_iff_contDiffAt]
  intro y
  obtain ⟨p, rfl⟩ := P.forward_bijective.surjective y
  obtain ⟨D, hD⟩ := P.forward_hasFDerivAt_equiv p
  have hs := P.contDiff_forward.contDiffAt (x := p)
  have hne : (∞ : WithTop ℕ∞) ≠ 0 := by simp
  have hlocal := hs.to_localInverse hD hne
  apply hlocal.congr_of_eventuallyEq
  exact (hs.hasStrictFDerivAt' hD hne).localInverse_unique
    (Eventually.of_forall P.flatten_forward)

theorem flatten_snd_le_zero_iff (p : E × ℝ) :
    (P.flatten p).2 ≤ 0 ↔ p.2 ≤ P.height p.1 := by
  rw [← P.fiber_zero p.1, ← P.fiber_flatten_snd p]
  exact (P.fiber_strictMono p.1).le_iff_le.symm

theorem flatten_snd_lt_zero_iff (p : E × ℝ) :
    (P.flatten p).2 < 0 ↔ p.2 < P.height p.1 := by
  rw [← P.fiber_zero p.1, ← P.fiber_flatten_snd p]
  exact (P.fiber_strictMono p.1).lt_iff_lt.symm

theorem flatten_snd_eq_zero_iff (p : E × ℝ) :
    (P.flatten p).2 = 0 ↔ p.2 = P.height p.1 := by
  rw [P.flatten_snd_eq_iff, P.fiber_zero]

theorem flatten_boundary (u : E) : P.flatten (u, P.height u) = (u, 0) := by
  simpa [forward] using P.flatten_forward (u, 0)

theorem forward_eq_self_of_deep (p : E × ℝ) (hp : p.2 ≤ -(1 / 16 : ℝ)) : P.forward p = p :=
  Prod.ext rfl (P.fiber_eq_self_of_deep p.1 hp)

theorem forward_eq_self_of_height_eq_zero (p : E × ℝ) (hp : P.height p.1 = 0) :
    P.forward p = p := Prod.ext rfl (by simp [forward, fiber, hp])

theorem flatten_eq_self_of_deep (p : E × ℝ) (hp : p.2 ≤ -(1 / 16 : ℝ)) : P.flatten p = p := by
  simpa only [P.forward_eq_self_of_deep p hp] using P.flatten_forward p

theorem flatten_eq_self_of_height_eq_zero (p : E × ℝ) (hp : P.height p.1 = 0) :
    P.flatten p = p := by
  simpa only [P.forward_eq_self_of_height_eq_zero p hp] using P.flatten_forward p

end

end RoundedCarveProfile
end SmoothPoincare.MasterTwo
