# SSR-E03s lower-cap bigons 4 and 5

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `797cedb6ec4a`. The request specifies
gpt-6.2-sol at ultra effort. Actual serving model and effort are
unavailable. This is the lower four-component chart of the fixed
oriented smooth row-1 disk in the signed #75 gluing. The receipt pins
the archived source states, and the replay retains the component arrows
and the lower saddle's zero framing.
[Frozen handoff](../../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_BIGON4_20261130.md) · [Exact receipt](receipt.json) · [Executable replay](replay.py)

## Fixed move 4

The move-3 endpoint has the quadrilateral
`[(12,0),(11,0),(10,1),(0,0)]` in place of the required pure
bigon `[(10,1),(0,0)]`. The lower circle crosses the $U_0$ side at
11 and 12. Its arc inside the bigon has edge head `(11,0)`,
opposite the unsubdivided $U_1$ side with head `(0,0)`.

| Operation | Support |
| --- | --- |
| Inverse mixed RII, new labels 17 and 18 | Ordered heads `(11,0),(0,0)` in the quadrilateral, with the lower circle over $U_1$ |
| Mixed RIII | `[(0,0),(12,0),(18,1)]` |
| Mixed RIII | `[(17,0),(11,0),(10,1)]` |
| Fixed pure RII | `[(10,1),(0,0)]`, removing crossings 0 and 10 |

This witness uses three preparations within the bigon and its
permitted ring, with one inverse pair. The replay checks the inverse
pair by deletion and reproduces the exact signed move-4 endpoint
when the lower circle is forgotten. All four marked curves remain in
the full chart. [Signed pure movie](../row1_movie/stage_2.json) · [Move-3 starting chart](../row1_lower_move3/receipt.json)

## Fixed move 5

The two pure bigons are `[(8,2),(7,3)]` and `[(8,1),(7,0)]`.
Each of their four sides initially has two mixed edge heads. The
first direct RII is blocked. For the bounded search, glue projected
faces across the lower circle to recover each pure bigon and admit
the union of the two interiors and the faces sharing an edge with them.
Recompute the support after each preparation. A chart key records
labeled rotations, signs and oriented cycles, with the number of
inverse pairs used. Breadth-first search exhausted 188 admitted
keys from 457 candidates, within the ceiling of 1,500 states,
60 seconds, six mixed III/II moves and one additional inverse pair.

The best accepted preparation is the mixed RIII
`[(16,0),(7,0),(13,1)]`. It leaves four subdivisions on one
bigon and two on the other. The surviving edge heads are

| Intended pure corner | Edge heads strictly before the next corner |
| --- | --- |
| `(8,2)` | `(17,0),(18,0),(13,1)` |
| `(7,3)` | `(15,3)` |
| `(8,1)` | `(15,1)` |
| `(7,0)` | `(14,0)` |

The triangle `[(15,1),(14,1),(8,1)]` at the last two
subdivisions has cyclic height order. At its three corners the
incoming side is over the outgoing side on the clockwise face
traversal. Clearing it needs another preparation or a different
local realization. For a new support choice, the edges with
heads `(14,1),(15,1)` give a local test of an extra inverse pair
that passes the lower strand over the $U_0$ side. Any extension
must clear the two mixed subdivisions and reproduce the same
pure move-5 chart. The current packet stops with move 5 blocked.

The pure move would delete 7 and 8 and isolate slot 1. In the
best full chart the $U_1$ cycle is
`[(8,1),(17,0),(18,0),(13,1),(7,3),(14,0)]`.
It has linking $-1$ with the lower attaching circle and stays
marked even when no pure crossings remain. Its pure isolation
does not justify removing it from a diagram with that attaching
circle present.

## Cap disk comparison

The unsigned counts below use the same lobe, Jordan-side and
walled-lid constructions as E03j and E03r. Each state on the
recorded move-4 witness, and the best move-5 prefix, has explicit
disk faces and heights in the receipt.

| Disk | Count order | After move 3 | After move 4 and best move-5 preparation |
| --- | --- | --- | --- |
| $U_0$ lobe disks and twisted band | $(U_1,U_2,\gamma_\ell)$ | $(2,2,1)$ | $(2,2,1)$ |
| $U_1$ either Jordan side, with one lower passage | $(U_0,U_2,\gamma_\ell)$ | $(2,0,1)$ | $(2,0,1)$ |
| $U_1$ low walled lid | $(U_0,U_2,\gamma_\ell)$ | $(2,0,1)$ | $(2,0,1)$ |
| $U_1$ high walled lid | $(U_0,U_2,\gamma_\ell)$ | $(2,0,1)$ | $(0,0,3)$ |
| $U_1$ Jordan side clearing both other dots | $(U_0,U_2,\gamma_\ell)$ | One side gives $(0,0,3)$ | Both sides give $(0,0,3)$ |

With one lower passage, the tested $U_0$ disk still intersects both
other dots twice, and the tested $U_1$ disks intersect $U_0$ twice.
The $U_1$ disks that clear both other dots have three lower passages.
The $+3$ trefoil and zero-framed upper saddle remain absent from the
lower chart. A simultaneous cancellation test still needs their
transport across the actual lower band and a common marked diagram.
[Earlier disk construction](../row1_lower_common/README.md) · [Prior comparison](../row1_lower_move3/README.md)

Run `python -B replay.py | cmp - receipt.json` with Python 3.10.0,
SnapPy 3.1.1 and Spherogram 2.4.1.
