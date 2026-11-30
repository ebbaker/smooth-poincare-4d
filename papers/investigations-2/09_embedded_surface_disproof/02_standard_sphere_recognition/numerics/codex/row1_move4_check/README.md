# SSR-E03p · Independent signed replay of move 4

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout 797cedb6ec4af1f919236980e91f2fca82a98854. The fixed packet requested gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. The protocol checks one regular oriented three-dimensional level on the specified row-1 disk for signed #75. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE4_20261130.md) · [Pinned inputs, local darts and complete endpoint](receipt.json) · [Replay](replay.py)

## Source triangle and its marked tangle

Deleting both spectator slots in the recorded 47-crossing chart gives a unique signed, arrow-preserving match with the archived pure state after move 3. Its move-4 face maps from $[(16,1),(5,0),(3,1)]$ to $[(36,1),(14,0),(29,1)]$. The sides in that order are

| Pure rank | Boundary darts | Arrival dart | Strand passes over or under, in the listed order |
| --- | --- | --- | --- |
| Middle | $(36,1),(37,1),(28,0)$ | $(29,2)$ | Over, over, under, under |
| Bottom | $(14,0),(15,0),(23,3)$ | $(36,2)$ | Under, under, over, under |
| Top | $(29,1),(8,1),(17,0),(5,3),(18,0)$ | $(14,1)$ | Over, over, under, over, under, over |

Flooding the face dual while blocking those eleven subedges gives six faces. The only strictly interior crossing is the positive trefoil self-crossing 21. The exterior face walk of the resulting tangle contains fourteen boundary ends with fixed mates. The seven arcs have the following crossing orders along their arrows.

| Arc and marked component | Crossing order |
| --- | --- |
| $H$, $I_0$ | $29,28,37,36$ |
| $L$, $I_0$ | $36,23,15,14$ |
| $R$, $I_0$ | $14,18,5,17,8,29$ |
| $P$, trefoil | $15,18$ |
| $Q$, trefoil | $17,21,23$ |
| $T$, trefoil | $37,21,5$ |
| $V$, trefoil | $8,28$ |

The disk uses the six interior faces, a collar of their boundary and initial sections of the incident exterior edges. All its crossings and ports belong to $I_0$ or the trefoil. The diagram of $I_1$ and the upper saddle circle lies in the exterior. [Exact four-component input](../row1_upper_common/receipt.json) · [Archived signed pure movie](../row1_movie/stage_1.json)

## Height lift and endpoint

The first received successful construction was the rational height lift. Exact segment intersections give the advertised crossing coordinates and strict local heights at every source and target crossing. I checked the cyclic order of all crossing rays, the directed arc visits and the cyclic order and orientations of all fourteen boundary ends. Each target leg glues to its recorded source exterior mate. The four local trefoil arcs and the three slot-0 seed arcs fit the independently reconstructed source tangle. [Proposed height lift](../row1_move4_height/receipt.json)

For the proposed map
$$
(x,y,z)\longmapsto\bigl(x,y+t\,g(x)w(z)b(y),z\bigr),
$$
the $y$-map on each fiber is strictly increasing. The lowest slope is at least $1-8/12=1/3$. The map fixes the box boundary, with its vertical cutoff confining motion to a neighborhood of the middle-height arc $H$ and the nearby piece of $Q$. Smoothing the cutoffs and the piecewise-linear strands gives a smooth representative with the same transverse source and target charts. The cutoff in $y$ can be supported in the interior while keeping its falling slope strictly above $-1/8$. The projected slope of $H$ is bounded in absolute value by $4/5$, so it meets each of the two fixed pure lines once. Their order exchanges at the one passage across crossing 14. The piecewise-linear intermediate projection has coincident horizontal segments at some times. The fiberwise ambient map gives the isotopy directly. [Height implementation](../row1_move4_height/replay.py)

The reconstruction adds labels 49–62, giving 61 crossings and 63 faces. The full endpoint has a unique comparison to the proposed chart fixing every crossing label and slot, all four ordered component arrows, and all crossing signs. The pure endpoint gives the prescribed archived move 4 with all 16 original crossing correspondences and zero slot rotations. Every edge mate of $I_1$ and the upper saddle circle is unchanged in the full diagram. The ambient isotopy carries the two attaching framings, $+3$ for the trefoil and $0$ for the upper saddle. Equality of individual self writhes and the signed linking matrix was checked as a diagram diagnostic.

The evidence reaches the marked move-4 endpoint. A full lower chart and a candidate cancellation lie beyond this packet.

Run <code>python3 -B replay.py | cmp - receipt.json</code> from this directory. This uses Python 3.10.0 and the earlier independent [signed rotation reader](../row1_move3_check/replay.py).
