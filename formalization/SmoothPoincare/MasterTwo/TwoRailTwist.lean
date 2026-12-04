import SmoothPoincare.MasterTwo.TwistColorings

/-! # The two ordered crossings of a physical full twist

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Formal 03 R16, owner 19 R09 on the B49 fourth disk. The supplied page
labels are positive in the page convention. The native longitude has word
`b * a` at the lower end of the two crossings. Identification with the
drilling torus and the framed knot is the separate material calculation.
Actual serving variant and realized effort unavailable.
-/

namespace SmoothPoincare.MasterTwo.TwoRailTwist

open CrossingCircleFilling

variable {T : Type*} [Group T]

/-- A is high first and B second, with a positive exponent in both rows. -/
def positiveCrossings (a b : T) : T × T :=
  let nextA := b * a * b⁻¹
  (nextA, nextA * b * nextA⁻¹)

/-- Conjugate the two incoming colors by the same signed power of the
based disk boundary, read in right-then-left order. -/
def turn (n : ℤ) (a b : T) : T × T :=
  (MulAut.conj ((b * a) ^ n) a, MulAut.conj ((b * a) ^ n) b)

theorem turn_one (a b : T) : turn 1 a b = positiveCrossings a b := by
  apply Prod.ext <;> simp only [turn, positiveCrossings, zpow_one, MulAut.conj_apply] <;> group

theorem diskWord_turn (n : ℤ) (a b : T) : (turn n a b).2 * (turn n a b).1 = b * a := by
  change MulAut.conj _ b * MulAut.conj _ a = b * a
  rw [← map_mul, MulAut.conj_apply, mul_inv_eq_iff_eq_mul]
  exact ((Commute.refl (b * a)).zpow_left n).eq

theorem turn_add (m n : ℤ) (a b : T) :
    turn m (turn n a b).1 (turn n a b).2 = turn (m + n) a b := by
  unfold turn
  rw [← map_mul, show MulAut.conj ((b * a) ^ n) (b * a) = b * a by
    simpa only [turn, ← map_mul] using diskWord_turn n a b, zpow_add, map_mul]
  rfl

theorem positiveCrossings_fixed_iff (a b : T) :
    positiveCrossings a b = (a, b) ↔ Commute a b := by
  constructor
  · intro h
    have ha := congrArg Prod.fst h
    change b * a * b⁻¹ = a at ha
    exact ((mul_inv_eq_iff_eq_mul.mp ha).symm : a * b = b * a)
  · intro h
    have ha : b * a * b⁻¹ = a := mul_inv_eq_iff_eq_mul.mpr h.symm.eq
    have hb : a * b * a⁻¹ = b := mul_inv_eq_iff_eq_mul.mpr h.eq
    simp only [positiveCrossings, ha, hb]

/-- Starting with a representation of the actual +1 filling, transferring
its *entire drilled restriction* to the restoration tests the disk longitude. -/
theorem restoration_iff {D : Type*} [Group D] (holes : Set D) (μ l : D)
    (ρ : SignedFilling holes μ l 1 →* T) :
    let f := ρ.comp (fillingProjection holes μ l 1)
    (∃! ψ : SignedFilling holes μ l 0 →* T,
      ψ.comp (fillingProjection holes μ l 0) = f) ↔ f l = 1 := by
  dsimp only
  let f := ρ.comp (fillingProjection holes μ l 1)
  have h : ∃! ψ : SignedFilling holes μ l 1 →* T,
      ψ.comp (fillingProjection holes μ l 1) = f :=
    ⟨ρ, rfl, fun _ hψ => QuotientGroup.monoidHom_ext _ hψ⟩
  obtain ⟨hf, hμ⟩ := (factorization_iff holes μ l 1 f).mp h
  change (∃! ψ : SignedFilling holes μ l 0 →* T,
    ψ.comp (fillingProjection holes μ l 0) = f) ↔ f l = 1
  rw [factorization_iff, and_iff_right hf, hμ]
  simp

