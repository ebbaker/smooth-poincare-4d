# SP4-IWP-E10 · The two-sheet boundary of the deleted ball

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The [frozen E10 request](REQUEST_E10_link.md) records
lead selection gpt-6.2-astra/ultra and bounded configuration
gpt-6.2-sol/ultra. Backend build and realized effort are unavailable.
Parent input `094e9818e098f44378a5c95bf6376a1caa0e4bf8`. Evidence is an
explicit calculation in one oriented smooth product box, conditional on the
attachment hypothesis. [E07](REQUEST_E07_product.md) · [E08](REQUEST_E08_deletion.md)

**Result.** With only the stationary sheet removed, boundary inclusion
induces an isomorphism on fundamental groups. With both sheets removed,
the commutator of a common-based boundary meridian basis is nontrivial on
the boundary and null in the box. It also stays nontrivial in an adapted
thin outside collar. This disproves the proposed arbitrary local
replacement of disk maps in that collar while keeping both sheets clear.

## Sheets and boundary link

Recenter the \(v\)-coordinate at \(a\). Take convex rounding near the edges
of the box, leaving the central positive \(x\)-end face unchanged. Write
\(d>0\) for the flat strip's height, \(R>1\) for that end, and use

\[
 C=K\cap\{y=u=0\},\qquad
 P=K\cap\{v=0,\ y=h(x,u)\},\qquad
 h(x,u)=d+\chi(u)(g(x)-d).
\]

Here \(\chi=1\) near zero and \(\chi=0\) near the \(u\)-ends, with
\(0\le\chi\le1\), and \(g=d\) near both \(x\)-ends. The coordinates
on \(C\) are \((x,v)\), and those on \(P\) are \((x,u)\).
Projection to \((x,y)\) has rank one on \(C\) and also on \(P\) near
\(u=0\) and the flat boundary strip. It displays the two arcs of the
Whitney bigon in \(u=v=0\). In the ambient orientation
\(dx\wedge dy\wedge du\wedge dv\), with the sheet orientations given by
their displayed coordinates, the ordered \((P,C)\) tangent determinant
at a root is \(g'(x)\). Thus the two intersections are transverse,
negative at \(-1\) and positive at \(+1\).

The boundary circle of \(P\) agrees with that of the affine section
\(y=d,v=0\). It bounds the cap
\(\partial K\cap\{v=0,\ y\ge d\}\), a disk on the boundary of the
convex three-dimensional section \(v=0\). The circle of \(C\) bounds
the cap \(\partial K\cap\{u=0,\ y\le 0\}\) by the same section
argument. The splitting sphere \(\partial K\cap\{y=d/2\}\) separates
the two caps into distinct three-balls. Thus the boundary is a split
unlink. Its complement has group \(F_2\) by van Kampen, with one
meridian in each ball based by a path from a common point on the
splitting sphere. Each punctured unknot complement contributes
\(\mathbb Z\), and the common thickened sphere is simply connected.
[Hatcher, Theorem 1.20](https://pi.math.cornell.edu/~hatcher/AT/ATch1.pdf#page=23)

## Test with only \(C\) removed

The box is star-shaped from its center, which is on the affine plane of
\(C\). A ray from that center through a point of \(K-C\) stays off that
plane. Radial motion to the first point on \(\partial K\) therefore
strongly retracts \(K-C\) onto \(\partial K-\partial C\). The boundary
inclusion sends the positively oriented boundary meridian to the
positively oriented interior meridian and is \(\mathbb Z\to\mathbb Z\),
\(1\mapsto 1\). This supplies a relative boundary replacement for disk
maps in \(K-C\) whose boundary already lies in \(\partial K-\partial C\).

## Test with \(P\) and \(C\) removed

At the positive crossing use the simultaneous transverse coordinates
\(q=y\), \(s=g(x)-y\), \(u\), \(v\). They are valid because
\(g'(1)>0\) and \(\chi=1\) near \(u=0\). The two local sheets are
\((q,u)=0\) for \(C\) and \((s,v)=0\) for \(P\). For small
\(\rho>0\), take the embedded product torus
\[
 (q,u)\in\rho S^1,\qquad (s,v)\in\rho S^1.
\]
Its common basepoint is \(m(t)=(t,g(t)/2,0,0)\), where \(t>1\) is
close to \(1\) and \(g(t)=2\rho\). Its two factor loops are meridians
of the distinct sheets. Their commutator bounds the characteristic
square of the torus, entirely in the two-sheet complement.
[Powell–Ray, §15.1, pp. 217–218](https://people.math.ethz.ch/~dkosanovic/24-FS/DET-book-chapter-15.pdf#page=1)

The common basing can be seen directly. Move both factors into the
slice \(x=t\), fixing \(m(t)\). For the \(C\)-factor hold \((q,u)\)
fixed pointwise as \(x\) increases to \(t\), with \(v=0\) and
\(y=q\). Then \(s=g(x)-q\ge\rho\). For the \(P\)-factor hold
\((s,v)\) fixed pointwise as \(x\) increases to \(t\), with \(u=0\)
and \(y=g(x)-s\). Then \(q\ge\rho\). Each homotopy misses both
sheets, and each ends at a round meridian in the slice. Shrink those
two circles within their transverse normal disks, adding short
whiskers along the segment from \(C\) to \(P\) through \(m(t)\).
Now transport both along the family of segments
\(0\le y\le g(x)\), \(u=v=0\), for \(t\le x\le R\), with
common moving basepoint \(m(x)=(x,g(x)/2,0,0)\). The segment
interiors are clear of both sheets. The circles can be chosen
uniformly small because \(\min_{[t,R]}g>0\). Take their radius below
the radius on which \(\chi=1\), with the \(C\)-circle in the
\((y,u)\) slice and the \(P\)-circle in the \((y,v)\) slice.
At \(x=R\) the circles and whiskers lie in the unchanged part of the
end face. The whiskers enter their respective splitting balls from
\(m(R)\), which lies on the splitting sphere.

Call these boundary meridians \(c\) and \(p\), oriented consistently
with the torus factors. Inverting a factor to use another orientation
convention gives the same conclusion. The boundary word
\(pcp^{-1}c^{-1}\) is freely reduced and nonempty. Its image in
\(\pi_1(K-(P\cup C),m(R))\) is trivial because the single basepoint
path \(m(x)\) carries both factors to the crossing torus. The
construction uses the local product at the crossing and the common
access strip to the split end. It is carried by any diffeomorphism
of this marked box, independently of the numerical shape of the lens
or the rounding away from the access strip.

Properness and the separate boundary germs provide an adapted outside
collar in which the sheets restrict to products of their boundary
circles with the collar interval. One may take the collar flow
tangent to the sheets near their disjoint boundary circles. The
exterior of the two sheets in this collar retracts onto their boundary
complement. Push the commutator to a positive collar level. The
torus square and transport homotopies give a disk map for it in the
box plus collar, while the free-group calculation excludes a disk map
entirely in the collar. The example concerns disk maps and requires no
embeddedness or framing assertion.

## Scope

The local commutator is a loop on this particular box interface.
The specified slope \(\lambda\) is a different loop, with its own
radial push-off at \(F\). Its class after deleting \(K\) and
retaining \(P\) must be read in the actual outer exterior, where
other relations may also kill this local commutator. The parent
three-sheet group omits \(P\) and computes nullity in that original
exterior. E10 makes no native placement or replacement disk. Return
any new outer-exterior group or filling construction to B02.
[Parent E27 and E29](../../../research-progress/REGISTER.md#b14-reopened-on-a-simultaneous-construction-2-december-2026)
