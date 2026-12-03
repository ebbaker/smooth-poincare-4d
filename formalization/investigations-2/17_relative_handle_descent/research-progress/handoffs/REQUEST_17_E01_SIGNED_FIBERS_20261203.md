# 17-B01 decision and 17-E01 request, revision 1

3 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead Astra/ultra, selected bounded E worker Sol 6.2/ultra. Effective serving configuration unavailable. Inputs at fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b and the scientific working-tree R05/E07 and R07/E08 returns. [Owner](../REGISTER.md) · [SHC criterion](../../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/manuscript/recognition.tex)

Fix the original oriented middle level X of one normalized smooth relative 2/3-presentation, its ordered framed belt and upper sphere images A and B, both transverse at every common point. Use the Bool value true for positive local intersection (ordered oriented belt tangent plane, then upper tangent plane, compared with the oriented middle level). Geometry supplies these images and this actual orientation test. A signed enumeration, including empty cells, is a bijection onto the subtype of all points in BOTH images. Each sign must agree pointwise with that supplied local test. No ambient topology, embedding, orientation or smooth move will be inferred from the finite calculation.

In namespace SmoothPoincare.MasterTwo freeze the following public data and projections (implicit universe, k and X).
```lean
structure SignedIncidence {k : ℕ} {X : Type*} (A B : Fin k → Set X)
    (positive : (i j : Fin k) → ↥(A i ∩ B j) → Bool) where
  pos : Fin k → Fin k → ℕ
  neg : Fin k → Fin k → ℕ
  points : ∀ i j, (Fin (pos i j) ⊕ Fin (neg i j)) ≃ ↥(A i ∩ B j)
  sign_pos : ∀ i j t, positive i j (points i j (.inl t)) = true
  sign_neg : ∀ i j t, positive i j (points i j (.inr t)) = false
  normalized : ∀ i j, (pos i j : ℤ) - (neg i j : ℤ) = if i = j then 1 else 0
```
For D : SignedIncidence A B positive, use D.total = ∑ i, ∑ j, (D.pos i j + D.neg i j), D.negativeCount = ∑ i, ∑ j, D.neg i j, and D.excess = D.total - k in ℕ. Prove total_eq_rank_add_twiceNeg : D.total = k + 2 * D.negativeCount, normalizedExcess_eq_twiceNeg : D.excess = 2 * D.negativeCount, and normalizedExcess_eq_zero_iff : D.excess = 0 ↔ ∀ i j, D.pos i j = (if i = j then 1 else 0) ∧ D.neg i j = 0. Allow equivalent Lean binder syntax only. Each statement quantifies over the entire D. The equivalence and sign laws explain the geometric meaning even in empty rank. Show also the equivalence translates diagonal-singleton and empty cells back to the given intersections, in the replay or return.

Worker owns only SmoothPoincare/MasterTwo/HandleExcess.lean relative to formalization and its E01 return here. Check in the pinned environment. Lead owns the public import, controls, shared status, blueprint and acceptance. No change of carrier or dropping of point correspondence inside E. A change of type returns to B01. The application to an actual smooth cobordism still needs its geometric data. The controls on the public import will include rank zero, a single positive diagonal, and all signed rank-two and rank-three cells.
