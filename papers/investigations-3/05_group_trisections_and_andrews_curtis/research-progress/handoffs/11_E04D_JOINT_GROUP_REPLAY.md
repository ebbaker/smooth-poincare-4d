# GTA-E04d · Independent replay of the joint exterior group

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Reader configured `gpt-6.2-sol/ultra`, actual serving variant and effort unavailable. Checkout `0903a26a6b0e`. Input SHA-256 prefixes are `3cfb8cffa67d` for the issue, `e6988352d1e8` for CERT-E07, `0684e09e90f7` for TUBE-E76 and `81bda434e194` for M3-E08. This replay uses the signed orbit diagram and local tube marking supplied by CERT-E07 at eleven and the suspension and group sequence supplied by M3-E08 and TUBE-E76. [Issue](10_E04D_JOINT_GROUP_REQUEST.md) · [CERT-E07](../../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md) · [TUBE-E76](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md) · [M3-E08](../../../../master-3/research-progress/handoffs/RETURN_E08.md)

The marked joint exterior group is the pullback of the drilled orbit group along the integral degree modulo six. In the normalized lifts below its based peripheral triple is \((a,\mu,f)=(hL^{-1}\Lambda_L,L,h)\). The central power in \(a\) is uniquely \(h^1\). The meridian fillings give respectively the infinite cyclic group for \(a\) and the ambient prism suspension group for \(\mu\).

## Joint exterior and drilled orbit group

Let \(N\) be the original smooth oriented period-six suspension at eleven, with orbit knot \(\ell\) over the actual section. Put \(X=N\setminus\operatorname{int}(S^1_a\times D^2_\mu\times S^1_f)\) and \(O=X/S^1_f\) as an orbifold, with the old order-two locus retained. The ordered, based boundary directions come from the native \(s=0\) tube. Here \(f\) is the positive suspension orbit.

