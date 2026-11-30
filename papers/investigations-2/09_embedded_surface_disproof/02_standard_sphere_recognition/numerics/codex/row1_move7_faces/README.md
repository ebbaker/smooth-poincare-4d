# SSR-E03ae · the seventh marked interstage move

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on checkout `01ac1ed919b0`. The requested dispatch was
`gpt-6.2-sol`/ultra. Actual serving model and effort were unavailable.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE7_20261130.md) ·
[Search and verification receipt](receipt.json) · [Standalone word with charts](word.json)

Three mixed Reidemeister III moves uncover the saved pure Reidemeister III.
All four supports are interior faces recomputed from the directed sides at
their respective levels. The table gives the ordered support darts in the
raw word convention and the side lengths before the move.

| Move | Type | Raw support | Side lengths before the move |
| --- | --- | --- | --- |
| 1 | Mixed III | `37.3 3.2 35.3` | `2,4,3` |
| 2 | Mixed III | `54.0 29.2 56.1` | `1,3,3` |
| 3 | Mixed III | `53.2 29.2 55.3` | `1,2,2` |
| 4 | Pure III | `35.3 29.2 4.3` | `1,1,1` |

The fixed-order components are $(I_0,I_1,m,\gamma_u)$ with attaching
coefficients $+3,0$ on the last two. Each of the five levels has 54 crossings
and 56 faces in a connected chart. The arrows, signs by crossing label,
self writhes $(2,-1,3,0)$ and linking matrix pass the signed replay.
The raw and normalized charts record adjacent darts and oriented component
visits at each level. Projection across spectator crossings agrees on all
60 directed darts of the 15 surviving pure labels with the saved move-6
chart during preparation, and with the saved move-7 chart after the literal
III. The pure-to-full endpoint identification has zero slot rotation on
every surviving label.

The search tested four of 78 admitted states. It ranks eligible births by
the number of newly available Reidemeister III supports, then by interior
location and side incidence. The selected word uses four moves and zero
births. The separate production replay starts from the frozen input and
reconstructs the accepted word, supports, signs, and complete charts.
This certificate concerns one interstage move on the fixed signed diagram.

Run the following in this directory with Python 3.10.0 to confirm the
standalone certificate byte for byte.

```sh
python3 -B search.py --replay word.json | cmp - word.json
```

[Production search and replay](search.py)
