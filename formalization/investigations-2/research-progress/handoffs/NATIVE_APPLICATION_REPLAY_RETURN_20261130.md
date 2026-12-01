# Independent E replay return

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Baseline `0e13b02f16fa92df595e5daab4e13a3df39ae233` and the candidate sources below. Lead selected GPT-6.2 Astra/ultra, reviewer configured GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Frozen request](NATIVE_APPLICATION_REPLAY_REQUEST_20261130.md) · [Geometric review and all six source comparisons](../../reviews/NATIVE_APPLICATION_REPLAY_20261130.md)

## Native chart and marked end

`markedPoleResidualNormEq` takes the supplied pole-space member with the original marked principal part, normal end atlas, exact primitive and both physical decay bounds. It establishes finiteness and equality of the two signed residual norms. `poleSignedNetLowerBound` reads that same field throughout a supplied positively oriented conformal chart. The theorem derives harmonicity of the actual pulled-back coefficient, the physical shell measure and both exact pointwise squared-energy conversions. It takes square integrability of the trial on its physical shell. The shell contains every open frontier ball and lies inside the chart. The fixed unit test, signed moments, two cost constants and finite-net covering condition agree with the manuscript. [Native net and residual](../../../SmoothPoincare/MasterTwo/SignedMarkedNet.lean)

The marked-end proof uses the actual inverse chart, preserves the two-form inversion factor, and produces a zero-free end and its exact compact complement for a supplied nonzero coefficient. The same member recurs on every chart covering the complement. The independent client specializes the cover to the union of two chart regions with two freely chosen test vectors and verifies the global implication. It also applies the signed-net estimate directly to deduce nonvanishing on one closure from a strict margin. An affine nonconstant closed self-dual two-form exercises the harmonicity theorem. A first-axis reflection checks the chirality sign. A conformal factor of two gives Gram determinant 256, volume density 16 and diagonal exterior cometric factor 1/16. The blueprint marks for `m2:est-error` and `m2:est-signed` apply to these furnished-data statements. A same-member positive cover and construction and exhaustion of the global pole space remain open in Lean. [Marked end](../../../SmoothPoincare/MasterTwo/SignedPoleEnd.lean) · [Replay client](../../reviews/NATIVE_APPLICATION_REPLAY_20261130.lean)

## Flat graph and weights

`annularFlatGraph` supplies `MarkedAnnularEuclideanInputs.flatGraph` at constant one. The independent client applies it at orders zero and one and uses the exact full-space squared identity at order two. It verifies the nonaxis symbol square and uses the genuine inverted Cartesian signed rows. The mass and complementary pairing checks use the original rescaled column and midpoint $δ=-3/2$, with unscaled target $δ-1=-5/2$ and dual $-3-δ=-3/2$. The other three fixed analytic annular inputs, the de Rham vanishings and the two external Fredholm and stability inputs retain their original scopes. [Annular graph](../../../SmoothPoincare/MasterTwo/AnnularFlatGraph.lean) · [Weighted application](../../../SmoothPoincare/MasterTwo/WeightedRescaledInteriorEstimate.lean)

## Scientific intake and first edition

During replay the scientific owners advanced the checkout to `455500f` without changing the committed formalization inputs. B43 gives connected support and protected complementary negative probabilities for the prescribed support class. The fifteenth marked move is an isotopy on the same signed #75 preparation. The E54 public, kernel, cap and relative HMP fixtures reproduced their recorded outputs. The 64-cell exact widened-switch replay also passed. Universal entry, the marked upper cancellation and the nonflat original-type core return retain their respective open suppliers. [B43 intake](../../../../papers/investigations-2/08_last_circle_proof/research-progress/handoffs/TO_FORMALIZATION_TWO_GUARD_20261130.md) · [Signed #75, move 15](../../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_MOVE15_20261130.md) · [E54 verification](../../../investigations/research-progress/handoffs/ED07_E54_VERIFICATION_20261127.md)

## Reproduction

From `formalization/` run the targeted build and client with Lean 4.35.0-rc3, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.

```sh
lake build +SmoothPoincare.MasterTwo.AnnularFlatGraph +SmoothPoincare.MasterTwo.SignedMarkedNet +SmoothPoincare.MasterTwo.SignedPoleEnd
lake env lean -j1 investigations-2/reviews/NATIVE_APPLICATION_REPLAY_20261130.lean
```

The targeted build passed with 9,593 jobs. The client passed without warnings and reported 22 axiom lists, each using only `propext`, `Classical.choice` and `Quot.sound`. Client stdout SHA-256 `e96a632915530c748510574576f3c7c1eb2d16728505e3437ff8a1ca98b4fcd1`. The checked source hashes begin `764f80c6f25d` for `SignedMarkedNet`, `0859ae1b4dc7` for `SignedPoleEnd`, `35103de918de` for `SignedClosedChart`, `b94b04bec9dc` for `SignedChartGeometry` and `3e7133cd01b4` for `AnnularFlatGraph`.
