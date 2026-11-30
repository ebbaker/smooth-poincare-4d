# M2F-01-E03-F3 · Smooth core target trivialization

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Frozen input `5d8c849` plus the order-zero frame packet. This is bounded execution on the fixed compact-core chart construction. Actual serving model and effort are unavailable. The setting is the boundaryless Riemannian puncture, with its original orientation and physical conformal scale. [Owning register](../REGISTER.md) · [Order-zero frame return](RETURN_M2F_01_ATLAS_FRAMES_20261130.md)

## Returned declarations

- `PoleFibreScale.exists_projectedChartFrame` proves that the three normalized physical negative projections of the wedges of covectors 0 and 1, 2, or 3 form a basis in any cotangent basis. The chiral row of the checked real physical symbol is onto. Its value on the covector in slot 0 vanishes, so the remaining coordinates suffice. Equal dimensions give injectivity.
- `markedCoreCoframe_apply` identifies the actual extended chart coframe with the pullback by the manifold chart derivative. `exists_markedCoreProjectedFrame` gives three smooth negative forms agreeing with the three normalized chart wedges after physical projection on an open neighborhood of the supplied closed set in that chart. The closed set can be the support of each compact cutoff of the fixed finite cover. The coordinate continuation equals the chart as a germ there.
- `markedCoreProjectedRead` uses the inverse physical Gram on the smooth columns. The readout reconstructs every original physical negative test on the rank-three patch and each coefficient is smooth there. `markedCoreProjectedRead_energy` computes the exact physical energy through its Gram matrix.
- `markedCoreTargetGram_compact_bounds` and `markedCoreProjectedScalarEnergy_bounds` give strictly positive lower and upper constants, uniform for all coefficients or original tests on the entire compact support. Apply compactness to the product with the Euclidean unit coefficient sphere. The constants combine with the chart density from the order-zero frame packet.

[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedCoreTargetTrivialization.lean)

## Scope

This supplies smooth core frames on the actual chart supports. The marked exterior keeps its original signed frame and product measure. The comparison of that product measure with angular-coordinate Haar measure is a separate packet. Local coefficient computations for the full differential operator and the analytic Fredholm/stability import retain their own dependencies.

## Verification

The pinned module build completed successfully with 9,548 jobs. A standalone import audited eight declarations covering rank, coframe identification, smooth columns, reconstruction, readout regularity, exact energy and both compact uniform comparisons. All eight kernel reports listed exactly `propext`, `Classical.choice` and `Quot.sound`.
