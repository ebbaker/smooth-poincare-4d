# E137 · A filled longitude obstructs the surviving lower slide

1 December 2026. Prepared for Edward B. Baker III with OpenAI
Codex on baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra.
Actual serving model and effort are unavailable. Use the signed #75
postband level in the oriented smooth three-sphere and its printed
orientations. The inherited ordinary-precision qualification on
the signed exterior applies.
[Raw signed PD](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[Exact certificate](../numerics/e137_filled_slide_longitude.json)

**For the cofacial slide $s=m+\gamma_\ell$ with ports
`51.1, 140.2`, every transverse spanning disk for $U_1$ meets $s$
at least three times.** In the complement of $s$ alone, the actual
$U_1$ core and a positive meridian of $s$ have nonconjugate images
in $S_4$. The obstruction allows arbitrary intersections with
the other two dots and both untouched framed curves.

## Marked quartet and necessary equality

Starting at `51.1`, the clockwise face on the original level is

```text
51.1, 70.3, 137.0, 140.2, 141.0, 135.0, 112.0, 116.1, 87.1
```

The two feet have edge mates `70.0` and `141.1`, respectively.
Both midpoints avoid the named sites. The boundary of this face is
simple, and the two port directions give the printed orientations
on both summands. The projection of the lower circle has no
self-crossing, so its sufficiently close face-side blackboard
parallel has zero framing. A thin untwisted band through the face
gives the specified slide with framing $3+0+2\operatorname{lk}
(m,\gamma_\ell)=3$ and signed dot incidence $(0,1,0)$.
For the necessary quartet retain $U_0,U_1,R,s$, deleting the two
untouched framed curves. The reduced projection is the oriented
$ m $ cycle cut at its nominated foot followed by the cut lower
cycle. The parallel is collapsed to the lower projection after
deletion of the original lower curve. Keeping each crossing with
two surviving visits gives 102 signed crossings.

Suppose a transverse disk bounded by $U_1$ has one $s$ hit.
The sign must be $+1$ by $\operatorname{lk}(U_1,s)=1$. Delete
a small subdisk around that intersection. The remaining annulus
gives a free homotopy in the exterior of $s$ from $U_1$ to
its positive meridian. Start in the quartet exterior and fill
the three dotted tubes meridionally. This is the ordinary
exterior of $s$ in the same three-sphere. The preferred
longitude of the $U_1$ tube becomes the core $U_1$ through the
radial annulus inside the restored tube. Its image must
therefore be conjugate to a positive $s$ meridian in any
representation of this filled group.

## Exact finite representation

Name each positive Wirtinger arc by the undercrossing after
which it starts. With incoming arc $x$, over-arc $y$, outgoing
arc $z$, and printed sign $e$, the relation is
$y^{-e}xy^ez^{-1}=1$. The oriented $U_1$ cycle has no
self-crossing, so the ordered product of over-meridians
at its underpasses is the preferred longitude without
writhe correction. Use the high basing at the outgoing arc
of its last printed underpass. After sending the three dot
meridians to the identity, its signed word in raw arc numbers is

```text
10 -22 125 -74 133 -120 -114 89 -110 56 100
136 -60 37 -3 60 -60 60 -136 87 -47
```

The certificate assigns three explicit permutations of
$\{0,1,2,3\}$, respectively $[1,2,3,0]$, $[1,3,0,2]$,
and $[3,2,0,1]$, to the 52 arcs of $s$. Each bracket lists
the images of $0,1,2,3$ in order. All 50 dot-arc meridians
map to the identity. Independent of any simplified
presentation, the replay substitutes these permutations
in each of the 102 original quartet relators. Its products
use the rightmost map first. All relators hold, and the
dot tubes have meridional fillings because all their meridians
are killed. The longitude maps to $[3,1,2,0]$, a transposition.
The positive meridian on arc 140 maps to $[3,2,0,1]$, a
four-cycle. Conjugation, inversion of either orientation,
and moving the basepoints cannot change these cycle lengths.
Hence the once-pierced annulus cannot exist. Algebraic
intersection one gives an odd positive geometric count, so
excluding one gives a floor of three for this slide.

Run `python3 -B e137_filled_slide_longitude.py | cmp - e137_filled_slide_longitude.json`
from the numerics directory. The replay uses the standard library
and the pinned signed raw diagram.
[Replay](../numerics/e137_filled_slide_longitude.py)
