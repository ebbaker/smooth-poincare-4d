# Ranked sweep at corner 13

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance on `fa997b9bb68c`. Fixed task SSR-E03br
requested gpt-6.2-sol/ultra. Exact serving telemetry was unavailable.
The input is the signed 79-crossing B chart on the oriented regular
three-sphere of the smooth row-1 K13n3162 disk and signed #75 gluing.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_CORNERS_20261130.md) ·
[Endpoint and marks](../row1_move16_preparation/word.json) ·
[Independent prefix replay](../row1_move16_prefix_check/receipt.json) ·
[Signed rim audit](../row1_move16_rim_audit/receipt.json)

The ranked pass cleared the original long side. The selected 13-step
word uses five mixed II births and eight mixed III passages, reaching
\((1,9,1)\) at 89 crossings. The second side retains eight visits.
The sole mixed nonbirth in its five interior and eleven whole-edge
collar faces is the inverse of the last passage, on collar face
`13.0 78.0 100.3`. Interior bigon `68.3 94.1` has two negative
crossings. On the receiving side the signed sums for \(m\) are both
zero. The two \(\gamma_u\) sums are both \(-1\), with \(\gamma_u\)
higher at 94 and the pure strand higher at 68.
[Operation list, cap and counts](candidate.json) · [Replayed word](word.json)

The search ranked by original long-side length, total rim length,
number of births, word length and deterministic offer order. It
admitted all supported existing mixed III and material-clear II
deletions. Its birth offers required an immediate corner-13 III
involving a newborn crossing and reducing the original long side
after the pair. The 60,000-trial cap was reached with 195 pending
states. The pass found no literal support. This scope tests only one
ordering of births and corner moves. The subsequently frozen nested
test explores a different order from the same input.
[Ranked cutoff](candidate.json) · [Nested test](../row1_move16_nested13/README.md)

Each selected operation has a replayed inverse. All pure levels
match stage 1 index 14 on all 48 darts and both component arrows.
Operation 9 takes puncture \(6^+\) from `37.2→73.2` to
`37.2→96.2` at the same directed parameter. The other named rows,
both entire feet, the endpoint port \(L_-\) and the signed disk
counts and cyclic orders are preserved. The reference lineage retains
the original bands, signed gluing, caps, right trefoil at \(+3\)
and both zero-framed saddles.
[Marked inverse replay](word.json) · [Reference lineage](../row1_move15_faces/word.json)

## Reproduction

Python 3.10.0 on Darwin arm64. The search prints the timing-dependent
trial receipt. The selected operation list reproduces the archived
replay byte for byte.

```sh
python3 -B sweep.py
python3 -B sweep.py --replay candidate.json | cmp - word.json
```
