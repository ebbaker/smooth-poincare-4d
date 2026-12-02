# SP4-SHC-E21 · Independent replay of the changed lower dual

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. The non-author reader was configured GPT-6.2 Sol
with ultra reasoning effort. Independent serving telemetry is unavailable.
Repository baseline `63512a30ce677b86941a2eee5d5ac670618195cf`. Smooth oriented
category, on the fixed residual level of the marked native filling. The
review checks existence arguments and exact group arithmetic. It supplies
no parametrized attaching-isotopy movie or formal verification.
[Issued request](REQUEST_E21_RELAXED_REPLAY.md)

| Input read | SHA-256 prefix |
| --- | --- |
| [E17 final marked complement](../../notes/E17_FINAL_DUAL.md) | e1174e5379714f23 |
| [E19 new embedded dual](RETURN_E19_RELAXED_DUAL.md) | b500ec50d6390825 |
| [E20 three-factor witness](RETURN_E20_THREE_FACTORS.md) | 02d30bd73031ade5 |

The [frozen five-factor construction](REQUEST_E19_RELAXED_DUAL.md) and
[three-factor arithmetic test](REQUEST_E20_THREE_FACTORS.md) have the
same peripheral input. Both produce embedded square-zero spheres with
one positive crossing of the lower belt. The three-factor case has
exactly three auxiliary crossings and attains the minimum with the
lower belt and auxiliary sphere held. The original upper attaching
sphere still requires a smooth attaching isotopy.

## Peripheral input and the two identities

