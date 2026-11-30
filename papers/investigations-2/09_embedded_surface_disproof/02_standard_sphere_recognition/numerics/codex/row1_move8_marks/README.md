# SSR-E03aj · Exact marked transport through pure move 8

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance on checkout `01ac1ed919b0`. Bounded E
dispatch `gpt-6.2-sol/ultra`. Exact serving telemetry was unavailable.
The inputs are SHA-256-pinned in the receipt. The replay concerns the
smooth oriented regular three-sphere between the saddles of the signed
#75 row-1 disk movie, with ordered link $(I_0,I_1,m,\gamma_u)$.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE8_20261130.md)
· [Exact receipt](receipt.json)

## Bigon and triangle

On each strand the II deletion sends its three successive directed
subedges to equal thirds of the joined edge. The two central marks
each have old fraction $1/2$, hence new fraction $1/3+(1/3)(1/2)=1/2$.
On each strand the III matches the exterior edges by boundary germ
and the central subedges by directed fraction. The same maps apply
to all mark names. The reverse map identifies each marked point
strictly inside its image subinterval and recovers the original
directed fraction exactly.

| Mark | After move 7, raw | After the II, raw | After move 8, raw | Directed fraction |
| --- | --- | --- | --- | --- |
| Puncture $3^+$ on $I_0$ | $(8,3)\to(50,1)$ | $(29,3)\to(13,0)$ | $(13,2)\to(29,1)$ | $1/2$ |
| Puncture $6^+$ on $m$ | $(50,0)\to(8,0)$ | $(20,1)\to(37,0)$ | $(20,1)\to(37,0)$ | $1/2$ |
| $R_+$ | $(29,1)\to(4,1)$ | $(29,1)\to(4,1)$ | $(13,0)\to(4,1)$ | $2/3$ |

Initially the normalized slots at crossing 50 are two steps from
their raw values. After the II the affected mark rows in the table
have the same labels and slots in both conventions. Each of the
three levels matches production on the mates and signed arrows of
all 216, 208 and 208 darts, respectively, in each convention. The
replay also checks all 60 pure darts and both arrows against pure
level 7 before and after the deletion, and pure level 8 after the
triangle. It reuses the earlier raw move engine and move-7 material
reporting functions. The II interval walk and inverse are checked
in both slot conventions. [Production word](../row1_move8_faces/word.json)
· [Replay](replay.py) · [Move-7 marked input](../row1_move7_marks/receipt.json)

## All marks and the lower feet

All twelve ports, seven signed disk punctures and two lower-band feet
round-trip exactly. They occupy 19 points. The coincidences are
$R_-$ with puncture $2$ and $P_-$ with puncture $5$. Each component's
oriented cyclic order of marked sites persists. The disk bounded by
$I_1$ travels by ambient isotopy and meets $(I_0,m,\gamma_u)$ in
$(4,2,1)$ points with signed sums $(0,0,-1)$. In the printed $I_0$
direction the first-to-second open interval contains $(2^-,3^+)$
and the second-to-first interval contains $(4^+,1^-)$, each of sum zero.

The feet are at $1/2$ from $(27,1)$ to $(19,0)$ and $1/3$ from
$(23,1)$ to $(51,0)$ in both joint conventions. The first pure edge
remains $(0,1)\to(12,0)$. The second pure edge moves from
$(10,2)\to(16,0)$ to $(3,3)\to(16,0)$ when the first subedge of
its joint path changes from $(13,2)\to(23,3)$ to $(29,3)\to(23,3)$.
The ordered subedge lengths $(1/3,1/2,1/6)$ and the mark on the
middle subedge place the foot at the midpoint of that pure edge.
Both pure edge directions agree with the printed $I_0$ and reverse
the disk-induced orientation. Both pure foot paths are free of
punctures. At inverse pure III 13 the second foot uses the inherited
central matching, from $(16,2)\to(4,3)$ at level 13 to
$(4,1)\to(16,0)$ at level 12. [Saved pure foot trajectory](../row1_move5_feet/receipt.json)

## Retained movie data

The receipt verifies both bands `23160407_2_1` and `0a05_0_1`,
the complete 17-move interstage movie and signed endpoint map,
coefficients $+3,0$ on $m,\gamma_u$, and cap closure order
$U_1,U_2,U_0$. The ordered intervals above are on unsurgered $I_0$.
A simultaneous placement of the framed lower strip, its sides and
its saddle circle relative to the disk remains open. A diagrammatic
band specifies its dual-graph path, over/under information and
half-twists in addition to its feet. [Stage 1](../row1_movie/stage_1.json)
· [Stage 2](../row1_movie/stage_2.json)
· [Dunfield–Gong, §2.2 and Fig. 7](https://arxiv.org/pdf/2512.21825v1#page=16)

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
The replay uses the Python standard library.
