# SSR-E03ad · The two open upper intervals of $I_0$

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Dispatch gpt-6.2-sol/ultra, exact serving
model and effort unavailable. Frozen research input `024650ca71a7`,
execution checkout `c74de3a1b7e4`. The exact input hashes appear in the
receipt. [Frozen request](../../../../../research-progress/handoffs/REQUEST_SSR_E03_FOOT_INTERVALS_20261130.md)
· [Replay](replay.py) · [Receipt](receipt.json)

At both the 55-crossing move-5 chart and the 54-crossing move-6 chart,
the printed $I_0$ arrow from foot 1 to foot 2 meets `disk-2` with sign
$-1$ and then `disk-3` with sign $+1$. From foot 2 to foot 1 it meets
`disk-4` with sign $+1$ and then `disk-1` with sign $-1$. Both open
intervals have two punctures and algebraic intersection zero.

## Feet and signed punctures

The two selected pure edges are given by the y darts `(0,1)` and
`(10,2)`. Here the direction in each row is **from** the named dart
towards its mate, along printed upper $I_0$. The y convention reads
**towards** the named dart, along the inherited disk-induced arrow.
The signed stage-to-joint map preserves the printed direction. Both
normalized charts give the following subdivisions in that direction.
[Pure marks](../../row1_move5_feet/receipt.json) · [Signed map](../../row1_move5_check/receipt.json)

| Foot | Directed joint subedges in printed order | Material coordinate |
| --- | --- | --- |
| 1 | `(27,1) → (19,0)` | $1/2$ on that subedge |
| 2 | `(13,2) → (23,3)`, `(23,1) → (51,0)`, `(51,2) → (36,0)` | $1/3$ along the middle subedge, from `(23,1)` |

For foot 2 the prescribed lengths $1/3,1/2,1/6$ put the pure midpoint
at $(1/2-1/3)/(1/2)=1/3$ on the middle subedge. Both pure foot edges
are free of punctures on all their subedges. Moving either point
anywhere within its own open pure edge preserves the ordered
partition. This uses the specified pure inverse-III choice in y,
which selects the second pure edge.

| Printed interval | Puncture | Sign | Normalized directed subedge | Fraction from first dart |
| --- | --- | ---: | --- | --- |
| Foot 1 to foot 2 | `disk-2` | $-1$ | `(6,2) → (11,0)` | $1/2$ |
| | `disk-3` | $+1$ | `(8,3) → (50,3)` | $1/2$ |
| Foot 2 to foot 1 | `disk-4` | $+1$ | `(33,2) → (6,3)` | $1/3$ |
| | `disk-1` | $-1$ | `(40,2) → (39,3)` | $2/3$ |

Both foot paths avoid the mixed III and pure curl supports. Through
those two moves the `disk-3` midpoint goes to the monogon subedge
`(14,1) → (14,0)` and returns to the displayed endpoint fraction
when the three consecutive subedges merge in equal thirds. Its sign
stays $+1$. The other three signed puncture coordinates are stable.
[Mixed III and curl](../../row1_curl6/receipt.json) · [Puncture transport](../transport/receipt.json)

These are intervals on the printed upper $I_0$ cycle. A conclusion
about either lower daughter requires a carried band strip and an
intersection check on its sides.

Run `python3 -B replay.py | cmp - receipt.json` in this directory.
