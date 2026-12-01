# E100 · Full-link redraw and the surviving upper intervals

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on baseline
`726be8d`. Requested bounded `gpt-6.2-sol`/ultra. Actual serving model and
effort are unavailable. The input is the full signed 128-crossing regular
three-sphere chart of #75 with its printed arrows. Write $R=U_2$ and orient
each disk by $R$. The signed gluing has its inherited ordinary-precision
qualification. [Frozen comparison](../research-progress/handoffs/REQUEST_E100_SPLIT_RIM_20261201.md) ·
[128-crossing signed source](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

An explicit redraw reaches 114 crossings while retaining every component.
The best right graph still meets the trefoil six times and the upper saddle
three times. On the left, with both $U_1,\gamma_\ell$ above the graph,
the redraw lowers the trefoil count from eighteen to sixteen while retaining
five upper hits. These counts are attained by exact cut witnesses.

## Redraw and inverse

The only initially available decreasing support is the type-II bigon
`(91.1,93.0)`. Its two crossings are between $m$ and $U_1$ and have opposite signs. The trefoil passes over at both, so the move can fix $U_1$.
It removes no named material edge, seam junction, or rail edge. The
following sequence reaches 114 crossings. The supports below use raw
rotation faces $d\mapsto\operatorname{twin}(\operatorname{rotate}(d,+1))$.

| Move | Support | Crossings after |
| --- | --- | ---: |
| II | `91.1,93.0` | 126 |
| III | `15.1,33.0,47.3` | 126 |
| II | `46.2,47.3` | 124 |
| III | `36.0,28.2,64.1` | 124 |
| II | `28.2,58.1` | 122 |
| III | `41.1,39.0,38.1` | 122 |
| II | `41.1,61.0` | 120 |
| III | `79.0,27.2,30.3` | 120 |
| II | `30.3,124.2` | 118 |
| III | `80.2,27.2,31.1` | 118 |
| II | `31.1,126.2` | 116 |
| III | `83.0,27.2,39.1` | 116 |
| II | `39.1,128.2` | 114 |

Each support is an empty face of the connected signed projection. The two
bigon edges occupy opposite constant height ranks at their crossings. At a
triangle the three side ranks are $0,1,2$ when the rank of an edge is the
sum of its two endpoint parities. The spatial move is supported in a
neighborhood of that face and its crossing germs. These are the local
diagram deformations in
[Alexander and Briggs (1927), §4 and Fig. 2](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/alexbriggs.pdf#page=6).
The receipt records the local darts and arrows restored at each inverse
birth and the exact inverse triangular faces. Reverse replay restores all
512 signed darts. The independent oriented-visit swap for a triangle
produces the same endpoint as dart reconnection. The full linking matrix
is preserved by every move. The framed isotopy uses ambient transport of
the original framings.

The inverse specifies the link embedding carrying the graph back to the
original chart. A relative surface movie would also need explicit material
coordinates through the supports. The receipt flags the first affected
edges for $L_+$, disk-4, $P_-$, disk-5, disk-3, disk-7, $Q_-$,
one junction of each lower seam, and selected edges on both rails.
Seam-interior coordinates and agreement of the comparison punctures with
the prescribed positions remain to be checked. [Movie and edge audit](../numerics/e100_redraw/receipt.json)

## Graph counts

The six component cycles are kept with their inherited orientation. To
build a disk choose a side of the projected Jordan rim, set its height to
zero and prescribe heights at crossings and along projected edges.
Spectator strands at a rim crossing must have the prescribed over/under
sign. In the interior, a high underpass forces the overpass high.
Requiring the whole of $U_1$ and the lower saddle to clear the graph
assigns each one a constant sign when it projects inside. A change of sign
between consecutive forced pins on an excursion requires a transverse
intersection. A directed cut realizes the jointly consistent signs and
minimizes the number of changes in priority order $(m,\gamma_u,U_0)$.
Weight the corresponding edge changes by $B^2,B,1$ with $B$ larger
than the edge count. Each forced sign or implication has weight $B^3$.
The cut and dual flow have equal values. The realization interpolates the
integer heights on each edge and smooths inside the strict crossing
inequalities. The signed sums in order $(U_0,U_1,m,\gamma_u,\gamma_\ell)$
are $(0,0,0,-1,0)$ throughout.

| Projection family | Input | 114-crossing redraw |
| --- | --- | --- |
| Right, $U_1,\gamma_\ell$ outside | $(2,0,6,3,0)$ | $(2,0,6,3,0)$ |
| Left, both below | $(2,0,6,3,0)$ | $(2,0,6,3,0)$ |
| Left, both above | $(2,0,18,5,0)$ | $(2,0,16,5,0)$ |

The two opposite left placements fail because $U_1$ and
$\gamma_\ell$ have crossings of both relative height orders. The first
upper obstruction on the right is
`122.0⁻→71.1⁺`. The other two are `72.3⁺→43.0⁻` and
`62.0⁻→42.1⁺`. In the 114-crossing diagram all three are disjoint
pin intervals, and the six old right trefoil intervals also survive.
The lower bound on upper hits is independent of the trefoil cost. The lower
position and material marking for any comparison disk need their own
geometric transport.

The finite survey takes the lexicographically first permissible I/II
until it stops after each III. It enumerates through four III steps from
the initial decrease and additionally runs three width-80 passes through
seven steps, directed at successive same-height rim crossings on the
upper saddle and trefoil. Each surveyed family retains at least six
trefoil hits and three upper hits from pins alone. This scope covers the
recorded connected states and the specified closure order. Other
decrease orders, increasing moves, longer redraws and non-graph disks
are outside the test. [Finite survey, height witnesses, and certificates](../numerics/e100_redraw/receipt.json)

Run `python3 -B replay.py | cmp - receipt.json` in
[`numerics/e100_redraw`](../numerics/e100_redraw/) with Python 3.10 and
NetworkX 3.1.
