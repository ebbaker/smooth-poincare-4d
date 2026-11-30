# M2F-01-E01-FIBRE · Covariant exterior fibre bridge · Request revision 1

Frozen 29 November 2026 (America/New_York) for Edward B. Baker III. OpenAI
Codex execution helper configured as `gpt-6.2-sol`, effort `ultra`. This is
an E packet because the finite-fibre target, canonical pairing, and
proof checks are fixed. [Owning register](../REGISTER.md)

## Frozen inputs

Checkout `11a908aed71c3aba96fe299eae1ff10991d3ddf7` with the inspected
working inputs identified by their Git blob hashes.

| Input | Blob |
| --- | --- |
| [Route plan](../../research-plan/PLAN.md) | `4a48d826a8e2ba422cfb7d7832e58d4ef0e70101` |
| [Route overview](../../research-overview/OVERVIEW.md) | `7ff061c63411833f3a5360fd7031d3f287f75ff6` |
| [Route register](../REGISTER.md) | `656c52eadc481d77f4a6d0250404a3f5bb341b3d` |
| [B01 marked pole interface](../../brainstorm/notes/B01_MARKED_POLE_INTERFACE_20261129.md) | `75fa692803dd2d28a786cba82719e95ed3ab8c1c` |
| [PoleData](../../../../SmoothPoincare/MasterTwo/PoleData.lean), covariant coefficient types | `74404b1952c94d27cbee621b4c66091c42f64647` |
| [Prior non-author review](../../../reviews/MILESTONE_REVIEW_20261129.md), local pole section | `2a945ac4cfd677ca47008f6ca78653758140ada5` |
| [Master manuscript](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex), `prop:pole` | `1e1d74ba80fd4df25cee9b1e79f7b53d10331a97` |
| [Toolchain](../../../../lean-toolchain) | `f0e00b3338bac0d6f050d9a64e277314a9f7830f` |
| [Dependency manifest](../../../../lake-manifest.json) | `41184d75576e3542f8dcc1d657c2d7496e191721` |

Use `leanprover/lean4:v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. At those pins inspect
`Mathlib.LinearAlgebra.ExteriorPower.Pairing`, `.Basis` and `.Basic` for
`pairingDual`, `bijective_pairingDual` and `alternatingMapLinearEquiv`.

## Exact target

For every finite-dimensional real normed space `E` construct the natural
real linear equivalence

```lean
(⋀[ℝ]^n (Module.Dual ℝ E)) ≃ₗ[ℝ] (E [⋀^Fin n]→L[ℝ] ℝ)
```

for degree `n = 2`, with arbitrary natural `n` permitted. Compose the
canonical bijective exterior pairing and the universal property of the
exterior power with the upgrade of an alternating map to a continuous
alternating map. Prove continuity from finite dimension, for example by
expanding each argument in a finite basis and using continuity of its
coordinate linear maps. Both inverse laws must belong to the actual
`LinearEquiv`.

For a decomposable covariant tensor `ιMulti ℝ n f` with covectors
`f : Fin n → Module.Dual ℝ E`, prove that evaluation on `v : Fin n → E`
is the determinant of the matrix with row index `i`, column index `j`
and entry `f j (v i)`. There is no factorial normalization. For every
continuous real linear `A : E →L[ℝ] F` between the stated spaces and
every exterior covariant tensor `η` on `F`, prove that the bridge sends
`exteriorPower.map n A.toLinearMap.dualMap η` to the form
`(bridge_F η).compContinuousLinearMap A`. The map need not be invertible.
The determinant formula on decomposable tensors and their exterior-power
spanning property are the fixed route for checking naturality.

The result concerns real covariant fibres. It uses no metric signature,
orientation, manifold or chart choice. Its degree-two specialization
identifies the existing `CovariantPoleTensor` with continuous alternating
covariant two-tensors on `PoleModel`. Choosing a metric Hodge operation,
its coordinate identities, the transport of smooth sections and the
full growth-space definition remain separate work.

## Outputs and acceptance

Write [CovariantExteriorBridge.lean](../../../../SmoothPoincare/MasterTwo/CovariantExteriorBridge.lean)
and the companion return in this directory. Use named declarations for
the equivalence, determinant formula and pullback naturality. The
pinned module build, `#check` and `#print axioms` for those declarations
must pass with no `sorryAx` or project axioms. If the exact type cannot
be realized, report the first missing API or mathematical premise in a
scoped return. Shared imports, registers, blueprint and other modules
belong to the lead and other packet writers.
