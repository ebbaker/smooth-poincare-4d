# Nested corner-13 completion of saved move 16

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance on `fa997b9bb68c`. Fixed task SSR-E03bv
requested gpt-6.2-sol/ultra. Exact serving telemetry was unavailable.
This test starts on the signed 79-crossing B chart of the oriented
regular three-sphere of the smooth row-1 K13n3162 disk and signed
#75 gluing. It follows the chord order prescribed after the
corner-4 construction. [Frozen nested request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_NESTED_13_20261130.md) ·
[B input](../row1_move16_preparation/word.json) ·
[Corner-4 word](../row1_move16_corner4/candidate.json) ·
[Earlier ranked corner-13 cutoff](../row1_move16_corner13/candidate.json)

The selected 13-operation word realizes the literal saved III on
`13.3 6.2 4.1` at 87 joint crossings. Four material-clear interior
births on the receiving short side put the spectator above that
short strand. Their immediate mixed III passages cross the outer
ends of the four nested chords. Four unassisted interior mixed III
passages then consume the inner ends in reverse chord order.
All 13 operations, including the pure III, take place in interior
faces. The search tested 17 trial charts before reaching this
marked completion. [Operation list and trial counts](candidate.json) ·
[Replayed word with inverse faces](word.json)

| Visit passed at 13 | Assistance | Rim after the passage |
| --- | --- | --- |
| 60 | Birth on the receiving side | \((8,2,1)\) |
| 20 | Birth on the receiving side | \((7,3,1)\) |
| 3 | Birth on the receiving side | \((6,4,1)\) |
| 43 | Birth on the receiving side | \((5,5,1)\) |
| 72 | Inner triangle from the 43 birth | \((4,4,1)\) |
| 73 | Inner triangle from the 3 birth | \((3,3,1)\) |
| 76 | Inner triangle from the 20 birth | \((2,2,1)\) |
| 78 | Inner triangle from the 60 birth | \((1,1,1)\) |

The pure projection agrees on all 48 darts and both ordered arrows
with stage 1 index 14 through operation 12 and index 15 after the
literal III. Every operation has an exact inverse on the signed joint
chart and the named rows. The only named site that moves is puncture
\(6^+\), from raw `37.2→73.2` to `37.2→96.1` on operation 10.
Foot 1 retains \(1/2\) in \([5/12,7/12]\) on `27.1→19.0`.
Foot 2 retains \(4/9\) in \([7/18,1/2]\) on `36.2→70.3`, with
\(L_-\) at the upper endpoint. The final pure III takes its receiving
edge from saved `16.2→4.3` to `16.2→2.3`. Both complete pure
intervals retain \([5/12,7/12]\). The disk counts, coincidences, cyclic
orders and open-arc split are preserved.
[Stage-15 endpoint and attaching intervals](word.json) ·
[Saved two-component interstage](../row1_movie/stage_1.json)

The closed movie lineage retains both bands, the 17 saved pure
moves, signed endpoint map, three caps, right trefoil at \(+3\),
both zero-framed saddles and the closing 4-handle. The final
marked strip and lower attaching-circle placement and a handle
cancellation remain separate checks.
[Reference lineage](../row1_move15_faces/word.json) ·
[Saved closure](../row1_movie/stage_2.json)

## Reproduction

Python 3.10.0 on Darwin arm64. The search prints the timing-dependent
trial receipt. The selected list reproduces the archived replay byte
for byte.

```sh
python3 -B nested.py
python3 -B nested.py --replay candidate.json | cmp - word.json
```
