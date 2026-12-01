# E106 · Four trefoil hits and one upper hit on the same disk

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d`. Actual serving model and effort are unavailable. Work
in the oriented smooth regular three-sphere of the signed #75 row-1
nested corner-13 B chart and keep the printed component orientations.
Orient each disk by its boundary \(R=U_2\).
[Raw signed input](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[Pre-test prediction](../research-progress/REGISTER.md#b42b44--the-split-rim-disk-on-the-original-signed-75-input)

After deleting only the old dot \(U_0\), the actual rim \(R\) bounds a
smooth disk disjoint from \(U_1,\gamma_\ell\) with four transverse
intersections with \(m\) and one negative transverse intersection with
\(\gamma_u\). This attains both individual lower bounds simultaneously
on these five retained components. The exact movie changes the
83-crossing projection of that sublink to a 25-crossing projection.
Its inverse pulls the graph disk back to the physical five-component
sublink of the original diagram.
[Replay](../numerics/e106_joint_redraw/replay.py) ·
[Frozen movie and heights](../numerics/e106_joint_redraw/witness.json) ·
[Receipt](../numerics/e106_joint_redraw/receipt.json)

## Why a different redraw is needed

The first E103 decrease uses a bigon with clockwise face darts
\(((3,3),(73,0))\). Retaining the upper saddle gives the
quadrilateral \(((3,3),(43,0),(72,0),(73,0))\). The actual
\(\gamma_u\) strand goes from incoming dart \((72,3)\) to
\((43,0)\) along this obstruction. A separate deterministic
search, using the first available decreasing move and all eligible
triangular moves followed by the same decreases, reached a right
disk with four trefoil hits and three upper hits. The successful
joint redraw uses overpass and underpass detours.
[E103 disk](E103_LOWER_COVER.md)

## Detour and inverse

The 28 saved moves consist of fourteen Reidemeister II decreases, two
Reidemeister III moves, and twelve detours of contiguous intervals of
one component. The replay checks connectivity and the spherical
rotation-system Euler identity at each stage. In each Reidemeister II
move the face is a bigon with distinct vertices, opposite signs and
one over side and one under side. Each Reidemeister III move has a
triangular face whose three edges have zero, one and two over ends.
The inverse triangles are verified by exact chart equality.

At a detour every selected visit has the same over or under parity.
Therefore the projected selected interval is simple, since a
self-crossing would require both parities. Cut the interval at
regular points immediately before and after the visits. Erase that
interval and smooth the other branches at its former crossings.
For the new interval use the recorded path through distinct faces
of this marked erased diagram, crossing exactly the listed directed
edges. The old and new intervals have the same two endpoints, which
are recorded as terminal darts in the erased diagram. Since the
faces are disks, one can choose a simple arc through the specified
face sequence. Its crossing slots are determined by the edge crossed
and the direction of passage through it. The replay checks those
slots, signs and induced arrows.

For the geometric move, place the diagram in a collar of its
projection sphere. Lift the interior of the old overpass to a common
upper level, holding its endpoint stubs in small disjoint projection
disks. The crossing orders permit the lift without touching any
retained strand. Both simple projected intervals describe
boundary-parallel arcs in the upper ball with the same endpoints.
They are isotopic relative to those endpoints, realized by an ambient
isotopy supported in that ball and the endpoint neighborhoods. For an
underpass use the lower ball. Reversing each detour uses the same
erased diagram and the original projected interval in the same
upper or lower ball. Erasing the new interval in the replay recovers
the identical signed and marked stationary diagram, including both
terminal darts. Reversing the entire movie transports the disk and
its transverse signs to the original retained components.

## Right-side disk and counts

The final rim projection is a Jordan curve. Flatten it to
height zero and take the closure of the right side on the
projection sphere. At points where the projected rim meets a
different component, the latter is positive if it is over and
negative if it is under. At each other crossing on the right,
the heights in the receipt put the overpass above the underpass.
Realize those finitely many levels and interpolate between
successive visits on each projected edge, crossing zero once
transversely when endpoint heights have opposite signs and staying
on their common side when the signs agree. Smooth near the assigned
levels. On the other side one can choose compatible levels at
remaining crossings and extend independently along its edges.
There is no coincidence on the actual rim.

The sign of a crossing of the oriented right disk is negative as the
spectator rises through height zero. The replay obtains these five
signed intersections in the printed orientations.

| Component | Directed departure and arrival darts | Sign |
| --- | --- | --- |
| \(m\) | `155.3→60.2` | \(+\) |
| \(m\) | `157.1→158.2` | \(+\) |
| \(m\) | `22.2→2.1` | \(-\) |
| \(m\) | `161.2→155.1` | \(-\) |
| \(\gamma_u\) | `62.2→42.1` | \(-\) |

The lower saddle projects entirely on the other side. Each
right-side excursion of \(U_1\) has compatible equal-sign
levels throughout, so \(U_1\) contributes no point. On the
original chart the four trefoil points have the forced E99
sheet allocation \(1,2,1\) at \(-1,0,1\), and the upper hit
lies on sheet zero. These sheet statements use E99's
characterization for any such disk clearing \(U_1\).
[E99 sheet calculation](E99_DIRECT_DISK.md#four-hit-allocation-and-the-signed-comparison)

## Restoring the old dot

The original \(U_0\) segment between incoming visits
`38.1→39.1` crosses the first joint bigon. The reduced
face \(((41,1),(61,0))\) splits into two full-chart faces
\(((38,0),(61,0),(39,1))\) and
\(((38,1),(39,0),(41,1))\). Thus the exact reduced movie
does not by itself give a comparison relative to the old dot.
The inverse proof acts in the exterior of the stationary retained
link at each step. The marked old-dot rail and its two prescribed
spots, the full seams and the interstage mark transport require a
separate comparison on the original six components.
[Physical markings](../research-progress/handoffs/RETURN_SSR_E03_DRILLED_Y_20261201.md)