/-- Two representations of the same knot exterior that read its based
meridian and framed longitude as (a,1) and (a,a) give the full kernel
of the paired peripheral reading on integer slope coordinates. -/
theorem paired_peripheral_kernel {K : Type*} [Group K] (ρ σ : K →* T)
    (μ l : K) (a : T) (hρμ : ρ μ = a) (hρl : ρ l = 1)
    (hσμ : σ μ = a) (hσl : σ l = a) (p q : ℤ) :
    (ρ (μ ^ p * l ^ q) = 1 ∧ σ (μ ^ p * l ^ q) = 1) ↔
      (orderOf a : ℤ) ∣ p ∧ (orderOf a : ℤ) ∣ q := by
  simp only [map_mul, map_zpow, hρμ, hρl, hσμ, hσl, one_zpow, mul_one,
    ← zpow_add, ← orderOf_dvd_iff_zpow_eq_one]
  exact ⟨fun ⟨hp, hpq⟩ => ⟨hp, (dvd_add_right hp).mp hpq⟩,
    fun ⟨hp, hq⟩ => ⟨hp, dvd_add hp hq⟩⟩

/-- The even and odd pairs compare longitude exponents (0,-1) and (1,-1)
respectively. Both comparisons have nonsingular matrix modulo three. -/
theorem parity_peripheral_kernel {K T : Type*} [Group K] [Group T] (ρ σ : K →* T)
    (μ l : K) (a : T) (ha : orderOf a = 3) (hρμ : ρ μ = a)
    (hσμ : σ μ = a) (hρl : ρ l = 1 ∨ ρ l = a) (hσl : σ l = a⁻¹) (p q : ℤ) :
    (ρ (μ ^ p * l ^ q) = 1 ∧ σ (μ ^ p * l ^ q) = 1) ↔ (3 : ℤ) ∣ p ∧ 3 ∣ q := by
  have hz (k : ℤ) : a ^ k = 1 ↔ (3 : ℤ) ∣ k := by
    rw [← orderOf_dvd_iff_zpow_eq_one, ha]
    rfl
  rcases hρl with h | h <;>
    simp only [map_mul, map_zpow, hρμ, hσμ, h, hσl, one_zpow, mul_one, inv_zpow',
      ← zpow_add, hz] <;> omega

/-- Given one longitude-order-five detector in each of the five centered
fillings, every integer filling detects the same outside knot meridian.
Different residue classes may use different drilled representations. -/
theorem detects_all_five {D : Type*} [Group D] (holes : Set D) (μ l knot : D)
    (base : ∀ i : Fin 5, let m := (i.val : ℤ) - 2
      ∃ ρ : SignedFilling holes μ l m →* T,
        orderOf (ρ (fillingProjection holes μ l m l)) = 5 ∧
        ρ (fillingProjection holes μ l m knot) ≠ 1) (n : ℤ) :
    ∃ ψ : SignedFilling holes μ l n →* T, ψ (fillingProjection holes μ l n knot) ≠ 1 := by
  let i : Fin 5 := ⟨((n + 2) % 5).toNat, by omega⟩
  let m := (i.val : ℤ) - 2
  obtain ⟨ρ, horder, hknot⟩ := base i
  change orderOf (ρ (fillingProjection holes μ l m l)) = 5 at horder
  have hres : n ≡ m [ZMOD 5] := by
    change n % 5 = ((↑((n + 2) % 5).toNat : ℤ) - 2) % 5
    omega
  obtain ⟨ψ, hψ, _⟩ := (TwistColorings.sameRestriction_iff holes μ l m n ρ).mpr (by
    simpa only [MonoidHom.comp_apply, horder, Nat.cast_ofNat] using hres)
  exact ⟨ψ, (DFunLike.congr_fun hψ knot).symm ▸ hknot⟩

end SmoothPoincare.MasterTwo.TwoRailTwist
