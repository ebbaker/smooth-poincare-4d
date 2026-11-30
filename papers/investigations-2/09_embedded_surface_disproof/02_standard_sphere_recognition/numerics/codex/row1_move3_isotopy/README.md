# A lift of interstage move 3 on the row-1 disk

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. SSR-E03k used checkout `2369602547e4` and the selected lead. Precise serving configuration was unavailable. This is a local calculation in the oriented smooth three-sphere, at one regular level of the specified disk. [Frozen scope](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE3_20261130.md) · [Exact receipt](receipt.json) · [Executable replay](replay.py) · [Independent reconstruction](../row1_move3_check/)

## The overpass

The 37-crossing input is `first_blocked.current_joint`. The side from crossing 33 to 11 runs **over** at 33, 34 and 11. It can pass across the corner 14 above every strand in a single three-ball. Its endpoints on the unchanged exterior are (38,2) and (12,1). All three seed arcs and all three portions of the trefoil in this ball appear in the following chart. The rectangle is $[-10,10]\times[-8,8]$, with counterclockwise positive crossing slots. The table follows increasing $x$. The printed core arrow on $Q$ goes the other way. Each graph ends on the rectangle boundary.

| Arc and height | Graph | Crossing labels before | Crossing labels after |
| --- | --- | --- | --- |
| $L$, seed slot 0, $z=-2$ | $y=x$ | 33,23,15,14 | 23,15,14,33 |
| $R$, seed slot 0, $z=0$ | $y=-x$ | 14,18,5,17,11 | 11,14,18,5,17 |
| $H$, seed slot 1, $z=3$ | $y=-6$ initially | 33,34,11 | 39,40,11,33,41,34,42 |
| $P$, core, $z=1$ | $y=-1$ | 15,18 | 40,15,18,41 |
| $Q$, core, $z=-3+2\min(2,\max(0,x-2))$ | $y=-4$ | 23,21,17 | 39,23,21,17,42 |
| $T$, core, $z=-1$ | $y=x-6$ up to $x=13/4$, then $y=-11/4$ | 34,21,5 | 21,5,34 |

The three old sides bound five joint faces. Crossing 21 is the only vertex strictly inside their boundary. The replay reconstructs the initial chart by intersecting rational segments and identifying the twelve exterior darts in the signed input. This fixes the gluing of all six strands, including their orientation and the mixed over/under choices. [First-saddle input](../row1_joint_band/receipt.json) · [Independent chart](../row1_move3_check/)

## The isotopy and its endpoint

At time $0\le t\le1$ replace $H$ by
$$
y=-6+8t\max(0,1-|x|/9),\qquad z=3 .
$$
For an ambient extension choose a height cutoff equal to one at 3 and zero outside $(2,4)$. For each fixed $x,z$ use the increasing piecewise affine reparametrization of $[-8,8]$ fixing its ends and taking $-6$ to the displayed value weighted by the cutoff (multiply only the displacement by the cutoff). This gives homeomorphisms fixed on the boundary of the box. The other five arcs have heights at most 1. The corners can be rounded in the height gap, keeping the transverse endpoint diagrams and the exterior fixed. Both slopes of the moving graph have absolute value at most $8/9$; it meets each of $L,R$ once throughout. Their order reverses at $t=3/4$, when $H$ crosses the projection of 14. Forgetting the core gives just the prescribed type III in that disk and time interval.

The resulting full chart has **41 crossings**. Forgetting slot 2 gives a signed, cyclic-order-preserving identification with all 16 crossings in `stage_1.search.moves[2].diagram`. The ordered components have images and arrow multipliers $(0,+1),(1,+1)$. Crossing 21 and the other two positive self-crossings 10 and 16 of the trefoil survive. The physical framing follows by the ambient isotopy of its ribbon, which can be fixed on this patch since it lies below the support. Its Seifert coefficient remains $+3$. The support occupies only the interstage collar. The attaching coefficients, band surgeries, later pure moves and three cap identifications of the saved row-1 disk retain their meanings. The 41-crossing receipt explicitly represents $I_0,I_1,m$. Representing a saddle by an additional attaching circle requires carrying its marking too. [Signed endpoint and both saved bands](../row1_movie/stage_1.json) · [Cap movie](../row1_movie/stage_2.json)

Run `python -B replay.py | cmp - receipt.json` here with Python 3.10, SnapPy 3.1.1 and Spherogram 2.4.1. The output includes the complete labeled PD, crossing signs, ordered incoming darts, rational positions, exterior ports, input file hashes and signed pure chart.

### Nine elementary moves

The sweep has two mixed II births and seven III moves. They are independently checkable as ordinary face moves from the original 37-crossing diagram. The first eight keep the pure source, and the ninth uses exactly $(14,0),(11,0),(33,1)$. Its full signed endpoint agrees on every label and slot with the rational chart. The two pairs of events at equal time occur in disjoint faces and can be ordered. Run `python -B elementary.py | cmp - elementary.json` to replay the entire word. [Faces, edge heads and times](elementary.json) · [Elementary replay](elementary.py) · [Frozen conversion](../../../../research-progress/handoffs/REQUEST_SSR_E03_SWEEP_EVENTS_20261130.md)

With the upper saddle circle present, run `python -B elementary.py --upper-circle | cmp - elementary_upper.json`. This checks the same nine elementary faces against the separate upper-circle gluing, from 43 to 47 crossings, with the four new crossing names shifted to 45–48. The two resulting labeled endpoints agree with all four physical arrows. [Upper-mark elementary receipt](elementary_upper.json) · [Upper saddle placement](../row1_upper_common/)
