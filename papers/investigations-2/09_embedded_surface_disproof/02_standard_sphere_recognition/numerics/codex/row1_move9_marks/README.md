# SSR-E03am · Marked replay of the move-9 preparation

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance at `2fe7e3148bd4`. Bounded dispatch
`gpt-6.2-sol/ultra`. Exact serving telemetry was unavailable.
The replay concerns the smooth oriented regular three-sphere between
the saddles of the signed #75 row-1 disk movie. Its ordered link is
$(I_0,I_1,m,\gamma_u)$, with the carried disk bounded by $I_1$.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_20261130.md)
· [First move receipt](first_receipt.json) · [Seven-move prefix receipt](receipt.json)

## Mandatory exterior III

The exterior face is `25.1 44.1 39.0` in cyclic order. The first
move transfers a subdivision crossing from side 2 to side 1. The
side lengths change from $(1,4,2)$ to $(2,3,2)$, with these
directed subdivisions in both slot conventions.

| Side | Directed subedges after the exterior III |
| --- | --- |
| 1 | $(25,0)\to(44,3)$, $(44,1)\to(0,2)$ |
| 2 | $(35,2)\to(37,1)$, $(37,3)\to(40,0)$, $(40,2)\to(25,1)$ |
| 3 | $(0,1)\to(20,2)$, $(20,0)\to(35,3)$ |

Puncture $1^-$ is the only changed row. It remains at $2/3$ on
the boundary, with its mate changing from $(39,3)$ to $(25,1)$.
Interior puncture $6^+$ stays at $1/2$ from $(20,1)$ to $(37,0)$.
Both feet retain their joint and pure positions.
[First production chart](../row1_move9_faces/first.json)

## Seven-move prefix

The receipt records 52, 52, 54, 54, 54, 56, 56 and 56 crossings.
Every chart agrees with the production mates and arrows in both
slot conventions and projects on all 60 pure darts to saved move 8.
The prefix stops with side lengths $(1,3,1)$. The literal pure
move 9 remains unreached. [Production word](../row1_move9_faces/word.json)

The two births use unmarked support edges. The chosen sites are
$1/2,3/4$ from each recorded ordered dart and $1/4,1/2$ from its
mate in the reverse order. The replay derives the sites from the
furthest mark in the ordered direction, accounting for named
marks on either dart. III maps pair the exterior portions by
boundary germ and the central subedges by directed fraction. The
code reuses the signed raw move engine and the archived reporting
functions. [Replay](replay.py)

At the last chart, $1^-$ lies at $2/3$ from $(40,2)$ to $(39,3)$
on side 2 in both conventions. The $6^+$ mark leaves the interior
at the seventh operation. It lies at $1/2$ from $(37,2)$ to
$(59,2)$ raw and from $(37,2)$ to $(59,0)$ normalized.
Those are the only two mark names to change their rows during
the prefix. [Exact directed points](receipt.json)

## Marked disk and feet

All 21 names and both pure foot coordinates round-trip exactly
at every level. The 19 sites retain their oriented cyclic orders
and the coincidences of $R_-$ with puncture 2 and $P_-$ with
puncture 5. The carried disk meets $(I_0,m,\gamma_u)$ in
$(4,2,1)$ points with signed sums $(0,0,-1)$. The printed open
foot-to-foot intervals on unsurgered $I_0$ retain the ordered
punctures $(2^-,3^+)$ and $(4^+,1^-)$, each of sum zero.

The feet retain their joint darts and fractions, and their
pure edges $(0,1)\to(12,0)$ and $(3,3)\to(16,0)$ at pure
fraction $1/2$. The check transports the inherited piecewise
affine pure-edge coordinate in both directions. It preserves
the inverse-III-13 choice, both bands, all 17 saved pure moves
and signed endpoint map, coefficients $+3,0$, and cap closures
$U_1,U_2,U_0$. A simultaneous placement of the framed lower
strip and its saddle circle relative to the disk remains open.
[Saved pure feet](../row1_move5_feet/receipt.json)
· [Stage 1](../row1_movie/stage_1.json) · [Stage 2](../row1_movie/stage_2.json)

Replay with the Python standard library from this directory.

```sh
python3 -B replay.py ../row1_move9_faces/first.json | cmp - first_receipt.json
python3 -B replay.py | cmp - receipt.json
```
