# Marked move 4 by a height-dependent isotopy

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. SSR-E03q was performed by the selected lead on checkout `797cedb6ec4a`; precise serving telemetry was unavailable. This chart applies to one regular level of the specified oriented smooth row-1 disk on signed #75. [Frozen packet](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE4_20261130.md) · [Full endpoint and input hashes](receipt.json) · [Independent check](../row1_move4_check/)

## Seven strands in the move disk

Start at `move3.endpoint` in the [upper-circle receipt](../row1_upper_common/receipt.json). The three sides of the move disk have 3, 3 and 5 subedges. They enclose six faces and one trefoil self-crossing, 21. The disk, enlarged by a collar, meets seven strands in fourteen boundary points. Three strands belong to $I_0$ and four to the trefoil $m$. The other seed component $I_1$ and the upper saddle circle $\gamma_u$ lie outside the disk. Use the rectangle $[-16,16]\times[-8,8]$ with positive counterclockwise slots. Each graph is cut at the rectangle boundary. The following orders follow increasing $x$; the receipt records the physical arrows independently.

| Strand | Initial projection | Height | Initial crossings |
| --- | --- | --- | --- |
| $L$ | $y=x$ | $-2$ | 36,23,15,14 |
| $R$ | $y=-x$ | $2$ | 14,18,5,17,8,29 |
| $H$ | $y=-6$ | $0$ | 36,37,28,29 |
| $P$ | $y=-1$ | $3$ | 15,18 |
| $Q$ | $y=-4$ | $\min(3,\max(-3,4(x-3)))$ | 23,21,17 |
| $T$ | $y=\min(x-6,-11/4)$, beginning at $(-2,-8)$ | $-1$ | 37,21,5 |
| $V$ | $y=\min(x-10,-19/4)$, beginning at $(2,-8)$ | $1$ | 28,8 |

Crossing 14 is the intersection of $L$ and $R$. The moving strand $H$ lies above $L$ and $T$ and below $R$ and $V$. The spectator $Q$ passes below $L$ at 23 and above $R$ at 17. It crosses the moving height. The source verification identifies every internal signed dart and all fourteen exterior mates, including the correct cyclic order of the ports in the enlarged disk. [Independent face walk](../row1_move4_check/)

## The ambient map

Set $g(x)=\min(8,\max(0,\tfrac45(14-|x|)))$ and $w(z)=\max(0,1-2|z|)$. Take $b(y)=1$ on $[-6,-4]$, zero at $-8,8$, and affine on the two remaining intervals. For $0\leq t\leq1$ put
$$
F_t(x,y,z)=(x,\ y+t\,g(x)w(z)b(y),\ z).
$$
In each fixed $(x,z)$ slice the map of the $y$ interval fixes both ends. Its slope is at least $1-8/12=1/3$ on every linear piece. This supplies an ambient isotopy relative to the box boundary. The product can be smoothed within the local collar, retaining a positive derivative and the transverse endpoint crossings. The projected strand $H$ moves to $y=-6+tg(x)$; its slopes have magnitude at most $4/5$. It meets $L$ and $R$ once each throughout, and at $t=3/4$ passes through their projected intersection, above $L$ and below $R$. After forgetting $m$ and $\gamma_u$, this is the one saved pure III on $(36,1),(14,0),(29,1)$. Part of $Q$ is carried along. At $t=1$ its graph rises from $(23/8,-4)$ to $(3,4)$ and returns to $(25/8,-4)$. The same map transports a sufficiently thin framed ribbon on $m$ and fixes the upper saddle circle. The resulting coefficients remain $+3$ and 0.

The full endpoint has 61 crossings, fourteen more than the source. Resolving its rational intersections and reattaching the exterior gives a unique signed 16-crossing pure chart with component images $(0,+1),(1,+1)$. The full projection has a nongeneric overlap at an intermediate time. The receipt certifies a continuous ambient lift and its signed endpoints. The separate [12-move certificate](../row1_move4_faces/) gives an elementary lift to a different 53-crossing endpoint. Run `python -B replay.py | cmp - receipt.json` with Python 3.10, SnapPy 3.1.1 and Spherogram 2.4.1. [Replay](replay.py)
