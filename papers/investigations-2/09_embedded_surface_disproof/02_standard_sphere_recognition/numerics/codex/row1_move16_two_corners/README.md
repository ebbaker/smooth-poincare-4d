# Preparing move 16 at both ends of the long side

30 November 2026, America/New_York. Prepared for Edward B. Baker III by the selected lead with OpenAI Codex on `fa997b9bb68c`. SSR-E03bt, exact serving telemetry unavailable. This comparison starts from the same signed #75 B endpoint as the two single-corner tests. [Frozen assignment](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_CORNERS_20261130.md) · [Input](../row1_move16_preparation/word.json)

The algorithm tests supported nonbirths in the recomputed interior and whole-edge exterior collar. It also tests a birth followed by an exposed corner III. For this pair, one old port is on the pure strand transverse to a rim side at one of its ends. The other is incident to that side's nearest spectator visit. Both old edges must avoid every named point and closed foot. Each birth uses the cuts 1/2 and 3/4 from the two selected port darts. Each III fixes the six exterior germs and preserves the directed parameter on the three ordered subedges of each strand. The signed plane map and all named coordinates give the state key. A shorter prefix with fewer or equal births may dominate another arrival at the same marked state.

The queue orders by total rim length, sum of absolute signed height counts on the three sides, length of the initial long side, births, word length and insertion order. The frozen limits are 12 births, 45 operations including the target, 60,000 trial charts and 180 seconds. The first marked target required 309 mixed trials and a successful pure III. Eighty-two states were admitted and 12 expanded. Sixty-nine entries remained queued. The search returned a witness of 15 operations with five births, seven long-side passages at 4, one at 13, an additional mixed III at 6 and the literal pure III. The 89-crossing endpoint has a subdivided move-17 bigon with sides (21,7). It retains its own marks, including puncture 6 at the midpoint of 37.2→97.0. The selected 87-crossing corner-13 endpoint has a shorter next rim. [Search result](candidate.json) · [Raw inverse and endpoint](word.json) · [Independent signed replay](../row1_move16_corner_check/two_corners.json)

Reproduce the marked word from this directory with Python 3.10 and the standard library. With no arguments the script reruns the bounded search. Only the elapsed time field is run-specific.

```sh
python3 -B search.py --replay candidate.json | cmp - word.json
```