The local section closing has the two pieces \(S^2\times D^2_\mu\) and \(D^2_a\times I\times S^1_\mu\) from the CERT interval decomposition. The compressed sphere is the core of the first piece. The old belt meets its two cap disks and contributes \(\{0\}\times I\times S^1_\mu\) in the second piece. The exterior of both spheres in the closing therefore has, beyond \(X\), the annulus \((D^2_a\setminus\operatorname{int}D^2_{a,0})\) times \(I\times S^1_\mu\), attached along the outer annular face \(\partial D^2_a\times I\times S^1_\mu\subset \partial X\). This is a collar over that part of the boundary, which can be rounded back into \(X\). The meridian of the old belt is \(a\), in the \(D^2_a\) direction. The meridian of the compressed sphere is \(\mu\), in the \(D^2_\mu\) direction. [CERT-E07, Section framing and surgery](../../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md#section-framing-and-surgery) · [TUBE-E76, actual geometric hypotheses](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md#actual-geometric-hypotheses-and-reverse-circle)

Write \(G=\pi_1^{\mathrm{orb}}(O)\), and use bars for its generators. Read the positive meridians on the arcs specified by CERT-E07. The four generator words, their top transports and their longitudes satisfy
\[
\begin{gathered}
 \bar b_1=\bar L\bar b\bar L^{-1},\qquad
 \bar b_t=\bar F\bar b_1\bar F^{-1},\qquad
 \bar c_t=\bar F\bar c\bar F^{-1},\\
 \bar\Lambda_F=\bar c^{-1}\bar b^{-1}\bar L^{-1},\qquad
 \bar\Lambda_L=\bar b_1^{-1}\bar F^{-1},\\
 \bar D=\bar b\bar b_t,\qquad \bar P=\bar c_t\bar b_t.
\end{gathered}
\]
The symbol \(P\) here is the corner translation corresponding to the boundary Hopf fibre, denoted \(f\) in CERT's pillowcase calculation. It is separate from the suspension orbit direction in \(\partial X\). The relations in \(G\) are
\[
 \bar b^2=\bar c^2=1,\qquad
 [\bar F,\bar\Lambda_F]=[\bar L,\bar\Lambda_L]=1,\qquad
 \bar F^3=\bar\Lambda_F^2,\qquad
 \bar D^{\,2}\bar P^{-1}=1 .
\]
The last relation is \(2d_2-f_{\partial}\) at eleven, where the integer \(k\) of the corner is one. There is no filling relation on \(\bar L\). The native ball conversion is \(\bar\mu=\bar L\), \(\bar a=\bar L^{-1}\bar\Lambda_L\). [CERT-E07, outer pillowcase and signed word check](../../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md#the-outer-pillowcase-and-endpoint-words)

## Suspension pullback and based peripheral words

The suspension projection gives integral degree \(d:\pi_1(X)\to\mathbb Z\), oriented by the positive actual section. In the tube it has degrees \(d(a)=1\), \(d(\mu)=0\), \(d(f)=6\). The homotopy sequence for the Borel fibration gives the central sequence
\[
 1\longrightarrow \langle h\rangle\longrightarrow
 \Pi:=\pi_1(X)\xrightarrow{q}G\longrightarrow 1,
 \qquad h=f,\quad d(h)=6 .
\]
The orbit loop is central by the cylinder swept along a based loop. Its nonzero integral degree makes it infinite order. The Borel space is an orbifold classifying space because the action is locally free, including at the retained order-two orbits. Hence \(\chi:G\to\mathbb Z/6\) defined by \(\chi(q(g))=d(g)\pmod6\) is well defined. The two maps \(q,d\) give an isomorphism
\[
 \Pi \simeq \{(\bar g,n)\in G\times\mathbb Z:\chi(\bar g)\equiv n\pmod6\}.
\]
Indeed, equality of both coordinates leaves a power of \(h\) of degree zero, so that power is one. For a compatible pair, start with any lift of \(\bar g\) and change its degree by a power of \(h\). [TUBE-E76, central sequence](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md#total-space-group-and-the-degree-of-a-principal-orbit) · [M3-E08, marked group and section surgery](../../../../master-3/research-progress/handoffs/RETURN_E08.md#the-marked-group-and-section-surgery)

The two based cone meridians \(\bar b,\bar c\) have character \(3\), since their order-two slice group acts through the cube of the suspension monodromy. The regular meridian \(\bar L\) has character zero. The signed formula \(\bar a=\bar L^{-1}\bar b_1^{-1}\bar F^{-1}\), with the positive actual section of degree one, gives
\[
 1\equiv -3-\chi(\bar F)\pmod6,\qquad
 (\chi(\bar b),\chi(\bar c),\chi(\bar F),\chi(\bar L))=(3,3,2,0).
\]
In particular \(3\chi(\bar F)=0\), consistent with the \(F\) filling. Take the unique lifts \(b,c,F,L\) of degrees \(3,3,2,0\) and use the same word definitions without bars for \(b_1,b_t,c_t,\Lambda_F,\Lambda_L,D,P\). Then
\[
 \begin{array}{c|ccccccc}
 w & b_1 & b_t & c_t & \Lambda_F & \Lambda_L & D & P\\ \hline
 d(w) & 3 & 3 & 3 & -6 & -5 & 6 & 6
 \end{array}
\]
The lifted presentation has generators \(b,c,F,L,h\) with \(h\) central and relations
\[
 b^2=c^2=h,\quad
 [F,\Lambda_F]=[L,\Lambda_L]=1,\quad
 F^3=\Lambda_F^2h^3,\quad
 D^2P^{-1}=h .
\]
For instance \(F^3\Lambda_F^{-2}\) has degree \(18\) and \(D^2P^{-1}\) has degree \(6\). Each word projects to the identity and so is the stated power of \(h\). The presentation recovers \(G\) on imposing \(h=1\). Its map onto \(\Pi\) is an isomorphism since any additional relation in its kernel would be a power of \(h\), whose image has infinite order.

In the fixed basing the three words are
\[
 a=h L^{-1}\Lambda_L=bL^{-1}F^{-1},\qquad
 \mu=L,\qquad f=h .
\]
The word \(L^{-1}\Lambda_L\) has degree \(-5\). It needs one positive orbit to reach degree \(1\). The commutator \([L,\Lambda_L]\) shows that \(a,\mu\) commute, and the orbit commutes with both. This is the based map from the boundary \(\mathbb Z^3\) in the CERT paths, with the common conjugation implicit if the exterior basepath changes. It specifies images without an injectivity assertion.

## Abelianization and meridian fillings

Use additive notation for abelianized words. The cone and corner relations give \(2b=2c=h\) and \(3b-c=h\), hence \(b=c\). The \(F\) relation becomes \(3F+2L=2b\). With \(A=[a]=b-L-F\) and \(M=[\mu]=L\), the original generators have
\[
 b=c=3A+M,\qquad F=2A,\qquad L=M,\qquad h=6A+2M .
\]
These substitutions satisfy the defining abelianized relations, so \(A,M\) are a free basis of \(H_1(X;\mathbb Z)\). In particular the drilled orbit group has \(G^{\mathrm{ab}}\cong\mathbb Z^2/\langle6A+2M\rangle\cong\mathbb Z\oplus C_2\). The integral suspension degree on \(\Pi\) sends \(A\) to one and \(M\) to zero.

- **Fill \(a\).** Attaching the local \(D^2_a\times I\times S^1_\mu\) piece kills \(a\). This is the group of the compressed sphere exterior, also the group after the sphere surgery with regular dual core, since the further product cap induces an isomorphism on the common fundamental group. Algebraically \(a=1\) gives \(L=F^{-1}b\), then \(\Lambda_F=c^{-1}h^{-1}F\). The commutator with \(F\) gives \([F,c]=1\), and \(\Lambda_F^2h^3=F^2\) by \(c^2=h\). The \(F\) relation implies \(F=1\). Thus \(L=b\), \(D=h\) and \(P=cb\); the corner relation gives \(cb=h\), so \(c=b\). Conversely \(F=1\), \(b=c=L\), \(h=L^2\) satisfy all relations for an infinite cyclic \(L\). Therefore \(\Pi/\langle\!\langle a\rangle\!\rangle=\mathbb Z\langle\mu\rangle\) with \(f=\mu^2\). Its orbit quotient is \(C_2\).

- **Fill \(\mu\).** The original tube cap kills \(L\) and restores \(N\). The old belt exterior has this same fundamental group, because it is the section exterior in \(N\) with a collar and removing an embedded circle in a four-manifold preserves \(\pi_1\) by general position. In the M3-E08 conventions the group is \((Q_8\times C_{11})\rtimes_\theta\mathbb Z\), with the order-three quaternion cycle and the \(C_{11}\) inversion as its action. The actual section supplies the stable generator \(t\) under the transported path. If \(z=(-1,1)\) is the central quaternion involution then \(h=z t^6\), since the finite image \(g^6\) is \(z\) and the principal orbit is pure time translation. The orbit quotient is the ambient finite order-\(528\) action group. This quotient uses \(\bar L=1\) and is distinguished from the drilled \(G\) by finiteness as well as by the peripheral relation.

These quotients distinguish the groups of the two individual exterior markings. The lifted presentation concerns their joint exterior. [CERT-E07, Section framing and surgery](../../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md#section-framing-and-surgery) · [TUBE-E76, total-space group](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md#total-space-group-and-the-degree-of-a-principal-orbit) · [M3-E08, ambient suspension presentation](../../../../master-3/research-progress/handoffs/RETURN_E08.md#the-marked-group-and-section-surgery)

## Degree-six fibre cover and its boundary lattice

On the tube the time map is \(a+6f\) in additive circle coordinates. The trace torus therefore meets a suspension fibre in a single circle, by primitivity of the time character \((1,6)\). A time slice in \(X\) is the exterior of this circle in the closed prism fibre. It covers \(O\) with orbifold degree six. Each regular orbit meets the slice six times, and an old exceptional orbit has three intersections with local isotropy of order two. The slice has group \(\ker d\), identified under \(q\) with \(\ker\chi\) by the pullback formula.

On the three-torus boundary the kernel lattice is generated by \(\mu\) and \(a^6 f^{-1}\), with images \(L\) and \(a^6h^{-1}\) in \(\Pi\). In the boundary coordinates of the orbit cover these project to \(\bar\mu\) and \(\bar a^6\), generating the index-six lattice of the ordinary boundary torus cover. In \(H_1(X;\mathbb Z)\) the second vector has class \(-2M\), since \(6A-h=-2M\). This calculation supplies the peripheral words and time-slice lattice from the signed order-eleven input. It gives no relative trisection.
