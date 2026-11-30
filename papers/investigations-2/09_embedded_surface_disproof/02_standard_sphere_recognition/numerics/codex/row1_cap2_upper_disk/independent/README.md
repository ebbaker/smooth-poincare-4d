# SSR-E03aa · independent upper cap-disk replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on `024650ca71a7`. Helper dispatched as `gpt-6.2-sol`/ultra.
Actual serving model and effort were unavailable. The checker reads the
normalized signed PD and proposed certificates by their recorded SHA-256
hashes. It implements the dart, face, and flow calculations independently
using the Python standard library. [Frozen request](../../../../../research-progress/handoffs/REQUEST_SSR_E03_CAP2_UPPER_REPLAY_20261130.md) · [Replay](replay.py) · [Receipt](receipt.json)

## Disk and signed intersections

The ordered upper diagram has 53 crossings. Following surviving material
strands on deletion of $I_0$ gives the 18-crossing diagram in order
$(I_1,m,\gamma_u)$. In both diagrams $I_1$ has one negative self-crossing,
label `0`. The smoothing occupies sectors `1` and `3`, with respective
normals down and up. Cutting the face dual along the cap leaves their two
interior regions and one exterior. The complete projected interior has
35 directed spectator edges in the full chart and 11 in the triple. The
replay matches every interior face, edge, and ordered crossing height.

Choose a crossing ball at `0` whose projection misses every spectator.
Take the sector-`3` lobe on the left and sector-`1` lobe on the right of a
local planar chart. After rescaling to fit the ball, the strip
$(s,\varepsilon t\cos(\pi(s+1)/2),\varepsilon t\sin(\pi(s+1)/2))$ for
$-1\leq s,t\leq1$ attaches to the two lobes along the end intervals
$s=\pm1$. The boundary at $t=1$ goes over the boundary at $t=-1$.
With strip orientation $ds\wedge dt$, the incoming under and over
boundary rays are slots `0` and `1`, respectively. The lobe orientations
match the strip on gluing, so the two disks joined by this strip form an
oriented disk. Rounding the attachment corners inside the ball preserves
the negative crossing and all spectator intersections. Exterior spectator
crossings can use heights $-2$ and $-1$ for under and over, with no additional
intersections over the lobe interiors. Each displayed puncture has nonzero
height slope along its oriented edge. Its intersection sign is the slope
sign multiplied by the lobe normal.

| Diagram and priority | Network vertices | Source flow and height cut | Unsigned counts | Signed totals |
| --- | ---: | ---: | --- | --- |
| Full, $(\gamma_u,m,I_0)$ | 48 | 1372 | $(4,2,1)$ | $(0,0,-1)$ |
| Full, $(I_0,\gamma_u,m)$ | 48 | 5222 | $(4,2,1)$ | $(0,0,-1)$ |
| Triple, $(\gamma_u,m)$ | 20 | 14 | $(2,1)$ | $(0,-1)$ |

Counts and signs are in spectator diagram order, $(I_0,m,\gamma_u)$ or
$(m,\gamma_u)$. Every signed puncture and its rational edge parameter is
recomputed. The two full-chart certificates use the same punctures.

## Scope of the bounds

The two-way weighted arcs charge the crossings of height zero forced on
interior edges. Fixed signs at cap crossings and the implication from an
above-zero underpass to an above-zero overpass give directed constraint
arcs. All three supplied flows satisfy capacities and conservation, and
their values equal the cuts obtained from the recorded heights. This proves
optimality in the specified two-lobe height family. The I0-first ordering
gives the four-puncture minimum for $I_0$ in that family.

In the oriented upper three-sphere, any smooth spanning disk for $I_1$
transverse to the spectators has at least one intersection with $\gamma_u$
because their linking number is $-1$. The directly extracted 14-crossing
$(I_1,m)$ diagram has rational Fox coloring nullity one, so the pair is
nonsplit. A disk missing $m$ would put $I_1$ in a ball disjoint from $m$.
Their linking number zero therefore forces at least two intersections
with $m$. The verified disks attain these two minima simultaneously in both
charts. Linking gives even parity for intersections with $I_0$. The stronger
four-puncture conclusion uses the lobe family. The signed intersection
sums hold for arbitrary transverse disks. No new lower-saddle transport or
handle cancellation follows from these regular-level certificates.
[Earlier Fox calculation and invariance argument](../../row1_cap2/README.md)

With Python 3.10.0, run `python3 -B replay.py | cmp - receipt.json` from this
directory.
