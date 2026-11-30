# Return M2F-01-E01-PAIRING-INVERSE · revision 1

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The helper was dispatched as `gpt-6.2-sol` at
ultra reasoning effort. Underlying serving settings are unavailable.
Baseline `85c17134fcae03c981d31955dcdd28e75a893079` and the intake pins.
[Frozen request](REQUEST_M2F_01_PAIRING_INVERSE_20261129.md) ·
[Input hashes](../../../numerics/NORMALIZED_INTAKE_20261129.json)

## Checked primitive pairing theorem

In a real model-with-corners `I`, let `G, W : M → F →L[ℝ] D` be chart
representatives of the metric and wedge pairings on a real normed space
`F`. The codomain `D` is any real normed space, with the continuous dual
given by `D = F →L[ℝ] ℝ`. Define `pairingInverse G W` on the two operators
at one point by `G.inverse.comp W`. For the smoothness results only the
domain `F` must be complete. In the finite-dimensional case over `ℝ`, the
standard mathlib instance supplies this condition. The regularity index
`n : WithTop ℕ∞` includes `∞`.

The `At` and `WithinAt` theorems require `C^n` regularity of both pairings
in the corresponding sense and `(G x).IsInvertible` at the tested point
`x`. In the `On` theorems invertibility is required at every point of `s`.
The set `s` is arbitrary. Here `IsInvertible` means that the map is the
coercion of a continuous linear equivalence. Each application
theorem additionally requires the form argument `a : M → F` to have the
same local regularity as the pairings.

The pointwise theorem `eq_pairingInverse_of_pairing_eq` proves
`S = pairingInverse G W` if `G.IsInvertible` and `G (S a) = W a` for all
`a : F`. It uses `ContinuousLinearMap.IsInvertible.inverse_apply_eq`
without a completeness premise. The new module provides the following
public declarations in `SmoothPoincare.MasterTwo`.

| Declaration | Conclusion |
| --- | --- |
| `pairingInverse` | Continuous linear endomorphism given by inverse and composition |
| `eq_pairingInverse_of_pairing_eq` | Uniqueness from the defining pairing equation |
| `contMDiffWithinAt_pairingInverse` | `ContMDiffWithinAt` of the operator family |
| `contMDiffAt_pairingInverse` | `ContMDiffAt` of the operator family |
| `contMDiffOn_pairingInverse` | `ContMDiffOn` of the operator family |
| `contMDiffWithinAt_pairingInverse_apply` | `ContMDiffWithinAt` after application |
| `contMDiffAt_pairingInverse_apply` | `ContMDiffAt` after application |
| `contMDiffOn_pairingInverse_apply` | `ContMDiffOn` after application |

The proof composes the pinned `ContinuousLinearMap.IsInvertible.contDiffAt_map_inverse`
with the local manifold-smooth `G`. Its mathlib proof applies `contDiffAt_map_inverse`
to a continuous linear equivalence witnessing `G.IsInvertible`. The operator
and application conclusions then use manifold-smooth composition and evaluation
of continuous linear maps. [Pinned inverse theorem](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Calculus/ContDiff/Operations.lean#L840-L866) ·
[Pinned manifold composition and evaluation](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Geometry/Manifold/ContMDiff/NormedSpace.lean#L165-L207) ·
[Implementation](../../../../SmoothPoincare/MasterTwo/SmoothPairingInverse.lean)

## Verification

The target built with Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The module SHA-256 is
`5f6eeb2b23c9c736509847bead51fb47d82a9585b0d26c7354153bbd29eaacae`.

```text
$ lake build SmoothPoincare.MasterTwo.SmoothPairingInverse
✔ [2424/2424] Built SmoothPoincare.MasterTwo.SmoothPairingInverse (3.3s)
Build completed successfully (2424 jobs).
```

`lake env lean --stdin` checked the type and printed the axioms of all eight
declarations. Each has only `propext`, `Classical.choice` and `Quot.sound`.
The same run elaborated `contMDiffOn_pairingInverse_apply` at `n = ∞` with
`[FiniteDimensional ℝ F]` and `D = F →L[ℝ] ℝ`. This specialization imported
`Mathlib.Analysis.Normed.Module.FiniteDimension` for completeness.

## Integration boundary

Application to the geometric Hodge operator requires chart representatives
of the actual metric and wedge pairings, their regularity, invertibility of
the metric pairing and the pointwise defining equation. The primitive lemma
then identifies the operator in those coordinates and proves its local
regularity. The geometric bundle integration owns chart transitions, the
metric and volume construction, and pole and normalization compatibility.
