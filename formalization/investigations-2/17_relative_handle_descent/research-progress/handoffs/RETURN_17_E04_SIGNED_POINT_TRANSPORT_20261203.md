# M2F-17-E04 · Signed point transport

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded worker launch requested GPT-6.2 Sol at ultra effort. Effective serving variant, effort and tier are unavailable. Input checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`, E04 request SHA-256 prefix `2501e2033bbc9`, and the [checked E01 return](RETURN_17_E01_SIGNED_FIBERS_20261203.md). [Frozen request](REQUEST_17_RETURN_AND_TRANSPORT_20261203.md)

[HandlePointTransport.lean](../../../../SmoothPoincare/MasterTwo/HandlePointTransport.lean) flattens each incidence into its dependent type of row, column and signed slot. `SignedPointTransport D D' Row Column Survivor Removed Added` supplies the two exhaustive disjoint partitions by equivalence, injections into the common row and column label types, and agreement of both labels and the sign on every survivor. A temporary Lean example also checked agreement of the supplied local sign tests on the actual intersection points named by the two slots. The two types of levels are independently universe-polymorphic.

For any such census `T` with `Fintype` instances for `Survivor`, `Removed` and `Added`, `SmoothPoincare.MasterTwo.excessChange_of_signedPointTransport T` has conclusion

```lean
(D'.excess : ℤ) - (D.excess : ℤ) =
  (Fintype.card Added : ℤ) - (Fintype.card Removed : ℤ) + (k : ℤ) - (k' : ℤ)
```

Both partition equivalences give total counts, and the common survivor cardinal cancels. The rank correction uses E01's lower bound on each total to interpret its natural-number excess as an integer difference. The identity itself uses the partition cardinalities, while the labels and sign laws retain the stipulated comparison on each survivor. An application to a smooth move still needs the geometric placement and the trace that supplies the correspondence on the marked cobordism.

Module-only `lake env lean SmoothPoincare/MasterTwo/HandlePointTransport.lean` and `lake build +SmoothPoincare.MasterTwo.HandlePointTransport` passed in `formalization/`. An importing file checked the census fields and theorem type and reported `[propext, Classical.choice, Quot.sound]` from `#print axioms`. Lean was `v4.35.0-rc3` at `470d5ce1400764999581fd26d5d72b00d990b0f4` with mathlib pinned at `c55e6e786f49471c72fbddbec5415808896aec1e`.
