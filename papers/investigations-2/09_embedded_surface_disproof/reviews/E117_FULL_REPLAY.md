# E117 · Independent replay of the nine-hit disk

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
`726be8d23549`. Bounded dispatch requested `gpt-6.2-sol`/ultra.
Actual serving settings are unavailable. The input is the smooth oriented
regular three-sphere of the signed positive #75 row-1 nested corner-13 B
128-crossing chart, with printed orientations and the inherited
ordinary-precision qualification of the signed exterior identification.
Orient the disk by its boundary \(R=U_2\).
[Raw signed chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

I reconstructed a smooth spanning disk on the original six-component
embedding with counts \((2,0,4,3,0)\) in
\((U_0,U_1,m,\gamma_u,\gamma_\ell)\), and signed sums
\((0,0,0,-1,0)\). Together with the independently checked covering
obstruction this gives minimum nine for transverse spanning disks
clearing \(U_1,\gamma_\ell\). The two \(U_0\) passages are on its
lower rail. The original marked upper site 7 is still a single
negative passage within the three upper hits.
[E116 construction](../notes/E116_FULL_DISK.md) ·
[Fivefold lower bound](E107_FIVEFOLD_REPLAY.md) ·
[Independent computation](../numerics/e117_full_replay.json)

## Two ambient moves in the unreduced link

The verifier reconstructed all 512 darts and the 128 signs from the
printed oriented visits, independently checking the PD edge labels.
It verifies that `91.1,93.0` bound an empty face and that the two
crossings have opposite signs. There is one \(U_1\) side below and one
\(m\) side above, each at both ends. Move the over-arc of \(m\)
across the empty bigon with \(U_1\) and all other strands fixed.
The inverse restores the two crossings with their original orientations.

The next moved interval lies on \(m\), between the terminal darts
`60.0,82.2`, through the contiguous over visits
`20.3,76.1,94.3,57.3,63.3`. The five labels are distinct, and no
self-crossing of the moving interval can have both visits over.
Erasing just this arc and smoothing each of the five stationary
branches leaves an open connected spherical projection with two stubs.
The proposed dual path starts in the first stub's face and through its
five listed crossings reaches the other stub through six distinct faces.
The connected spherical graph has open disk faces. Inside each face a
single segment can join its prescribed incoming and outgoing boundary
germs. Distinct faces, distinct crossed edges and regular terminal
stubs give a simple new projected arc. I independently recovered its
five over slots and the following stationary directed edges, after
erasing the old interval.

| New over visit | Stationary directed edge crossed |
| --- | --- |
| `142.1` | `66.2→59.2` |
| `143.1` | `68.2→62.0` |
| `144.1` | `29.2→35.0` |
| `145.3` | `84.2→67.0` |
| `146.3` | `81.0→65.0` |

To realize the detour, first lift the old over-arc while fixing
short stubs in disjoint terminal neighborhoods. Every crossed
strand is lower and the projected old arc is simple, so the lift
stays embedded and misses all stationary strands. Use a common
upper slab beyond the stationary strands. In the upper ball the
raised old arc and the proposed new arc are both boundary-parallel.
For either arc, its simple projection gives an embedded curtain to
the upper boundary, showing the boundary parallelism relative to the
stubs. On the sphere two simple boundary arcs joining the two fixed
endpoints are isotopic with the endpoints fixed. Push that isotopy
into the upper ball, with its velocity extended off the moving arc,
then lower the new arc only as far as its prescribed overpasses.
This gives an ambient isotopy of the full link with the other five
components and the rest of \(m\) fixed. It allows the five new
over-crossings without assuming that the projected intermediate path
misses stationary projections. Erasing the final arc recovers the
same stationary mates and the same two stubs. The inverse uses the
same ball and reinstates the saved old arc before reversing the bigon.
[Frozen movie](../numerics/e116_full_disk/witness.json)

## The final graph, exact hits and their pullback

The reconstructed 126-crossing endpoint agrees on all oriented cycles.
The rim is Jordan, with 101 faces on the left and 27 on the right.
Give the rim height zero. The witness assigns a nonzero height at
every one of the 200 spectator visits incident to the left region.
Every rim pin and every strict crossing inequality holds. Prescribe
these heights on the left and extend compatible heights over the right,
interpolating linearly in the edge parameters and smoothing away from
the crossing levels and the zeros. Strict ordering at all projected
double points is preserved by interpolation from the original height
functions. Its vertical velocity extends with a cutoff to an ambient
flow preserving material parameters. The closed left region at height
zero is an embedded disk with upward normal. Both \(U_1\) and
\(\gamma_\ell\) are entirely below this graph. Pull the disk back
by the inverse height change, the inverse detour and then the inverse
bigon. All nine hit edges lie on undetoured material and are ordinary
edges of both source and endpoint. The inverse restores the original
material edge parameters and framing fields.

| Curve | Original directed edge | Parameter | Sign | Sheet at \(D_0\) |
| --- | --- | ---: | :---: | ---: |
| \(U_0\) | `136.1→139.0` | \(1/2\) | \(-\) | 0 |
| \(U_0\) | `139.2→138.1` | \(2/3\) | \(+\) | 0 |
| \(m\) | `133.0→107.1` | \(2/3\) | \(+\) | 0 |
| \(m\) | `102.1→123.0` | \(1/3\) | \(-\) | −1 |
| \(m\) | `112.1→135.0` | \(1/3\) | \(-\) | 0 |
| \(m\) | `135.2→136.0` | \(2/3\) | \(+\) | 1 |
| \(\gamma_u\) | `106.1→129.0` | \(1/3\) | \(-\) | −1 |
| \(\gamma_u\) | `67.2→40.3` | \(2/3\) | \(+\) | −1 |
| \(\gamma_u\) | `42.3→41.0` | \(1/2\) | \(-\) | 0 |

Both in the source and the endpoint I read the signed \(U_1\)
underpasses from the high basings at old crossings 52, 2, 123 and 39
on \(U_0,R,m,\gamma_u\). Their outgoing material germs are preserved.
The high-to-graph vertical paths are disjoint from \(U_1\), including
where their projection crosses that component, since the whole axis is
strictly below the graph. These paths give a continuous choice of sheet
zero with rim \(R_0\). As the chosen zero spectator lift passes an
edge at running level \(j\), its hit is on \(D_j\). Translate by
\(-j\) to \(D_0\) to obtain the spectator sheet in the table. This
recovers the necessary signed trefoil allocation and places the extra
upper pair on \((\gamma_u)_{-1}\).
[High basings and cover conventions](../02_standard_sphere_recognition/numerics/codex/row1_drilled_y_global/)

## Full marks and scope

All 22 rail edges and all four seam junctions are preserved in the
two diagram moves. Neither junction edge meets the graph. The
complete source seams are \([5/12,7/12]\) on `27.1→19.0`
and \([7/18,1/2]\) on `36.2→70.3`. For a source parameter \(t\)
their full inverse seam coordinates are \(6t-5/2\) and \(9t-7/2\).
The two foot centers retain inverse parameter \(1/2\), and
\(L_-\) remains the upper junction of foot 2. Choose new crossing
144 at the original midpoint of `29.2→35.0`. The original
\(1^-\) at \(2/3\) becomes \(1/3\) on `144.2→35.0`; the
inverse restores its source parameter. The other named regular edges
retain their darts and parameters, including \(4^+\) at
\(1/3\) on `15.2→33.0`. The audit compares the full list of
21 names. Among the seven old puncture points only \(7^-\)
is hit. The entire \(U_1\) rail is clear. Both \(U_0\) hits
are on its old rail adjacent to crossing 139, with the second
lying between the two belt crossings of that rail.

The two positive bands `23160407_2_1`, `0a05_0_1`, seventeen saved
interstage moves, three cap closures at 5, 8 and 9, coefficients
\(m(+3),\gamma_u(0),\gamma_\ell(0)\) and closing four-handle
are inherited data. The disk proves sharpness of the geometric count
with clearance of \(U_1\) and \(\gamma_\ell\). Its two old-dot
punctures and three upper punctures fail the proposed marked
cancellation comparison. [Original material and inventory](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)

## Independent check of the E100 line

I separately replayed E100's thirteen supported moves, reaching
114 crossings through seven type-II decreases and six type-III
steps. At each step the removed and inserted darts match the
receipt exactly, and the linking matrix remains unchanged. The
alternate oriented-visit computation verified each of the six
inverse triangles. Its three endpoint graph witnesses have the
reported counts \((2,0,6,3,0)\), \((2,0,6,3,0)\),
\((2,0,16,5,0)\) in right, left-below and left-above order.
Independently reading the rim pins on the right forces six
trefoil and three upper passages. This check concerns the explicit
line and its witnesses. The initial bigon is between \(U_1\)
and \(m\), as in E116. [E100 redraw](../notes/E100_REDRAW_DISK.md)

Run `python3 -B numerics/e117_full_replay.py | cmp - numerics/e117_full_replay.json`
from the investigation directory. The script reads the frozen
chart, markings and witnesses without loading producer code.
