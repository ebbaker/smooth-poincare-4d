# PHI-E09 · Replay of the order-17 prism exterior obstruction

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual serving variant and effort unavailable.
The [frozen E09 request](../research-progress/handoffs/REQUEST_PHI_E09_20261202.md)
specifies gpt-6.2-sol/ultra. Checkout
`63512a30ce677b86941a2eee5d5ac670618195cf`. Reviewed
[B05](../notes/B05_MARKED_PRISM_COVER_20261202.md) at SHA-256
`ce60687b50e41b1f2a0925fd70ef31eb1b56c4a15c0cd7283136abfb29537584`.
Owner inputs [E39](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md),
[E79](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E79_EVEN_TRANSFER_REPLAY.md)
and [E80](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E80_FIBRE_ROTATION.md)
have SHA-256 prefixes `566185d2f1c515a7`, `f4695b78caec92270` and
`d3757c57a145a97c`. The relative consequence uses
[B02](../notes/B02_ONE_SIDED_GLUCK_EXTENSIONS_20261202.md), prefix
`854fa5cc76b78d48`. This is a paper replay for the specified smooth,
oriented four-dimensional exterior, using the unit round metric on each
three-dimensional covering fibre.

**Result.** The marked exterior admits no smooth self-diffeomorphism
whose boundary value is isotopic to the full Gluck rotation. The
argument tests arbitrary exterior diffeomorphisms. The two points to make
explicit in B05 are the transport of the *parametrized* tube and the
passage from an automorphism of the fibre group to Plotnick's
identity-on-group obstruction.

## The marked index-17 cover

In the convention \((t+1,q)\sim(t,Jq)\), the universal covering
transformation over the positive section generator can be taken as
\[
D(t,q)=(t+1,J^{-1}q).
\]
Indeed \(bp_0=p_0e^{j\pi/3}\), so
\(Jp_{t+1}=p_0e^{j\pi/3}e^{j\pi(t+1)/6}e^{-j\pi/2}=p_t\)
for all real \(t\). The lift of the section path from \((0,p_0)\)
therefore ends at \(D(0,p_0)\), with a fixed choice of deck
identification. On \(\Gamma=Q_8\times C_{17}\), conjugation by \(J\) is
\((u,z^r)\mapsto(bub^{-1},z^{-r})\). With the deck transformation \(D\)
the conjugation in the semidirect product uses its inverse. Either
convention cycles the quaternion axes and inverts \(C_{17}\).
[E39, canonical suspension and branched fillings](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md)

Suppose the marked boundary twist extends to \(f\) on the exterior.
A boundary isotopy and then straightening the collar give the product
map on a smaller collar. On the auxiliary section tube \(U\) extend by
\((v,t)\mapsto(R_{2\pi t}v,t)\), for \(t\in\mathbb R/\mathbb Z\)
in the marked labels. The resulting smooth \(\widehat f\) of the closed
mapping torus \(V\) fixes the section \(C\) pointwise. At \(C(0)\) this
gives the based equality \(\widehat f_*(m)=m\) for its oriented class
\(m\). The finite fibre group \(\Gamma\) is exactly the set of torsion
elements of \(\pi_1(V)\), as can be seen from projection to
\(\mathbb Z\). Its unique Sylow \(2\)-subgroup \(Q_8\) is characteristic
in \(\Gamma\). Therefore
\(\widehat f_*(\langle Q_8,m\rangle)=\langle Q_8,m\rangle\).
The subgroup has index 17 and is nonnormal, since conjugating \(m\)
by \(z\) produces \(z^2m\), which lies outside it.

