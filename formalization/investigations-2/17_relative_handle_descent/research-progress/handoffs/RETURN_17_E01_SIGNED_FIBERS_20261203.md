# M2F-17-E01 · Normalized signed fibers

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded worker launch requested GPT-6.2 Sol at ultra effort. The effective serving variant, effort and tier are unavailable. Input checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`. SHA-256 prefixes are request `fcfd1cd113f6`, scientific R05/E07 `b3b6715c0992`, and R07/E08 `79d6e8b27d49`. [Frozen request, revision 1](REQUEST_17_E01_SIGNED_FIBERS_20261203.md) · [SHC, eq:excess](../../../../../papers/investigations-2/08_last_circle_proof/03_smooth_handle_cancellation/manuscript/recognition.tex)

[HandleExcess.lean](../../../../SmoothPoincare/MasterTwo/HandleExcess.lean) implements the frozen universe-polymorphic `SignedIncidence A B positive` with the two signed index sizes, a bijection onto each actual intersection subtype, both pointwise sign laws, and integer normalization. The checked conclusions in `SmoothPoincare.MasterTwo` have implicit `k`, `X`, `A`, `B` and `positive`, and explicit `(D : SignedIncidence A B positive)`.

| Declaration | Elaborated conclusion in surface notation |
| --- | --- |
| `total_eq_rank_add_twiceNeg` | `D.total = k + 2 * D.negativeCount` |
| `normalizedExcess_eq_twiceNeg` | `D.excess = 2 * D.negativeCount` |
| `normalizedExcess_eq_zero_iff` | `D.excess = 0 ↔ ∀ i j, D.pos i j = (if i = j then 1 else 0) ∧ D.neg i j = 0` |

The integer normalization gives \(n^+_{ij}=\delta_{ij}+n^-_{ij}\) in natural numbers. Summing the unsigned cell counts gives total at least \(k\), so natural subtraction of \(k\) gives the intended difference. At \(k=0\) the empty sums are zero and the cell conditions hold vacuously.

**Intersection subtypes.** A temporary Lean example checked the equivalent condition

```lean
D.excess = 0 ↔
  (∀ i, ∃ x : ↥(A i ∩ B i), positive i i x = true ∧ ∀ y, y = x) ∧
  (∀ i j, i ≠ j → IsEmpty (↥(A i ∩ B j)))
```

For a diagonal cell with counts \(1,0\), the image of the sole positive index under `D.points` is positive by `D.sign_pos`, and the inverse sends any point to that index. Off the diagonal the inverse would have to give an element in one of two empty finite types. Conversely, a negative index on the diagonal would have to map to the positive singleton, contradicting `D.sign_neg`. An off-diagonal negative index would map into an empty intersection. The integer normalization then recovers the positive count in each cell. These implications use the complete supplied enumeration of the given intersection subtypes. On a geometric application, the oriented transverse sphere images and their actual local sign test are supplied at the chosen smooth middle level.

**Verification.** `lake env lean SmoothPoincare/MasterTwo/HandleExcess.lean` and `lake build +SmoothPoincare.MasterTwo.HandleExcess` succeeded in `formalization/`. The module-import check ran `#check` with universes shown and `#print axioms` on all three statements. Each depends on `propext`, `Classical.choice` and `Quot.sound` only. Lean `v4.35.0-rc3` reported commit `470d5ce1400764999581fd26d5d72b00d990b0f4`; mathlib is pinned at `c55e6e786f49471c72fbddbec5415808896aec1e`. The evidence covers the finite statements and their interpretation for a supplied incidence. Public import, named controls, independent replay and geometric application belong to the lead or later packets.
