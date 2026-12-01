# Raw face replay of saved move 15

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance for fixed execution task SSR-E03bi. The dispatch
specified gpt-6.2-sol/ultra. Exact serving telemetry was unavailable. The
request was frozen on `0e13b02f16fa`. The input is the 73-crossing B chart
on the oriented regular three-sphere of the smooth K13n3162 row-1 disk and
signed #75 gluing. The ordered oriented components are
\((I_0,I_1,m,\gamma_u)\).
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE15_20261130.md) ·
[Signed #75 case](../../../../examples/K13n3162/friend_75/README.md) ·
[Raw input](../row1_move14_faces/word.json) ·
[Signed input](../row1_move14_check/receipt.json) ·
[Material input](../row1_move14_marks/receipt.json)

## Literal forward and inverse

The full diagram contains the actual three-sided face `6.2 33.2 11.3` in
both slot conventions. Its corner signs are \((+,+,-)\). The exterior
germs determine the first and last subedges of each branch, and the central
subedges are paired with their outgoing central subedges. The table lists
all nine correspondences, following the printed component arrows from
left to right. Each directed parameter is carried by \(t\mapsto t\).
Reading an edge from its mate uses \(1-t\), and the inverse exchanges the
columns. [All correspondence and germ records](word.json)

| Branch and subedge | Before | After |
| --- | --- | --- |
| \(I_0\), first | `7.1→6.0` | `7.1→11.0` |
| \(I_0\), central | `6.2→11.0` | `11.2→6.0` |
| \(I_0\), last | `11.2→18.0` | `6.2→18.0` |
| \(I_0\), first | `15.2→33.0` | `15.2→6.3` |
| \(I_0\), central | `33.2→6.3` | `6.1→33.0` |
| \(I_0\), last | `6.1→9.3` | `33.2→9.3` |
| \(I_1\), first | `46.3→11.1` | `46.3→33.3` |
| \(I_1\), central | `11.3→33.3` | `33.1→11.1` |
| \(I_1\), last | `33.1→47.3` | `11.3→47.3` |

The inverse face is `6.0 33.0 11.1` in both conventions. Applying the
literal inverse recovers the initial arrow and twin maps on all 292 joint darts.
The two full chart levels each have 73 crossings, 75 faces and four ordered
component arrows. Erasing \(m,\gamma_u\) agrees on all 48 pure darts and
both ordered component arrows with stage 1 indices 13 and 14, respectively.
Self-writhes are \((2,0,3,0)\). The nonzero pairwise linking entries are
\(\operatorname{lk}(I_0,m)=1\), \(\operatorname{lk}(I_0,\gamma_u)=1\) and
\(\operatorname{lk}(I_1,\gamma_u)=-1\).
[Full chart levels](word.json) · [Saved stage 1](../row1_movie/stage_1.json)

The first central subedge carries the coincident port and puncture
\(R_-=2^-\) at \(1/2\). The second carries \(4^+\) at \(1/3\) and the
distinct \(L_+\) at \(1/2\), as measured in the table's direction. All
21 named rows retain their cyclic orders and both coincidences. Foot 1
retains \(1/2\) in \([5/12,7/12]\) on `27.1→19.0`. Foot 2 retains
\(4/9\) in \([7/18,1/2]\) on `36.2→4.3`, with endpoint \(L_-\) at
\(1/2\). Their pure centers and intervals are \(1/2\) and \([5/12,7/12]\).
The disk's transverse counts on \((I_0,m,\gamma_u)\) are \((4,2,1)\)
and its signed sums are \((0,0,-1)\). On unsurgered \(I_0\) the two
successive open arcs between feet carry \((2^-,3^+)\) and \((4^+,1^-)\).
[Marked levels and rational interval records](word.json)

The reference lineage retains both bands, the 17 saved moves, the signed
endpoint map, the caps in order \(U_1,U_2,U_0\), the right trefoil at
\(+3\) and both zero-framed saddles. The A chart and its own material are
recorded in their move-9 archives. A common geometric placement of the two
framed strip sides and the lower attaching circle relative to the disk is
still required before the proposed cancellation can be tested.
[Dunfield–Gong, §2.2](https://arxiv.org/pdf/2512.21825v1#page=16) ·
[Nash–Stipsicz, §2 and Figure 2](https://arxiv.org/pdf/1103.5571#page=3) ·
[Lower closure](../row1_movie/stage_2.json) · [A chart](../row1_move9_corner_search/arm_a.json) ·
[A material](../row1_move9_corner_marks/arm_a.json)

## Move-16 support inspection

Saved `10.3 2.2 4.1` maps to `13.3 6.2 4.1` in both joint
conventions. The pure sides have \((9,6,6)\) joint subedges. The
projection disk has ten interior faces, and its immediate exterior
collar has 18 faces. The rim and interior are clear of named points and
closed attaching intervals. The collar contains \(H_+,L_-,L_+,R_-=2^-,
T_-,4^+,6^+\) and foot 2, including its full interval. Foot 1 and its
interval lie outside that collar. [Static support record](word.json)

The sole eligible existing nonbirth move in those faces is the interior
mixed III at `6.2 15.2 18.3`, with signs \((+,+,-)\). Its central edges
`6.2→18.0`, `15.2→6.3` and `18.3→15.3` have heights bottom, middle
and top, on \(I_0,I_0,m\), respectively. The exterior incident edges
`11.2→6.0` and `6.1→33.0` carry the four names moved in the current
packet. This candidate therefore needs its own marked lift. The interior
bigon `43.3 72.1` and the exterior collar bigons `17.1 56.1`,
`20.2 60.0` and `51.0 70.0` all have same-sign crossings and equal
corner parities, so none supports a type-II deletion. Move 16 and the
mixed candidate were inspected only. [Face and height tests](word.json)

## Reproduction

Python 3.10.0 on Darwin arm64. The script uses the archived integer
rotation-system routines and exact rational point coordinates.

```sh
python3 -B replay.py | cmp - word.json
```
