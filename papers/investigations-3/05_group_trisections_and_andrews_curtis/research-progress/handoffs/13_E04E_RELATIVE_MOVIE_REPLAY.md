# 13 · GTA-E04e relative arc replay at eleven

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded reader configured gpt-6.2-sol/ultra. Actual serving variant and realized effort are unavailable. Checkout 0903a26a6b0e7270d7cc511ba0aae1714cec3503. The [request](12_E04E_RELATIVE_MOVIE_REQUEST.md) has SHA-256 prefix c205d6ac79df. E07, M3-E04 and E76 input prefixes are e6988352d1e8, 6acb6e608c9d and 0684e09e90f7. I used their signed tangle and local replacements, and the issued signed degrees \((d'(\mu),d'(a),d'(f))=(1,0,2)\). I independently reconstructed the character, the arc sweep, a relative return and the cap comparison for the original ring-free smooth oriented \(s=0\) closing at eleven.

## Signed character and lifted knot

Let \(X\) be the even closing, \(S\) its compressed sphere and \(W\) its sphere-surgery intermediate. Write \(Q\) for the filled orbit orbifold and \(U=D^2_a\times S^1_\mu\times S^1_f\) for the new tube in \(W\), where \(f\) is the effective circle action coordinate. Drilling the regular dual core in \(Q\) gives the original drilled orbit group in the E07 tangle. Its surface longitude for filling is \(a=\lambda_L L^{-1}\), since \(\lambda_L=a+\mu\) on the peripheral torus and \(L=\mu\). For the ring-free \(s=0\) quotient impose \(L=\lambda_L=b_1^{-1}F^{-1}\) with \(b_1=LbL^{-1}\). Then \(L=F^{-1}b\), \(\lambda_F=c^{-1}b^{-1}L^{-1}=cF\), and \(b_t=b\). The longitude commutator gives \([F,c]=1\), so \(F^3=(cF)^2\) implies \(F=1\). Thus \(c_t=c\), the corner words are \(d_2=1,\ f_\partial=cb\), and the order-eleven corner with \(k=1\) gives \(c=b\). The reverse substitution \(F=1,\ L=b=c\) into the signed relations realizes the nontrivial generator of \(C_2\). Pulling this quotient back to the drilled group gives

\[
\chi(b)=\chi(c)=\chi(L)=1,\qquad \chi(F)=0
\quad\text{in additive }C_2 .
\]

In particular both order-two strand meridians have nontrivial character, \(\chi(\lambda_L)=1\), and the filling slope \(a\) is in the kernel. This identifies the character on the labelled model, including its value on the regular component \(L\). [CERT E07, signed word check](../../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md#signed-word-check) · [M3-E04, ring-free even elimination](../../../../master-3/notes/E04_PRISM_FRAMING_RING_AND_LENS.md#3-elimination-and-signed-table)

The principal orbit \(h\) is central, with \(\pi_1(W)/\langle h\rangle=C_2\). Since \(X\) is a homotopy sphere, the Thom sequence for \(S\subset X\) gives \(H_1(W)=\mathbb Z\) and makes the reverse circle a primitive generator. The cyclic quotient by a central subgroup makes \(\pi_1(W)\) abelian, hence \(\mathbb Z\). Average a closed integral degree form over the action. With action vector field \(Y\) of period one, the averaged form has value \(2\) on \(Y\), by invariance, closedness and the principal orbit period. Integrating the form gives \(p:W\to\mathbb R/\mathbb Z\), with \(p(\Phi_u w)=p(w)+2u\) for the circle action \(\Phi\). The map is a submersion and induces an isomorphism on \(\pi_1\). The fibre is connected and simply connected by the fibration sequence, and is a smooth \(S^3\) by three-dimensional Poincaré. The orbit projection of a fibre is the orbifold double cover, with deck involution \(\sigma=\Phi_{1/2}\) restricted to the fibre. Each regular orbit meets it twice and the surviving order-two slice gives the branched local model. The character of this cover is the displayed \(\chi\). [TUBE E76, central orbit and degree](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md#total-space-group-and-the-degree-of-a-principal-orbit) · [M3-E04, fibre via the averaged form](../../../../master-3/notes/E04_PRISM_FRAMING_RING_AND_LENS.md#5-replay-of-e76-at-rotation-order-eleven)

The signed peripheral lifts give three boundary checks, using additive slope coordinates.

| Boundary | Kernel lattice in the specified cover | Lifted filling meridian |
| --- | --- | --- |
| \(F\) tube | \(\langle\mu_F,2\lambda_F\rangle\), since \(\chi(F)=0,\chi(\lambda_F)=1\) | \(3\mu_F-2\lambda_F\), vector \((3,-1)\) in this lattice |
| \(L\) tube | \(\langle a=\lambda_L-\mu_L,2\mu_L\rangle\), since \(\chi(L)=\chi(\lambda_L)=1\) | \(a\) |
| Corner pillowcase | \(\langle d_2,f_\partial\rangle\), the full translation lattice, since all four endpoint half-turns have character \(1\) | \(2d_2-f_\partial\) at \(k=1\) |

The dual core downstairs has longitude \(\mu=\mu_L\). Since \(\chi(L)=1\), its lifted tube and core are connected. The lifted meridian \(a\) bounds the actual normal disk of the new solid torus. The sign of the lifted \(2\mu\) longitude is fixed below by the positive \(f\) coordinate. [CERT E07, peripheral markings and corner meridian](../../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md#the-outer-pillowcase-and-endpoint-words)

## The moving arc and cap coordinates

Use an invariant exterior collar to extend \(U\) slightly and write \(z\) for its complex \(D^2_a\) coordinate. On the extended tube the difference between the averaged degree form and \(d\mu+2\,df\) is exact, by the specified periods. Both evaluate to \(2\) on \(Y\), so a real primitive of the difference is invariant. Subtract the differential of that primitive multiplied by an invariant radial cutoff equal to one on \(U\) and a smaller collar. The adjusted form still evaluates to \(2\) on \(Y\). Fix the additive phase of its integral so

\[
p(z,\mu,f)=\mu+2f\pmod1
\]

on the native tube and smaller collar. Meridians and longitudes here are measured in turns. In \(F_t=p^{-1}(t)\), the solid torus is parametrized by \((z,f)\mapsto(z,t-2f,f)\). Its core is the lifted regular dual core. With positive \(f\) the lift runs along \(-2\mu\) downstairs. The return involution translates \(f\) by \(1/2\) in this chart and fixes \(z\).

In E07's rectangular model let \(I\) be the closed interval of the original fibre circle used for the first surgery ball, with complementary closed interval \(I'\). The ball cap about the reverse circle in \(W\) is \(D^2_a\times I'\times S^1_\mu\), rounded in \((z,f)\). Its intersection with \(F_t\) is the graph ball \(B_t\) with \(\mu=t-2f,\ f\in I'\). The old belt after drilling its two disks at the poles of \(S\) is precisely \(\{z=0\}\times I\times S^1_\mu\) in the complementary piece. Consequently its intersection with the punctured fibre \(F_t\setminus\operatorname{int}B_t\) is the proper arc

\[
A_t=\{(0,t-2f,f): f\in I\}.
\]

Its two boundary points lie at the two labelled ends \(f_-,f_+\) of \(I\). The original \(D^2_a\) directions \((\partial_{\Re z},\partial_{\Im z})\) are tangent to \(F_t\) and give the arc normal frame there, including at each endpoint. The inverse circle lies at \(z=0,\ f=f_0\) for some interior \(f_0\in I'\). The graph ball framing uses \(\partial_{\Re z},\partial_{\Im z},\partial_f-2\partial_\mu\). Modulo the tangent \(\partial_\mu\) of the inverse circle this is the native product three-frame, with the same orientation. The graph levels therefore preserve the prescribed reverse-surgery framing. [CERT E07, rectangular replacements](../../../../investigations-2/05_certificates/reviews/E07_MARKED_FAMILY.md#section-framing-and-surgery) · [TUBE E76, inverse circle and product framing](../../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md#actual-geometric-hypotheses-and-reverse-circle)

For the reverse sphere cap, identify \(\partial B_t\) with the rounded \(S=\partial(D^2_a\times I')\) by its \((z,f)\) coordinates. This keeps the two polar \(D^2_a\) disks of \(S\). If \(x\in S\) and \(t\) is the angle of the filling disk, then the boundary identification to the original chart has angle \(\mu=t-2f(x)\). It extends over the \(S^2\times D^2\) cap by

\[
(x,w_t)\longmapsto \big(x,e^{-4\pi i f(x)}w_t\big).
\]

Here \(f\) is the fibre coordinate on \(S\) in the rectangular chart, chosen constant on the polar disk faces and smoothed at the corners. Only its exponential occurs in the map. At each polar face the factor is a fixed rotation of the normal disk. At the centres \(x_-,x_+\) it takes the added disks \(\{x_\pm\}\times D^2\) to the original two belt disks, with their \(z\)-normal frames. The disk orientations are the ones attaching to the opposite ends of the oriented annulus. The angle change is independent of \(t\), and the \(z\) frame acquires zero turns. This is the comparison to the actual original closing, with its original belt and compressed polar disks.

## Relative one-period return

Use a radial function \(\eta\) equal to \(1\) on all of the native tube and near its boundary, decreasing to \(0\) in the added exterior collar where \(p=\mu+2f\). On \(F_0\) set \(H_t(z,f)=(z,f-t\eta(|z|)/2)\) on this extended tube and extend by the identity. The fibre transport is \(\Psi_t=\Phi_{t/2}\circ H_t:F_0\to F_t\). On \(U\) it keeps \((z,f)\) fixed and advances \(\mu\) by \(t\), which takes the native ball, arc, labelled endpoint collars and all their frames to their graph copies. In the correction collar the full formula is

\[
\Psi_t(z,\mu,f)
  =\big(z,\mu+t\eta,\ f+t(1-\eta)/2\big).
\]

It has \(p=t\) on the initial fibre. The return \(M=\Psi_1\) is \(\sigma\) outside the extended tube. In the \(F_0\) collar chart it is \((z,f)\mapsto(z,f+(1-\eta)/2)\). It fixes the native ball and arc pointwise on their product germs, so it fixes both endpoint frames. The half-period shift has been corrected by precisely the opposite half-turn in the lifted longitudinal \(f\) direction on the native disk bundle. The cutoff implements the correction in a collar beyond the whole prescribed ball. The return is smooth at its mapping-torus seam since \(H_t\) has the flow law in the tubular coordinates, \(H_t\) commutes with \(\sigma\), and \(\Psi_{t+1}=\Psi_t\circ M\).

Changing the cutoff with the same constant regions gives an isotopy fixed on the native product germs and agreeing with the deck map off the collar. Changing the normalized degree form within the same integral class changes the two maps by a real exact term vanishing near the tube after adjusting the common phase. Interpolate linearly and use a multiple of \(Y\) to identify their levels, with the identification fixed near the tube. Thus these choices allow the same relative return up to smooth isotopy. In the displayed representative \(M^2\) is an integral longitudinal shear on the correction collar, given by \(f\mapsto f+1-\eta\) modulo turns there, and is the identity on the two constant regions. Retaining this collar map records the comparison in the native coordinates. An identification with a separately chosen Heegaard picture of \(S^3\), an identification of its arcs, and an expression for \(M\) in that picture would be additional choices.

## The arc is knotted and the diagram is open

Let \(J\) be the rounded exterior of the belt together with the compressed sphere, equivalently the exterior of the arc sweep in the punctured fibre bundle. The transport above gives it the mapping-torus description of a proper arc exterior with return fixing an oriented native meridian. If \(A_0\) were unknotted in \(F_0\setminus\operatorname{int}B_0\cong D^3\), that exterior would be a solid torus and its group \(\mathbb Z\) would be generated by the oriented arc meridian. The return fixes that generator, so \(\pi_1(J)\) would be \(\mathbb Z^2\).

Drill the original belt first in the \(D^2_a\times\partial(I\times D^2_\mu)\) cap. This leaves the original circle exterior up to a collar. The remaining part of \(S\) in it is an annulus, the circumference \(S^1_a\) times the remaining core interval through \(I'\). Its product normal tube has meridian \(\mu\). Restoring that tube fills \(J\) to the exterior \(E_\gamma\) of the original section, inducing the quotient of \(\pi_1(J)\) by the normal closure of \(\mu\). Removal of the section from the original mapping torus preserves its fundamental group by codimension-three general position. That group contains the injected nonabelian \(Q_8\times C_{11}\) fibre subgroup. Hence \(\pi_1(J)\) cannot be \(\mathbb Z^2\), proving that the arc in the native punctured fibre is knotted. Closing the arc by the straight diameter in \(B_0\) yields the connected lifted dual-core knot. [M3-E08, the original mapping-torus group](../../../../master-3/research-progress/handoffs/RETURN_E08.md#the-marked-group-and-section-surgery)

The checked data are a labelled double-cover input for the drilled orbit chart, its lifted regular tube and meridian, a specified puncture of its core, the proper arc sweep, its framed relative return and the maps restoring the native cap. To obtain a trisection diagram one still needs an explicit Heegaard or relative trisection decomposition supporting this arc and these marks, with the return expressed on the actual curves and arcs. The present construction specifies neither those cut systems nor a trisection move or decrease.
