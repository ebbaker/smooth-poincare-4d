# MDW-E02 · Finite marked comparison of the frozen exteriors

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Helper dispatch gpt-6.2-sol, ultra. Independent
serving telemetry unavailable. Input checkout
`63512a30ce677b86941a2eee5d5ac670618195cf`.
Python 3.10.0 on Darwin arm64, SnapPy 3.1.1, snappy_manifolds 1.4 and
Spherogram 2.4.1. [Frozen request](../research-progress/handoffs/REQUEST_MDW_E02_20261202.md) ·
[Signed E01 calculation](E01_SEWING.md) ·
[Producer and verifier](../numerics/E02_producer/replay.py) ·
[Finite receipt](../numerics/E02_producer/receipt.json)

## Comparison and verification

The marked exterior comparison factors as follows. First use the
primary ordered diagram to identify the seed/core exterior with
archived Y, with its second basis reset to (μ_m, λ_m). Second
identify the literal recipient PD exterior with the cusp-0
seed-zero filling of Y. The one comparison alternate uses the
same filling on the primary link exterior, with the surviving
basis ((3,1), (−1,0)) in that chart.

| Comparison | Raw tetrahedra | Terminal tetrahedra | Ordered cusp action |
| --- | --- | --- | --- |
| Primary joint to rebased Y | 20 to 22 | 24 to 24 | +I on both |
| Literal recipient to seed-zero filling of Y | 18 to 20 | 21 to 21 | −I |
| Literal recipient to direct seed-zero filling of the joint link | 18 to 18 | 21 to 21 | −I |

The receipt holds both face-pairing tables, ideal vertex labels,
peripheral normal-curve integer arrays, tetrahedron and vertex
permutations and inverse permutations at each terminal match.
The verifier checks every conjugated gluing permutation and the
evenness of every simplex map. It identifies vertices of each
truncated cusp torus directly from face gluings. An oriented
normal-curve flow across the sides of the truncation triangles
gives an integer cochain on primal torus edges. The verifier
checks flow conservation and opposite flows across each glued
side. The cochain class is dual to the homology class of the curve. For each input generator,
the difference between its transported cochain and the asserted
linear combination of target cochains is the coboundary of an
explicit integral vertex potential. The verifier checks every
edge equality for both generators and both directions. This
recovers both signs on the recipient torus, including the
longitude. SnapPy's terminal combinatorial cusp matrices agree.

The two comparison target charts are peripheral rebases of the
actual inputs. On Y the friend meridian is (0,1) and its
longitude is (−1,0). On the primary cusp 1, in the preferred
basis, the same slopes are (3,1) and (−1,0). The cusp-0 action
of the joint comparison is +I, so the comparison extends over
the seed-zero filling there, carrying these surviving cusp-1
slopes. The resulting direct comparison for the archived sewing
is the recipient-to-Y-fill map followed by the inverse of that
filled extension. The alternate direct run checks the same
terminal decorated signature, the same signed action, and its
own exact simplicial map. The filled extension provides the
identification used in the factored sewing.

In the common filling, the image of the underlying physical
meridian is the core m of the cusp-1 solid torus. With the
core oriented by μ_J, the positive core-neighborhood basis is
(−λ_J, μ_J), and the second entry is its zero-framed push-off.
The forward map sends these curves to (−μ_m, −(3μ_m+λ_m)).
Thus the core follows −m and the framing coefficient is +3. Extension over the solid
tori can be chosen with those core and push-off coordinates.
The inverse carries positive m to the negative oriented friend
meridian and the +3 framed parallel to the negative parallel
of the zero-framed friend meridian. In the seed chart the
common filling has slopes (λ_K, μ_m). These slopes recover the
geometric attaching circle on the inward collar of the fixed
disk exterior. This is the boundary map used in the smooth
trace construction of E01. [Manolescu–Piccirillo v3, §3](https://arxiv.org/pdf/2102.04391v3#page=8)

## Input-to-terminal topology and receipt scope

The pinned `Link(PD).exterior()` routine triangulates the signed
PD exterior with its component meridians and preferred longitudes.
`dehn_fill` sets the primitive slope and `filled_triangulation`
realizes the specified filling, preserving the surviving cusp
and its basis. `set_peripheral_curves` uses the specified
basis vectors in the current coordinates. The generator images
reported by an isomorphism are columns. The terminal producer
uses `canonize()` on copies of the complete triangulations as a
retriangulation, then tests an isomorphism of its literal outputs.
The documented algorithm selects elementary topology-preserving
moves using computed geometric quantities. Its rounding caveat
concerns the canonicity of the result. This proof uses exact
face maps of the resulting triangulations and the stated
topological and peripheral transport of the pinned routines.
The published kernel source checks the combinatorial support and
carries the two peripheral curve arrays through the local changes.
I inspected this in the current public source and confirmed the
corresponding exported move symbols in the installed 3.1.1 wheel.
[SnapPy triangulation conventions](https://snappy.computop.org/triangulation.html) ·
[SnapPy canonize documentation](https://snappy.computop.org/manifold.html#snappy.Manifold.canonize) ·
[Weeks's retriangulation algorithm](https://doi.org/10.1016/0166-8641(93)90032-9) ·
[Retriangulation control](https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/kernel/kernel_code/canonize_part_1.c) ·
[Local moves and peripheral arrays](https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/kernel/kernel_code/simplify_triangulation.c) ·
[Fominykh et al., Remark 3.13](https://arxiv.org/pdf/1502.00383v2#page=13) ·
[Dunfield–Gong, Remark 5.2](https://arxiv.org/pdf/2512.21825v1#page=37)

The receipt exports raw face pairings as well as the terminal
data. It does not export the intervening elementary move words
from the SnapPea kernel, the partial filling implementation, or
the PD import routine. A stand-alone check of those legs would
require such certificates. The exact terminal checks run without
SnapPy. Regeneration uses the pinned routines, resetting the
default generator to 75 before each PD import, permanent filling
and terminal retriangulation. Two production runs agreed byte
for byte with the receipt.

```sh
python3 replay.py
python3 replay.py --regenerate | cmp - receipt.json
```

This comparison attaches the literal recipient to the fixed
marked exterior and closed gluing through the specified disk.
The row-1 geodesic word is historical provenance only. Its
ordinary-precision word length and fresh-drill comparison have
their E01 evidence levels. They are outside the two exterior
arrows used for sewing here. The ordinary-ball sliceness and
smooth recognition problems retain their separate status.
