# SP4-SHC-E04 · Cap 1 north patch · Return 1

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance, GPT-6 family. The [issued request](REQUEST_E04_SEAM.md)
specified a bounded execution packet with GPT-6.2 Sol/ultra. Actual serving
variant, reasoning effort and tier are unavailable to this helper. Repository
inputs are at commit `63512a30ce677b86941a2eee5d5ac670618195cf`. Evidence is an
exact local calculation in the smooth, oriented, positive definite category
and a replay of the two global control arguments. Independent specialist
review is pending.

## Native transition and orientations

Use \(r=\sqrt{a^2+b^2}\), \(\theta=\arg(a+ib)\) unwrapped near \(a=1,b=0\),
\(t=\theta/(2\pi)\), and \(p=(u,v,\sqrt{1-u^2-v^2})\). In the signed collar
\(r=1+s\), the exterior coordinates continued from \(s\geq0\) are given by
\[
 F(a,b,u,v)=\left(
 c_1^X(t)+\epsilon r u,\;
 c_1^Y(t)+\epsilon r v,\;
 \phi_1+\epsilon r \sqrt{1-u^2-v^2},\;
 \theta
 \right),\qquad \epsilon=1/16,\quad\phi_1=\pi/3.
\]
Here \(c_1\) is the native cap-1 attaching path. This uses the complete
collar map, including the signed normal derivative, and the original raw
radian and coordinate scales. Translations at the two origins leave the
derivatives unchanged. [CERT E06, framed handles and signed collar](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

The cap chart has the product orientation of \(D^2\times S^2\). At the north
pole \((\partial_u p,\partial_v p)=(e_1,e_2)\) in the sphere factor and
\((p,e_1,e_2)=(e_3,e_1,e_2)\) has positive determinant. On the exterior,
the order \(X,Y,\phi,\theta\) is outward-normal-first for \(F_{\mathrm{planar}}\times D^3\).
Moving the outward normal \(p(\phi,\theta)\) past the two planar directions
has even sign, and \(\det(p,p_\phi,p_\theta)=\sin\phi>0\). In each positive
coordinate order the triple is left multiplication by \(i,j,k\) in \(1,i,j,k\).
Its Euclidean fundamental forms, with \(\omega_I(v,w)=g(Iv,w)\), are self-dual.

At \(x_0=(1,0,0,0)\), one has \(dr=da\), \(d\theta=db\),
\(d\sqrt{1-u^2-v^2}=0\), and \(c'_1(0)=0\) because the slot reparametrization is
flat at the junction. With target coordinate directions denoted by \(e_X,e_Y,
e_\phi,e_\theta\), the derivative has columns
\((\epsilon e_\phi,e_\theta,\epsilon e_X,\epsilon e_Y)\). Thus
\[
 A=DF(x_0)=
 \begin{pmatrix}
 0&0&\epsilon&0\\
 0&0&0&\epsilon\\
 \epsilon&0&0&0\\
 0&1&0&0
 \end{pmatrix},
 \qquad
 \det A=\epsilon^3>0,\qquad
 A^\mathsf T A=\mathrm{diag}(\epsilon^2,1,\epsilon^2,\epsilon^2).
\]
The singular values are \(1,\epsilon,\epsilon,\epsilon\).

## Fixed triples and the equal-chart control

Write \(I_C\) for left \(i\) in the cap coordinates and \(I_E\) for left \(i\)
in the exterior coordinates. The actual intertwining defect is
\[
 (AI_C-I_EA)\partial_a=(1-\epsilon)e_\theta=\tfrac{15}{16}e_\theta.
\]
If a rotation \(R\in SO(3)\) relabelled the exterior triple to permit
intertwining, the image of \(i\) would act as the orthogonal left
multiplication \(L_{Ri}\). The norms of \(AI_C\partial_a\) and
\(L_{Ri}A\partial_a\) would have to agree. They are \(1\) and \(\epsilon\).
This also rules out pointwise rotation at \(x_0\). The same defect follows as a
limit from \(s>0\) by smoothness, so agreement on an open overlap approaching
this seam point is impossible. The one specified point decides the frozen test.

For the equal-chart control, use the same positively ordered coordinates with
the same scale on both halves of a signed collar. After the common origin
translation the transition is the identity on the whole comparison
neighborhood. The four singular values are all \(1\), every intertwining defect
vanishes, and the ordinary flat connection is torsion-free and preserves
the common triple on that neighborhood.

## Pullback on the overlap

The signed continuation gives a smooth local diffeomorphism since \(A\) is
invertible. Transport the exterior data to the cap-side collar by
\[
 \widetilde I_C=(DF)^{-1}I_E\,DF,\qquad
 \widetilde J_C=(DF)^{-1}J_E\,DF,\qquad
 \widetilde K_C=(DF)^{-1}K_E\,DF,\qquad
 \widetilde D_C=F^*D_E,
\]
where \(D_E\) is the flat exterior coordinate connection. This smooth
torsion-free connection preserves the transported triple, which is integrable
and has positive metric \(F^*g_E\). Joyce's Obata uniqueness applies to a smooth
integrable quaternionic triple. His converse uses a torsion-free connection
preserving all three individual endomorphisms. [Joyce, Math. Ann. 290 (1991),
§2, pp. 324–325, primary passage checked](https://people.maths.ox.ac.uk/joyce/hqqq.pdf#page=2)

The cap data obtained this way differ from the frozen coordinate data.
For example, \(\widetilde I_C\partial_a=\epsilon\partial_b\) at \(x_0\).
The connections themselves differ at that point. The mixed second derivative
\(\partial_a\partial_b F(x_0)=-e_\theta\) follows from
\(\partial_a\partial_b\arg(a+ib)|_{(1,0)}=-1\), the flat slot junction and
\(\partial_a\partial_b r|_{(1,0)}=0\). Therefore
\[
 \bigl(\widetilde D_C-D_C\bigr)_{\partial_a}\partial_b
   = A^{-1}\partial_a\partial_b F(x_0)=-\partial_b,
\]
with \(D_C\) the flat cap coordinate connection. By Obata uniqueness each
frozen triple forces its own connection. Their different limits preclude a
smooth torsion-free connection preserving the frozen triple on each side.
The pullback gives compatible data through the local overlap. Extension
through the rest of the cap remains open.

## End criterion and group controls

The end criterion is a smooth positive integrable triple on the full marked
puncture \(M\setminus\{q\}\) whose induced positive definite conformal class
has a smooth nondegenerate representative \(\bar g\) on the original closed
smooth \(M\). The triple itself may be singular at \(q\). Integrability gives
\(W^+=0\) in its compatible orientation, and smoothness gives the same at
\(q\). On either closed integral homology four-sphere control the signature is
zero. The closed signature identity
\[
 12\pi^2\sigma(M)=\int_M\bigl(\lVert W^+\rVert^2-\lVert W^-\rVert^2\bigr)
 \,dV_{\bar g}
\]
in Weyl-operator Hilbert–Schmidt norm then gives \(W^-=0\). A simply connected
closed conformally flat four-manifold develops locally diffeomorphically
into \(S^4\). Compactness makes that map a surjective covering, so it is a
diffeomorphism. This proves the recognition implication on a homotopy sphere
under the stated full end criterion. On the standard \(S^4\), stereographic
\(\mathbb H\) and the round conformal compactification realize the criterion.
[Dunajski, arXiv:math/9808137v1, §1, primary passage checked](https://arxiv.org/pdf/math/9808137#page=1) ·
[PHI end argument and setup controls](../../../../12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-overview/OVERVIEW.md#precise-equivalence) ·
[PHI task ownership](../../../../12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/REGISTER.md)

- **Poincaré spin.** The spin retains the binary icosahedral fundamental group.
  Its finite universal cover would be compact, simply connected and conformally
  flat if the end criterion held. The developing map would identify the cover
  with \(S^4\), contradicting
  \(\chi(\widetilde M)=120\chi(M)=240\) and \(\chi(S^4)=2\).
  [Spin construction and group](../../reviews/SETUP_SOURCE_AUDIT_20261202.md#applicable-smooth-imports)
- **Higman homology four-sphere.** The finite balanced Higman presentation
  has zero abelianization, so the dimension-four realization in Kervaire
  p. 68 applies. Its nontrivial fundamental group \(H\) admits no nontrivial
  finite quotient. If the end criterion held, the closed conformally flat
  structure would have holonomy \(\rho:H\to PO(5,1)\). This effective Möbius
  group is linear by conjugation on \(6\times6\) real matrices, whose kernel in
  \(O(5,1)\) is \(\{\pm\mathrm{Id}\}\). Mal'cev's theorem applies to the
  finitely generated image over \(\mathbb R\) and makes it residually finite.
  A nontrivial image would give
  \(H\) a nontrivial finite quotient, so \(\rho\) is trivial. Equivariance
  would then descend the developing map to a local diffeomorphism from the
  closed \(M\) to \(S^4\), for which the covering conclusion contradicts
  \(\pi_1(M)=H\). The Higman group properties are inherited from the recorded
  control evidence. The primary Higman publisher route was inaccessible in
  this run. [Kervaire, p. 68, primary passage checked](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kervsmoo.pdf#page=3) ·
  [Mal'cev, Mat. Sb. 8 (1940), Theorem VII, p. 416, primary passage checked](https://www.mathnet.ru/links/3f34e4e12b1952fdcce6afda1add747b/sm6037.pdf#page=12) ·
  [Higman source access and control provenance](../../../../10_tame_structures_and_punctures/reviews/E01_SECTION_EIGHT_20261202.md#source-access-and-controls)

Both controls admit the equal-chart construction on coordinate balls and the
pullback construction on any local smooth overlap. Both exclude a full
end-regular triple by the respective global contradictions. These tests use
the stated control manifolds and make no identification of their handle
overlaps with the named native cap.

## Disposition

The mismatch prediction holds for the prescribed cap-1 north-patch triples,
and the equal-chart calibration passes throughout its neighborhood.
The exact one-point obstruction decides the frozen comparison. Any proposal
to change the triple on a compact side must specify how it extends there and
what exterior and end data it matches. That choice returns to the lead and
the PHI owner. This calculation supplies no full-cap extension or handle
cancellation.
