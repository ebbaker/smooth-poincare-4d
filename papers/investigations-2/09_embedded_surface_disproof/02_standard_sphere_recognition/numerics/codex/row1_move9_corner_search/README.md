# SSR-E03ap · two preparations for saved move 9

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on input revision `801ea1905e83`. Requested execution was
`gpt-6.2-sol`/ultra. Exact serving model and effort were unavailable.
Both breadth-first searches start at the checked 56-crossing level on
the smooth oriented regular three-sphere of the signed #75 row-1 disk
and gluing. The components are $I_0,I_1,m,\gamma_u$ in that order. The
right trefoil $m$ and the upper saddle $\gamma_u$ carry coefficients
$+3$ and $0$. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_CORNER_TEST_20261130.md) ·
[Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md) ·
[Restart level](../row1_move9_faces/word.json)

The restart keeps puncture $1^-$ at $2/3$ from `40.2` to `39.3`
and puncture $6^+$ halfway from raw `37.2` to `59.2` (normalized mate
`59.0`). Each certificate carries the original movie reference with
both bands, the 17 interstage moves, the signed endpoint map, the
inverse III 13 convention and cap closures $U_1,U_2,U_0$.
The lower framed strip, attaching intervals and saddle circle
$\gamma_\ell$ remain referenced to their saved chart. The two
unsurgered intervals meet the disk in order $(2^-,3^+)$ and
$(4^+,1^-)$. A common geometric placement of the strip and disk
and any cancellation require separate evidence.
[Restart marks and foot coordinates](../row1_move9_marks/receipt.json) ·
[Lower strip and saddle reference](../row1_lower_common/README.md)

## Arm A and its prescribed control

The selected route takes four moves. Its interior birth puts the
`0.1` branch of $I_1$ over `40.3` of $\gamma_u$ on pentagon
`0.1 25.0 39.1 40.3 35.2`. The two corner moves both use 35,
with $\gamma_u$ below $I_1$ at each. At the first event $\gamma_u$
is above $I_0$. At the second it is below $I_0$.

| Step | Move and raw support | Side lengths | Signed pairs on sides 1, 2, 3 |
| --- | --- | --- | --- |
| 0 | Restart | $(1,3,1)$ | $(0,0), (1,1), (0,0)$ |
| 1 | II birth with `0.1` over `40.3` | $(1,3,3)$ | $(0,0), (1,1), (0,0)$ |
| 2 | Mixed III `40.3 35.2 62.1` | $(1,2,2)$ | $(0,0), (1,0), (1,0)$ |
| 3 | Mixed III `39.2 35.2 61.3` | $(1,1,1)$ | $(0,0), (0,0), (0,0)$ |
| 4 | Pure III `25.0 35.2 0.1` | | |

Each column pair counts signed crossings with $\gamma_u$ in order
$\gamma_u$ under, $\gamma_u$ over. The prescribed control puts upper
arc `40.3` over `25.0` on the same pentagon and changes the side
lengths to $(3,3,1)$, with the same signed pairs as the restart.
Both births create $61^+,62^-$. The two support edges of each birth
have no marks, so their ordered insertion fractions are $1/2,3/4$.
[Selected word](arm_a.json) · [Prescribed control](control_a.json)

## Arm B

The selected route takes five moves. It begins at the prescribed
exterior III. Its birth puts `0.1` over `40.3` on the interior
quadrilateral `0.1 44.1 40.3 35.2`, adding $61^+,62^-$. Both
support edges have no marks and have ordered insertion fractions
$1/2,3/4$. The corner order is 25, 0, 35. The upper circle is
below both incident branches at 25 and 0. At 35 it is above $I_0$
and below $I_1$.

| Step | Move and raw support | Side lengths | Signed pairs on sides 1, 2, 3 |
| --- | --- | --- | --- |
| 0 | Restart | $(1,3,1)$ | $(0,0), (1,1), (0,0)$ |
| 1 | Mixed III `44.1 39.0 25.1` | $(2,2,1)$ | $(-1,0), (0,1), (0,0)$ |
| 2 | II birth with `0.1` over `40.3` | $(2,2,3)$ | $(-1,0), (0,1), (0,0)$ |
| 3 | Mixed III `44.1 61.0 0.1` | $(1,2,2)$ | $(0,0), (0,1), (-1,0)$ |
| 4 | Mixed III `40.3 35.2 62.1` | $(1,1,1)$ | $(0,0), (0,0), (0,0)$ |
| 5 | Pure III `25.0 35.2 0.1` | | |

[Selected word](arm_b.json)

## Search coverage

Every expansion rebuilds both sets of permitted faces. It considers
all eligible ordered pairs of distinct physical edges wherever a
birth is allowed. The search key preserves signed arrows, the
labeled pure diagram, whether a birth has occurred, the ordered
corner events with heights and the set of middle-side columns that
have ever fallen below their restart values. The restart does not
consume an admitted state. A candidate from either search cleared
all three sides and matched the literal saved pure III on all 60
directed pure darts and both pure component arrows.

| Arm | Admitted by preparatory depth | Tested by preparatory depth | Admitted and untested at stop |
| --- | --- | --- | --- |
| A | $24,5,4$ | $24,5,1$ | Three at depth 3 |
| B | $1,26,29,45$ | $1,26,29,1$ | Forty-four at depth 4 |

The queue tested every admitted state at depths shorter than each
witness's preparation. Thus four moves for A and five for B are
minimal within the frozen classes. The searches stop at the first
witness. Neither reaches the cap of 12,000 admitted states or 90
seconds, and no state reaches the depth limit of nine preparatory
moves plus the final pure III. The words certify these particular
local moves relative to the prescribed pure projection.
[Search limits and counters](search_receipt.json)

## The two endpoints

Both terminal charts have 58 crossings and 60 faces, with the same
signed pure move-9 endpoint. Their full signed charts differ. For
example, the fixed normalized dart `0.1` has mate `61.1` in A
and `62.3` in B. The respective mates lie at positive and negative
crossings. A signed slot isomorphism preserving the ordered oriented
components must identify their unique $I_1$ self-crossing, labeled 0
in both charts, and its normalized dart `0.1`. It also preserves the
signs of adjacent crossings, so the two charts admit no such isomorphism
even with relabeling allowed.

Saved move 10 is the pure III `4.0 10.0 7.1` in stage 1. Its
corners are `4.0 13.0 0.1` in both full chart conventions.
Its side lengths are $(4,1,6)$ for A and $(3,1,5)$ for B.
Each terminal level records the raw and normalized sides and faces
of this support. Both replays stop at move 9.
[A certificate](arm_a.json) · [B certificate](arm_b.json) ·
[Saved pure movie](../row1_movie/stage_1.json)

Run the chart replays from this directory with Python 3.10.

```sh
python3 -B search.py --replay arm_a.json | cmp - arm_a.json
python3 -B search.py --replay arm_b.json | cmp - arm_b.json
python3 -B search.py --replay control_a.json | cmp - control_a.json
```

Running `python3 -B search.py --search .` also rebuilds the bounded
search receipt, whose wall times vary by run.
