# SP4-M3-E04 · The disk twist, the signed ring and the lens fibre

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. The session configuration records gpt-6.2-astra, ultra. Two bounded helpers were launched as gpt-6.2-sol, ultra, for independent local-coordinate and ring checks. The ring checker also prepared the drawing. They received statements and marked inputs without Appendix A's proofs. The packet author read the appendix. No program-review scripts, coset enumerator or stored group output were used to derive these results.

**Result.** On the E70 marking, Appendix A's even slope in the modified host gives the opposite framing in the original host. At original prism orders \(17,11\) the filled orbit groups are \(D_{22},D_{18}\), and the oriented three-manifolds fibering the intermediates are \(L(11,-2),L(9,-2)\), respectively, in the quotient convention of §4. Both reverse surgeries give the standard smooth four-sphere. These are working project proofs on the named marked inputs and exact signed permutation certificates for their groups. The passage from the original quaternionic sections to the marked projections is inherited from E39/E70 and E07. The packet directly checks the inserted ring, both slope markings at that ring, and the original order-17 even control.

**Input versions.** Checkout 2eb438a31d7d. SHA-256 prefixes of the texts used are d532f9b53752 for [Appendix A](../../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md#appendix-a-the-candidate-recognition), 566185d2f1c5 for [E39](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md), ade2987d8bf2 for [E70](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md), 0684e09e90f7 for [E76](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md), 6dbee9670014 for [the E03 certificate convention](../../investigations-2/05_certificates/notes/E03_MARKED_SWEEP.md), and e6988352d1e8 for [E07 at eleven and seventeen](../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md). Throughout, \(D_{2p}\) has order \(2p\). All manifolds and actions are smooth and oriented.

## 1. Lemma A.1 in the section chart

In E76's \(P=S^1_a\times D^2_\mu\times S^1_f\), the action translates \(f\), and the actual section is \(C=(a,0,1)\). Write \(a\) in turns. A representative of its \(s\)-frame is the frame of the disk coordinates multiplied by \(e^{2\pi i s a}\), followed by the positive fibre tangent. Its push-off represents \(a+s\mu\). Two such normal three-frames are homotopic precisely when their indices agree modulo two.

First forget the action. The oriented solid torus \(H\) is two-sided. Thicken it to \(S^1_u\times B^3\) with \(B^3\) containing a flat disk \(D\) at \(t=0\), and write \(U=\partial D\). Adapt the disk product in the interior so the unique crossing arc of \(C\) is the \(t\)-axis in one slice, with \(t\) increasing along \(C\). This follows by straightening a transverse arc at its intersection point and taking a small normal thickening elsewhere. Use the essential disk meridian \(c'\) of \(H\), pushed inward at \(S^1_u\times U\). In a slice, it is the zero longitude of \(U\).

Remove a small tube of \(U\). The truncated disk in its exterior is properly embedded with boundary \(c'\). Twist its product collar by rotating the disk through \(2\pi\varepsilon\rho(t)\), with \(\rho=0,1\) in collars of the two ends. On the side of the disk this rotation takes place on the exposed tube boundary, so it glues smoothly to the identity off the collar. Keep \(u\) fixed. Orient \(m\) so it crosses the inward side of the rim toward increasing \(t\). The twist fixes \(c'\) and takes \(m\) to \(m+\varepsilon c'\). It sends the old filling meridian to the new one, so extends over the solid tori in each slice. Equivalently its boundary twist can be made the affine shear by a collar isotopy. The inverse gives \(\Phi:V'\to V\), supported in the thickening. Specifying the image of the meridian suffices for the unmarked filling piece because a linear change of longitudes fixing its meridian extends over \(T^2\times D^2\) by a base torus map and disk rotations along its base circles (and conjugation for a reversed meridian).

For an arbitrary smooth attaching map with the specified meridian, the same argument applies on an additional boundary collar. Indeed every diffeomorphism of the three-torus is isotopic to its affine representative, and the affine difference then extends by the preceding formula. [Hatcher, *Linearization in 3-Dimensional Topology*, example IV, p. 464](https://pi.math.cornell.edu/~hatcher/Papers/ICM1978.pdf#page=2)

The axis stays fixed pointwise. Its normal frame turns once in the disk plane and fixes the \(u\) direction. The inclusion \(SO(2)\to SO(3)\) sends either signed turn to the nonzero class of \(\pi_1 SO(3)\). An oriented change from this adapted frame to E76's frame on the arc preserves that class. Indeed, the extra rotation is supported in an interval, with identity at both ends, and conjugation by a path of frames there is homotopic to conjugation by a constant. Thus the diffeomorphism exchanges the two normal framings of the actual \(C\). This is the claimed framed surgery comparison for both signs.

For the equivariant filling let \(D'\) be as in A.1. Over a regular disk its preimage is a product. With one transverse exceptional point, the Seifert model over a small disk there is
\[
 (D^2\times (\mathbb R/\mathbb Z))/((w,v)\sim(e^{2\pi i/b}w,v+q/b)),
 \qquad (q,b)=1 .
\]
Its total space is a solid torus, and the principal bundle over the remaining annulus supplies a product collar. Transversality to the singular axis allows the disk to be straightened in this model (locally it is a graph over the orbit disk). The section intersects \(H=\pi^{-1}(D')\) once, transversely, because it projects once across \(D'\) in the regular stratum. On the rim torus let \(d\) be a section over the oriented boundary of \(D'\). Its lift over one base turn changes the disk angle and the fibre coordinate by \((1/b,j/b)\), \(j\equiv q\pmod b\). A full disk meridian therefore has class \(c'=b d-j f\). Extend the lift and the fibre product over a tube of the rim in the regular stratum and use the inward push to mark \(d\). The rim meridian \(m\) projects to the meridian \(m_\beta\), and \(d\) projects to the disk longitude \(\lambda_{D'}\).

In \((m,d,f)\) the meridian to glue is \((1,\varepsilon b,-\varepsilon j)\). Together with \(d,f\) it is an integral basis of determinant one. The affine gluing fixing \(d,f\) commutes with the boundary fibre translations and extends the action by a free product action on the new piece. Its quotient meridian is exactly \(m_\beta+\varepsilon b\lambda_{D'}\). Both \(P\) and the product section are inherited from the common exterior if the tubes are sufficiently small. The comparison diffeomorphism acts on the section framing as above. Consequently
\[
       \Sigma_s(V')\cong\Sigma_{s-\varepsilon}(V)
                       \cong\Sigma_{s+1}(V)
\]
as oriented framed-surgery results, with the second equality of labels read modulo two. The equivariant map here is the boundary **gluing**. The comparison \(\Phi\) on the whole host uses the ordinary disk twist.

**Regular control \(b=1\).** Take \(j=0\) using the product over the whole disk. The twist may now fix the actual fibre coordinate everywhere. At \(C\) the old-to-new map in an adapted subinterval of \(a\) has the form \((a,w,f)\mapsto(a,e^{2\pi i\varepsilon\rho(a)}w,f)\). Its boundary map on \(P\) takes \(a\mapsto a+\varepsilon\mu,\ \mu\mapsto\mu,\ f\mapsto f\). A gauge change along the section adds no fibre term to this formula since the map fixes \(C\). Hence the *new* integer slope \(a+s\mu\) corresponds to the *old* \(a+(s-\varepsilon)\mu\) already on the base. An even slope in this control repeats an original odd slope. At \(b=2\) the base surgery coefficient is two and the normal frame still turns exactly once.

In the underlying three-manifold the disk diffeomorphism for \(m_\beta+\varepsilon b\lambda_{D'}\) makes \(b\) turns. Under this identification, the new integer label is read as \(s-\varepsilon b\) in the old coordinates of the regular loop. The difference from the upstairs framing is \(b-1\bmod 2\). For \(b>1\) this underlying-space comparison also carries along the singular strand through the disk. Its new position is essential to the group calculation below.

## 2. Twelve signed crossings in E70's ball

![E70's eight crossings and the four crossings of the oriented ring](E04_RING_PROJECTION.svg)

View the \((X,v)\)-plane from \(+Y\) with positive ambient basis \((X,v,Y)\). Use \(F:X^2+v^2=4,\ Y=v\) counterclockwise, \(L:(X-1)^2+v^2=9/4,\ Y=-v\) clockwise, and upward strands \(c,b\) at \(X=-1,+1\), \(Y=0\). One exact choice of disk for the drawing up to a small tilt or isotopy is
\[
 (X+3/4)^2+Y^2\le (3/8)^2,\qquad v=-\alpha Y,\quad 0<\alpha\ll1.
\]
It intersects \(c,L\) once each at \(v=Y=0\), and misses \(b,F\). Orient its boundary \(Z\) counterclockwise in the projection, so the lower side goes right. There \(Y_Z=-v/\alpha\) exceeds both \(0\) and \(-v\), with the inequalities reversed above the center. Both enclosed strands point up. The signed determinant of (over tangent, under tangent) is therefore positive at all four added crossings. The eight old signs are negative, from tangents \((-v,X)\) for \(F\), \((v,1-X)\) for \(L\), and \((0,1)\) for each strand with the given heights.

Use E70's front basings for \(F,L,b,c\), and base \(z\) on the lower overpassing arc of \(Z\). At sign \(\eta\), under-meridian \(g\) exiting under \(h\) becomes \(h^{-\eta}g h^\eta\), and the longitude records \(h^\eta\) on the right. In each row the entries are in traversal order.

| Under-strand | Signed overpasses | Outgoing word or longitude |
|---|---|---|
| \(F\), from just after lower \(F,L\) | \(c^-,b^-,L^-\) | \(\lambda_F=c^{-1}b^{-1}L^{-1}\) |
| \(L\), from just after upper \(F,L\) | \(z^+,b_1^-,F^-\) | \(L_h=z^{-1}Lz,\quad\lambda_L=z b_1^{-1}F^{-1}\) |
| \(+\), bottom to top | \(L^-,F^-\) | \(b_1=LbL^{-1},\quad b_t=F b_1 F^{-1}\) |
| \(-\), bottom to top | \(z^+,F^-\) | \(c_h=z^{-1}cz,\quad c_t=F c_h F^{-1}\) |
| \(Z\), from its lower arc, returning across the top | \(L_h^+,c_h^+\) | \(\lambda_Z=L_h c_h=z^{-1}Lcz\) |

The lower \(F\) and \(+\) crossings see \(L\) before \(L\) passes under the ring. The lower \(F,c\) crossing sees \(c\) before its change to \(c_h\). On the returning upper ring arc one encounters \(L_h\) first. None of the three closed diagram components has a self-crossing, so its diagram push is the zero longitude. In particular the ring push is the disk longitude. On \(L\) the push in the fixed E70 ball chart continues to represent \(a+\mu\) on the unchanged peripheral torus, including its new factor \(z\) in the exterior group.

Put \(d_2=b b_t,\ f_\partial=c_t b_t\). Here \(f_\partial\) is the **pillowcase** fibre translation of E70, distinct from \(f\) in the four-dimensional chart. The ring is interior and the old endpoint paths can still run in front. In the outer pillowcase the endpoint involutions in order \(r_{00},r_{01},r_{10},r_{11}\) are \(b_t,c_t,b,c\). The meridian of the attached rational tangle is \(2d_2-k f_\partial\), with \(k=3\) at original prism order \(17\) and \(k=1\) at \(11\). E07 obtains these by the boundary-angle matrix with second row \((k,2)\) at the two orders, with the same interior diagram.

Thus the group on \(F,L,b,c,z\) has \(b^2=c^2=1\), the three commutators of \(F,L,z\) with their respective longitudes, and
\[
 F^3=\lambda_F^2,\qquad z\lambda_Z^2=1,\qquad L\lambda_L=1,\qquad
 d_2^2 f_\partial^{-k}=1 .
\]
The ring sign is \(+\) in the displayed orientation. The \(L\) relation kills \(a+2\mu=(a+\mu)+\mu\) in the inherited chart.

## 3. Elimination and signed table

Keep the outer relation aside. Let \(t=Lc\), \(q=\lambda_F\). Then \(\lambda_Z=z^{-1}tz\), and conjugating the ring filling by \(z\) gives \(zt^2=1\). Hence \(z=t^{-2}\), so its longitude commutator holds. The \(L\) filling gives
\[
 F=LzLbL^{-1}=(Lt^{-1})q,\qquad Lt^{-1}=LcL^{-1}=:u,\qquad u^2=1 .
\]
Here \(bL^{-1}=cq\) was used in the middle equality. The \(F\) commutator gives \([u,q]=1\). Thus \(F^3=q^2\) implies \(u^3q=1\), giving \(q=u,\ F=1\). Now \(LzLbL^{-1}=1\) gives \(b=L^{-1}t^2=ct\), so \(t=cb\).

Conversely start with just \(b^2=c^2=1\). Write \(R=bc\) and \(c=bR\), so \(bRb=R^{-1}\). All the eliminated data are
\[
\begin{array}{c|cccccccccc}
 &F&L&z&b_1=b_t&c_t=c_h&L_h&\lambda_F&\lambda_L&\lambda_Z&(d_2,f_\partial)\\ \hline
 &1&bR^2&R^2&bR^4&bR^5&bR^6&bR^3&bR^2&R^{-1}&(R^4,R^{-1}).
\end{array}
\]
The longitude commutators now centralize \(1,L,z\), respectively, since the second longitude equals \(L=L^{-1}\) and the third is a power of \(R\). The entries give \(\lambda_F^2=1,\ z\lambda_Z^2=1,\ L\lambda_L=1\). Both substitutions fix \(b,c\), so the inner orbifold group is exactly \(C_2*C_2\). The corner contributes precisely \(R^{8+k}=1\). With \(p=8+k\), every word in the filled group has the form \(R^j b^e,\ j\in\mathbb Z/p,\ e\in\{0,1\}\). This proves the upper bound \(2p\) in the original presentation.

**Signed right-action table.** Set \(A_j=R^j,\ B_j=R^j b\). Each line below is a row for *each* \(j=0,\ldots,p-1\), with subscripts taken modulo \(p\). Root \(A_0\) has label zero if \(A_j,B_j\) receive labels \(2j,2j+1\). This specifies all 22 rows at \(p=11\) and all 18 at \(p=9\).

| Row | \(F\) | \(F^{-1}\) | \(L\) | \(L^{-1}\) | \(b\) | \(b^{-1}\) | \(c\) | \(c^{-1}\) | \(z\) | \(z^{-1}\) |
|---|---|---|---|---|---|---|---|---|---|---|
| \(A_j\) | \(A_j\) | \(A_j\) | \(B_{j-2}\) | \(B_{j-2}\) | \(B_j\) | \(B_j\) | \(B_{j-1}\) | \(B_{j-1}\) | \(A_{j+2}\) | \(A_{j-2}\) |
| \(B_j\) | \(B_j\) | \(B_j\) | \(A_{j+2}\) | \(A_{j+2}\) | \(A_j\) | \(A_j\) | \(A_{j+1}\) | \(A_{j+1}\) | \(B_{j-2}\) | \(B_{j+2}\) |

Independently regard these as permutations on \(2p\) labels. The columns for \(bc\) take \(A_j\) to \(A_{j+1}\) and \(B_j\) to \(B_{j-1}\). Conjugating that shift by the \(b\) column inverts it. Thus the substitution table verifies every original relator at every row, the corner acting by a shift of \(\pm p\). From the root, \((bc)^j\) and \((bc)^j b\) reach **all** the stated labels. This gives the matching lower bound. The two reflections \(b,c\) are distinct, \(F=1\), and \(z=R^2\) has order \(p\) in both cases. Killing the two old branch meridians gives the trivial ordinary group. Abelianization is \(C_2\).

**Even control, without the ring.** Put \(z=1\), omit its filling, and impose the original \(s=0\) relation \(L=\lambda_L=b_1^{-1}F^{-1}\). Cancelling \(L\) gives \(L=F^{-1}b,\ b_t=b,\ \lambda_F=cF\). Now \([F,c]=1\) and \(F^3=(cF)^2=F^2\), so \(F=1,\ L=b,\ c_t=c\). These values satisfy every inner relation. Thus \(d_2=1,\ f_\partial=R^{-1}\) and the corner kills \(R^k\). The same signed table with \(p=k\), \(L^{\pm1}=b^{\pm1}\), and the \(z\) columns omitted gives both bounds. The even group at 17 is \(D_6=S_3\). At 11 it is \(D_2=C_2\). The original master-3 K2 setup sentence listing eleven as a known \(S_3\) example needs that correction.

The [expanded signed tables](../numerics/E04_SIGNED_RIGHT_ACTIONS.tsv) give the integer row reached by each generator and its inverse. The two even controls omit the ring columns. A transcription check applied every original relator at every row, checked each inverse column and recovered all \(6,22,2,18\) rows from their respective roots. The normal-form upper bound and the signed action above are the hand proof.

## 4. The two slopes that identify the lens space

Take the index-two character of the inner group that sends both \(b,c\) to one. In the ring calculation its values on \(F,L,z\) are \(0,1,0\). In particular a double cover of the initial drilled picture which assigned zero to the regular meridian \(L\) would have the wrong marking. The character injects on every nontrivial local isotropy group, which is generated by a conjugate of an old strand meridian. Its orbifold cover \(M_{\mathrm{in}}\) is therefore a compact smooth oriented three-manifold. Its group is \(\langle R\rangle=\mathbb Z\) **before the corner is attached**. The boundary is connected because a peripheral endpoint half-turn has nonzero character. It is the torus double covering the four-cone pillowcase, with translation basis \((d_2,f_\partial)\).

The boundary map sends \((d_2,f_\partial)\mapsto(R^4,R^{-1})\). Its kernel is generated by the simple primitive slope \(m_i=d_2+4f_\partial\). This null-homotopic curve bounds a properly embedded disk by Dehn's lemma, using a boundary collar on its null-homotopy and smoothing the embedded disk. Cutting on the disk gives a connected manifold \(N\) with sphere boundary since the boundary curve is nonseparating on the torus. Reattaching a one-handle recovers \(M_{\mathrm{in}}\), so \(\pi_1(N)*\mathbb Z=\mathbb Z\) forces \(\pi_1(N)=1\). Capping \(N\) with a ball gives \(S^3\) by three-dimensional Poincaré. The capping ball can be shrunk by isotopy extension to a small coordinate ball, so \(N\) is a ball. This identifies the inner cover as an actual solid torus with meridian \(m_i\). [Papakyriakopoulos, Dehn's lemma, p. 169](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/papa.pdf#page=2) · [Perelman, finite extinction, §§1.1–1.5](https://arxiv.org/pdf/math/0307245)

The other piece is the solid-torus double cover of E70/E07's rational corner. Its meridian is \(m_o=2d_2-k f_\partial\). To fix the orientation, at the right side of the base rectangle the outward direction of the inner piece is \(+\partial_x\). There \(d_2\) travels from the upper mirror endpoint toward the lower one and \(f_\partial\) follows \(+\partial_\theta\). In the positive \((x,v,\theta)\) coordinates this gives \(d_2\cdot f_\partial=-1\) on the inner boundary. The covering orientation agrees locally with this orientation away from the branching. An outward-positive meridian-longitude basis and the gluing slope are therefore
\[
 (\mu_i,\lambda_i)=(d_2+4 f_\partial,-f_\partial),\qquad
 m_o=2\mu_i+(k+8)\lambda_i.
\]
For clarity use \(L(p,q)=S^3/((z_1,z_2)\sim(\omega z_1,\omega^q z_2))\), \(\omega=e^{2\pi i/p}\), oriented from the boundary of the complex unit ball. Around the \(z_1\) core, the two angular vectors \(\mu_i=(0,1)\), \(\lambda_i=(1/p,q/p)\) give a positive boundary basis. The meridian around the other core is \((1,0)=p\lambda_i-q\mu_i\). Consequently our oriented double cover is \(L(k+8,-2)\). Reversing orientation gives \(L(k+8,2)\). For the even controls the same argument uses \(m_i=d_2,\ \lambda_i=-f_\partial\), and yields \(L(k,-2)\).

| Original prism order | Host and slope | Orbit group | Oriented double cover |
|---|---|---|---|
| 17 | Original, \(a\) | \(D_6\) | \(L(3,1)\) |
| 17 | Ring surgery, \(a+2\mu\) | \(D_{22}\) | \(L(11,9)\) |
| 11 | Original, \(a\) | \(C_2\) | \(S^3\) |
| 11 | Ring surgery, \(a+2\mu\) | \(D_{18}\) | \(L(9,7)\) |

## 5. Replay of E76 at rotation order eleven

Let \(W\) be the four-dimensional intermediate and \(\delta\) its reverse-surgery circle. By §1 the ring-modified framed surgery at \(s=2\) is the original opposite-parity surgery. Both original surgeries give homotopy spheres because the actual section normally generates the mapping-torus group (killing it identifies \(i,j,k\) in \(Q_8\) and inverts the odd cyclic generator), and circle surgery raises the Euler characteristic from zero to two. E76's local compression in the rotating \(P\) chart replaces the tube by \(S^1_\mu\times D^2_{a+s\mu}\times S^1_f\). The inverse circle is the \(\mu\) core, the replacement has a free action, and the old order-two stratum survives in the common exterior. The new ring cap is also free. Thus the orbifold in §3 is indeed the quotient of \(W\).

*Degree and the rotation subgroup.* In the common exterior of the compressed two-sphere in the homotopy sphere, excision and the oriented Thom class give \(H_1=\mathbb Z\), generated by a meridian. Reattaching \(S^1\times B^3\) along \(S^1\times S^2\) preserves that generator and makes it the class of \(\delta\). Put \(\Pi=\pi_1(W)\), with degree the primitive abelianization. The principal orbit \(h\) is central by translating a loop along the orbits. The homotopy sequence for \(S^1\to ES^1\times W\to ES^1\times_{S^1}W\) gives \(\Pi/\langle h\rangle=D_{2p}\) with \(p=11\). Since the odd dihedral group has abelianization \(C_2\), \(|\deg h|=2\). Orient the circle and \(\delta\) to use \(\deg h=2,\ \deg\delta=1\). A retained exceptional orbit \(e\) has \(e^2=h\) with compatible orientation, hence degree one.

The projection takes \([\Pi,\Pi]\) onto \([D_{2p},D_{2p}]=\langle R^2\rangle=\langle R\rangle=C_p\). Its restriction is injective there since a power of \(h\) with degree zero is trivial. Therefore \(\Pi=C_p\rtimes\langle t_0\rangle\) for a degree-one lift \(t_0\). Its dihedral image is a reflection, so it inverts \(C_p\). Conjugation gives \(x t_0 x^{-1}=x^2 t_0\). In \(C_{11}\), \(2^{-1}=6\bmod 11\), so \(y t_0\) is conjugate to \(t_0\) by \(x=y^6\). This verifies that the actual \(\delta\) can be moved to the surviving exceptional orbit. At the original prism order eleven the rotation order here is **nine**, and \(2^{-1}=5\bmod9\) works even though nine is composite. The even control at rotation order three uses \(2^{-1}=2\bmod3\).

*Framed recognition.* Free homotopy of these circles can be made an isotopy relative to the endpoint time collars. Pairs of distinct loop parameters at equal times have dimension three, below the diagonal codimension four, and loss of the loop tangent has jet codimension four in a two-dimensional parameter space. Isotopy extension carries the given framing to one of the two oriented framings of \(e\). The slice action in a suitable framing is
\[
 (z,y)\longmapsto (u^2 z,R_{\nu\arg u}y),\qquad u\in S^1,\quad (z,y)\in S^1\times D^3,
\]
with odd \(\nu\), where \(R\) rotates about a fixed axis. A turn of framing replaces \(\nu\) by \(\nu\pm2\). In either case extend over \(S^2\times D^2\) by \((x,w)\mapsto(R_{\nu\arg u}x,u^2w)\) in the corresponding coordinates. This gives a smooth effective circle action on the reverse-surgery homotopy sphere because a regular old orbit in the common exterior has trivial stabilizer. The curvature-free classification in Theorem 3.2 gives standard \(S^4\), since all other listed summands contribute to \(H_2\). The dimension three in the transversality count, \(SO(3)\) in the framing, and the order two of the slice all retain their geometric meanings. The cone-filling exponent \(3\) in \(F^3=\lambda_F^2\) also stays fixed at both prism orders. [Galaz-García and Searle, §3.2, Theorem 3.2, p. 1404](https://msp.org/gt/2014/18-3/gt-v18-n3-p05-s.pdf#page=8)

*Which three-manifold fibres \(W\).* Represent the degree class on \(W\) by a closed real one-form with integral periods and average it over the circle. The average \(\alpha\) has the same periods since every group element is isotopic to the identity. For the period-one infinitesimal generator \(X\), Cartan's formula gives \(d(\alpha(X))=0\), and integrating along a principal orbit gives \(\alpha(X)=2\). The integrated map \(W\to\mathbb R/\mathbb Z\) is therefore a submersion and satisfies \(P_0(u\cdot w)=P_0(w)+2u\) for \(u\) measured in turns. Its fibre is connected because the induced map on \(\pi_1\) is onto (the circle flow trivializes the fibration over intervals). A regular orbit meets a fibre twice, and the exceptional orbit meets it once with the half-turn slice. The fibre is precisely the smooth double cover from §4. Time \(1/2\) induces the return involution, which acts on \(C_p\) by inversion. Hence \(W\) is the mapping torus of this involution of the identified lens space.

In E76's universal-cover formulation, the nonzero degree of \(h\) ensures that the lifted real action is free and proper. For freeness, a stabilizer at nonzero time would give a nonzero power of a regular or exceptional orbit closing upstairs. For properness reduce time modulo one and use proper discontinuity of the deck translates by \(h\) on compact sets. The transverse manifold is the universal cover of the just identified fibre, namely \(S^3\). Subtracting \(\deg(g)/2\) from the line translation of a deck element \(g\) gives a function-valued cocycle factoring through \(D_{22}\). Averaging over its **22** elements kills the coboundary term, exactly as the six-element average does for \(S_3\). Its eleven rotations have zero shift for the commutator lifts and act freely on \(S^3\). At prism order eleven these two counts are 18 and 9. This checks the remaining occurrences of the old rotation order three and explains why the commutator's order alone could not specify the lens parameter.