The mapping torus of the same \(J\) on \(Y'=Q_8\backslash S^3\)
realizes this based cover. The section closes upstairs by the actual
quaternion equality, has degree one over \(C\), and splits the
fundamental-group sequence of this covered mapping torus. Its fibre
and section generate the specified subgroup. Monodromy on the sheets
over \(C\) is \(r\mapsto-r\), with one fixed sheet and eight
transpositions. The based lift fixes the distinguished section by
uniqueness of path lifting. It preserves the connected tube component
containing that section and has exactly the same radial twist there,
since the covering identifies that component diffeomorphically with
\(U\). The other eight tube components are already present in the
closed mapping torus. Removing just the distinguished component leaves
a full complement on which the lift acts.

## The smooth product and the boundary framing

Right multiplication \(U_t(q)=qe^{j\pi t/6}\) on \(Y'\) satisfies
\(JU_{t+1}=U_tA\) for \(A(q)=bqe^{-j\pi/3}\). Thus
\([t,q]_A\mapsto[t,U_tq]_J\) is a smooth mapping-torus
diffeomorphism, including all derivatives across the seam, from the
constant \(p_0\)-section to the moving section. Right multiplication
by \(p_0^{-1}\) then takes the constant section to \([1]\) and
conjugates \(A\) to \(q\mapsto bqb^{-1}\). The latter has cube the
identity even on \(S^3\), since \(b^3=-1\). Its rotation on the tangent
space at \(1\) has angle \(2\pi/3\), which also detects order three in
the quotient. Both changes of fibre coordinates are isometries.

Here is an explicit way to keep the boundary map literal. In \(V\)
choose a positively oriented frame of the vertical tangent bundle along
\(C\) and a sufficiently small chart from round fibre exponentials in
that frame. The vertical bundle complements \(TC\) and is trivial over
the oriented circle. If the native circle label differs from the time
coordinate, reparametrize it using the section's diffeomorphic
projection to the time circle. This composes the rotation loop with a
circle diffeomorphism, preserving its parity. The native tube and a
small fibre-exponential tube
are isotopic as *parametrized* embeddings rel \(C\) after choosing the
frame appropriately. To see this, first shrink the native parametrization
radially into the exponential chart. In that chart write it as
\((t+\beta(t,v),B(t,v))\), with \(\beta(t,0)=0\), \(B(t,0)=0\)
and \(D_vB(t,0)\) invertible. Interpolate to its vertical linear part by
\[
 (t,v)\longmapsto(t+\beta(t,sv),\,s^{-1}B(t,sv)),\qquad 0\le s\le1,
\]
using the smooth limit at zero. For \(s>0\) this is a composite of
embeddings and a chart dilation. At \(s=0\) it is an embedding by the
normal derivative. Uniform initial shrinking keeps the family in the
chart. Polar decomposition interpolates the positive factor of
\(D_vB(t,0)\) to a common small positive radius, leaving its orthogonal
factor as the choice of frame. Integrate a supported extension of the
isotopy velocity to obtain an ambient diffeomorphism rel \(C\).
Conjugating the proposed \(\widehat f\) by it preserves the rotation
formula in the transported parametrization. This gives the round tube
in the original \(V\) before either lift, even if the owner's native
tube used different solid coordinates.

The degree-three cyclic cover of the resulting covered mapping torus
corresponds to the kernel of the map to \(\mathbb Z/3\) given by the
time projection. Its fibre group is characteristic, again as the set
of torsion elements, and the based map fixes the section generator.
The subgroup is therefore invariant even for an arbitrary
non-fibre-preserving map. The preimage of the chosen section is one
circle of degree three. A lift fixing a point on it fixes it pointwise.
Using \(A^3=1\), the complement of the round tube becomes exactly
\[
 P\times(\mathbb R/3\mathbb Z),\qquad
 P=(Q_8\backslash S^3)\setminus\operatorname{int}D^3.
\]
In its round ball coordinates the boundary action is a loop of
rotations conjugate pointwise to \(R_{2\pi t}\) along the lifted
section. The product frame and the pulled-back frame differ by a loop
of oriented frames. Pointwise conjugation preserves the class in
\(\pi_1 SO(3)\), by adding the class of the conjugator and its inverse.
The threefold pullback of the original loop has the same nonzero class
because \(3=1\bmod 2\). A smooth homotopy of rotation loops yields a
boundary isotopy to the ordinary single twist. This covers either
initial normal framing, and the inverse twist is excluded as well.

## Plotnick's obstruction on this product

For the closed spherical space form \(L=Q_8\backslash S^3\), the two
fillings of \(P\times S^1\) are \(s(L)\) and \(s'(L)\), both with the
marked cap sphere \(S^2\times\{0\}\). An extension of the boundary
twist, after collar straightening, gives a diffeomorphism of the
filled pairs by using the identity on \(S^2\times D^2\). Its automorphism
\(\alpha\) of the common \(\pi_1=Q_8\) can be arbitrary at this stage.

In the universal covers, Mayer–Vietoris for the eight caps gives the
quotient from \(\pi_2\) to the augmentation ideal \(I_{Q_8}\). It is the
kernel of \(\mathbb Z[Q_8]\to\mathbb Z\) on the meridians of the eight
boundary components. A based lift permutes the cap labels by \(\alpha\)
and preserves their meridian orientations, so on this quotient the
map is the permutation associated to \(\alpha\). This recovers the
block condition in Proposition 4.3, which states the case with
\(\alpha=1\). The remark after Theorem 5.1 explicitly allows
automorphisms, using the permutation reduction of Remark (3) after
Lemma 4.5. For \(Q_8\) there is also a direct check. An automorphism
takes \(i,j,k\) to an oriented orthonormal triple of signed axes and
is realized by conjugation by a unit quaternion. That conjugation is a
round isometry of \(L\) fixing \([1]\). Its restriction to \(P\) can be
made the identity near its boundary by interpolating the rotation in a
round annulus. The inverse of this adjusted map times the identity on
\(S^1\) removes the induced automorphism while preserving the required
boundary twist. [Plotnick, Proposition 2.1, p. 548, Proposition 4.3,
p. 555, and the automorphism remarks, pp. 557–558 and 561](https://doi.org/10.1090/S0002-9947-1986-0846597-6)

Corollary 4.8 excludes a special isometry when a group acting freely
on a homotopy \(3\)-sphere has a noncyclic Sylow subgroup. Here
\(Q_8\) acts freely on \(S^3\) and is itself a noncyclic Sylow
\(2\)-subgroup. In the algebra of Theorem 4.4 the unique involution
\(-1=[i,j]\) lies in the commutator subgroup, so any homomorphism to
\(\mathbb Z[1/8]/\mathbb Z\) sends it to zero, whereas the criterion
requires \(1/2\). Theorem 5.1 gives the same exclusion for this single
spherical summand. Plotnick's proof of Theorem 6.2 uses the \(S^4\)
knot assumption to obtain restrictions on the fibre and an odd product
cover. The product step uses the two spins and the special isometry
obstruction once those data are supplied. Here the explicit covers and
the given \(L\) supply the data directly. The E08 identification with
a particular knot in \(S^4\) is unnecessary. [Plotnick, Theorem 4.4 and
Corollary 4.8, pp. 555 and 559, Theorem 5.1, pp. 560–561, and the
proof of Theorem 6.2, p. 562](https://scispace.com/pdf/equivariant-intersection-forms-knots-in-and-rotations-in-2-25sarw02x6.pdf#page=20)

## Scope of the consequence

E80 excluded fibre-preserving candidates. This replay establishes
nonextension of the given boundary class over the whole marked prism
exterior. With the even smooth recognition from E79 and the relative
theorem of B02, it rules out a full end-regular hypercomplex triple on
the odd puncture holding the tubular-side native round half-collar.
Holding the exterior-side half-collar is separately excluded by the
cap parity calculation. The same implications apply to real twistor
data descending to such a solution. They hold for each even
identification and each allowed distant marked ball.

The odd filling remains a smooth homotopy sphere of unresolved smooth
type in the checked inputs. With both seam germs free, end-regular
existence on that marked prism is still equivalent to its smooth
standardness. No two-sided prism construction is supplied. The
3-twist-spun trefoil is a separate known-standard control with a
free-seam solution by pullback from \(S^4\), after adjusting its far
ball. [E04 source check](../research-progress/handoffs/RETURN_PHI_E04_20261202.md)
