# Single turn at puncture 6 with the upper saddle retained

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on `6945e9e9c890`. Bounded SSR-E03cy specified
`gpt-6.2-sol`/ultra. Exact serving telemetry is unavailable. The ambient
manifold is the oriented smooth regular three-sphere of the signed
row-1 #75 gluing. The disk orientation uses the printed arrow of
$I_1$, later $U_2$. The trace identification retains the
ordinary-precision qualification of its source.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_SINGLE_TURN_20261201.md) ·
[Exact receipt](receipt.json)

The simple single-turn boundary is conjugate to a positive meridian
on the positive-face trefoil arc in the exterior retaining $I_1$,
$m$ and $\gamma_u$. In the cut exterior it has a disk map with one
positive trefoil piercing and both saddle curves clear in the
postband chart, with the dotted daughters omitted as obstacles.
One attempted geometric realization of the upper relations uses
the projected bigon at 43 and 44. Its specified detour closure links
$I_0$ once in the move-4 diagram and links $U_0$ once for a common
extension to the signed 128-crossing postband chart.

## Joint presentation and the specified return

Write $g_j$ for the positive meridian immediately after the
undercrossing at normalized label $j$ in the printed direction.
Keep the rim $I_1$, trefoil $m$ and upper saddle $\gamma_u$ in the
presentation. At sign $s$ the relation is $g_j=o^{-s} i o^s$,
where $i$ and $o$ are the incoming understrand and overstrand
meridians. The normalized chart and the signed lobe heights fix
the following paths. [Wirtinger presentation, Przytycki, §3, Theorem 3.9](https://arxiv.org/pdf/math/0608172#page=17)

| Path | Underpasses in travel order | Word |
| --- | --- | --- |
| Old material $a$, from $2^-$ to $3^+$ | $11^-,18^-,17^+$ | $g_{42}^{-1}g_{46}^{-1}g_{48}$ |
| Reverse inward collar $b$, from $3^+$ to $2^-$ | $20^-,0^+,2^+$ | $g_{12}^{-1}g_{20}g_{22}$ |
| Stem of $Y$, from $2^-$ to puncture 6 | $2^-,0^-$ | $(g_{20}g_{22})^{-1}$ |

Take the short spokes from punctures 2 and 3 toward crossings 11
and 4. Their collar joins stop just inside the rim. The old arc
passes under the rim at 11 and over it at 4. The outward-going
branch of the rim at 11 lies after 42, while the over branch of
the twisted join at 0 lies before 42. The under branch at 0 has
a longitudinal inward copy on the half-twisted strip. Its copy
passes under the rim's over branch with the stored negative sign
in the printed direction. Base $Y$ at 2 and follow the forward
inward collar to the spoke along the trefoil edge ending at 3.
The trefoil stays below the disk on the open half-edge from puncture
6 toward 3. The small positive loop at $6^+$ therefore contributes
$g_{12}$. The collar and stem cross over the upper saddle at 43
and 44. The old arc has no upper-saddle projected crossing in this
chart. These choices give the full based words
$$
W=g_{42}^{-1}g_{46}^{-1}g_{48}g_{12}^{-1}g_{20}g_{22},
\qquad
Y=(g_{20}g_{22})^{-1}g_{12}(g_{20}g_{22}).
$$
The endpoint push along $Y$ in the abstract disk gives an embedded
return with the same physical endpoints. Its homotopy square appends
$Y$ to $b$ in travel order. The disk itself stays fixed, and the
interior of the old material interval misses it. Smoothing the
two corners gives the simple boundary considered here.
[Point-push convention](../row1_dot_push_check/README.md) ·
[Two-lobe height witness](../row1_cap2_upper_disk/independent/README.md)

The negative relation at 46 is $g_{46}=g_{42}g_{22}g_{42}^{-1}$,
so $WY=(g_{42}g_{22})^{-1}g_{48}g_{20}g_{22}$. The opposite
signs at 43 and 44 and their common overmeridian $g_0$ give
$g_{43}=g_{41}$. The negative relation at 41 is
$g_{41}=g_{20}g_{43}g_{20}^{-1}$, so $g_{43}$ and $g_{20}$
commute. The negative relation at 42 gives
$g_{42}=g_{43}g_{20}g_{43}^{-1}=g_{20}$. Consequently
$$
WY=(g_{42}g_{22})^{-1}g_{48}(g_{42}g_{22}).
$$
The understrand just after `48.0` is on the material interval
$6\to5$ on the positive side of the cut disk.
[Full signed paths and 18 relations](receipt.json)

## Basing in the cut exterior

The same generator $g_{48}$ is the overstrand `17.3` on the
positive-face material arc $P=6\to5$. The ball at 17 is exterior
to both lobes and the joining strip. From the negative-face
base near 2, follow $a$ to just before 17 and use a short path
from its understrand to the normal meridian disk of $P$ in that
ball. The prefix of $a$ is $q=g_{42}^{-1}g_{46}^{-1}$, which
equals $(g_{42}g_{22})^{-1}$ by the relation at 46. This bases the
actual positive normal meridian at 17 as $qg_{48}q^{-1}=WY$.
Both based loops are in the exterior cut open along $D$ after
pushing the return slightly into the negative side of the cut.
[Signed access check](receipt.json) ·
[Basing in the exterior retaining only the trefoil](../row1_pierced_cut/README.md)

Drill compatible tubular neighborhoods of $I_1$, $m$ and
$\gamma_u$ to obtain a compact exterior $M$. The portion $S$
of $D$ in $M$ is a properly embedded two-sided disk with three
holes. If its group failed to inject into $\pi_1(M)$, the
Loop Theorem would supply an embedded compression disk meeting
$S$ only on its essential simple boundary. The boundary encloses
a nonempty set of the three punctures in $D$. A set containing
the upper puncture has linking number of absolute value one
with $\gamma_u$. A set containing just one trefoil puncture
has linking number of absolute value one with $m$. The remaining
set contains both trefoil punctures and excludes the upper
puncture. After forgetting the upper component, glue the
compression disk to the outer annulus in $D$ and smooth to
obtain a spanning disk for $I_1$ disjoint from $m$. This contradicts
the signed nonsplitting check.
[Loop Theorem for a two-sided surface, Hatcher, Corollary 3.3](https://pi.math.cornell.edu/~hatcher/3M/3Mfds.pdf#page=60) ·
[Signed nonsplitting check](../row1_cap2/README.md)

The cut piece $C$ is connected, since it is the complement
of the three proper arcs in the cut ball, with collars.
Both face groups inject into $\pi_1(C)$ by their composites
into $\pi_1(M)$. Restoring the face identification gives the
HNN extension, which embeds the base group $\pi_1(C)$.
The equality of the specified based loops therefore holds
in $C$. A homotopy annulus mapped in $C$, capped by the positive
normal disk at 17, gives a disk map with one positive intersection
with $P$ and interior disjoint from the remaining carried disk,
the negative-face trefoil arc and the upper saddle. A thin collar
returns the pushed-in face edge to the prescribed simple return.
[HNN base injection and Britton normal form, Morozov and Schupp, §3](https://ems.press/content/serial-article-files/44364#page=6)

## The geometric trial at 43 and 44

Consider the detour of the upper component along
`44.0,39.0,40.3,43.0` and the rim segment traversed in reverse
from `43.3` to `44.1`. Join their ends by short connectors in
the crossing neighborhoods of 43 and 44. These neighborhoods
miss $I_0$ and $m$. The ring $J$ so obtained uses an upper and a
rim subarc. It is a spectator test for this proposed local move.
The rim is over the upper strand at both endpoints and the
two crossing signs are opposite.

The projected region is the union of the quadrilateral with
face darts `44.2,43.3,40.1,39.3` and the bigon with face darts
`40.2,39.2`. Their shared edge is `40.2→39.3` on $I_0$,
with inherited puncture $1^-$ at $2/3$ in the printed direction.
After deleting $I_0$ the union is the empty bigon for an ordinary
type-II deletion. With $I_0$ present, the detour runs under it at
39 and over it at 40, with sign $+$ at both visits. The closing
rim segment and the small end connectors have no $I_0$ crossings.
Thus $\operatorname{lk}(J,I_0)=+1$. Any spanning disk for this
fixed detour closure meets $I_0$.

There is a local spanning graph $F$ attaining the one intersection.
The region lies in the negative-normal lobe. The upper detour has
height $-1$ along its edges, and the rim has height zero there.
Truncate the two corners inside their crossing neighborhoods and
use short sloping connectors to the rim. Take a graph with height
strictly negative off the rim. The sole strand through the projected
interior is the dividing $I_0$ edge with height $-2+3t$ at printed
parameter $t$. For any $t_0$ sufficiently close to $2/3$ from
below, set the graph height on that edge by linear interpolation
between $(0,-1)$, $(t_0,-2+3t_0)$ and $(1,-1)$. The difference
from the strand height has strictly opposite signs on the two
sides of $t_0$ and nonzero crossing slope. Smooth the interpolation
and the graph near the corners while keeping the transverse hit.
The graph height extends across both faces by interpolation between
the prescribed negative heights and the rim height. Its interior
misses $D$ and lies on the positive side of this lobe. The $I_0$
hit is positive for the orientation of $J$ above.
[Face and height replay](receipt.json)

## Common lower-strip support

The cut-side disk map comparison transports with $D$, the fixed old
material interval, the rim and the two older framed curves. The
postband lower-belt disk has a small ball neighborhood in the
interior of the cut ball, disjoint from the boundary circle,
trefoil and upper saddle. Removing this ball from the drilled
cut exterior preserves its fundamental group by van Kampen on
the boundary sphere. The local meridian disk at the transported
point of $P$ can be taken disjoint from the ball. The two based
loops can be represented outside the ball, where their equality
gives an annulus map. Thus the one-piercing disk map can avoid the
lower saddle too. The lower-belt ball meets the rails, and the
map comparison omits both dotted daughters as obstacles.
[Lower belt placement](../row1_lower_strip_check/README.md)

The detour cap $F$ can also be carried through a choice of the
same ambient extension of the ordinary signed movie. Its only old
link interior hit can start arbitrarily close to $1^-$ on the
preceding side. The four initial upward access germs for the lower
feet project outside the negative lobe, so all four clear
$D\cup F$. At all five subsequent transfers the bottom subedges
miss the edge containing the transported puncture 1, and the
overpassing points used for slits lie on $I_0$ or $m$, away from
puncture 1. Both terminal foot edges miss its edge. There are
finitely many such tests, so choose the hit of $F$ close enough
that it follows the same open material neighborhoods away from
these subedges, crossing balls and feet.

The relative isotopies for the ordinary and slit rectangles then
apply to the compact union $D\cup F$. The thin alternate access
arcs and the meridional detours about the overstrands start clear
of the union. Sweeping the access arcs and transporting both
surfaces by the corresponding stationary-link isotopies clears
the new straight accesses for both. The same full-width rectangle
compression clears the two entire foot intervals, and the high
slab can be placed above both compact surfaces. In that common
extension the actual new rails and lower belt miss the carried
$F$. Its one hit lies on the old material of $U_0$ near the mark
`29.2→35.0` at $2/3$, and retains positive sign. This yields
$\operatorname{lk}(J,U_0)=+1$ for the specified transported
closure. The signed diagram, both feet, 21 material names, the
framed curves and closing handle are carried with the established
band placement.
[Access construction](../row1_lower_access_check/README.md) ·
[Transfer, foot and postband checks](receipt.json)

Using the 43/44 cap to sweep the upper detour along its fixed
rim closure encounters the positive $U_0$ piercing. The existence
of an embedded once-pierced interior for the simple return $bY$
with the required dotted and framed clearances remains open.

Run `python3 -B replay.py | cmp - receipt.json` in this directory.
The replay uses the Python standard library and verifies the input
hashes, full signed word and local detour support, and the finite
incidences for the lower-access construction.
