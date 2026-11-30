# SSR-E03b saddle and cap incidence on the row-1 disk

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E packet, revision 1, repository baseline
`3d3099cedac41a04c7dbf37a92a7baf257703224`. The helper was dispatched as
gpt-6.2-sol/ultra. Serving telemetry beyond dispatch is unavailable. This
checks the fixed oriented smooth disk, two saved saddles and one near-state
projection of the signed +3 attachment. [Frozen
request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MARKED_COLLAR_20261130.md)
· [Exact receipt](receipt.json) · [Replay](replay.py)

## Actual curves and cap slots

Use outward radial time. In the carved exterior, the three outward
minima give 1-handles with dotted cap components $U_0,U_1,U_2$ named by
their slots just below the lower saddle. The outward lower saddle joins
$U_0$ and $U_1$ to intermediate component $I_0$, while $U_2$ continues
as $I_1$. The upper saddle joins $I_0$ and $I_1$ to the seed. The ordered
closures in the fixed inner replay are $U_1,U_2,U_0$ at moves 5, 8 and
9. This uses the explicit planar slot map across the midpoint and
keeps the orientations induced by the literal seed. The separate
trefoil $m$ remains at the outer collar.
[Upper movie](../row1_movie/stage_1.json) ·
[Lower movie](../row1_movie/stage_2.json) ·
[Joint collar](../row1_75/README.md)

For each outward saddle, choose its local 2-handle attaching circle
$\gamma$ as the boundary of a small disk transverse to the two sides of
the inward band. This is the circle made of two opposite pushoffs of
the outward band core with the short returns at its feet. The outward
core is the cross-section between the two band sides. The parallel
disk provides the local zero-framing. This uses the ribbon-exterior
construction for carved minima and saddle collars. [Nash–Stipsicz,
§2 and Figure 2](https://arxiv.org/pdf/1103.5571#page=3)

For the local model, straighten the two short black strands to
$(x,\pm1,0)$ and choose small $\epsilon,\delta>0$. Use the embedded disk
$x=a+\epsilon z$, $y^2/4+z^2/\delta^2\le 1$ in the band neighborhood,
oriented so the projection of its boundary goes counterclockwise.
It pierces each black strand exactly once. Its boundary has four
mixed crossings, with one under and one over on each strand, and
zero self-crossings. The replay inserts the exact four crossing slots,
checks planarity and reconstructs the original signed link on
forgetting $\gamma$. The resulting PD realizes the local disk
in the actual diagram, with its support away from other strands.

| Saddle | Two affected darts and their opposite ends | Transverse disk intersections in the induced orientations |
| --- | --- | --- |
| Upper, just below the 18-crossing split | $(17,1)\leftrightarrow(15,2)$ and $(17,2)\leftrightarrow(13,0)$ | $(-1,+1)$ on the two intermediate branches before their slot map |
| Lower, just below the 11-crossing split | $(10,1)\leftrightarrow(0,1)$ and $(10,2)\leftrightarrow(2,0)$ | $(+1,-1,0)$ in $(U_0,U_1,U_2)$ |

The lower circle has signed Hopf sublinks with each of $U_0$ and
$U_1$ individually. Indeed, its explicit disk meets each once, and
each is an unknot by the saved cap movie. Cutting the solid torus
exterior of $\gamma$ along this disk gives a ball with one proper
strand of the chosen sublink component. Capping that strand by the
short unknotted return gives its original knot type. Since it is an
unknot, the strand is boundary-parallel, and regluing gives a product
core in the solid torus exterior of $\gamma$. The pair with $U_2$ is
split because the same disk is disjoint from $U_2$. The upper circle
likewise has a Hopf sublink with the strand closing as $I_1$, since
$I_1$ survives the lower saddle and closes as $U_2$. These pairwise
geometric conclusions allow the indicated omissions of other
components.

## First missing marked passage

The circle on each saddle follows the first saved black RIII as an
actual allowed full-diagram move. The second saved move is an RII.
With the saddle circle included, the required bigon has two new corners
of that circle.

| Saddle | Second saved move's bigon | Actual decorated face |
| --- | --- | --- |
| Upper | $(13,3),(9,2)$ | $(21,2),(20,0),(9,2),(13,3)$ |
| Lower | $(6,2),(2,3)$ | $(14,2),(13,0),(6,2),(2,3)$ |

The supporting disks of these black RII moves therefore require a
transport of the indicated two mixed crossings. The test follows the
literal archived move order with the displayed inserted circles. It
stops at the first unsupported move in each stage. A cap spanning
disk in the full marked unlink presentation, together with a single
intersection of the desired attaching circle, still needs the
marked passage. In particular the Hopf sublinks alone leave the
placement of the other dotted components and surviving attaching
curves in that move undetermined. [Receipt for the decorated
stages](receipt.json) · [Geometric cancellation control](../../../notes/codex/SSR_E01_OLIVEIRA_SMITH_20261130.md)

The marked trefoil $m$ is at the outer collar. Its oriented near-state
PD has the three positive self-crossings $11,17,22$, linking number
$+1$ with the seed and the carried Seifert coefficient $+3$.
The edge of the next proposed pure triangle from $(3,2)$ to $(0,0)$
has actual intervening crossings $(23,1)$ and $(2,0)$. The seed is over
$m$ at the former and under it at the latter. The outer radial
presentation contains $m$ on the same specified disk exterior
boundary. A relative representative of $m$ in the punctured cap
presentation, with the framing and both saddle circles carried,
is the next missing input for testing its geometric belt
intersection. No geometric intersection count for $m$ with an
actual cap belt is supplied by that outer diagram. [Saved near
state and cusp markings](../row1_75/replay.json)

The exact replay uses SnapPy 3.1.1 and Spherogram 2.4.1 with Python
3.10.0 on Darwin arm64. It checks two inserted circles, one fixed
move pass for each and the specified near-state edge. It does no
move search. The byte-for-byte replay took 0.442 seconds and reached
115,965,952 bytes peak RSS. From this directory, `python -B replay.py | cmp -
receipt.json` replays all hashes, slots and diagrams.
