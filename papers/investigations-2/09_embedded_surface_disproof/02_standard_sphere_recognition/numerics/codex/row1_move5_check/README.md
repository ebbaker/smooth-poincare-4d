# SSR-E03x · independent signed replay of interstage move 5

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex. The frozen request uses checkout `024650ca71a7` and requests a
`gpt-6.2-sol`/ultra helper. The workspace reported `c74de3a1b7e4` during
replay, with the frozen chart inputs intact. Exact serving telemetry was
unavailable. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE5_20261130.md) · [Receipt](receipt.json)

The Spherogram replay recovered the 53-crossing source on all labeled
darts. The last dart on the second side is raw `(50,1)` and normalized
`(50,3)`. Labels 49, 50, 53 and 54 require the two-slot rotation in the
source. The inserted labels 55 and 56 require it at the endpoint.
[Normalized source](../row1_move4_face_replay/receipt.json)

Four mixed III moves and one mixed II birth free the triangle on
`(13,1),(14,0),(4,3)` for its pure III. At each step the supporting face
belonged to the current disk or touched one of its side subedges. The
birth and the following III used neighboring exterior faces. The birth's
first selected arc passes over the second and the new signs cancel. The 55-crossing endpoint agrees
with the proposed endpoint on all labeled adjacencies, crossing signs and
ordered oriented cycles. Its 16 retained seed crossings agree with the
saved move-5 chart with zero rotations and both arrows preserved. The
four components retain their signed linking matrix and self writhes.
The regular moves carry the attaching framings of $m,\gamma_u$ at
$+3,0$. [Word and endpoint](../row1_move5_faces/receipt.json) · [Pure movie](../row1_movie/stage_1.json)

## Twelve inherited ports

Each old mark starts at parameter $1/2$ on its directed edge, measured
from its named dart to its mate. At a III the six boundary stubs follow
the disk boundary identification, and each middle interval follows its
material strand as the two crossing visits exchange order. The
parameter is unchanged on each identified subedge. At a birth use the
direction from the selected face dart to its mate and choose the
insertion interval beyond the cutoff halfway between the last marked
parameter and 1. The retained subedge runs linearly from the selected
dart to the cutoff. A deletion merges the three subedges of each strand
in equal thirds. The replay checks all twelve coordinates for distinct
interior points, dart mates and signed component at every step. Positive
component indices denote incoming darts. `series` records the full
sequence.

Only $L_-$ and $R_+$ change edge names. The final raw mark $L_-$ has
dart `(23,1)`, mate `(51,0)` and parameter $1/2$. The final raw mark
$R_+$ has dart `(4,3)`, mate `(55,1)` and parameter $2/3$. At the
third move the birth cutoff on its old edge was $3/4$, measured from
`(14,3)` to `(29,3)`.

## Next pure support

Stage-1 move 6 deletes the positive curl at pure crossing 5. The pure
monogon joins `(5,0)` to `(5,1)`, corresponding to joint crossing 14.
Its boundary has three subedges in the full chart.

| Raw dart and mate | Normalized dart and mate |
| --- | --- |
| `(14,0)` and `(50,3)` | `(14,0)` and `(50,1)` |
| `(50,1)` and `(8,3)` | `(50,3)` and `(8,3)` |
| `(8,1)` and `(14,1)` | `(8,1)` and `(14,1)` |

The two continuation edges run from `(14,2)` to `(13,0)` and from
`(14,3)` to `(4,1)` in either chart. The normalized interior faces
are the triangle `[(8,1),(50,0),(14,0)]` and the bigon
`[(8,2),(50,3)]`. The [receipt](receipt.json) gives the signed darts
and the exterior faces sharing one of the loop's subedges.

With Python 3.10 and Spherogram 2.4.1, run
`python -B replay.py | cmp - receipt.json` from this directory.
[Replay](replay.py)
