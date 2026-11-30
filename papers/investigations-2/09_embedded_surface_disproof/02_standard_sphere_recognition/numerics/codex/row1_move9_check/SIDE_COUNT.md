# SSR-E03an · signed crossing sums on the residual side

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex at frozen baseline `2fe7e3148bd4`. The bounded dispatch
specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable.
The input is the oriented smooth regular three-sphere of the signed
#75 row-1 movie with fixed projection to saved move 8.
[Frozen side-count request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_SIDE_20261130.md)
· [Signed #75 input](../../../../examples/K13n3162/friend_75/README.md)

## Crossing ledger

Follow the printed orientation of $I_0$ along the open interval $A$
from the visit at `35.0` leaving through `35.2` to the visit at
`25.1`. The labels and directed slots of these pure endpoints are
fixed across the eight charts. The script reads each normalized chart's
component-entry cycles and verifies their edge adjacencies from the PD
code. It uses the ordered entering slots to identify the two components
at each crossing and to derive its geometric crossing sign. It compares
the resulting ledger on both the producing charts and the independent
replay. The sign sum counts diagram crossings between $I_0$ and
$\gamma_u$. [Producing prefix](../row1_move9_faces/word.json)
· [Independent receipt](receipt.json) · [Static script](side_count.py)

| Prefix length | $I_0$ visits within $A$ | Signed $I_0$–$\gamma_u$ crossings in order | $I_0$ over | $I_0$ under | Sum |
| ---: | --- | --- | ---: | ---: | ---: |
| 0 | 37, 40, 39 | $40^+$ under, $39^+$ over | 1 | 1 | 2 |
| 1 | 37, 40 | $40^+$ under | 0 | 1 | 1 |
| 2 | 37, 40 | $40^+$ under | 0 | 1 | 1 |
| 3 | 57, 37, 40 | $40^+$ under | 0 | 1 | 1 |
| 4 | 57, 37, 40, 39 | $40^+$ under, $39^+$ over | 1 | 1 | 2 |
| 5 | 57, 37, 40, 39 | $40^+$ under, $39^+$ over | 1 | 1 | 2 |
| 6 | 37, 40, 39 | $40^+$ under, $39^+$ over | 1 | 1 | 2 |
| 7 | 40, 39 | $40^+$ under, $39^+$ over | 1 | 1 | 2 |

The only $I_0$–$\gamma_u$ crossings on the entire link diagram are
$39^+$ and $40^+$ at all eight levels. Their signed total is $+2$
and hence their linking number is $+1$. Both crossings lie on $A$
at the endpoint. The carried disk intersection $1^-$ is a different
geometric datum on the open subedge between them.
[Marked endpoint](receipt.json)

## Necessary transfers

A type-II birth or deletion involving $I_0$ and $\gamma_u$ contributes
two opposite crossing signs of the same height class on its local
$I_0$ strand. The two visits are consecutive there, without an intervening
pure endpoint. Both contributions therefore belong to $A$, or both
belong to its complement. A type II on any other component pair creates
or removes zero counted crossings. This remains true for repeated
component strands, including two strands of $I_0$ or two of
$\gamma_u$.

Each strand of a type III exchanges two consecutive crossing visits.
A strand whose two visits are away from the designated endpoints can
exchange those visits only within $A$ or within its complement.
Crossing signs and the over/under status of each pair of interacting
strands persist. A type III can change either sum only if it contains
a designated endpoint crossing and includes $\gamma_u$. The two
branches of that pure crossing are the two pure strands in the move.
The third strand is $\gamma_u$, so the triangle has only one pure
crossing. It meets at most one of the two distinct endpoint crossings.
On the specified $I_0$ branch, its one visit to $\gamma_u$ swaps
with the endpoint visit. Even if both pure branches belong to $I_0$,
the other visit at the fixed endpoint label lies outside the open
pure edge and is a different visit from the specified endpoint.
Thus each such III changes at most one height sum by one unit.

A single full subedge from `35.2` to `25.1` has both height sums
zero. From $(1,1)$ at length 7, a preparation requires at least
one crossing transfer in each class and hence at least two mixed
III moves involving $\gamma_u$ and the two pure strands at 25 or 35.
This bound uses the specified fixed oriented arc and elementary move
set. Changing the selected visits, removing a pure endpoint, or
allowing a crossing change would require a different argument. No
new diagram move or search state is used in the check.

Run `python3 -B side_count.py` here. It uses the Python standard
library and records the input digests with the eight ledger rows.
[Replay source](side_count.py)
