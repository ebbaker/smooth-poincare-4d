import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic

/-! # Unit total degree for a finite chamber decomposition -/

open scoped BigOperators

namespace SmoothPoincare.MasterTwo

/-- A weighted sum of positive integer degrees with total one has one component,
with multiplicity and degree both one. -/
theorem chamberWeights_eq_one {ι : Type*} {components : Finset ι} {multiplicity degree : ι → ℤ}
    (hMultiplicity : ∀ i ∈ components, 0 < multiplicity i)
    (hDegree : ∀ i ∈ components, 0 < degree i)
    (hTotal : ∑ i ∈ components, multiplicity i * degree i = 1) :
    components.card = 1 ∧ ∀ i ∈ components, multiplicity i = 1 ∧ degree i = 1 := by
  classical
  have hCardLe : (components.card : ℤ) ≤ 1 := calc
    (components.card : ℤ) = ∑ i ∈ components, (1 : ℤ) := by simp
    _ ≤ ∑ i ∈ components, multiplicity i * degree i :=
      Finset.sum_le_sum fun i hi =>
        Int.add_one_le_iff.mpr (mul_pos (hMultiplicity i hi) (hDegree i hi))
    _ = 1 := hTotal
  have hNonempty : components.Nonempty := by
    by_contra h
    simp [Finset.not_nonempty_iff_eq_empty.mp h] at hTotal
  have hCardPos := Finset.card_pos.mpr hNonempty
  have hCard : components.card = 1 := by omega
  refine ⟨hCard, ?_⟩
  obtain ⟨j, rfl⟩ := Finset.card_eq_one.mp hCard
  intro i hi
  have hij : i = j := Finset.mem_singleton.mp hi
  subst i
  have hm : 1 ≤ multiplicity j := Int.add_one_le_iff.mpr (hMultiplicity j hi)
  have hn : 1 ≤ degree j := Int.add_one_le_iff.mpr (hDegree j hi)
  have hProduct : multiplicity j * degree j = 1 := by simpa using hTotal
  have hmLe : multiplicity j ≤ 1 := by
    simpa [hProduct] using mul_le_mul_of_nonneg_left hn (hMultiplicity j hi).le
  have hnLe : degree j ≤ 1 := by
    simpa [hProduct] using mul_le_mul_of_nonneg_right hm (hDegree j hi).le
  exact ⟨le_antisymm hmLe hm, le_antisymm hnLe hn⟩

/-- On a finite component decomposition with positive integral weights, if every component
has positive area `degree i * P` for the same period `P`, the sign of a unit total degree
agrees with the sign of `P`. The sole component has weight one and area `|P|`. -/
theorem chamberWeights_of_positive_component_area {ι : Type*} {components : Finset ι}
    {multiplicity degree : ι → ℤ} {P : ℝ} {total : ℤ}
    (hMultiplicity : ∀ i ∈ components, 0 < multiplicity i)
    (hArea : ∀ i ∈ components, 0 < (degree i : ℝ) * P)
    (hTotal : ∑ i ∈ components, multiplicity i * degree i = total)
    (hUnit : total = 1 ∨ total = -1) :
    0 < (total : ℝ) * P ∧ components.card = 1 ∧
      ∀ i ∈ components, multiplicity i = 1 ∧ degree i = total ∧ (degree i : ℝ) * P = |P| := by
  have hNonempty : components.Nonempty := by
    by_contra h
    have hZero : 0 = total := by simpa [Finset.not_nonempty_iff_eq_empty.mp h] using hTotal
    rcases hUnit with hOne | hNegOne <;> omega
  have hPeriod : 0 < (total : ℝ) * P := calc
    0 < ∑ i ∈ components, (multiplicity i : ℝ) * ((degree i : ℝ) * P) :=
      Finset.sum_pos (fun i hi => mul_pos (Int.cast_pos.mpr (hMultiplicity i hi)) (hArea i hi))
        hNonempty
    _ = (total : ℝ) * P := by
      simp_rw [← mul_assoc, ← Int.cast_mul, ← Finset.sum_mul, ← Int.cast_sum, hTotal]
  refine ⟨hPeriod, ?_⟩
  rcases hUnit with rfl | rfl
  · have hP : 0 < P := by simpa using hPeriod
    obtain ⟨hCard, hWeights⟩ := chamberWeights_eq_one hMultiplicity
      (fun i hi => Int.cast_pos.mp (pos_of_mul_pos_left (hArea i hi) hP.le)) hTotal
    refine ⟨hCard, fun i hi => ⟨(hWeights i hi).1, (hWeights i hi).2, ?_⟩⟩
    simp [(hWeights i hi).2, abs_of_pos hP]
  · have hP : P < 0 := by simpa using hPeriod
    have hNegDegree (i) (hi : i ∈ components) : 0 < -degree i := by
      have hNegative : (degree i : ℝ) < 0 := neg_of_mul_pos_left (hArea i hi) hP.le
      exact neg_pos.mpr (Int.cast_lt_zero.mp hNegative)
    have hNegTotal : ∑ i ∈ components, multiplicity i * -degree i = 1 := by
      simp_rw [mul_neg, Finset.sum_neg_distrib, hTotal, neg_neg]
    obtain ⟨hCard, hWeights⟩ := chamberWeights_eq_one hMultiplicity hNegDegree hNegTotal
    refine ⟨hCard, fun i hi => ?_⟩
    obtain ⟨hm, hn⟩ := hWeights i hi
    have hDegree : degree i = -1 := by omega
    exact ⟨hm, hDegree, by simp [hDegree, abs_of_neg hP]⟩

end SmoothPoincare.MasterTwo
