# SSR-E03ak · exterior preparation for the ninth interstage move

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on checkout `2fe7e3148bd4`. The requested bounded
dispatch was `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable.
The calculation starts on the smooth oriented regular three-sphere
between the two saddles of the signed #75 row-1 disk. It uses the ordered
components $I_0,I_1,m,\gamma_u$, with Seifert coefficient $+3$ on
the right trefoil and disk coefficient zero on the upper attaching circle.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_20261130.md) ·
[Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md) ·
[Move-8 charts](../row1_move8_faces/word.json)

## First exterior triangle

The required move on `25.1 44.1 39.0` is a type III on a face
sharing a boundary edge. Its top, middle and bottom strands are
$I_0,I_1,\gamma_u$, respectively. The crossing signs for
$25,44,39$ are $-,-,+$. The resulting four-component chart has
52 crossings and 54 faces. Its triangle side lengths
change from $(1,4,2)$ to $(2,3,2)$, with four intervening crossings
in both charts. The three sides after the move are identical in the
raw and normalized slot conventions.

| Side | Directed subedges after the first move |
| --- | --- |
| 1 | `25.0 → 44.3`, `44.1 → 0.2` |
| 2 | `35.2 → 37.1`, `37.3 → 40.0`, `40.2 → 25.1` |
| 3 | `0.1 → 20.2`, `20.0 → 35.3` |

Comparing the marked edges by the first triangle's boundary germs
and central matching changes only the edge of puncture $1^-$. Its
directed position moves from `40.2 → 39.3` to `40.2 → 25.1`
at fraction $2/3$ in both conventions. Puncture $6^+$ remains
halfway along `20.1 → 37.0`. The first certificate includes both
full charts, all three sides, and each local strand's matched paths.
[First move](first.json) · [Starting marks](../row1_move8_marks/receipt.json)

## Bounded search

The zero-birth pass exhausts its queue after testing the single admitted
state after the first move. Its only candidate would immediately undo
the first move. The second pass reaches the admitted-state cap and
checks every remaining undominated state in the queue for the final
pure move. It admits 20,000 states, tests 19,688, and expands 865.
The largest tested depth is 11 operations including the initial III.
Both passes leave the ninth pure move unsupported within the tested
family. The second pass ranks at most 24 births per expansion and
tests states with up to four births. Replay checks were run after the timed
searches. [Search statistics and limits](search_receipt.json)

The best verified prefix has five mixed type-III moves and two mixed
type-II births. The displayed type-III faces use the raw engine's
cyclic ordering. For each birth the table shows the ordered
over and under ports, with the face and newborn labels in the word.

| Step | Move | Face or ordered birth ports | Side lengths after |
| --- | --- | --- | --- |
| 1 | III | `44.1 39.0 25.1` | $(2,3,2)$ |
| 2 | II birth | `20.3 29.2` | $(2,3,2)$ |
| 3 | III | `35.3 57.0 20.3` | $(2,4,1)$ |
| 4 | III | `44.3 39.2 25.3` | $(1,5,1)$ |
| 5 | II birth | `35.1 20.1` | $(1,5,1)$ |
| 6 | III | `57.2 59.0 35.1` | $(1,4,2)$ |
| 7 | III | `37.0 35.2 59.3` | $(1,3,1)$ |

The endpoint has 56 crossings and 58 faces. Its second side is
`35.2 → 40.0`, `40.2 → 39.3`, `39.1 → 25.1` in both conventions.
The positive-positive bigon at `39.2 40.2` remains in the interior.
The word records both ordered signed charts and each local support at
all eight levels. Every level projects strictly to the saved move-8
chart on all 60 directed darts, preserving both pure component arrows.
The self-writhes $(2,-1,3,0)$ and upper triangular linking entries
$(0,1,1,0,-1,0)$ agree across the levels. The local isotopies carry the
attaching coefficients $+3,0$. The result applies to the fixed local
face family, spectator label quotient and search bounds.
[Best prefix](word.json) · [Saved movie](../row1_movie/stage_1.json)

Both certificates can be replayed byte for byte with Python 3.10.0.
The search receipt additionally records wall times, which vary
between runs.

```sh
python3 -B search.py --replay first.json | cmp - first.json
python3 -B search.py --replay word.json | cmp - word.json
```

[Production search and replay](search.py)
