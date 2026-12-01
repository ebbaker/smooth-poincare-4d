# E139 · Filled peripheral replay of the surviving cofacial slide

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline 726be8d. Actual serving model and effort were unavailable.
Use the signed #75 oriented smooth regular three-sphere on the row-1
nested corner-13 B chart with the raw printed arrows. The signed
exterior identification retains its inherited ordinary-precision
qualification. The [raw input](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)
has SHA-256 prefix ae12a8c785b4bf6c. The [E134 panel](../numerics/e134_all_face_slides.json)
fixes the face, two foot midpoints and positive addition.

The specified slide yields a knot \(K=m+\gamma_\ell\) for which
every smooth transverse spanning disk of the actual \(U_1\) meets
\(K\) at least three times. The obstruction survives deleting every
spectator and applies even to disks allowed to meet the other dots.

## Signed splice on the original chart

The two raw foot darts \(51.1,140.2\) lie on the face with
successive darts
\[
(51.1,70.3,137.0,140.2,141.0,135.0,112.0,116.1,87.1).
\]
The printed trefoil foot edge is \(51.1\to70.0\) and the printed
lower foot edge is \(140.2\to141.1\). Both are outgoing along
the face traversal. Their regular midpoints give an untwisted
oriented band adding the lower parallel with its printed direction.
The actual lower cycle is a projected Jordan curve. Its face-side
parallel therefore uses the zero framing and copies all four lower
crossings, including the two with \(U_1\). The reader inserts the
four copies in the fixed cycles according to the side of that
parallel at each original crossing. It reconstructs the full 132
crossings, checks planarity and signed arrows, and recovers the
original diagram by unbanding and erasing the auxiliary parallel.
The framing of the slid curve is \(+3+0+2\operatorname{lk}(m,\gamma_\ell)
=+3\). The computed linking with \((U_0,U_1,U_2)\) is \((0,+1,0)\).
[Framed slide rule](E132_PORTAL_REPLAY.md#signed-slide-and-inverse)

## Meridian filling and the based comparison

Delete the two original saddle cores as spectators after the slide.
In the exterior of \(K\) and the three original dots, fill each
dotted boundary torus along its meridian. These meridional fillings
restore the deleted solid tubes in the original three-sphere and
leave \(S^3\setminus\operatorname{int}\nu K\). The preferred longitude
of \(U_1\), oriented along its printed arrow, becomes homotopic
to \(U_1\) itself through its restored tube. A self-framing correction
is a power of a filled meridian and gives the same word.

Use a basepoint above the entire projection, with an access
path to the \(U_1\) interval just after undercrossing \(17.0\).
Name the three positive knot meridians \(x_{10},x_{16},x_{21}\)
by the outgoing arcs of the three retained self-undercrossings, with
the same high basing for the meridian arcs. Follow the loop in the
printed \(U_1\) direction. Lowering its high lift to the curve
traverses a signed knot meridian at each undercrossing below \(K\).
An overcrossing contributes no such meridian. The usual local
positive-crossing convention gives \(x_o^{-s}x_a x_o^s=x_b\)
for the arc leaving an undercrossing with sign \(s\). This convention
assigns \(x_o^s\) to the longitude at that underpass.
The literal twenty-one-letter read has signed exponent sum \(+1\),
as required by linking. Its free reduction is
\[
            x_{10}\,x_{21}^{-1}\,x_{10}.
\]
The last three surviving visits occur at the copy of lower
crossing 141, then at 18 and 17. The reader tracks the lower copy
as crossing 144. Changing the start point or access conjugates
the full loop.

After removing all crossings except the knot's own, each of the
three remaining crossing signs is positive. The signed equations
read
\[
 x_{10}=x_{21}^{-1}x_{16}x_{21},\qquad
 x_{16}=x_{10}^{-1}x_{21}x_{10},\qquad
 x_{21}=x_{16}^{-1}x_{10}x_{16}.
\]
The explicit assignment, with rightmost permutations acting first,
is
\[
  x_{10}\longmapsto(1\ 2\ 3\ 4),\qquad
  x_{16}\longmapsto(1\ 3\ 2\ 4),\qquad
  x_{21}\longmapsto(1\ 2\ 4\ 3).
\]
The exact replay checks all three equations and sends the marked
longitude to \((1\ 2)\). All positive knot meridians are conjugate,
so their images are four-cycles. The different cycle types survive
arbitrary basing changes.

If a smooth transverse spanning disk of \(U_1\) had one hit on
\(K\), the linking \(+1\) would make that hit positive. After
omitting the other components, the punctured disk would provide
a free homotopy in the knot exterior from \(U_1\) to a positive
meridian of \(K\). The permutation computation excludes that
homotopy. The linking number makes the total geometric count odd,
hence it is at least three. This applies to the fixed cofacial
slide and leaves different slide paths outside its scope.

The [replay](../numerics/e139_survivor_replay.py) starts from the
raw signed chart. Its [receipt](../numerics/e139_survivor_replay.json)
records the full slide, all signed underpasses and all three relators.
The receipt SHA-256 is
a0abb3425b4fa77eac47984c4b8237ccca4784e2bec238562eb0fe39fa82055f.
