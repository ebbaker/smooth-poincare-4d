# M2F-01-E06-local-extension · Request revision 1

Frozen 29 November 2026 (America/New_York) for Edward B. Baker III.
OpenAI Codex execution helper configured as `gpt-6.2-sol`, effort `ultra`.
This E subpacket has a fixed smooth gluing argument and local acceptance
checks. It runs independently of the supplied punctured equivalence's
geometric construction. [Owning register](../REGISTER.md)

## Frozen inputs

Checkout `11a908aed71c3aba96fe299eae1ff10991d3ddf7`. Git blob identifiers
for the inspected inputs follow.

| Input | Blob |
| --- | --- |
| [Lead request](REQUEST_M2F_01_LOCAL_20261129.md), local target (4) | `428f7a856f46f39d9b538e1542f1683a8ba26630` |
| [Route overview](../../research-overview/OVERVIEW.md) | `7ff061c63411833f3a5360fd7031d3f287f75ff6` |
| [Route plan](../../research-plan/PLAN.md) | `4a48d826a8e2ba422cfb7d7832e58d4ef0e70101` |
| [Route register](../REGISTER.md) | `fe764dec30fcc7af217a76ebd93e8d8ac6e338c2` |
| [Blueprint](../../../../blueprint-2/src/pole_space.tex), local step of `m2:pole-recognition` | `64a16b2f52665b68715f08e98e02905468819b34` |
| [Master manuscript](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex), final paragraph of `prop:recognition-pole` | `1e1d74ba80fd4df25cee9b1e79f7b53d10331a97` |
| [A2 derivation](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E02_A2.md) | `410d87e27a39b901f29b76cb6bfe1144d4b86d32` |
| [A2 source ledger](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/references/A2_ORIGINAL.md), original-end pasting conclusion | `b807618354a331c15ac3c0e61d68e45183ceeb71` |
| [Toolchain](../../../../lean-toolchain) | `f0e00b3338bac0d6f050d9a64e277314a9f7830f` |
| [Dependency manifest](../../../../lake-manifest.json) | `41184d75576e3542f8dcc1d657c2d7496e191721` |

Use `leanprover/lean4:v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.

## Local target

Let `M` and `N` be smooth Hausdorff manifolds over the reals, with model
spaces of arbitrary dimensions and marked points `p` and `q`. Take an
actual equivalence `f : {x : M // x ≠ p} ≃ {y : N // y ≠ q}`. Define its
total forward map by sending `p` to `q` and using `f` elsewhere. Define
the total inverse analogously from `f.symm`.

Assume these explicit maps are `ContMDiffOn` on the corresponding open
punctures. Supply a smooth partial diffeomorphism germ at `p`, with its
source containing `p`, such that it takes `p` to `q` and its forward map
agrees with `f` at every punctured point in its source. Use the existing
open partial homeomorphism with forward and inverse `ContMDiffOn` on its
open source and target, the equivalent public mathlib representation of
this local input.

Prove that the two explicit total maps are inverse to each other. Prove
agreement of the total inverse with the partial inverse on the open
target by injectivity and the partial inverse laws. Derive global
smoothness of both total maps using the germ on neighborhoods of the
poles and the open punctures elsewhere. Produce a `Diffeomorph` with
those maps, so in particular it sends `p` to `q` and extends `f`.

The manifold statement is independent of metric signature and
orientation. In the manuscript the germ is supplied by the smooth chart
expression `y ↦ s⁻¹ Q y` after inversion. This subpacket begins with the
punctured equivalence and germ as inputs and ends with their gluing.
A2's cutoff, cap, relative splitting, and precise original-end
identification are upstream geometric obligations.

## Outputs and acceptance

Write [PoleExtension.lean](../../../../SmoothPoincare/MasterTwo/PoleExtension.lean)
and the companion return in this directory. The intended declaration is
`SmoothPoincare.MasterTwo.existsSmoothPunctureExtension`. In the pinned
package build the module, inspect the elaborated declaration with
`#check`, and audit it with `#print axioms`. Acceptance requires no
`sorryAx` or project axioms. An unavailable API should yield a scoped
return with its first exact failure. A stronger required mathematical
premise goes back to the owning decision. Only the lead edits the other
route modules, blueprint, public import and registers.
