# SSR-E03r lower cap move 3

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `797cedb6ec4a`. The bounded handoff
requested gpt-6.2-sol at ultra effort. Actual serving model and effort
are unavailable. The receipt pins each input and keeps the oriented
smooth row-1 disk of the signed #75 gluing, the original cap slots and
the lower saddle's zero framing. [Frozen handoff](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE4_20261130.md) · [Executable replay](replay.py) · [Exact receipt](receipt.json)

## Marked move sequence

Start from the four-component repaired state after fixed lower move 2.
The intended pure face is `[(8,1),(1,0),(10,1)]`. Glue across lower
saddle edges to recover its interior. The allowed exterior ring
consists of the faces sharing edges with the interior. These supports
are recomputed after each proposed move.

| Mixed RIII face | Support | Interior edge heads on the three pure sides afterward |
| --- | --- | --- |
| `[(16,1),(11,0),(1,3)]` | Exterior ring | `(15,1)`; `(11,3)`; `(13,1),(14,0)` |
| `[(13,1),(11,0),(10,1)]` | Interior | `(15,1)`; none; `(14,0)` |
| `[(14,3),(10,2),(11,3)]` | Exterior ring | `(15,1)`; `(11,3)`; none |
| `[(15,2),(1,0),(11,3)]` | Interior | None on all three sides |

The literal pure RIII now replays. The receipt verifies the signed
crossing rotations and cap arrows after each preparation and the
exact pure stage-2 move-3 endpoint after forgetting the lower circle.
All four marked components and the zero framing survive. The search
included an unprepared start to allow the opposite order, admitted
179 of 182 candidates, and expanded 5. The witness uses four mixed
moves and no inverse pair, within bounds of 14 moves, 6,000 admitted
states, 100 seconds and two inverse pairs.
[Repaired start](../row1_lower_common/receipt.json) · [Pure cap movie](../row1_movie/stage_2.json)

Fixed move 4 requires the bigon `[(10,1),(0,0)]`. The actual face is
`[(12,0),(11,0),(10,1),(0,0)]`. The side on $U_0$ is crossed at
11 and 12 by the lower saddle circle. The side on $U_1$ is
unsubdivided. Fixed move 5 depends on clearing move 4. The proposed
next local repair starts with an inverse II in this quadrilateral,
using the ordered edge heads `(11,0),(0,0)` to pass the lower circle
over $U_1$. Two mixed III moves around the pure corners are the next
test for that proposal. This proposal was outside the move-3 packet.

## Cap disks

The table compares the same height constructions on the archived
repaired chart and the marked move-3 endpoint. The counts are
unsigned. The receipt gives face groups, individual puncture edges and
their height samples, and all count vectors realized by the
enumerated affine profiles at each level.

| Disk | Count order | Repaired move 2 | After marked move 3 |
| --- | --- | --- | --- |
| $U_0$ lobe pair and local twisted band at crossing 1 | $(U_1,U_2,\gamma_\ell)$ | $(2,2,1)$ | $(2,2,1)$ |
| $U_1$ Jordan projection, either side, with one lower-circle passage | $(U_0,U_2,\gamma_\ell)$ | $(2,0,1)$ | $(2,0,1)$ |
| $U_1$ high or low walled lid | $(U_0,U_2,\gamma_\ell)$ | $(2,0,1)$ | $(2,0,1)$ |
| $U_1$ Jordan side clearing both other dots | $(U_0,U_2,\gamma_\ell)$ | $(0,0,3)$ | $(0,0,3)$ |

For the exterior disk of $U_0$, smooth the two opposite lobe corners
`(1,0),(1,2)`, leave the lobe interiors at height zero and join them
by the twisted band in a small crossing neighborhood. For $U_1$, the
Jordan boundary splits the projection sphere into the two disk sides.
The level-disk algorithm assigns the same under/over sign pairs as in
E03j, interpolates along the recorded edges and counts the transverse
height-zero passages. The lid comparison instead uses each crossing
with another strand above or below the Jordan boundary.
[Height constructions and conventions](../row1_lower_common/README.md)

Both the $+3$ trefoil $m$ and the zero-framed upper saddle circle
$\gamma_u$ are absent from the lower diagram. They are the marked
slots 2 and 3 of the 47-crossing upper chart after upper move 3.
Their remaining transport and lift over the actual lower band, with
separate framings and compatible arrows, are required for
their intersections with either cap disk and a before/after cancellation
test with all handles present. [Upper marked level](../row1_upper_common/receipt.json)

Run `python -B replay.py | cmp - receipt.json` with Python 3.10.0,
SnapPy 3.1.1 and Spherogram 2.4.1.