Use \(A=Z'_1\) in the native cap order and \(T=T_y\). Inverse surgery
along \(A\) inserts \(S^1\times D^3\) along the \(A\)-seam in the drilled
complement. The seam inclusion into that product is an isomorphism
on fundamental groups. It takes the positive normal meridian of
\(A\) to the positive longitude of the product, the orientation of its
actual core \(K\). Thus the base four-manifold after this surgery is the
specified \(S^4\), the carried \(T\) remains disjoint from the tube, and
in its exterior
\[
 Q=\langle x,y\mid yx^2y^{-1}=x^3\rangle,\qquad
 [K]_{\mathrm{free}}=[m]_{\mathrm{free}},\qquad
 m=x^{-1}y^2xy^{-3},\qquad \mu_T\sim y.
\]
Changes of whiskers give conjugation. Deleting the protected coordinate
balls and their larger collars preserves this group, since the balls
are attached along simply connected \(S^3\) collars.
[E17 peripheral calculation](../../notes/E17_FINAL_DUAL.md) ·
[E18 independent replay](RETURN_E18_IMPASSE.md#marked-complement-before-and-after-the-first-cancellation)

The literal five-factor word is \((x^{-1}yx)^2(y^{-1})^3\), with signs
\((+,+,-,-,-)\). For the three-factor product let \(u=x^2yx\). Expand
\((x^{-1}yx)(uy^{-1}u^{-1})(x^{-3}y^{-1}x^3)\) and simplify:
\[
\begin{aligned}
&x^{-1}yx^3yx y^{-1}x^{-1}y^{-1}x^{-5}y^{-1}x^3\\
={}&x^{-1}y^2x^3 y^{-1}x^{-1}y^{-1}x^{-5}y^{-1}x^3\\
={}&x^{-1}y^2x^3 y^{-1}x^{-1}y^{-1}x^{-3}y^{-1}\\
={}&x^{-1}y^2x^3 y^{-1}x^{-3}y^{-2}\\
={}&x^{-1}y^2xy^{-3}.
\end{aligned}
\]
The substitutions, in order, are \(x^3y=yx^2\),
\(y^{-1}x^3=x^2y^{-1}\), and \(y^{-1}x^{-3}=x^{-2}y^{-1}\) twice.
This checks the based identity independently of E20's search.
Its signs are \((+,-,-)\). The height \(y\mapsto1,x\mapsto0\)
forces a signed meridian sum of \(-1\) and an odd number of factors.
The marked cyclic lengths five and one exclude a one-factor identity.
The minimum for the word is therefore three.

## Embedded disks and boundary isotopy

Choose one small normal fiber disk \(D_i\) of \(T\) for each factor,
with distinct centers, pairwise disjoint, and orient it by that factor's
sign. Choose paths at a fixed angle on the boundary of the product
tube to transport its positive fiber meridian. Prepending the
conjugators to these paths gives whiskers \(\omega_i\) with
\(\omega_i(\partial D_i)\omega_i^{-1}\) equal to the corresponding
based factor. The whiskers themselves need not be disjoint.

Choose a short cluster of boundary intervals on \(D_1\) and one
interval on each remaining disk. Let the path class of the band core
from the central disk to disk \(i\) be \(\omega_1^{-1}\omega_i\)
with the endpoint intervals joined by short oriented boundary
paths. A relative perturbation gives disjoint embedded arcs with
interiors in the exterior of \(T\), away from the five or three disks
and protected balls. The dimensions \(1+1<4\) and \(1+2<4\) give
disjointness of the arc interiors from each other and the disks,
respectively. The attaching endpoints and local departures may be
chosen before the perturbation. A product strip along each arc
exists with the prescribed endpoint directions. The normal
three-plane bundle over the interval is trivial, and its unit sphere
is connected, so the chosen endpoint directions of a strip can be
joined with the orientations required for an oriented band sum.
Thin strips and smoothing near their ends preserve the clearances.

Place the intervals in the cyclic order of the intended factors
and begin the boundary traversal just after the cluster. Collapsing
the short attaching intervals in their boundary collars reads
\(\partial D_1\) followed by the excursions \(b_i(\partial D_i)b_i^{-1}\)
in order, where \(b_i\) is the band path. Whiskering by \(\omega_1\)
gives the based ordered product. The oriented union is a disk
because the band graph is a tree. The only crossings with \(T\)
are the signed ones at the centers of the normal disks.

The boundary of this disk and the positively parametrized literal
\(K\) are freely homotopic in the punctured exterior of \(T\).
Fix endpoint embeddings and make the homotopy constant in short
time collars. Relative transversality eliminates both zero circle
derivatives, of expected dimension \(2-4\), and coincidences of
distinct points at the same time, of expected dimension \(3-4\).
The resulting family is an isotopy. A compactly supported extension
of its velocity field in the exterior transports the disk to
one bounded by \(K\). Its compact track lies away from \(T\) and
the protected collars. Thus it extends by the identity there
and leaves all signed crossings unchanged.
[Gay–Kirby, Geom. Topol. 11 (2007), §4.1, p. 2095](https://msp.org/gt/2007/11-4/gt-v11-n4-p03-p.pdf#page=21)

## Capping in the held framing and removing self-intersection

In the original surgery chart \(\Psi(\theta,z)\), parametrize an
inward collar of the resulting disk by a nonnegative boundary
parameter \(h\). The normal component is \(z=h\,v(\theta,h)\)
after reading \(\theta\) from the chart, with \(v(\theta,0)\ne0\).
This follows because the inward disk direction is linearly
independent from the tangent to \(K\). Thus \(r=|z|=h|v|\) is a
smooth inward parameter with positive derivative at the boundary,
and the disk is a graph \(z=r\,p(\theta,r)\) on a uniform short
collar. Replace \(p(\theta,r)\) by \(p(\theta,r\chi(r))\) with a
cutoff \(\chi\) equal to zero near zero and one farther out.
The coordinates \((\theta,|z|)\) preserve injectivity. Shrink the
collar and then the tube radius so the disk away from the collar
misses the tube, using compactness and embeddedness. The changes
take place away from \(T\) and the protected collars.

The truncated disk now has the boundary graph
\((\theta,p(\theta,0))\) on the radial seam, with \(p\) constant in
the radial direction on the remaining edge. The loop in \(S^2\)
has a smooth extension \(g:D^2\to S^2\), stationary in the radial
collar of the edge and constant near the center. This uses
\(\pi_1(S^2)=0\), followed by a smooth reparametrization at the
bounds of a nullhomotopy. The cap graph
\((w,g(w))\subset D^2\times S^2\) is embedded and has one transverse
crossing with the belt \(A=\{0\}\times S^2\). The product-radial
germs match on both sides of the seam. Shrinking the source tube
only reparametrizes radius between its boundary and a wider
exterior collar. Using the identity on \((\theta,p)\) and on the
cap near its central belt identifies the surgery with the held
one without changing its normal framing. The graph supplies
an actual embedded sphere, while the framing of the closed sphere
is determined by the next calculation.

With the disk oriented to read positive \(K\), the cap graph
has the opposite orientation to the normal disk of \(A\) with
that same positive meridian. Reverse the composite sphere.
It now has \(C_0\cdot A=+1\). Reversal turns the sign lists of the
disk intersections into \((-,-,+,+,+)\) and \((-,+,+)\).
In either case \(C_0\cdot T=+1\).

The intersection form of the fixed \(Y_1\) is even, so \(C_0^2=2k\).
Take \(|k|\) distinct parallel copies of \(A\) at nonzero small
\(w\) in the cap, all oriented by \(-\operatorname{sgn}(k)\) when
\(k\ne0\). The graph meets each once. The copies and all resolving
balls can be chosen disjoint from \(A,T\) and the protected collars.
Resolve each point by an oriented annulus in complex coordinates
with the ambient product orientation. Take the \(z\)-disk with its
complex orientation and the \(w\)-disk with the complex orientation
for a positive crossing and its reverse for a negative crossing.
The annulus \(zw=\epsilon\) or \(z\bar w=\epsilon\), respectively,
oriented by its \(z\)-projection, matches both disk orientations.
Cut it off into the product collars. Each resolution
joins a different sphere to the connected surface, so the result
is a sphere. Its class is \([C_0]-k[A]\). Since \(A^2=0\) and
\(C_0\cdot A=1\), the square is \(2k-2k=0\). The normal Euler number
is therefore zero, which trivializes the oriented normal plane
bundle over the sphere. Oriented trivializations are homotopic
because \([S^2,SO(2)]=0\). Both geometric counts persist.

This yields \(C_5,C_3\) with one positive crossing of \(A\) and
respectively five or three geometric crossings of \(T\). The relation
\([T]=[A]\) gives odd count for any such candidate. If it had one
crossing with \(T\), deleting the two preimages would identify
the two drilled meridians up to sign and conjugacy, against E17.
Thus the three-point count is also minimal for the embedded
framed representative on this held level.
[E17, parity and annulus exclusion](../../notes/E17_FINAL_DUAL.md)

## The remaining attaching isotopy and the two controls

The actual attaching \(B\) and \(C_3\) are square zero and each has
algebraic intersection \(+1\) with \(A\). In the basis \(A,C_3\)
of the hyperbolic plane those conditions imply that \([B]=[C_3]\).
Deleting the protected balls keeps \(\pi_1=1\) and leaves \(H_2\)
unchanged, so Hurewicz gives a homotopy in the protected-ball
exterior. The existing attaching sphere still needs an isotopy.
The ambient isotopy used above changes only
the boundary of a disk in the lower \(S^4\), before capping and
forming the new framed sphere.

One conditional route is a common embedded square-zero transverse
sphere for \(B,C_3\) in the protected-ball exterior. Gabai's
Theorem 1.2 would then give an isotopy of the spheres. Compactness
of the track permits a supported ambient extension there. Transport
the original tubular framing along the isotopy, which puts the actual
upper attaching sphere in geometric position for Milnor cancellation.
The present \(A\) is a dual only of \(C_3\) in this comparison, and
\(T\) is a dual only of \(B\). Each meets the other input at least
three times. The E17 obstruction concerns the simultaneous pair
\(A,T\), whereas this conditional criterion concerns \(B,C_3\).
No common dual for \(B,C_3\) or attaching isotopy is exhibited here.
[Gabai, Theorem 1.2, p. 609](https://web.math.princeton.edu/facultypapers/Gabai/Light.Bulb.pdf#page=1) ·
[Milnor, First Cancellation Theorem 5.4](https://www.cjhb.site/Files.php/Books/Topology/John%20W.Milnor/%28PUP%29%20Lectures%20on%20h-cobordism%20Theorem%20%28v3-2023%29.pdf#page=41)

The Poincaré spin retains the binary icosahedral group after the
coordinate punctures. The Higman homology four-sphere retains the
infinite Higman group. Neither admits the simultaneous generating-loop
contractions used for E10. The original boundary inclusion in each
Kervaire filling kills its nontrivial fundamental group. Local
bands and capping can be tried where the required peripheral and
framed surgery data are supplied, but the residual native level
and its square-zero adjustment were not constructed for either
control. [E10 controls](RETURN_E10_TRADE.md#controls-and-record) ·
[Kervaire, Theorem 3, p. 70](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kervsmoo.pdf#page=5)

The positive claim for a new embedded square-zero representative
survives the review. The final geometric cancellation on the
original trace depends on identifying such a representative with
the existing framed attachment by a supported smooth move.
