# SP4-IWP-E11 v1 · Exterior after the product inverse on the cap

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The request records selected lead
gpt-6.2-astra/ultra and worker launch gpt-6.2-sol/ultra. Independently
verified serving details are unavailable. Parent geometry is pinned to
`094e9818e098f44378a5c95bf6376a1caa0e4bf8`. The category is the smooth
oriented four-dimensional middle level with the prescribed puncture and
protected end collars excluded. This is a check of the stipulated
product box and fixed truncation.
[Frozen request](REQUEST_E11_new_exterior.md) ·
[Product movie](RETURN_E07_product.md) ·
[Ball deletion with one sheet](RETURN_E08_deletion.md) ·
[Two-sheet box and pre-inverse seam kernel](RETURN_E10_link.md) ·
[Parent radial collar and framing](../../../manuscript/common_torus.tex#L157)

## Spaces and marked loop

Write \(X\) for the protected level, \(r_L\) for the rim radius, and
\(Q_r=X\setminus\operatorname{int}N_r(F)\) for the fixed truncation.
Here \(N_r(F)\) is the tubular disk bundle of radius \(r\), with
\(r_L<r\) and \(r\) in the original radial collar below the clearance
of the original noncollar disk. Use the same \(Q_r\) throughout.
Let \(P^-\) be the endpoint cap and put
\[
Y^-=Q_r\setminus(B_1\cup C_3\cup P^-),\qquad
U=Y^-\setminus K
  =Q_r\setminus\bigl(K\cup B_1\cup C_3\cup(P\setminus K)\bigr).
\]
The second equality uses stationarity outside \(K\). The box and its
seam collar miss the truncation and all held data apart from the specified
\(C_3\) and cap strips. The retained annulus is
\(A_r(\theta,t)=\Phi(\lambda(\theta),t n(\theta))\), \(0\le t\le r\).
It misses \(K\) and the stationary cap by the stipulated original collar
clearance. Its outer circle \(\ell=A_r(\cdot,r)\) lies on an exposed
smooth \(F\)-face of \(U\). Fix the given basing to \(\ell\) there,
or represent it by a short push-off and the track of that push-off.

Under these hypotheses, inclusion induces an isomorphism
\(\pi_1(U)\to\pi_1(Y^-)\) in the component of the based loop.
The class of \(\ell\) vanishes in \(Y^-\) exactly when there is
a smooth immersed replacement disk with the same radial annulus,
relative framing and positive singleton on \(L\), whose body lies
in \(U\) and meets the truncation face only in its collared boundary.

## The endpoint tangle and the seam map

In the E10 convention with the translated coordinate \(v\) recentered,
\(C_3\cap K\) is the \((x,v)\) strip \(y=u=0\) and the moving
strip is a graph in \((x,u)\) at \(v=0\). Consequently the two strips
can meet only at \(u=v=0\) and a zero of the moving height. Fix the
endpoint sign so the height \(h(x,0)\) is positive everywhere in
the box, as is the boundary height \(b>0\) of the moving strip. This is
the stationary end-side convention of E10, with the sign of the E07
height reversed if needed. The endpoint graph is stationary at height
\(b\) near the boundary in the stipulated box. Interpolate
\(h(x,u)\) linearly to \(b\). Every intermediate patch is a graph,
and for \(u=0\) its height stays positive. This is an isotopy off
\(C_3\), relative to the product seam, to the flat disk
\(y=b,v=0\). The product sides are fixed near the graph boundary, so
the calculation can be made before corner rounding and carried to the
rounded pair. Extending this endpoint straightening in a tubular
neighborhood of the graph tracks gives a pair diffeomorphism fixing the
stationary disk and the seam.

For the flat pair, split the ball by the three-ball section
\(\Sigma=K\cap\{y=b/2\}\). Each half contains one planar proper disk.
In a convex rounded product box each such half is a ball, and radial
normalization from a point in the planar disk identifies this half as a
pair with a round ball and its equatorial disk. The complement of
that disk and its boundary exterior each have fundamental group
\(\mathbb Z\), with the inclusion sending the meridian to the same
meridian. Indeed, writing \((z,w)\in\mathbb R^2\times\mathbb R^2\)
with the disk at \(w=0\), both groups are read by \(w/|w|\).
On the seam of the round half this is the projection
\(\operatorname{int}D^2\times S^1\to S^1\). In the half it is a
homotopy equivalence by shrinking the disk coordinates and expanding
the normal radius. For each half, passing from its outer boundary piece
to its whole boundary exterior attaches \(\Sigma\) along
\(\partial\Sigma=S^2\), so this attachment induces a fundamental-group
isomorphism. Gluing the two halves in the interior uses the contractible
\(\Sigma\), and gluing the outer boundary pieces uses \(S^2\).
Van Kampen therefore gives the boundary-to-ball map
\[
\pi_1\bigl(\partial K\setminus(\partial(C_3\cap K)\cup\partial(P^-\cap K))\bigr)
\xrightarrow{\ \cong\ }
\pi_1\bigl(K\setminus(C_3\cup P^-)\bigr),
\qquad F(m_C,m_P)\longrightarrow F(m_C,m_P).
\]
Use a seam basepoint on \(\partial\Sigma\) and the same paths into
each half on both sides. The angular circles have the same normal
orientation before and after inclusion. This proves the map on both
based meridians.
[Van Kampen, Hatcher §1.2, Theorem 1.20](https://pi.math.cornell.edu/~hatcher/AT/ATch1.pdf#page=23)

On the punctured seam of \(K\), use a two-sided ambient collar respecting
the two disks. It can be made by flowing a field transverse to
\(\partial K\) and tangent to the sheets at their boundary circles.
The collars for the two circles can be chosen disjoint. Inserting the
seam face on the outside of the closed ball, or pushing the face slightly
outward, gives the same fundamental group as \(U\). Thicken both
pieces slightly into the seam to apply van Kampen with intersection the
punctured seam up to retraction. This seam and the inner exterior are
connected. The pushout along the displayed isomorphism induces the
claimed isomorphism by the actual outside inclusion. If the component
of the loop is disjoint from the seam, it is unchanged by the gluing.
The \(\ell\) basing can be kept fixed in \(U\).

## Both directions and the relative data

If an admissible replacement disk exists, truncate it at \(r\). Its
body with boundary \(\ell\) maps to \(U\), proving nullity there
and hence in \(Y^-\).

Conversely, nullity in \(Y^-\) implies nullity in \(U\) by the
outside isomorphism. Continue the radial parametrization slightly past
\(r\) near \(\ell\), into \(U\) and off its boundary. This continuation
is available in the original germ after shrinking it, since \(K\), the
cap and the deleted sheets miss that germ near \(\ell\). The short
track carries the nullity to the pushed-off loop.
A nullhomotopy with this collar can be chosen with interior strictly
outside \(N_r(F)\). In detail, a nullhomotopy has compact image in
\(U\), and a small push in the smooth boundary collar on a neighborhood
of its image moves any boundary contacts into the interior. This can
be done fixing the pushed-off loop, which is already interior. Attach
the prescribed short radial continuation and smooth relative to a
smaller collar of \(\ell\). Relative smooth general position for a
two-dimensional domain in dimension four gives an immersion with only
transverse interior double points. Rank-drop jets have codimension
three, the double-point locus has expected dimension zero, and the
triple-point locus has negative expected dimension. The body stays on
the exterior side, and a sufficiently short prescribed collar is free
of other branches by compactness of the domain away from the boundary.

Reattaching the exact \(A_r\) is smooth because the collar uses the same
radial parametrization on both sides. The interior of the body cannot
meet \(A_r\), which lies on the deleted side except for its outer
circle. The entire \(L\) lies on the deleted side, since \(r_L<r\).
Thus the same positive transverse intersection in \(A_r\) is the sole
\(L\)-intersection. The boundaries and seams of the cap, the puncture
and the protected collars have the prescribed exclusions.

The ambient spin structure restricts from \(S^2\times S^2\).
For the reattached disk and the fixed conormal \(s\), the boundary
frame with the tangent to \(\lambda\), radial direction and the oriented
normal frame whose first vector is \(s\) is unchanged. Its nonclosed
spin-lift indicator is \(1+e(\nu D,s)\) modulo two, since the tangent boundary
frame turns once in a disk trivialization and the normal frame turns by
its relative Euler number. The original framed disk has this indicator
equal to one. The replacement therefore has even relative Euler number.
In a small ball around an interior embedded patch, a kink with double
point sign \(\sigma\) changes \(e\) by \(-2\sigma\) while retaining
the boundary push-off. This follows from the relative push-off formula
\(e+2\sum\sigma\). There are clean patch balls in the exterior body
away from the collar, the deleted sets and the finitely many double
points. Finitely many kinks of the needed sign give \(e=0\) so the
prescribed normal framing extends. The fixed annulus and its singleton
are unaffected.
[Parent parity calculation](../../../manuscript/common_torus.tex#L205) ·
[Relative cusp change, Kasprowski–Powell–Ray–Teichner, proof of Theorem 2.32(4)](https://www.maths.gla.ac.uk/~mpowell/surface-embedding-01-02-23.pdf#page=20)

## Exact scope of the test

The truncation proviso is a common cut on both sides of the isomorphism,
with \(\ell\) on an exposed smooth face and a short outward continuation
in \(U\). The whole rim must be excluded from the allowable body and the
retained annulus must already have the prescribed clearance. The stated
radius and marked germ supply these conditions. A version that tests
\(\ell\) in the untruncated cap exterior needs, in addition, that
triviality of this class there implies its triviality in the truncated
exterior. The box calculation concerns only the boundary of \(K\).

The unresolved assertion is \([\ell]=1\) for the fixed based word in
this new cap exterior. The cyclic group of the three-sheet exterior
forgets the cap. Restoring the pre-inverse intersecting strips kills the
mixed-meridian commutator of E10 in the local box, whereas the new box
preserves that local word. Its image in \(U\) can already be trivial by
relations elsewhere. If the original \(D\) avoids the original cap and
has its body outside the same truncation, it gives nullity of \(\ell\)
in the pre-inverse glued space. The class in the outside group still needs
to be read there. The criterion requires triviality of the one marked
loop and places no commutativity requirement on \(\pi_1(U)\).
