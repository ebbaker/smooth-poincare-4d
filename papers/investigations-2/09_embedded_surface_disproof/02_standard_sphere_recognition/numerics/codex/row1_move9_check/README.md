# SSR-E03al · independent replay of the move-9 preparation

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on frozen input `2fe7e3148bd4`. The bounded dispatch
specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable.
The calculation concerns the ordered oriented link
$I_0,I_1,m,\gamma_u$ and the carried spanning disk of $I_1$ in the
regular three-sphere of the signed #75 row-1 movie.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_20261130.md)
· [Frozen normalized input](../row1_move8_check/receipt.json)

## Mandatory exterior III

Before reading the producing charts, the Spherogram replay verifies that
the face `25.1 44.1 39.0` is side-adjacent exterior and admits a
mixed III. The move moves a subdivision from the second side to the
first. The side lengths change from $(1,4,2)$ to $(2,3,2)$.
At 52 crossings and 54 faces the pure projection still gives the
saved move-8 chart with both arrows preserved.
[First-move receipt](first_move.json) · [Spherogram move implementation](https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/simplify.py)

| Side | Directed subedges after the first III |
| --- | --- |
| 1 | `25.0 → 44.3`, `44.1 → 0.2` |
| 2 | `35.2 → 37.1`, `37.3 → 40.0`, `40.2 → 25.1` |
| 3 | `0.1 → 20.2`, `20.0 → 35.3` |

Only puncture $1^-$ changes its edge. It remains on the boundary
at $2/3$ from `40.2`, with mate `25.1` in place of `39.3`.
Puncture $6^+$ remains on the interior edge `20.1 → 37.0` at $1/2$.
The raw and normalized slots agree for both punctures. Both full
charts, the two arrows and the local strands at this step match
production. [Producing first move](../row1_move9_faces/first.json)

## The seven-move prefix

The independent engine reproduces the five mixed III moves and both
type-II births of the produced prefix. On each birth edge the
cutpoints were $1/2$ and $3/4$, with no marks on those selected
edges at those levels. In both slot conventions the replay
matches all eight full diagrams, their signed cycles and pure
projections, both arrows, local strand paths and heights, and the
support subdivisions and neighboring faces. The crossing counts are
$(52,52,54,54,54,56,56,56)$ and the face counts are
$(54,54,56,56,56,58,58,58)$. The self-writhes are $(2,-1,3,0)$,
the upper triangular linking entries $(0,1,1,0,-1,0)$, and the
attaching coefficients $+3,0$ on $m,\gamma_u$.
[Producing prefix](../row1_move9_faces/word.json) · [Independent receipt](receipt.json)

All 21 marked names retain their cyclic order and the two inherited
coincidences. All marked rows and cyclic orders agree with the
separate material replay. The original foot paths persist through the preparation
and give the two recorded pure midpoints. The open intervals on
unsurgered $I_0$ keep the orders $(2^-,3^+)$ and $(4^+,1^-)$.
Puncture $1^-$ returns to its original boundary edge at step 4.
Puncture $6^+$ finishes outside the support at the midpoint of
`37.2 → 59.2` in raw slots and `37.2 → 59.0` in normalized slots.
[Marked input](../row1_move8_marks/receipt.json) ·
[Separate material replay](../row1_move9_marks/receipt.json) ·
[Pure foot trajectory](../row1_move5_feet/receipt.json)

## Residual support

The pure diagram remains saved move 8. The lift of the saved ninth
support now has lengths $(1,3,1)$ in both slot conventions.

| Side | Directed subedges at the endpoint |
| --- | --- |
| 1 | `25.0 → 0.2` |
| 2 | `35.2 → 40.0`, `40.2 → 39.3`, `39.1 → 25.1` |
| 3 | `0.1 → 35.3` |

The interior pentagon is `0.1 25.0 39.1 40.3 35.2`. The interior
bigon is `39.2 40.2`. Both bigon crossings are positive and each
side goes from under to over, which excludes a type-II deletion.
The only mark on or incident to this support is puncture $1^-$
on `40.2 → 39.3` at $2/3$. The frozen search returned a prefix
and the independent replay ends there.
[Saved pure movie](../row1_movie/stage_1.json) · [Endpoint support](receipt.json)

Run `python -B replay.py | cmp - receipt.json` from this directory
with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1. For the
independent first step alone, run
`python -B replay.py --first-only | cmp - first_move.json`.
[Replay source](replay.py)
