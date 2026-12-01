# Independent cut-ball linking check

30 November 2026, America/New_York. For Edward B. Baker III with OpenAI
Codex on `31ec30b9b93e`. Exact serving telemetry unavailable. SSR-E03cn
uses the oriented regular three-sphere of the signed #75 move-4 chart,
the smooth carried disk oriented by the printed $I_1$, and the common
ambient transport to the postband chart. [Frozen opposite-face test](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_CUT_20261130.md) ·
[Normalized signed chart](../row1_move4_face_replay/receipt.json) ·
[Exact receipt](receipt.json)

The closed negative-face loop from the material interval $2\to3$
has linking $+1$ with the closed positive-face loop from the trefoil
interval $6\to5$, in the stated orientations.

## Faces and connectors

The two $I_0$ hits are $2^-,3^+$ and the two $m$ hits are $5^-,6^+$.
The heights at the four hit edges decrease from $+1$ to $-1$. The
normal on the lobes of 2 and 5 points up, and on those of 3 and 6 it
points down. The material arc from 2 to 3 leaves through the negative
face and returns at it. The oriented trefoil arc from 6 to 5 leaves
through the positive face and returns at it. The respective open
intervals have no further intersections with the original disk.
After taking a sufficiently thin product neighborhood of the disk,
truncate each material arc at its two face intersections.
[Original heights](../row1_cap2_upper_disk/receipt.json) ·
[Construction of the lobe disk and joining strip](../../../notes/codex/SSR_E03_UPPER_SADDLE_CAP2_20261130.md)

On the negative face, follow the spoke from 3 to 4, the cap from 4
to 11 along its printed arrow, and the spoke from 11 to 2. On the
positive face, follow the spoke from 5 to 46, the cap from 46 to 3
along its printed arrow, and the spoke from 3 to 6. The paths use
distinct boundary branches at the half-twisted
join at 0. Their only shared projected collar edge away from the
join is `46.3→11.1`, which borders the positive-normal lobe.
Take the negative-face path closer to the rim along that edge.
Choose the collar widths small relative to the projected distances
of the four punctures from the rim and round the joins in the same
crossing neighborhoods.

## Signed mixed crossings

The table uses the height order of the negative-face loop. Along the
collars away from the four anchors and 0, small disjoint crossing
neighborhoods preserve the raw mixed height orders. The receipt
records each entire cyclic interval and verifies the possible mixed
visits from those words.

| Place | Two branches | Negative loop | Sign |
| --- | --- | --- | --- |
| 5 | Both material arcs | Over | $+$ |
| 17 | Both material arcs | Under | $+$ |
| 45 | Negative collar and positive material | Over | $+$ |
| 11, near the rim | Negative material and positive collar | Under | $-$ |
| 11, at the return spoke | Negative spoke and positive collar | Under | $+$ |
| 0 | Distinct branches of the twisted join | Over | $-$ |

At 11 the negative material has height $-1$ at the original crossing
and crosses the positive collar once as it exits the positive-normal
lobe. The negative spoke runs inward across the same collar and has
the opposite direction, giving the second crossing there. Both
negative-loop branches are below the positive connector. At 46
the positive material ends at the midpoint puncture, and its spoke
stops short of the narrower negative collar. At the other two anchors,
the second loop has no branch in the relevant crossing ball. At 0
the negative collar follows the over branch near `0.1` and the
positive collar the under branch near `0.0`. These projected rim
branches intersect transversely, with a strict height gap in the
embedded half-twisted strip. Taking sufficiently thin collars and
small face offsets preserves this crossing and its negative sign.
The full signed sum is $+2$.

## Scope of the obstruction

Changing a connector on either face adds a closed chain in that
face which bounds there. The entire opposite loop misses that face,
so the change has zero linking with it. A clean bigon whose interior
misses the carried disk and the trefoil approaches its disk edge
from the negative side fixed at the two endpoints. Truncate it in a
sufficiently small collar of that edge to obtain a spanning disk
missing the positive loop. Its linking would be zero. The calculation excludes
such a bigon for the fixed old material interval from 2 to 3. The
common ambient transport moves the disk, trefoil and arcs together
and the lower band leaves this old interval on $U_1$. The result
concerns that interval with the disk and opposing arc fixed.
[Geometric transport and lower strip](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md) ·
[Marked postband endpoint](../row1_lower_strip/receipt.json)

From this directory run `python3 -B replay.py | cmp - receipt.json`.
The checker pins its source charts and reconstructs the two signed
material intervals, cap routes and mixed words. The geometric
choices for the face offsets and anchor corrections are given above.
