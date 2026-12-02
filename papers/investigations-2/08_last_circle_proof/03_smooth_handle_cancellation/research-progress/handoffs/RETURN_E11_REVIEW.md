# SP4-SHC-E11 · Independent reading of the universal and relative tests

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance. The non-author helper was configured GPT-6.2 Sol with ultra
reasoning effort. Independent serving telemetry is unavailable. I rederived the
three arguments from the lead's first-delivery notes and their frozen inputs.
Repository input baseline `63512a30ce677b86941a2eee5d5ac670618195cf`. This is a bounded project replay, in the
smooth oriented category, with no independent specialist or formal verification.
[Issued request](REQUEST_E11_REVIEW.md)

| First-delivery note | Frozen request | SHA-256 of the note read |
| --- | --- | --- |
| [E05 Whitney disk](../../notes/E05_WHITNEY.md) | [E05](REQUEST_E05_WHITNEY.md) | 16c0eefda52b3bb71bac89617052471e25da0b5e7fc72c2acc5d08407106c536 |
| [E08 complement](../../notes/E08_COMPLEMENT.md) | [E08](REQUEST_E08_COMPLEMENT.md) | e33ffa9a1903b28760d6e781f7b53e276613cd91368162a4338e5e86789685df |
| [E09 puncture](../../notes/E09_PUNCTURE.md) | [E09](REQUEST_E09_PUNCTURE.md) | d517a9d2715eb1de0ece298b2ba4cbd6c3004cc1be0f91c73c9bb8ed6529c02a |

## E05 · Graph, framing and the two boundaries

Write \(z_t=(u-1)[1+bd(q_t-1)]\), \(q_t=u^2+u+t\). For an intersection
with \(A\), \(v=0\) and \(d(v)=1\). At \(t=0\) the two moving roots
lie on the \(b=1\) plateau. The possible nonpositive values of \(q_t\)
lie in \([-1,0]\), so elsewhere the convex combination of \(1\) and
\(q_t\) is positive. The remaining root \(u=1\) lies outside the moving
support. The oriented four-column determinant for \(A\) followed by \(B_t\)
is \(z_u\). At \(u=-1,0\) its values are
\((u-1)(2u+1)=2,-1\). At \(u=1\) it is \(1\). At the unique pair tangency
\((u,t)=(-1/2,1/4)\) one has \(\partial_u^2 z_t=-3\) and
\(\partial_t z_t=-3/2\), giving an ordinary tangency. For \(t>1/4\) the
bracket is strictly positive. The
normalized Gauss-map difference gives the sign of
\(2z_u/\sqrt{1+z_u^2}\) with the orientations in E05.

