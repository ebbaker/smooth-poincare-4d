# SSR-E03af · independent signed replay of interstage move 7

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on checkout `01ac1ed919b0`. The request specifies
`gpt-6.2-sol`/ultra for the bounded check. Exact serving telemetry was
unavailable. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE7_20261130.md) · [Replay receipt](receipt.json)

The Spherogram replay starts from the normalized oriented 54-crossing
move-6 chart. It reconstructs all four interior faces and nine exterior
faces meeting its three sides, whose lengths are `(2,4,3)`. The first
three moves take place on mixed triangles in the current interior; each
includes a trefoil strand. They reduce the side lengths through `(1,3,3)`,
`(1,2,2)` and `(1,1,1)`. The fourth move is the literal pure triangle
at raw darts `(35,3),(29,2),(4,3)`. There are no births or deletions.
[Move-six chart](../row1_curl6/receipt.json) · [Producing word](../row1_move7_faces/word.json) · [Spherogram move source](https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/simplify.py)

At each of the five levels the replay checks 216 labeled dart incidences,
all crossing signs, and the signed cycles in component order
$I_0,I_1,m,\gamma_u$ against both producing chart conventions. Each level
has 54 crossings and 56 faces. The fixed identification of all 60 pure
darts preserves both arrows. It gives the saved move-6 projection through
the first three moves and the saved move-7 projection at the endpoint.
The signed linking matrix and self writhes `[2,-1,3,0]` agree at all
levels. The regular moves carry the attaching coefficients $+3,0$ on
$m,\gamma_u$. [Saved stage-1 charts](../row1_movie/stage_1.json) · [Replay receipt](receipt.json)

## Next support

The saved move 8 has pure corners `(3,3),(15,2),(10,3)`. Its side lengths
in the full chart are `(3,1,1)`. Each row below gives a directed subedge.

| Raw dart to mate | Normalized dart to mate |
| --- | --- |
| `(29,3) → (8,1)` | `(29,3) → (8,1)` |
| `(8,3) → (50,1)` | `(8,3) → (50,3)` |
| `(50,3) → (13,0)` | `(50,1) → (13,0)` |
| `(35,2) → (29,0)` | `(35,2) → (29,0)` |
| `(13,3) → (35,3)` | `(13,3) → (35,3)` |

The raw interior faces are
`[(8,0),(29,3),(35,2),(13,3),(50,3)]` and `[(8,3),(50,0)]`.
The second subedge on the first side carries disk puncture 3 at its
midpoint. The other edge of the bigon, raw `(50,0) → (8,0)` and
normalized `(50,2) → (8,0)`, carries puncture 6 at its midpoint. Both
intersections have sign $+1$ in the inherited disk orientation.
[Next support and marked edges](receipt.json)

The material cross-check identifies each III strand through its fixed
exterior attachment, and follows the other end of that strand when
both ends of a supporting edge lie at triangle labels. The only changed
named edge at any level carries $R_+$. The inherited coincidences
$R_-$ with disk puncture 2 and $P_-$ with disk puncture 5 persist. Both
feet match the saved move-7 pure edges at parameter $1/2$. The printed
$I_0$ interval orders are `disk-2, disk-3` and `disk-4, disk-1`, with
signs $(-,+)$ and $(+,-)$ at all levels. These calculations cover this
marked regular-isotopy word and its next support. A supported Kirby
cancellation remains open. [Disk punctures](../row1_cap2_upper_disk/transport/receipt.json) · [Lower foot intervals](../row1_cap2_upper_disk/intervals/receipt.json) · [Pure foot trajectory](../row1_move5_feet/receipt.json)

Run `python -B replay.py | cmp - receipt.json` here with Python 3.10,
Spherogram 2.4.1 and SnapPy 3.1.1.
[Replay source](replay.py)
