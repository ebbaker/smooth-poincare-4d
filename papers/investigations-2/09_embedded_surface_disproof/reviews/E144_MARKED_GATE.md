# E144 · Material and inverse audit of the trefoil gate

1 December 2026, prepared for Edward B. Baker III with OpenAI Codex on
baseline `131bcb3f06e1`. Requested bounded execution was GPT-6.2 Sol at
ultra. Actual serving metadata were unavailable. The input is the
oriented smooth regular three-sphere of positive #75 with the printed
row-1 arrows, the original disk and signed gluing, and its inherited
ordinary-precision exterior identification. The script pins the raw
128-crossing diagram, marked preparation, two disk-movie receipts, E139
and E142 by SHA-256. [Frozen request](../research-progress/handoffs/REQUEST_E142_TREFOIL_GATE_20261201.md) ·
[Receipt](../numerics/e144_marked_gate.json)

## Access and exact subdivision

The full E139 chart has just one open face shared by a transfer rail
and the gate. Its boundary is
\[
(51.1,144.0,135.0,112.0,116.1,87.1).
\]
It uses the outgoing rail `51.1→144.1` and reads the gate backwards from
`135.0`. The opposite gate face is
`107.0 112.1 135.3 133.0`.
The returning rail `143.2→70.0` is incident to
`70.3 137.0 143.2` and
`51.0 70.0 143.1 140.2 141.0 144.1`. The second face also meets
the other side of the outgoing rail and the stationary foot
`140.2→141.1`. To carry both rails, route the middle of their common
strip through its exposed side. The return rail travels with that
strip. In the exposed face, the ordering of the two track anchors and
the reversed gate puts the track from the trefoil foot at the earlier
axis slot in printed direction. The two rails consequently traverse
the gate in opposite directions. [E139 signed slide](E139_SURVIVOR_REPLAY.md) ·
[Strip geometry](../notes/E142_TREFOIL_GATE.md)

The printed gate `112.1→135.0` is the first third of the older raw
SSR cut `112.1→28.1`. On that raw edge the old \(U_1\) rail crosses
at 135 at parameter \(1/3\) and the old \(U_0\) rail at 136 at \(2/3\).
Thus the gate parameter \(t\) gives raw-edge parameter \(t/3\).
Both E142 charts use gate window \([1/3,2/3]\), or \([1/9,2/9]\)
on that raw cut. The four crossing parameters are
\((149,151,209,211)/360\) on the gate and
\((149,151,209,211)/1080\) on the prestrip edge. On each daughter
edge with inherited bounds \(a,b\) the inverse map is
\(u\mapsto a+(b-a)u\). Reverse parameters read as \(1-u\).
None of the required 21 original names lies on this gate. The auxiliary
E117 hit lies at the boundary \(t=1/3\) of the window and precedes
the first footprint. The auxiliary E119 hit at \(t=3/4\) lies past
the window. These checks concern their level-diagram coordinates.
[Lower-strip construction](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/README.md) ·
[E117 auxiliary hit](E117_FULL_REPLAY.md) · [E119 auxiliary hit](E119_ONE_UPPER_REPLAY.md)

