# E116 · A nine-hit spanning disk on the full signed #75 link

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `726be8d`. Actual serving model and effort are unavailable.
Work in the oriented smooth regular three-sphere of the signed #75
row-1 nested corner-13 B chart. Orient all six cores by their printed
arrows and the spanning disk by its boundary \(R=U_2\).
[Raw signed chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[Two-move witness](../numerics/e116_full_disk/witness.json) ·
[Replay](../numerics/e116_full_disk/replay.py) ·
[Receipt](../numerics/e116_full_disk/receipt.json)

There is a smooth spanning disk for the actual \(R\) with
geometric counts \((2,0,4,3,0)\) against
\((U_0,U_1,m,\gamma_u,\gamma_\ell)\), respectively. Its signed
sums are \((0,0,0,-1,0)\). The disk therefore has nine
intersections and clears both lower components. The independent
filled-cover lower bound and this witness give minimum nine
in that class. The two \(U_0\) hits belong to its lower rail.
[Cover implication](../reviews/E108_FIVEFOLD_TOPOLOGY.md#total-minimum-and-the-sheet-four-requirement)

## Two moves in the full chart

The face with clockwise darts \(((91,1),(93,0))\) is a bigon
already in the full 128-crossing chart. Its crossings are
\(91^-\) and \(93^+\), with the \(m\) side over the \(U_1\)
side at both ends. Decrease it by moving the \(m\) side across
the bigon while fixing \(U_1\).
At 126 crossings make one \(m\) overpass detour. The original
incoming visits, in their printed order on the moving interval,
are
\[
 (20,3),(76,1),(94,3),(57,3),(63,3).
\]
All five are over. Erase this interval, cutting at regular
terminal points, and smooth the fixed branches at the five
crossings. In the resulting projection the stubs are paired
with darts \((60,0),(82,2)\). Starting at the first stub
the new projected arc crosses the edges with directed face
darts
\[
 (59,2),(62,0),(35,0),(84,2),(81,0).
\]
The dual route visits distinct faces and ends at the second stub.
The new five signed crossings have labels 142 through 146 in
that order, with over visits
\[
 (142,1),(143,1),(144,1),(145,3),(146,3).
\]

The two simple projected intervals give isotopic boundary-parallel
arcs in an upper ball, with their endpoint stubs fixed and the
other strands outside the interior of that ball. This is the
same local construction as E106, here with every component
present. Erasing the new interval recovers the identical cut
diagram and stubs. Replace it by the original overpass, then
undo the Reidemeister II move in its original support. This
inverse pulls the final disk back to the actual signed link
with the full six printed orientations.
[Detour argument](E106_JOINT_REDRAW.md#detour-and-inverse)

## Left disk

The final rim projects to a Jordan curve. Place the rim at height
zero and take its left disk in the projection sphere. The 200
crossing levels in the witness agree with the boundary pin signs
and all over and under inequalities on the left. Interpolate
smoothly on its edges, staying strictly on one side of zero
when the endpoint signs agree and making one transverse crossing
when they differ. Across the right hemisphere choose compatible
heights at the other crossings and extend along edges. Both
\(U_1\) and \(\gamma_\ell\) project entirely on the left, and
each has consistent levels that keep it off the disk. The left
disk is oriented by the printed rim, so a rising transverse
intersection has positive sign.

| Component | Directed departure and arrival darts | Sign |
| --- | --- | --- |
| \(U_0\) | `136.1→139.0` | \(-\) |
| \(U_0\) | `139.2→138.1` | \(+\) |
| \(m\) | `133.0→107.1` | \(+\) |
| \(m\) | `102.1→123.0` | \(-\) |
| \(m\) | `112.1→135.0` | \(-\) |
| \(m\) | `135.2→136.0` | \(+\) |
| \(\gamma_u\) | `106.1→129.0` | \(-\) |
| \(\gamma_u\) | `67.2→40.3` | \(+\) |
| \(\gamma_u\) | `42.3→41.0` | \(-\) |

The edge of the last hit is the original `disk-7` edge.
The height profile can place that negative hit at its marked
midpoint. The two \(U_0\) edges above are the consecutive
old-rail edges adjacent to printed lower crossing 139. They are
distinct from the original `disk-1` and `disk-4` sites.
The unchanged rails permit this identification after transport
back to the signed physical chart.

## Material transport and scope

The replay checks both original lower rail words, all four
junction edges at the seams and the signed cap inventory.
Each of the 21 material names is carried. For the sole witness
edge subdivision on a named site, place new crossing 144 at
the midpoint of the original \(U_0\) edge `29.2→35.0`.
The material point `disk-1`, initially at parameter \(2/3\),
then has parameter \(1/3\) on `144.2→35.0`.
Every other named regular edge retains its original darts
and fractions. The two seam centers retain parameter \(1/2\)
on their carried seams. Both full seam intervals, their
junctions and the inverse parametrizations remain those of
the source. The recorded framed link retains \(m(+3)\),
\(\gamma_u(0)\) and \(\gamma_\ell(0)\) by ambient transport,
with cap moves 5, 8 and 9 and closing handle inventory
\((1,3,3,0,1)\).

This gives the unrestricted geometric minimum for spanning disks
that clear \(U_1,\gamma_\ell\). In the more restrictive recognition
comparison the indicated \(U_0\) rail needs to be clear, with both
hits on the old material sites. The witness hits that rail twice
and also has three upper hits. It supplies an embedded disk on
the original full link for the stated counts.
[Signed material and support obligations](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)
