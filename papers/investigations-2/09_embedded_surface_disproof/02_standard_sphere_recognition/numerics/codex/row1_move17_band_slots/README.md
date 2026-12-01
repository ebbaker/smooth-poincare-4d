# Lower-band slots on the terminal joint diagram

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex at `9e102441525e`. The fixed SSR-E03ca dispatch
specified gpt-6.2-sol/ultra. Exact serving telemetry was unavailable.
The input is the completed B chart on the oriented smooth regular
three-sphere of the K13n3162 row-1 disk with the signed #75 gluing.
The signed gluing retains the inherited ordinary-precision
drilled-exterior identification. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE17_BAND_SLOTS_20261130.md) ·
[Selected operation list](../row1_move17_preparation/operations.json) ·
[Signed #75 case](../../../../examples/K13n3162/friend_75/README.md)

**The projected lower-band core has a unique shortest route with seven
spectator cuts.** The refined pure band face has 19 cells. Five cuts
cross the \(+3\) trefoil \(m\), and two cross the upper saddle
\(\gamma_u\). All seven cut edges are clear of the named sites and
closed intervals. [Exact graph and witness](receipt.json)

## Signed endpoint and whole feet

Replaying all 34 operations gives a 109-crossing joint chart after
the saved pure II. Erasing the spectator components verifies stage 1
index 16 on all 40 surviving pure darts and both printed arrow cycles.
The archived endpoint isomorphism checks the twins, arrows and signs
on those 40 darts, with stored component arrow multipliers \((+1,-1)\).
It takes the saved foot slots `0.1, 16.2` to stored `1.1, 2.2`.
The band `0a05_0_1` has one positive half-twist and the stored
dual walk 10, 9, 6. Its middle face uses stored side `1.1` at
foot 1 and side `0.3`, the mate of `2.2`, at foot 2.
These roles pull back to pure `0.1` and `2.3`. The complete
saved face cycle is `0.1 16.1 2.3 11.1 12.3`.
[Saved stage 1](../row1_movie/stage_1.json) ·
[Band convention and original slots](../row1_move5_feet/README.md) ·
[Dunfield–Gong, `2.2 and Figure 7](https://arxiv.org/pdf/2512.21825v1#page=16)

| Foot | Actual joint edge and coordinates in printed direction | In the band-side direction |
| --- | --- | --- |
| 1 | `27.1→19.0`, center \(1/2\) in \([5/12,7/12]\) | `27.1→19.0`, center \(1/2\) in \([5/12,7/12]\) |
| 2 | `36.2→70.3`, center \(4/9\) in \([7/18,1/2]\) | `70.3→36.2`, center \(5/9\) in \([1/2,11/18]\) |

\(L_-\) is the upper endpoint of foot 2 in printed direction and
the lower endpoint when read from the designated band side. Both
whole intervals retain pure center \(1/2\) in \([5/12,7/12]\).
[Full interval records](receipt.json)

## Shortest route in the refined dual graph

The two source and target cells contain joint darts `27.1` and `70.3`,
respectively. An arc between joint cells across a spectator edge
stays in the pure face when spectators are erased. The 19 cells
reached by those transitions have exactly the 37 directed boundary
subedges obtained by lifting the five directed edges of the saved
face. Breadth-first distances count spectator cuts. For each cell
the shortest-walk count sums over incoming directed subedges from
the previous distance level, so different cut edges count separately.
The target has distance seven and count one. [Boundary, distances and counts](receipt.json)

| Cut | Directed raw edge | Spectator |
| --- | --- | --- |
| 1 | `102.1→79.2` | \(m\) |
| 2 | `101.1→80.0` | \(m\) |
| 3 | `103.0→83.2` | \(\gamma_u\) |
| 4 | `106.1→84.0` | \(\gamma_u\) |
| 5 | `108.1→81.2` | \(m\) |
| 6 | `107.1→82.0` | \(m\) |
| 7 | `112.1→28.1` | \(m\) |

This finite route specifies the projected core from the two
designated feet. The seven height choices, both sides of a framed
strip and the lower attaching circle still require common placement
relative to the carried disk.

## Reproduction

Python 3.10.0, standard library only. The replay verifies the frozen
operation-list hash, reproduces the terminal diagram using its raw
operations and searches the finite dual graph of that chart.

```sh
python3 -B replay.py | cmp - receipt.json
```
