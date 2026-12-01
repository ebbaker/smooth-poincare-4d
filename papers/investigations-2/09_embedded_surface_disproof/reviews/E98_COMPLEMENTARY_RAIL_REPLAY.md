# SP4-ESD-E98 · Independent signed complementary-rail replay

1 December 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex
assistance on `7c644bae2097`. The [frozen check][request] designated
GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable.
The ambient level is the oriented smooth regular three-sphere of the
signed row-1 #75 nested corner-13 B movie, using the same carried disk
\(D\) with printed \(\partial D=U_2\), both original rails and the
pre-twist lower saddle station.

**Disposition.** In the printed arrows, every positive-face closure
of the complementary \(U_1\) arc \(3^+\to2^-\) links
\(\gamma_\ell\) by \(+1\). The actual local lower-saddle disk meets
the closed arc exactly once. Any oriented spanning bigon has odd
geometric lower count, and a single ordinary push across it adds at
least two lower-saddle intersections to the carried disk. The
original carried disk has zero lower intersections.

## Independent material and station reconstruction

Read the two inherited punctures on raw \(U_1\) before choosing a
return. Puncture \(3^+\) lies at \(1/3\) on \(64.2\to36.0\).
Puncture \(2^-\) lies at \(1/2\) on \(18.2\to5.3\), the same point as
\(R_-\). Starting at 3 and following the printed arrow to 2 gives
the raw entries
\[
36.0,\;137.2,\;140.3,\;141.2,\;135.1,\;133.1,\;131.1,\;
129.1,\;127.1,\;125.1,\;123.1,\;19.0,\;7.3,\;18.0 .
\]
These are fourteen visits. The other arc has 36 visits and contains
neither lower mixed crossing. The transverse signs \(3^+\), \(2^-\)
make the complementary arc leave \(D\) on its positive normal side
and arrive on that same side. In the cut along a thin neighborhood
of \(D\) its two endpoint germs are on the positive copy, and the
closure travels there from 2 to 3. [Signed raw arc and endpoints][arcs]

The full feet independently distinguish the rails. The \(U_0\) rail
runs from foot 1 low to foot 2 high along the printed arrow. The
\(U_1\) rail runs from foot 2 low to foot 1 high along that arrow.
The half-turn is retained. In the last open cell away from the old
strands use the transverse ellipse at the pre-twist station, with core
coordinate \(s\) increasing toward foot 2. In the oriented straight
tube coordinates before the twist take its orientation to be
\(-dy\wedge dz\), with compatible normal having negative \(s\)
component. At \(y=-1,z=0\) the \(U_1\) rail travels toward decreasing
\(s\), so its intersection is positive. At \(y=1,z=0\) the \(U_0\)
rail travels toward increasing \(s\), so its intersection is negative.
Each rail crosses the disk transversely only once. One obtains the
same signs at the archived post-twist station by rotating through the
positive half-twist, transporting the rim and its disjoint parallel
framing disk. Thus the negative intersection is on the other intact
rail, outside this \(U_1\) closure. The seed-induced cap arrows reverse
these two raw signs and preserve the lower saddle arrow.
[Independent physical station replay][station] ·
[Full interval clearance and carried disk][clearance]

As an independent sign check, I matched each lower-saddle entry to
the opposite-parity raw entry of the other component in the 512-dart
chart. With slots counterclockwise and odd slots over, the four mixed
rows are as follows.

| Crossing | Lower entry | Rail entry | Raw sign |
| --- | --- | --- | --- |
| 138 | \(138.0\) | \(U_0\), \(138.1\) | \(-1\) |
| 139 | \(139.1\) | \(U_0\), \(139.0\) | \(-1\) |
| 140 | \(140.0\) | \(U_1\), \(140.3\) | \(+1\) |
| 141 | \(141.1\) | \(U_1\), \(141.2\) | \(+1\) |

The two selected rows contribute one overpass and one underpass of
\(U_1\). Their half-signed sum is \(+1\), agreeing with the physical
normal calculation. The two \(U_0\) rows belong to a different link
component throughout the raw and seed-induced comparisons.
[Original signed rotation][raw] · [E03cm belt rows][cm]

## Face independence and the one-push consequence

The actual saddle disk and its parallel lie in the protected high
slab with a clear neighborhood of their lower station. E03cm puts
this disk away from all the old \(U_1\) material and the carried
\(D\). Thus the only meeting with the complementary material is the
single rail crossing above. Any return on the indicated copy of \(D\)
and its rounded joins in sufficiently small collars remain disjoint
from this transverse disk. Alternatively, the difference of two
return arcs bounds a 2-chain in that copy of \(D\), disjoint from the
lower saddle. For each such rounded positive-face closure \(K_+\),
the result is \(K_+\cdot E_\ell=\operatorname{lk}(K_+,\gamma_\ell)=+1\).
This does not require a choice of trefoil or upper-saddle access.
[E03cm lower-saddle placement][cm] · [Common collar transport][access]

An oriented embedded bigon \(B\) with this rounded boundary must
therefore satisfy \(B\cdot\gamma_\ell=+1\) after making its interior
transverse. Its number of lower-saddle hits is \(2q+1\) for some
integer \(q\ge0\), with one more positive hit than negative. In the
ordinary single push, the two parallel sheets along \(B\) inherit
opposite surface orientations. Each interior transverse hit has one
copy on each sheet, of opposite sign. Join collars can be chosen
disjoint from the saddle because the boundary is disjoint from it.
With the original disk's lower clearance inherited elsewhere, the
resulting disk has at least \(2(2q+1)\) lower hits. The calculation
excludes one clean push using this complementary material and the
original intact rails. A replacement spanning disk or a sequence that
changes the intermediate physical data remains outside the test.

## Comparison and versions

The independent arc traversal, normal signs, face independence and
one-push consequence agree with the [lead note][lead]. The original
E03cm, independent signed station, arc-boundary and independent access
scripts each reproduced their JSON receipts exactly. SHA-256 prefixes
were request `2c5d94fb3f308c2e`, raw station `ae12a8c785b4bf6c`,
independent station `1c2e7635a89da3ef`, E03cm `785d6af75b813959`,
arc boundary `e30b4fa3e8bf50f6`, and access `328d932474a7978a`.

[request]: ../research-progress/handoffs/REQUEST_E98_COMPLEMENTARY_RAIL_20261201.md
[lead]: ../notes/E98_COMPLEMENTARY_RAIL.md
[arcs]: ../02_standard_sphere_recognition/numerics/codex/row1_dot_boundary/README.md
[station]: ../02_standard_sphere_recognition/numerics/codex/row1_lower_strip_check/README.md
[clearance]: ../02_standard_sphere_recognition/notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md
[cm]: ../02_standard_sphere_recognition/numerics/codex/row1_dot_push_check/README.md
[raw]: ../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json
[access]: ../02_standard_sphere_recognition/numerics/codex/row1_lower_access_check/README.md
