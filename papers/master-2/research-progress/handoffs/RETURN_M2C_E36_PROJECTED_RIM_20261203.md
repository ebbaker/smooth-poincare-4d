# SP4-M2C E36 · Second-whisker lifts with R retained

3 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Working input `b3804ec3882f` and the pinned files
below. Lead selection GPT-6.2 Astra/ultra. The bounded E36 request specifies
GPT-6.2 Sol/ultra routing. Independent serving and effort telemetry were
unavailable. The setting is the smooth oriented regular three-sphere of
signed positive row 1. [Issued request](REQUEST_M2C_E36_E38_PROJECTED_LIFTS_20261203.md) ·
[E31 geometry](RETURN_M2C_E31_OUTGOING_CHART_20261203.md)

**Result.** The selected single box has crossing labels **1518, 1519, 1520,
1521**. It lies on the E142 interval `112.1–146.1` of the original $m$.
Its drilled and deleted determinants are $16$ and $8$, so it meets the
necessary local positive meridian condition $d=2e$. Exact rebuilding of the
rotated diagram gives the same values in both shadings. This equality alone
leaves the existence of the specified annulus or one-hit disk open.
[Frozen boxes](../../numerics/m2c_rim/projected_lift_freeze.json) ·
[All measurements and direct replay](../../numerics/m2c_rim/projected_rim.json)

| Boxes rotated | Choices | Passes | Failures | Smallest nonzero $d-2e$ |
| --- | ---: | ---: | ---: | ---: |
| None, old control | 1 | 0 | 1 | $128$ |
| One | 25 | 11 | 14 | $768$ |
| Two | 300 | 0 | 300 | $128$ |

All 325 children have $e=8$ after deleting $U_1$. All 11 passing singles
give the same pair $(d,e)=(16,8)$, with first labels 1518, 1522, 1534, 1614,
1650, 1674, 1710, 1734, 1742, 1786 and 1794. The first is the frozen
lexicographic choice. The closest failed single starts at 1542 and gives
$(784,8)$. The closest failed double starts at 1518 and 1522 and gives
$(144,8)$, with lexicographic ties broken using the full label tuples.

## Matrix construction and checks

The incoming slots at each selected crossing move by $+1$ modulo four.
This carries the planar face sectors to corresponding sectors while exchanging
the slot parities that label over and under strands. For a signed Goeritz
incidence $s$ joining regions $a,b$, the change in the reduced matrix is
$-2s(v_a-v_b)(v_a-v_b)^T$, with the removed region represented by the zero
column. The update vanishes at a repeated region. For the two retained
projections $(U_1,R,K)$ and $(R,K)$, all frozen switch labels survive. The
script uses one shading of each parent projection and performs full exact
rational elimination on each changed reduced matrix. For the old control and
the representative of the one distinct passing pair, it rebuilds the
planar faces directly from the rotated component words and eliminates both
shadings on each projection. The two projections have 1,859 and 1,769
crossings, respectively. Both shadings give $(144,8)$ on the control and
$(16,8)$ on the chosen child. The receipt records the reduced ranks and the
signed incidence hashes for these replays. [E34 matrix convention and controls](RETURN_M2C_E34_GOERITZ_20261203.md) ·
[Traldi, Theorem 15](https://arxiv.org/pdf/1701.04308v4#page=14)

A disk for $U_1$ with precisely one positive transverse $K$ hit and interior
disjoint from $R$ exhibits a local Hopf summand along the $K$ strand. At
the sign character, the new meridian contributes a factor of two to the
order of the based Fox coloring group. A nonzero discrepancy therefore
excludes the disk, and hence its associated annulus, for that particular
rotated link. The E36 calculation tests the frozen R-only family. The
material audit and the comparison with both spectators are separate packets.
[Derivation of the local condition](../../notes/M2C_OUTGOING_ANNULUS_20261203.md#what-the-annulus-would-imply)

## Replay

The E31 chart byte SHA-256 is
`8b6776b02aaa265fbe8d9c7842fabd04985274545f9c0d3d1383540418b25a57`.
The freeze byte SHA-256 is
`4969fd191e35f480ef788ab5bad341bf3b26173b91862f7629e316bc83ab8d18`.
The E36 receipt byte SHA-256 is
`b9298fb1d3f7b51317dec960557f9ff99636c273c359800dda601a843332e030`.

```sh
set -o pipefail
python3 -B papers/master-2/numerics/m2c_rim/projected_rim.py \
  | cmp - papers/master-2/numerics/m2c_rim/projected_rim.json
```
