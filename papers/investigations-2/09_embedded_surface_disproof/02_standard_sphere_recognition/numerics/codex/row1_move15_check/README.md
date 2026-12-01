# Independent signed replay of saved move 15

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance under the bounded E request SSR-E03bj at baseline `0e13b02f16fa`. The request specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable. The inputs are the old signed B-descendant chart, its old raw and materials receipts, and the signed pure movie. The comparison takes place on the oriented regular three-sphere of the smooth row-1 ribbon disk for K13n3162 with the signed friend #75 gluing and ordered components $(I_0,I_1,m,\gamma_u)$. The source hashes are in the receipts. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE15_20261130.md) · [Signed move-14 chart](../row1_move14_check/receipt.json) · [Disk and gluing](../../../../examples/K13n3162/friend_75/README.md)

## Signed III and inverse

The signed reconstruction started from the old normalized diagram and used Spherogram's legal triangle and local III operation. It traced the same three strands through the six exterior germs and matched each signed dart to its image. The type-III triangle is `6.2 33.2 11.3`, its inverse is `6.0 33.0 11.1` and the crossing signs at $(6,33,11)$ are $(+,+,-)$. The move requires zero additional slot rotations, so the nine edges below are identical in raw and normalized conventions. Parameters increase along each edge in the displayed direction. Each corresponding edge retains its affine parameter. Reading both edges in reverse replaces $t$ by $1-t$.

| Printed branch | Before, in travel order | After, in travel order |
| --- | --- | --- |
| $I_0$, under both | `7.1 → 6.0`, `6.2 → 11.0`, `11.2 → 18.0` | `7.1 → 11.0`, `11.2 → 6.0`, `6.2 → 18.0` |
| $I_0$, between | `15.2 → 33.0`, `33.2 → 6.3`, `6.1 → 9.3` | `15.2 → 6.3`, `6.1 → 33.0`, `33.2 → 9.3` |
| $I_1$, over both | `46.3 → 11.1`, `11.3 → 33.3`, `33.1 → 47.3` | `46.3 → 33.3`, `33.1 → 11.1`, `11.3 → 47.3` |

The inverse reconstructs all 292 signed darts, all four ordered arrows and all 75 face cycles of the incoming chart. Erasing spectators gives stage 1 indices 13 and 14 on all 48 projected darts and both ordered arrows at each level. The self-writhes are $(2,0,3,0)$ and the upper-triangular linking entries are $(0,1,1,0,-1,0)$. The signed reader froze its [independent result](first.json) before opening either move-15 peer output. [Stage 1](../row1_movie/stage_1.json) · [Raw producer](../row1_move15_faces/word.json) · [Signed comparison](receipt.json)

## Material and closure

The midpoint of outgoing `11.2 → 6.0` carries both $R_-$ and $2^-$. From `6.1` toward `33.0`, $4^+$ is at $1/3$, followed by $L_+$ at $1/2$. Reading that edge from `33.0` places $4^+$ at $2/3$. These four names are the only changes among 21 named rows at 19 sites. The old entire-subedge exterior collar contains $P_-=5^-$, $P_+$ and foot 1. Their positions remain fixed. The outgoing inverse triangle has no exterior collar names. Both triangles have empty interiors for named material. [Independent signed result](first.json) · [Material peer](../row1_move15_marks/receipt.json)

The invariant closed intervals are $[5/12,7/12]$ on `27.1 → 19.0` with foot 1 at $1/2$ and $[7/18,1/2]$ on `36.2 → 4.3` with foot 2 at $4/9$ and $L_-$ at its upper endpoint. Each pure foot center is $1/2$ with interval $[5/12,7/12]$. The inverse restores both entire intervals and all named rows, with the same cyclic orders and the same ordered punctures $(2^-,3^+)$ and $(4^+,1^-)$ on the unsurgered open arcs. The geometric disk intersection counts are $(4,2,1)$ and the algebraic counts are $(0,0,-1)$ against $(I_0,m,\gamma_u)$. Common placement of the lower strip sides and the lower attaching circle with the disk remains open. [Incoming disk](../../../notes/codex/SSR_E03_UPPER_SADDLE_CAP2_20261130.md)

The archived movie and signed endpoint map retain 17 pure interstage moves, both bands, the right trefoil at $+3$, both saddles at zero and the caps in saved closure order $U_1,U_2,U_0$. The move-9 A chart retains its own material. A handle cancellation would require a separate independent replay of its surviving handles and closure. [Pure movie](../row1_movie/stage_1.json) · [Cap movie](../row1_movie/stage_2.json) · [A chart](../row1_move9_corner_search/arm_a.json) · [A material](../row1_move9_corner_marks/arm_a.json)

## Static inspection of saved move 16

Saved `10.3 2.2 4.1` lifts to `13.3 6.2 4.1` with rim lengths $(9,6,6)$, ten interior faces and eighteen exterior faces sharing a rim subedge. The rim and interior have no names or protected intervals. Nine names lie in the exterior collar, which includes the entire foot 2 interval. Move 16 was inspected in place. [Static support](first.json)

## Reproduction

With Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1, run from this directory.

```sh
python -B replay.py --first-only | cmp - first.json
python -B replay.py | cmp - receipt.json
```

The full replay compares the independent result to the frozen receipt before reading the peers. It records the raw producer SHA-256. The material comparison records a canonical digest of the material levels and shared strand records so reproduction can avoid circular file hashes. [Replay](replay.py)
