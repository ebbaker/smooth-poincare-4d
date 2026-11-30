# M2F-05-E01-TRANSPORT · Request revision 1

Frozen 29 November 2026 (America/New_York) for Edward B. Baker III.
OpenAI Codex execution helper configured as `gpt-6.2-sol`, effort `ultra`.
The mathematical method is fixed by M2F-05-B01. This E packet checks the
first smooth transport step and the radial formula in the puncture.
[Owning register](../REGISTER.md)

## Frozen inputs

Checkout `11a908aed71c3aba96fe299eae1ff10991d3ddf7`. The identifiers below
are SHA-256 prefixes of the inspected working files.

| Input | SHA-256 prefix |
| --- | --- |
| [Route overview](../../research-overview/OVERVIEW.md) | `bdec02538d0eee7a` |
| [Route plan](../../research-plan/PLAN.md) | `d4521599c165e676` |
| [Route register](../REGISTER.md) | `36352848c3c83913` |
| [B01 transport decision](../../brainstorm/notes/B01_SIGNED_TRANSPORT_20261129.md) | `3cc90f7677a9e50fe` |
| [Opening review](../../../reviews/MILESTONE_REVIEW_20261129.md) | `ef54b316cc15ee41` |
| [Master manuscript](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex), first paragraph after `cor:ball-measures` | `f7692ec84c7ab20b` |
| [Scientific investigation 09](../../../../../papers/investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex), `prop:puncture` | `53b9b10c12ed3ac6` |

Use the existing Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a` pins. The latter supplies
`isSmoothEmbedding_diffeomorph_comp` and the actual ball-chart complement.

## Fixed target

Take real smooth manifolds with boundary, with the two target fillings
using the same model with corners. The surface has one fixed source
throughout. Use actual `IsSmoothEmbedding` for its map `f` and `Diffeomorph`
for an ambient map `D` and the boundary reparametrization `q`. Supply the
proper pair equation `f ⁻¹' boundary W = boundary Σ`, boundary preservation
by `D`, and the two pointwise product collar identities on the common
positive interval `0 ≤ t < δ`.

Prove that `D ∘ f` is a smooth embedding with the proper pair equation and
the exact same collar parameter at `q ∘ k`. The fixed smooth oriented
surface is the source of the genus certificate. Its type is unchanged.
This packet treats the collars and the reparametrization's positive
orientation as geometric inputs to an application. It defines no genus
minimum and does no knot isotopy or ambient straightening.

For the local coordinate check, use `R` negating the first coordinate
in Euclidean four-space, the unit sphere, and the given `BallChart` with
radius-two buffer. On `0 ≤ t < 1`, derive the radial norm of `(1+t) • R u`,
its membership in the actual `BallChart.Punctured`, and the equality at
`t = 0` with the chart's boundary map at `R u`. Stop at the first precise
atlas or orientation obligation if a smooth oriented collar needs a new
geometric decision. No imported surgery, Cerf or Palais theorem enters
this packet.

## Outputs and acceptance

Write [CollaredSurfaceTransport.lean](../../../../SmoothPoincare/MasterTwo/CollaredSurfaceTransport.lean)
and `RETURN_M2F_05_TRANSPORT_20261129.md` in this directory. The main intended
declaration is `SmoothPoincare.MasterTwo.collaredSurface_postcomp`. Run a
targeted Lake build, check the elaborated declarations and print their
axiom dependencies. Acceptance requires no `sorryAx` or project axioms.
Record the exact missing geometric interfaces. The lead owns integration
into the blueprint, public imports and registers.
