# SSR-E03aq · independent replay of both corner routes

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on frozen input `801ea1905e83`. The bounded request
specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable.
The calculation concerns the ordered, oriented link
$I_0,I_1,m,\gamma_u$ in the smooth regular three-sphere of the signed
#75 row-1 disk and gluing. The Spherogram replay shares the normalized
restart, frozen mark positions, saved pure movie and move definitions
with the producing replay. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_CORNER_TEST_20261130.md)
· [Signed restart](../row1_move9_check/receipt.json)
· [Material restart](../row1_move9_marks/receipt.json)

## Specified first controls

| Control | Crossings | Side subedges | Signed side columns (pure over, pure under) |
| --- | ---: | --- | --- |
| Restart | 56 | $(1,3,1)$ | $(0,0),(1,1),(0,0)$ |
| Upper arc `40.3` over `25.0` on the interior pentagon | 58 | $(3,3,1)$ | $(0,0),(1,1),(0,0)$ |
| Exterior III on `25.1 44.1 39.0` | 56 | $(2,2,1)$ | $(-1,0),(0,1),(0,0)$ |

The first controls were reconstructed before opening the producing corner
certificates. In the pentagon birth, $61^+$ and $62^-$ appear on
side 1. Both source edges have no marks, giving cutpoints $1/2$
and $3/4$ from their ordered darts. Puncture $1^-$ stays at
$2/3$ from `40.2` to `39.3`. After the exterior III, it has the
same parameter from `40.2` to `25.1`. In both controls puncture
$6^+$ stays at the midpoint from `37.2` to `59.2` raw, with normalized
mate `59.0`. The exterior III has the upper circle below both pure
branches at 25. [Independent first-control receipt](controls.json)

## Selected words and exact endpoint comparison

The actual arm A begins with a different birth on the pentagon,
`0.1` over `40.3`, creating $61^+$ and $62^-$. This gives
$(1,3,3)$ subedges. Its two corner moves at 35 reduce the middle
side under column and then the over column. The upper circle passes
below the incident $I_1$ branch at both moves. Arm B uses the
specified III at 25, the birth from `0.1` over `40.3`, and
the corner moves at 0 and 35. The two arms expose the pure face
`25.0 35.2 0.1` after three and four preparatory moves. After the
literal pure III both have 58 crossings and 60 faces. Both normalized
and raw charts match their respective producing certificates at every
level, including the full crossing labels, adjacencies, signs, component
arrows, local strand paths and pure projections. The saved pure move-9
chart matches on all 60 pure darts with both arrows preserved.
[Arm A certificate](../row1_move9_corner_search/arm_a.json)
· [Arm B certificate](../row1_move9_corner_search/arm_b.json)
· [Independent replay](receipt.json)

The endpoints share the labeled pure chart, signed invariants and
directions. Each endpoint has 13 physical edges absent from the other
in the full labeled charts. The receipt lists every differing edge in
both slot conventions. Twenty of the 21 marked rows agree. Puncture
$1^-$ is at $2/3$ from `39.1` to `25.1` in arm A and from `25.3`
to `35.0` in arm B, with the same slots in both conventions. The
ordered unsurgered intervals remain $(2^-,3^+)$ and $(4^+,1^-)$,
and the carried foot paths and both pure midpoints agree at every level.
The right trefoil and upper saddle coefficients are $+3$ and 0.
All 21 directed marks, cyclic orders and open intervals agree with
the material reader at each level of both controls and both words.
The saved stages, bands and cap data were frozen inputs. The next
saved face has subedge counts $(4,1,6)$ in arm A and $(3,1,5)$
in arm B. The replay inspects that support and stops after move 9.
[Endpoint comparison and foot paths](receipt.json)
· [Comparison with the material reader](marked_agreement.json)

## Height sums and shortest lengths

Signed dart entries show that the boundary traverses its sides with
multipliers $(-1,+1,-1)$ relative to the component arrows. The sum of
signs at which the upper circle is above the sides, weighted by
these multipliers, is $+1$ across all eight old charts and both
specified first controls. Reversing the boundary gives $-1$. Only
the first corner 35 in arm A and the last corner 35 in arm B change
the sum, bringing it to zero in each arm. Both moves put the upper
circle above $I_0$ and below $I_1$ at 35.

A birth or deletion contributes one positive and one negative visit in
one column of one open side. A mixed III changes the sum only when
an upper-circle visit crosses one of the pure end visits. At a corner
III, if the upper circle is below both pure branches, neither visit
contributes. If it is above both, the two contributions form the signed
intersection with the oriented boundary in the projected local disk
and cancel in the difference. If it lies between the branches, one
visit contributes and changes the sum by one signed unit. Thus an exposed
triangle needs an odd number of corner III moves with the upper circle
between the branches. [Companion request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_HEIGHT_FLUX_20261130.md)

In an exact-three completion beginning with the specified exterior III,
parity forces one visit to each corner. Side 1 needs a positive change
in its pure-over column at 0, where its branch `0.2` is below side 3's
`0.1`. The upper circle must pass below both at 0. Side 3 therefore
requires the upper circle below its branch at 35 as well. Side 2
needs its pure-under sum reduced at 35, which puts the upper circle
above $I_0$ there. Arm B realizes these heights.

The complete triangular-face scan on the restart finds just one legal
upper-circle corner event, the specified exterior III. Immediately
after it, the only legal upper-circle corner is its inverse
`25.3 44.3 39.2`. The other two upper-circle corner triangles
`25.0 40.2 44.2` and `25.1 43.3 40.1` have cyclic heights. There
are no such triangular faces at 0 or 35 in either chart. By the
[signed count and parity](../../../notes/codex/SSR_E03_MOVE9_REMAINING_SIDE_20261130.md),
a three-move lift would need two corner III moves and the final pure
III. Its first corner would have to be the exposed event at 25, whose
height excludes a two-corner completion. A four-move lift beginning
with that event would need three consecutive corners and the final pure
III, but its second corner could only undo the first. These minima
apply to the tested elementary move classes with the fixed pure
projection, even if mixed face locality is relaxed. [Global face audit](receipt.json)

Run from this directory with Python 3.10, Spherogram 2.4.1 and SnapPy
3.1.1.

```sh
python -B replay.py --first-only | cmp - controls.json
python -B replay.py | cmp - receipt.json
python -B replay.py --compare-marks | cmp - marked_agreement.json
```
[Replay source](replay.py)
