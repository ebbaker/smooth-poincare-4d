# Frozen request M2F-01-E01-NATURALITY · revision 1

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Delegated execution is reported as `gpt-6.2-sol`
at ultra reasoning effort. Lead serving settings are unavailable to the
helper. This is a bounded E task with a fixed algebraic Hodge definition,
input spaces, primitive hypotheses and acceptance checks.

## Inputs at issue

Repository `HEAD` was `11a908aed71c3aba96fe299eae1ff10991d3ddf7`.
The working tree includes the accepted local pole packet. The following
SHA-256 values identify the actual input versions.

| Source | SHA-256 |
| --- | --- |
| [B01 choice of covariant exterior-power fibre](../../brainstorm/notes/B01_MARKED_POLE_INTERFACE_20261129.md) | `082e82b837dc19e8793d408156061b0afe43d8c46f6de478a157eba4cbc5853c` |
| [PoleData.lean](../../../../SmoothPoincare/MasterTwo/PoleData.lean), `PoleFibreScale.star` | `a78fd077ecd1b7f8894da9d444d2c2089b367fa2967077642ac0ba6fa202e556` |
| [Route register](../REGISTER.md) | `0126cbab07ff89a31d355d6ec34e66af33f91d1ad2ca5efd3a34fcd9a69c4b7a` |
| [Blueprint](../../../../blueprint-2/src/pole_space.tex), `m2:pole-local-data` and `m2:pole-inversion` | `9e85bf50d20705214b51fb9c5bad2f57b11fd1cf4288fc1c5c6ac6c7a5348a7d` |
| [Master-2 manuscript](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex), `prop:pole` | `f7692ec84c7ab20b70af01e1a35b4a90d25d9891bc0e40e00129c192dd9ffb05` |
| [Lean toolchain](../../../../lean-toolchain) | `bc84812c94489d1e3e191baa1dc10d5eb684382d7fe9d2a5ab085e72c1c67e47` |
| [Lake manifest](../../../../lake-manifest.json) | `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239` |

Pins are Lean `v4.35.0-rc3` (`470d5ce1400764999581fd26d5d72b00d990b0f4`),
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The initial import is
`Mathlib.LinearAlgebra.ExteriorPower.HodgeStar`. Additional pinned imports
for determinant, wedge or standard tactic API are routine choices.

## Target and scope

Work over the reals on a finite-dimensional covector space `V` with
`h22 : 2 + 2 = Module.finrank ℝ V`. Use the existing nonsingular bilinear
form `B : LinearMap.BilinForm ℝ V`, `hB : Function.Bijective B` and volume
trivialization `vol : ⋀[ℝ]^(Module.finrank ℝ V) V ≃ₗ[ℝ] ℝ`. Let
`L : V ≃ₗ[ℝ] V` satisfy `hL : ∀ u v, B (L u) (L v) = B u v` and primitive
volume transformation

```lean
hvol : ∀ ξ, vol (exteriorPower.map (Module.finrank ℝ V) L.toLinearMap ξ) = σ * vol ξ
```

First prove the induced degree-two pairing is invariant, using the determinant
formula on decomposable inputs and exterior-power extensionality. Prove
wedge product naturality for the degree-two inputs and deduce the normalized
wedge pairing transforms by `σ`. By nonsingularity and surjectivity of the
map on two-forms, prove for each `η : ⋀[ℝ]^2 V` the actual mathlib-star law

```lean
exteriorPower.hodgeStar B hB vol h22 (exteriorPower.map 2 L.toLinearMap η) =
  σ • exteriorPower.map 2 L.toLinearMap (exteriorPower.hodgeStar B hB vol h22 η)
```

Give corollaries for `σ=1` and `σ=-1` showing, respectively, preservation
and exchange of both eigen-signs. Use the same `B` and `vol` on both sides.
If the top exterior-power API admits a direct proof, obtain `hvol` with
`σ = LinearMap.det L.toLinearMap`. Otherwise keep `hvol` explicit and return
the exact remaining determinant-to-volume bridge. Positivity, symmetry and
unit-volume normalization are used in the Riemannian application. The
naturality argument needs only nonsingularity and the two primitive laws.

Own only `formalization/SmoothPoincare/MasterTwo/HodgeNaturality.lean` and
this request and its return. Build the module and record exact `#check` and
`#print axioms` output for its central public lemmas. Any candidate requires
freedom from `sorryAx` and project axioms. The lead owns `PoleData`, the
public import, register, blueprint and chat history. The covariant tensor
identification, star-square, rank, metric scaling, smooth bundle map,
physical inversion action, and global pole space lie outside this packet.
Return any substantive change of hypotheses or representation to B01.
