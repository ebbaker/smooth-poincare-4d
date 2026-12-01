# E130 · Slide across one dotted strand

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra. Actual
serving model and effort are unavailable. The input is the signed
128-crossing oriented regular three-sphere of #75, with the inherited
printed arrows and framings. Put $R=U_2$. The original signed gluing
has its inherited ordinary-precision qualification.
[Frozen B60 test](../research-progress/REGISTER.md) ·
[Full 128-crossing input](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

All 12 compatible oriented bands through one $U_0$ edge between
distinct original faces fail the marked meridian-extension test.
Each band slides $m(+3)$ over a reversed zero-framed parallel of
$\gamma_u$, keeping the rest of the link. Write $h$ for the resulting
framed core. Its incidence with $(U_0,U_1,R)$ is $(0,0,+1)$ and
its framing is $+3$. For the first band the character assigning
$-1$ to all four meridians over $\mathbb F_3$ gives dimensions 1
and 0 for the actual quartet and its meridian extension.
[Exact charts, route census and comparisons](../numerics/e130_one_dot_portal.json)

## The first two-face support

Read the clockwise faces with successor
$d\mapsto\operatorname{rotate}(\operatorname{twin}(d),-1)$.
The first band has these two original faces and three regular
midpoint positions.

| Position | Raw darts |
| --- | --- |
| Starting face | `31.2, 80.1, 83.0, 61.1, 38.3` |
| Terminal face | `80.0, 126.1, 128.2, 83.1` |
| Trefoil foot | `31.2 → 80.2` |
| $U_0$ portal | `80.1 → 83.1` |
| Upper foot before pushing off | `128.2 → 83.2` |

Choose arcs in the two face interiors with the prescribed feet
and matching transverse ends at the portal. Trim the upper end
to the adjacent right blackboard parallel of the printed upper
component. The upper projection has no self-crossings, so this
parallel has linking zero with the retained upper core. Narrow
the joining arc to a ribbon without a turn, holding its endpoint
widths in the projection plane. Dip the ribbon below $U_0$ near
the portal, leaving its short height transitions in the adjacent
empty faces. Its two projected rails cross the same $U_0$ edge
in opposite directions and both lie strictly below it. In the
printed direction of $h$, the outbound visit is `169.0` with
negative sign and the returning visit is `168.2` with positive
sign. The fixed $U_0$ curve reads their overpasses `168.1,169.1`
in that order. Thus the ribbon and all fixed curves are spatially
disjoint apart from the intended attaching feet.

Retain each original crossing, one new crossing for each of
the 26 upper visits displaced onto the parallel, and the two
portal crossings. In the quadrant at any old upper crossing, a
right displacement moves the new intersection toward the next
radial dart counterclockwise from the incoming upper dart.
This specifies whether the clone precedes or follows the old
crossing on the fixed branch. A left displacement uses the
opposite radial dart. Reverse the completed parallel and splice
at the regular foot with the two rails. The original signed
crossings keep their signs and the parallel's crossings take
the oppositely oriented signs. The resulting six-component
diagram has 156 crossings and 158 faces. Separating the two
rails and removing the copy restores every original visit and
sign. The complete signed linking matrix agrees with replacing
the row and column for $m$ by those for $m-\gamma_u$. The
framing formula gives $3+0-2\operatorname{lk}(m,\gamma_u)=3$,
also the self-writhe of the output. The two framed saddles
retain their inherited zero framings. [Kirby, Operation Two and
Figure 1.1](https://www.maths.ed.ac.uk/~v1ranick/papers/kirbycal.pdf#page=2)

For the first band the three centers miss the retained named
points and all four seam junctions. The portal lies on old $U_0$
material outside both lower rails. The right upper push introduces
projected subdivisions on the edges containing $H_-$ and $R_+$.
Those physical strands are stationary. The construction provides
a framed slide in the elementary diagram and the signed comparison
afterwards. The full relative placement of a surface across the
original seams would require its own certificate.

## Meridian comparison and finite coverage

If a spanning disk for $R$ clears both other dots and meets $h$
exactly once, that hit is positive by the incidence. Delete both
unchanged framed saddles. Trimming the disk at the hit gives an
embedded annulus along which $R$ shrinks to a small positive meridian
of $h$, fixing the other three cores. Compare the actual quartet
with the meridian extension of its own $R$-deleted base. The
local exterior of a trivial proper arc and its meridian contributes
a commuting pair, hence the Wirtinger presentation can
adjoin $r$ with $[r,y]=1$ for the base meridian $y$ of $h$.
The calculation also inserts a literal positive two-crossing Hopf
meridian into each base, giving the same twisted dimension as
the commutator presentation. The first literal control uses the
outgoing arc at crossing 5 and new positive crossings 170 and 171.
Its 88-crossing diagram erases precisely to the base. The actual
quartet has 126 generators. The two equivalent control presentations
have 87 and 88 generators respectively.
[Marked annulus argument](E126_FRAMED_FACE_SLIDES.md) ·
[Actual and literal control diagrams](../numerics/e130_one_dot_portal.json)

The enumeration canonically takes an $m$ boundary dart and a
$U_0$ boundary dart of one original face, crosses the latter
along its twin to a distinct original face, and then takes an
upper boundary dart with compatible orientation. It lists 12
ordered triples. Test one thin regular underpassing band for
each triple, with no turn and no further projected crossing.
The dimensions below are all at $(-1,-1,-1,-1)$ over
$\mathbb F_3$.

| Trefoil foot | Portal | Upper foot | Actual / meridian extension |
| --- | --- | --- | --- |
| `31.2` | `80.1` | `128.2` | 1 / 0 |
| `31.2` | `38.3` | `41.0` | 1 / 0 |
| `45.2` | `31.3` | `83.0` | 1 / 0 |
| `37.2` | `40.0` | `40.3` | 1 / 2 |
| `65.2` | `37.3` | `98.1` | 0 / 1 |
| `81.0` | `84.1` | `84.0` | 1 / 2 |
| `80.0` | `126.1` | `127.2` | 1 / 0 |
| `80.0` | `83.1` | `83.0` | 1 / 0 |
| `132.2` | `81.1` | `67.0` | 1 / 2 |
| `132.2` | `130.1` | `130.0` | 1 / 2 |
| `126.0` | `128.3` | `128.2` | 1 / 0 |
| `131.2` | `132.3` | `84.0` | 1 / 2 |

The discrepancy rules out the one-hit rim disk for each displayed
slide. Bands with additional portal crossings, a different sliding
core, or a different choice of overpass remain outside the test.
Reproduce the exact receipt with Python 3.10 and the standard library.

~~~sh
python3 -B e130_one_dot_portal.py | cmp - e130_one_dot_portal.json
~~~
