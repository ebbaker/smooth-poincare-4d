# 17-E01 point characterization, bounded follow-on

3 December 2026 for Edward B. Baker III, selected lead Astra/ultra and bounded worker Sol 6.2/ultra. Serving telemetry unavailable. On the unchanged E01 public type, expose the pointwise equivalence already independently derived in the [first return](RETURN_17_E01_SIGNED_FIBERS_20261203.md). At the same D : SignedIncidence A B positive, issue
```lean
normalizedExcess_eq_zero_iff_points :
  D.excess = 0 ↔
    (∀ i, ∃ x : ↥(A i ∩ B i), positive i i x = true ∧ ∀ y, y = x) ∧
    (∀ i j, i ≠ j → IsEmpty ↥(A i ∩ B j))
```
This exact diagonal condition quantifies over *all* points, including a possible negative point. The E01 module writer may add this corollary in HandleExcess.lean. Recheck the type and axioms, and record the supplementary return. Use the public import after lead integration for a separate read-only replay of E02's reachable-state and varying-rank binders. No new smooth theorem or change to the earlier statements.
