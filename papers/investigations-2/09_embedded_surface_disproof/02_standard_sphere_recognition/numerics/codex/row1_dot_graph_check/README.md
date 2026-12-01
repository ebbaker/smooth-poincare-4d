# Independent check of the three graph disks

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on `31ec30b9b93e`. Exact serving telemetry unavailable.
SSR-E03cp, E03cq and E03cr use the oriented smooth regular three-sphere
of the signed #75 case, the raw 128-crossing chart with its printed
arrows, and disk boundary $U_2$. [Right-side request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_FOUR_20261130.md) ·
[Left-side request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_GRAPH_LEFT_20261130.md) ·
[Upper-saddle pins request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_UPPER_PINS_20261130.md)

## Witness heights and optimality

The checker rebuilds the two face regions from the signed diagram.
All $U_1$ visits are on the left and away from the rim. For each
family the replay checks the required height signs at every rim visit,
the strict under/over inequalities at all interior visits, and the
edge parameters and oriented signs of every hit. It builds the
weighted capacities from the reconstructed edges and checks flow
conservation and capacity bounds on every nonzero flow entry.
The resulting cut and feasible flow have equal values in each row.
This certifies the lexicographic optimum in order
$(m,\gamma_u,U_0,\gamma_\ell)$ for the three fixed families.
[Producer heights and flows](../row1_dot_graph/receipt.json) ·
[Independent check](receipt.json)

| Projection region and restriction | Geometric counts on $(U_0,U_1,m,\gamma_u,\gamma_\ell)$ | Cut and flow |
| --- | --- | ---: |
| Right, $U_1$ outside | $(2,0,6,3,0)$ | 260995 |
| Left, $U_1$ above | $(2,0,18,5,0)$ | 110480577 |
| Left, $U_1$ below | $(0,0,6,3,2)$ | 36871391 |

The signed counts are $(0,0,0,-1,0)$ in every row. The normal
from the printed boundary points up on the left graph and down
on the right graph. At a graph hit the sign is that normal times
the sign of the change in strand height.

## Forced passages without the weighted optimization

On a rim-to-rim excursion, a strand passing over $U_2$ is pinned high
and a strand passing under is pinned low. On the left graph, a strand
passing over a high $U_1$ is pinned high, and a strand passing under
a low $U_1$ is pinned low. Each change between consecutive pins
forces at least one hit in its own interval. The following are the
upper-saddle pin sequences with changes.

| Family | Changing upper-saddle pin sequences | Forced hits |
| --- | --- | ---: |
| Right | $122.0^-\to71.1^+$, $72.3^+\to43.0^-$, $62.0^-\to42.1^+$ | 3 |
| Left, $U_1$ above | $121.0^-\to105.1^+\to122.0^-$, $43.0^-\to97.3^+\to62.0^-$, $42.1^+\to41.0^-$ | 5 |
| Left, $U_1$ below | $71.1^+\to129.0^-\to67.0^-\to72.3^+$, $42.1^+\to41.0^-$ | 3 |

The signs in this table indicate height relative to the graph.
All three upper-saddle bounds are attained in the witnesses and
remain valid when the number of trefoil hits is allowed to vary.
The trefoil's own rim and dot pins force $6,18,6$ hits, respectively,
also attained. The six right-side trefoil changes already follow from
its rim pins alone.

These are graph comparisons in the fixed projection. They furnish
no relative movie carrying the actual disk, its seven intersections,
the seams, and the other marked sites to any of these comparison
disks. [Inherited disk and marked input](../row1_lower_strip/)

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
The checker uses the standard library and reads the producer's
certificate without importing its optimization code.