On \(-1<u<0\), the function \(g=(u-1)u(u+1)>0\) separates the two arcs
in the \((x,z)\)-plane. The disk below the \(B_0\) graph and above \(A\)
has open interior disjoint from both. The product normal directions
are \(e_y,e_w\). Along the \(A\)-arc \(e_y\) lies in the sheet and is
transverse to the arc. Along the \(B_0\)-arc \(e_w\) has this property
since \(d'(0)=0\). The other direction on each arc is normal to that
sheet. At the corners these same directions give the two axes of the
Whitney rectangle, with a single fixed choice of orientation sign.
One can round the normal rectangle in the product corner model without
rotating its axes. The full boundary framing induced by the sheets
therefore has winding zero in the extending disk frame. Triviality of
the disk normal bundle alone would give no winding computation.
[GNS Definitions 3.10–3.11 and Fig. 15](https://web.math.princeton.edu/facultypapers/Gabai/Doubles.Gluck.pdf#page=16)

The identity \((x,w)=(u,v)\) makes every patch and its interpolation with
the original patch embedded. The velocity in \(z\), a function of
\((x,w)\), extends using a compactly supported cutoff in a neighborhood
of the moving graphs that fits in the chosen box. Its flow transports
the actual attaching framing. The other attaching sheets and retained
marks are outside the box, and the motion is identically zero near the
third point. The belt is kept as a fixed reference to measure the
changing intersections. The motion is an isotopy of the moving attaching
sheet, as needed for the handle attachment. For the specified
\(S^2\times S^2\) level the untwisted circle surgery and the sphere factors
give the original canceling pair. In a free chart of any normalized
presentation, this insertion and removal has exact total-excess ledger
\(e\to e+2\to e\), with the same signed diagonal point throughout.
The hypotheses supply no model for an existing excess pair. [E05 construction](../../notes/E05_WHITNEY.md#middle-level-and-support)

Kervaire supplies a smooth contractible \(V\) with boundary the original
integral homology four-sphere. For \(W=V-\operatorname{int}D^5\), the inner
boundary sign is negative in the ball's coordinates. Van Kampen on the
ball and its simply connected overlap gives \(\pi_1(W)=1\). Excision for
\((V,W)\) and the natural boundary map from \(H_5(D^5,S^4)\) give the
generator \([S^4]\) of \(H_4(W)\) up to the boundary-orientation sign and
give zero reduced homology in the other degrees. Thus the inner inclusion
is a homology equivalence, and is a homotopy equivalence by simply
connected homological Whitehead. Duality for the two boundary components
gives \(H_k(W,M)\cong H^{5-k}(W,S^4)=0\), so the original end inclusion is
a homology equivalence as well. Whitehead applies to that inclusion
exactly when \(M\) is simply connected. For the Poincaré spin the original
end inclusion kills the binary icosahedral group. For the Higman control
it kills its infinite fundamental group. The standard inclusion is a
homotopy equivalence on each control. The local graph can be run on each
control's own product cobordism after inserting a canceling pair there.
That product has two ends of the control type.
[Kervaire, dimension-four realization p. 68 and Theorem 3 p. 70](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kervsmoo.pdf#page=5) ·
[Control construction and group provenance](../../reviews/SETUP_SOURCE_AUDIT_20261202.md#applicable-smooth-imports)

## E08 · What the complement calculation sees

For \(m\) chosen sheets \(K\subset Y\), their transverse point intersections
make \(K\) compact and locally contractible. Adding each sphere along
a finite set gives \(H^2(K;\mathbb Z)=\mathbb Z^m\) by Mayer–Vietoris.
Local duality on closed oriented \(Y\) identifies
\(H_2(Y,Y-K;\mathbb Z)\) with that group. Naturality identifies the
absolute-to-relative map with restriction of Poincaré duals to \(K\).
Its coordinates are intersections with the chosen sheets. The
opposite-family partner represents a class mapping to a unit vector
for each chosen sheet, by cross-family normalization and square zero
and disjointness within families. This is valid even when the partner
is included in \(K\). The exact sequence of the pair then makes
\(H_1(Y-K)\to H_1(Y)\) injective. General position for loops in dimension
four makes that map surjective. In the stated simply connected level
the result is zero. Drilling a further disjoint coordinate ball preserves
\(\pi_1\) by van Kampen along its three-sphere collar. The proof gives no
homotopy class of an individual pushed-off Whitney loop beyond its
zero abelianization. [Hatcher, Theorem 3.44, p. 254](https://pi.math.cornell.edu/~hatcher/AT/ATch3.pdf#page=70)

For just the complete lower belt family, deleting the cores leaves
\((D^2-\{0\})\times S^2\) in the new surgery regions. Radial retraction
onto the seams leaves the attaching-circle exterior in the incoming
end. That exterior has the incoming \(\pi_1\): one- and two-dimensional
maps can be made disjoint from a circle in dimension four, and the
complement of the circles retracts onto the tube exterior. In the
homotopy-sphere problem the incoming \(S^4\) has trivial group.
The reversed statement for all upper attaching spheres uses the
outgoing \(M\). On the products of the two controls with the local
handle pair, the respective lower-belt complements retain the binary
icosahedral and Higman groups. Their abelianizations vanish. The
same surjectivity from the partner intersection pairing gives the
mixed \(H_1\) calculation on these product levels. This supplies two
examples where vanishing \(H_1\) fails to imply the required
fundamental-group statement, already for an unmixed union. A
nullhomotopy off one family may meet the other or self-intersect.
[Schwartz, §2 and Definition 2.3](https://arxiv.org/html/1811.02753v4#S2) ·
[E08 controlled complements](../../notes/E08_COMPLEMENT.md)

## E09 · An already recognized closed sphere and its puncture

For a supplied positive diffeomorphism \(f:M\to S^4\), choose common
\(R>1\) so that \(b,c\) carry the specified radial germ on the enlarged
closed disk and extend farther. For a specified finite collar width
this requires the entire requested collar to lie in the chart data,
with a small extension beyond the last radius. The parametrized
\(fb|_{D_R}\) and \(c|_{D_R}\) are same-orientation codimension-zero
disks in connected \(S^4\). Palais's Theorem B makes those two
parametrizations equal after an ambient diffeomorphism, which Corollary 1
places in the identity isotopy class. The isotopy proof also works
directly. Shrink each embedding, linearize in its chart using
\(\psi(s\lambda v)/s=\lambda\int_0^1D\psi(\rho s\lambda v)v\,d\rho\)
with \(\psi(0)=0\), then join the two positive frames over a path
of centres on a uniformly small disk. Smooth time reparametrization
at the joins leaves a family of embeddings on a slightly larger
domain. The velocity extends by a cutoff supported there and equal
to one on the closed \(D_R\) image. Its ambient flow realizes the
path on \(D_R\). This gives equality on the ball and on both sides of
the seam within the prescribed germ. [Palais, Proc. AMS 11 (1960),
Theorem B and Corollary 1, pp. 275–276, author copy](https://www.researchgate.net/publication/238867175_Extending_diffeomorphisms)

Conversely, collar equality with \(cb^{-1}\) allows gluing that coordinate
map over the ball, with smoothness of the result and its inverse from
the agreed germ. This proves the closed and one-coordinate-ball-relative
existence statements equivalent. Requiring a prescribed core, tube,
basis or marked handle movie adds transport conditions beyond the disk
isotopy. On both controls removing a coordinate ball preserves the
nontrivial fundamental group. Neither the closed nor the ball-relative
recognition premise can hold there, although the same-manifold
coordinate-disk adjustment applies. Identification of the whole boundary
of a thickened puncture as the standard identity double supplies no
parametrized disk representing the original half in \(S^4\).
[E09 input and conclusion](../../notes/E09_PUNCTURE.md) ·
[GNS Remark 3.2](https://web.math.princeton.edu/facultypapers/Gabai/Doubles.Gluck.pdf#page=12)

## Finite impasse test · The published trade and the universal endpoint

I inspected the 1 August 2023 GNS author copy, Figs. 15 and 18–21,
including rendered plates from the checked reading copy with SHA-256
e52c5c6f63d46945625397edbdf0e5caa37f013b633fdaaf176f82063c215df4.
Fig. 18 labels a \(+1\) framing discrepancy and one \(G_*\)-piercing
for the pre-disk. The boundary twist corrects the framing at the cost
of a \(G_2\)-piercing. Use the strict Definition 3.11 terminology:
the twisted disk is framed but still pierces \(G_2\) up to Step 2.
The slide in Step 2 changes \(G_2\) and clears this piercing, while the
disk still pierces \(G_*\) once. In Fig. 19(2) to (3), the two relevant
unsigned counts \((|R_1\cap G_2|,|R_1\cap G_*|)\) change
\((2,0)\to(0,2)\). All other counts in that move are unchanged. The
net total change is zero, with the new pair counted even though its
sheet was absent from the original Whitney boundary. This is an
actual move on a pre-existing pair and a finite failure of strict
decrease for that step. Clearance from a held \(G_*\) fails for the
pictured disk. Slides in Figs. 20–21 subsequently allow clearing
rows, including creation of further intersections during the process.
That measured sequence uses the triangular diagram and the remaining
one- and two-handle presentation. Its endpoint is the standard double
of the Gluck puncture. [GNS Theorem 4.3, Figs. 18–21](https://web.math.princeton.edu/facultypapers/Gabai/Doubles.Gluck.pdf#page=19)

For a homotopy-sphere input, Schwartz §2 supplies normalized relative
\(2/3\) presentations of the punctured contractible fillings.
The exact existence test is whether some such \(W\) and presentation
have total excess zero. Each summand is nonnegative, with total zero
forcing one geometric point in each diagonal entry and no off-diagonal
points. The usual relative handle cancellation then gives a product
between the original ends. Conversely, if the original smooth sphere
is standard, one can choose the standard five-ball filling and a
concentric puncture, giving a product with the empty presentation.
This quantifier permits changing \(W\) as well as the presentation and
states the recognition problem anew. Adding a canceling pair internally
can alter the level without changing the cobordism. A move that only
recognizes a stabilized boundary or a double requires a separate return
to the original end. Immediate reduction at every intermediate step is
unnecessary if a finite supported sequence is supplied. A new route
would need measured geometry on an already present pair, or a
construction selecting a different \(W\) and producing such a sequence,
with the original boundary and any extra marks accounted for.
[Schwartz, Definition 2.3 and the zero-complexity observation](https://arxiv.org/html/1811.02753v4#S2) ·
[GNS Definition 3.8 and Lemma 3.9](https://web.math.princeton.edu/facultypapers/Gabai/Doubles.Gluck.pdf#page=15)

The three lead claims survive at their frozen scopes. Refer the strict
wording of Whitney disk at the intermediate boundary-twist stage to the
lead for future citation. The inverse birth, the abelian complement check
and the marked coordinate-ball adjustment leave the zero-excess existence
question open.
