# E129 · Independent replay of the cofacial slide family

1 December 2026. Prepared for Edward B. Baker III with OpenAI
Codex on baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Use the signed
128-crossing #75 level in the oriented smooth three-sphere, with
the original component arrows and framings. The inherited
ordinary-precision qualification on the signed exterior applies.
[Raw PD and marking](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[E128 sweep](../numerics/e128_face_band_sweep.json) ·
[Producer](../numerics/e128_face_band_sweep.py)

The 27 compatible oriented cofacial bands all fail the marked
meridian-extension test. The affected recognition comparison is
a spanning disk for $R=U_2$ disjoint from both other dots and
meeting the slid attaching circle once. The conclusion concerns
this finite family on the original projection.

## From face ports to the framed slide

I rebuilt the edge involution from the repeated edge IDs of the
raw PD, checked it against the oriented cycles, and walked its
clockwise face orbits. The 512 darts give 130 faces in a connected
spherical rotation system. There are 27 compatible ordered
$(m,\gamma_u)$ port pairs on 24 distinct faces. Their face sizes
counted by port pair are 19 quadrilaterals, four pentagons and four
hexagons. Every candidate face boundary has distinct vertices, so
each pair has a regular embedded connecting interval in an empty
face disk. Reading the mark fractions at a dart or its reversed
mate gives the archived fractions, including the three
nonmidpoint selections that avoid marked positions.

The projection of $\gamma_u$ is a Jordan curve, so its small
blackboard parallel has zero framing. Choose the planar side
incident to the nominated face and give the parallel the reverse
orientation. At crossings with other strands it inherits the
upper curve's over/under height order, which can be kept strict by
taking the parallel sufficiently close. In the face, an untwisted
narrow ribbon can run between the selected regular $m$ foot and the
parallel. For two feet in a face disk, the arrows after reversal
must run in the same direction relative to the oriented face
boundary to give an oriented splice. Equivalently, exactly one of
the two original face darts is a printed incoming dart. At the
two feet the splice connects the outgoing end of the first
remaining strand to the incoming end of the second and vice
versa. This gives the oriented cycle formed by reading $m$ from
its arrival after the cut, and then the reversed parallel from
its arrival after the other cut. The open face contains no
projected strand. Height interpolation between the feet realizes
the ribbon on the specified embedding. Different regular foot
positions on the same open edges and untwisted arcs in the same
face give the same ordered underlying link type. The chosen foot
coordinates witness that each such type has a representative
with its feet off the listed marked points.

In the full slide keep the original upper circle and lower
saddle. The pushed-off framing of the slid circle $h$ is the
band sum of the pushed-off curves along a parallel ribbon. Its
linking with $h$ is the sum of the two original framings and
twice the signed mutual linking of the summands. The raw matrix
gives $\operatorname{lk}(m,\gamma_u)=0$, so the result is
$3+0=3$. The signed incidence of $h=m-\gamma_u$ with
$(U_0,U_1,R)$ is $(0,0,1)$. For the necessary disk test delete
both untouched framed circles. The resulting quartet then has
one visit from the parallel precisely where the old upper visit
was retained, with its incoming orientation and signs reversed
where required by the splice. I reconstructed the signed quartet
cycles and their three-component deletions directly and checked
that their edge involutions give connected spherical diagrams in
all 27 cases.

## Marked character comparison

If a disk spans $R$, misses $U_0,U_1$, and meets $h$ once, the
hit has sign $+1$. Shrink the rim using the once-punctured disk,
with the other three cores fixed, to a small positive meridian
of $h$. Thus the actual retained link would have the same
ordered meridian-marked group as the meridian extension of the
three-component deletion. The local ball around a straight
segment of $h$ contains a trivial proper arc and its meridian.
The exterior of the arc alone is a solid torus, and the extra
meridian is a core of it. Drilling that core gives a thick torus
and makes its two meridian generators commute. Gluing along the
annulus at the ball boundary gives the three-component
presentation with one new generator $r$ and relation
$[r,y]=1$, where $y$ is a positive meridian of $h$.
This derives the comparison for an arbitrary putative disk,
regardless of its projection.

For an independent rank reconstruction I numbered arcs along
each retained component and used one generator per underpass.
At a crossing with incoming, over and outgoing meridians
$x,y,z$, and oriented sign $e$, the relator is
$y^{-e}xy^ez^{-1}$. Write $X,Y$ for the character values on the
under and over components. The linearized boundary coefficients
at $(x,y,z)$ are
\[
\begin{cases}
(Y^{-1},(X-1)Y^{-1},-1),&e=+1,\\
(Y,1-X,-1),&e=-1 .
\end{cases}
\]
Coincident columns receive the sum. The control commutator
contributes $1-Y$ at $r$ and $\chi(r)-1$ at $y$.
Each row pairs to zero with the degree-one boundary whose
entry at $g$ is $\chi(g)-1$. Every reported character is
nontrivial, so this latter boundary has rank one. Ordinary
finite-field row elimination then gives $\dim H_1$ as the
number of generators minus the row rank minus one. The
generator counts are 124 for each actual quartet and 85 for
each meridian extension. This calculation uses the original
raw cycles and the listed characters, without importing the
producer's diagram or rank functions.

| Field | Character on $(U_0,U_1,R,h)$ | Actual dimension | Control dimension | Bands |
| --- | --- | ---: | ---: | ---: |
| $\mathbb F_3$ | $(1,1,2,2)$ | 3 | 2 | 7 |
| $\mathbb F_3$ | $(1,2,2,2)$ | 2 | 1 | 6 |
| $\mathbb F_3$ | $(2,2,2,2)$ | 0 | 1 | 2 |
| $\mathbb F_3$ | $(2,2,2,2)$ | 1 | 0 | 5 |
| $\mathbb F_3$ | $(2,2,2,2)$ | 1 | 2 | 6 |
| $\mathbb F_5$ | $(1,3,3,3)$ | 2 | 1 | 1 |

All ranks match the frozen receipt with SHA-256
`028aedf70b46249586ae3d8800d444392c80cc19c6f03fd15ddaa89aac3468ae`.
The mismatch is already present after deletion of the upper
and lower curves, so those spectators would not restore the
required disk. Bands using a different projection, crossing
intervening strands, running in a different framing class,
or changing the signed summands need new comparisons.

## E131 · Coarse rank comparison for an arbitrary band

In local coordinates around the saddle put the surface at
$p=q=0$ and the height at $u^2-v^2+p$. Removing the normal
disk tube gives boundary height $u^2-v^2+\epsilon\cos\theta$.
The boundary critical point with inward height derivative
positive has index two, and the other critical point can
be bypassed into the interior in decreasing height. Thus
the exterior has one relative 2-handle, and reversing the
movie gives one relative 2-handle at the other end. The
normal meridians of the oriented summands agree in the
cobordism, so scalar values $z,z^{-1}$ in the printed
orientations extend. The two end maps onto twisted $H_1$
are surjective with kernel dimension at most one. This
applies with and without $R$. For $z\ne1$, the meridian
extension adds one generator and one independent
commutator row, whose generator coefficient is $1-z$.
Its dimension therefore equals that of its base. Equal
post-saddle dimensions require the two pre-saddle
dimensions to differ by at most two. The independent
raw calculation reproduces the multiplicities at
differences $(-1,0,1)$ as $(1,6,1)$ over $\mathbb F_3$
and $(8,166,18)$ over $\mathbb F_5$. The two intervals
overlap for every tested character. This comparison
excludes no unrestricted band and gives no geometric
realization. [Band-independent comparison](../notes/E126_FRAMED_FACE_SLIDES.md#an-unspecialized-band) ·
[Exact multiplicities](../numerics/e131_saddle_intervals.json)