I reconstructed both 136-crossing rotations from the E139 words by
putting labels 146 and 149 on the outward rail and 148 and 147 on the
return, with the axis encountering 146 through 149 in order. At each
footprint I tested the remaining slot rotations against the connected
spherical chart. Both resulting 138-face diagrams agree with every
E142 printed visit, edge twin and crossing sign. The two sign rows
are \((+,-,-,+)\) and \((-,+,+,-)\). Both preserve the original
linking matrix of the E139 slide and the dot incidence \((0,1,0)\).
The slide uses the physical zero parallel and retains coefficient
\(+3\). Both stationary zero-framed attachments stay present.
[Full chart comparison](../numerics/e144_marked_gate.json) ·
[Signed framing rule](E132_PORTAL_REPLAY.md#signed-slide-and-inverse)

## Material transfer and the earlier movie

The 21 names agree across the marked 109-crossing preparation and the
original lower surgery. Eighteen keep their edge and fraction when the
lower strip is attached. The two centers become the seam centers and
\(L_-\) becomes the upper junction of foot 2 on \(U_0\).
The names \(R_-=2^-\) and \(P_-=5^-\) are still coincident.
After the slide, the names on old \(m\) belong to its inherited part
of the slide. All actual mark edges and all four old junction edges
are identical in E139 and both E142 turns.
The full seam maps from source coordinate \(t\) to inverse seam
coordinate are \(6t-5/2\) on
`27.1→19.0` with \([5/12,7/12]\), and \(9t-7/2\) on
`36.2→70.3` with \([7/18,1/2]\). The latter interval still maps
to the pure coordinates by \(t\mapsto 3t/2-1/6\). The centers
are \(1/2\) and \(4/9\) in the source coordinates. Both read as
\(1/2\) on their full inverse seams. [Signed preparation and marks](../02_standard_sphere_recognition/numerics/codex/row1_move17_signed/README.md) ·
[Physical material and closures](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)

E139 subdivides four of the twenty-two old rail edges. E142 leaves
all their E139 subedges and the other eighteen edges intact.

| Old rail | Raw edge | E139 subdivision |
| --- | --- | --- |
| \(U_0\) | `136.1→139.0` | `136.1→145.0`, `145.2→139.0` |
| \(U_0\) | `138.3→137.3` | `138.3→142.1`, `142.3→137.3` |
| \(U_1\) | `135.1→141.0` | `135.1→144.0`, `144.2→141.0` |
| \(U_1\) | `140.3→137.0` | `140.3→143.1`, `143.3→137.0` |

These four regular copies have no archived scalar parameters. The
receipt chooses \(1/3\) in the listed rail direction for each, with the
inverse affine maps \(u/3\) and \(1/3+2u/3\).
The printed upper band `23160407_2_1` has its two rail visits
through twist 17 in the first pure output. The lower band `0a05_0_1`
has its two through twist 10 in the second pure output, realized
as 137 in the joint diagram. Both geometric twists are positive,
with crossing sign \(-1\) in the indicated printed diagrams.
I reconstructed the rails and stationary cuts at both pure band
attachments, then replayed the seventeen saved moves and their
inverses on the oriented cycles. The 40-dart endpoint match checks
both twins and printed arrow multipliers \((+1,-1)\).
The nine cap moves and their inverses close \(U_1,U_2,U_0\) at steps
5, 8 and 9. [Pure band and move sources](../02_standard_sphere_recognition/numerics/codex/row1_movie/README.md) ·
[Reconstructed rails, supports and inverse rows](../numerics/e144_marked_gate.json)

## Inverse and survivor obligation

For either winding use its own signed band when undoing the slide.
Cut both transfer rails, reclose the original trefoil at
`51.1→70.0`, and reclose its detached lower parallel at
`143.2→144.1`. The inverse restores the old trefoil interval and
erases the four auxiliary parallel crossings 142–145 while keeping
the stationary lower companion with its zero framing. Erasing
visits 146–149 from the chart is the signed comparison with E139.
The inverse framed slide supplies the geometric operation. The
literal 128-crossing raw chart, all names and seams, the three
original dots and the three original framed attaching curves are
recovered, with the closing four-handle in the inventory.

For a proposed one-passage cancellation of \(U_1\) with the slid
curve, a full forward and inverse movie must track \(U_0,U_2\),
\(\gamma_u(0),\gamma_\ell(0)\), their embeddings and framed
attaching data, both old rails and complete seams, the surviving
cap attachments and the closing four-handle. The current checks
carry the named material through the slide and its inverse. A disk
or annulus in a deleted sublink supplies no motion for those
survivors. Any claim that the new band is disjoint from the interior
of a previously positioned auxiliary spanning disk also needs its
relative spatial placement.

Run `python3 -B numerics/e144_marked_gate.py | cmp - numerics/e144_marked_gate.json`
in the investigation directory. [Replay script](../numerics/e144_marked_gate.py)
