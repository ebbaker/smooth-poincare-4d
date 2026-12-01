# A quaternionic two-form, its connection, and the real boundary action

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base 6945e9e9c890, actual serving variant and effort unavailable. Conceptual follow-up to the [prescribed Dirac equations](DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md) and the [extended-disk assessment](../../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r16-assessment). This discussion compares a chiral quaternionic curvature with a triple of ordinary closed pole forms. Separate non-author readers checked the curvature compatibility calculation and the projected spinor and boundary matrix identities. Solvability and the sign on a new marked boundary are open.

## Promoting the two-form itself

A real self-dual two-form already acts on a chiral spinor through an imaginary quaternion. The proposed new datum has a second, internal index, \(\boldsymbol\Omega\in\Omega^2(X;\operatorname{Im}\mathbb H)\). There are two natural derivatives. For a fixed coefficient space, ordinary \(d\) packages the pole forms and their primitives componentwise. For a unit-quaternion connection, the curvature and Bianchi identity are
\[
 \boldsymbol\Omega=F_{\mathbf A}=d\mathbf A+\mathbf A\wedge\mathbf A,
 \qquad d_{\mathbf A}\boldsymbol\Omega=0 .
\]
Use ordinary matrix multiplication in the wedge and \([\mathbf i,\mathbf j]=2\mathbf k\), cyclically.

Here is a local compatibility test for trying to impose both descriptions simultaneously. Suppose in a fixed adjoint frame the three components of \(F_{\mathbf A}\) are separately closed and form a basis of \(\Lambda^+\) throughout a nonempty open set. Write \(\mathbf A=\sum I_i a_i\) and \(F_{\mathbf A}=\sum I_i\omega_i\). Bianchi then gives \(a_j\wedge\omega_k=a_k\wedge\omega_j\) for all cyclic triples. At each point, oriented internal and self-dual basis rotations give \(\omega_i=\lambda_i\sigma_i\) by signed singular value decomposition, with each \(\lambda_i\ne0\) and \(\sigma_i(v,w)=g(J_i v,w)\) a positive quaternionic triple. Apply the four-dimensional Hodge star, set \(b_i=a_i^\sharp/\lambda_i\), and use \(*(\xi\wedge\sigma_i)=(J_i\xi^\sharp)^\flat\). The equations become \(J_k b_j=J_j b_k\). For instance \(b_2=-J_3 b_1,\ b_3=J_2 b_1\). The remaining equation gives \(b_1=-b_1\). All these rotations occur after taking the exterior derivatives in the original fixed frame, in the pointwise algebraic equation for its connection coefficients. Thus \(\mathbf A=0\) on the open set, contradicting its prescribed rank-three curvature. This already applies to the flat constant pole triple. The original pole evaluation is invertible sufficiently far out by its leading term, so the test matters even at the model end. The published uniqueness of the compatible connection for a normalized self-dual frame is the related orthonormal case. [Bhoja–Krasnov, Theorem 1.7 and equation (1.14)](https://arxiv.org/pdf/2405.15408#page=7) · [Covariant Bianchi identity](https://staff.fnwi.uva.nl/h.b.posthuma/Lecture5.pdf#page=8) · [Pole end normalization](../../../../master-2/research-overview/OVERVIEW.md)

There is a controlled alternative that makes both the input one-form and its curvature quaternionic. Choose two geometrically prescribed real one-forms \(\gamma_2,\gamma_3\) cut off away from the marked end, and set
\[
 \mathbf A_\epsilon=\mathbf i\alpha+\epsilon(\mathbf j\gamma_2+\mathbf k\gamma_3),
 \qquad \boldsymbol\Omega_\epsilon=F_{\mathbf A_\epsilon},\qquad
 (\boldsymbol\Omega_\epsilon)_1=\omega+2\epsilon^2\gamma_2\wedge\gamma_3 .
\]
It agrees with the original abelian embedding on the end. The transverse terms enter the spinor connection at order \(\epsilon\); the change in the first curvature component is quadratic and explicitly known. The auxiliary one-forms can come from companion pole primitives in prescribed gauges. Two prescribed auxiliary one-forms suffice with the single physical pole form. Imposing self-duality on all three curvature components would add a nonlinear PDE. This is an ansatz for an auxiliary connection, with the real zero set and real boundary sign still to be checked for any proposed witness.

More generally a unit quaternion \(q\) selects a signed imaginary axis \(q\mathbf i q^{-1}\). In its frame write \(q^{-1}\mathbf A q+q^{-1}dq=\mathbf i a_1+\mathbf j a_2+\mathbf k a_3\). The induced abelian curvature is
\[
 da_1=(q^{-1}F_{\mathbf A}q)_1-2a_2\wedge a_3 .
\]
The remaining change \(q\mapsto q e^{\mathbf i\theta}\) takes \(a_1\mapsto a_1+d\theta\); the transverse wedge and the curvature are invariant. For the original physical target, one must recover \(da_1=\omega\), or reconstruct another real primitive with that derivative, then check its oriented action. If this same projected line is the line of a pure doublet, write that doublet as \(e^{-h}\) times its unit section. In its frame, choosing the representation weight \(-i\) on this line, the projected chiral equation is \((-dh-ia_1)^{0,1}=0\), hence \(a_1=d^c_Jh\). Demanding \(da_1=\omega\) *in that same line* again forces the old pure scalar equation. The determinant construction below can keep the physical curvature fixed while the spinor line acquires a different curvature. An independent algebraic reader reconstructed both the Bianchi contradiction and the factor two in this moving-frame projection.

## One prescribed real form and a rotating spinor direction

In the scalar model \(\alpha\) is already a real one-form primitive, \(d\alpha=\omega\). The twist is the line connection \(d-i\alpha\). The earlier tensor trial takes its unknown one-form \(\mathcal B\) in \(\Lambda^+\), with the actual real \(\omega\) selecting its physical component. A different use of quaternions is to enlarge the connection in the chiral Dirac equation itself.

On the same zero-free shell with the same polar \(J=J_\omega\), take a Hermitian rank-two bundle with a fixed determinant framing and an \(SU(2)\) connection \(D_B\). The defining complex representation of \(SU(2)\) is the unit-quaternion action. Tensor by the former central line connection, so locally
\[
 \nabla^{\mathbb A}=D_B-i\alpha I_2,\qquad
 F_{\mathbb A}=F_B-i\omega I_2,\qquad
 F_B=dB+B\wedge B,\qquad \tfrac i2\operatorname{tr}F_{\mathbb A}=\omega .
\]
The normalized determinant curvature therefore recovers the original real two-form for every choice of the auxiliary connection. The commutator in \(F_B\) makes this different from putting three closed two-forms side by side. [Kobayashi, Ch. I §5, (5.18)–(5.19), connection and curvature on the determinant](https://api.pageplace.de/preview/DT0400.9781400858682_A23704788/preview-9781400858682_A23704788.pdf#page=30)

Try one pure vector-valued component, \(\bar\partial_{J,\mathbb A}s=0\), with \(s=e^{-h}v\), \(v^\dagger v=1\). Its normalized complex line takes values fiberwise in \(\mathbb{CP}^1\simeq S^2\). Define the real one-form \(b_v=-i\,v^\dagger D_Bv\). Projecting the equation onto \(v\) gives \((-dh+i b_v-i\alpha)^{0,1}=0\). The orthogonal projection gives the second equation below:
\[
 \alpha=d^c_J h+b_v,\qquad (1-vv^\dagger)\bar\partial_{J,B}v=0,\qquad
 dd^c_J h=\omega-db_v.
\]
For a scalar of unit phase and trivial \(B\), \(b_v=d\theta\) locally. A rotating line can have \(db_v\ne0\). A central change of phase \(v\mapsto e^{i f}v,\ \alpha\mapsto\alpha+df\) changes \(b_v\) by \(df\), so its curvature is unchanged.

There is a direct test against the old bracket obstruction. For type \((0,1)\) fields \(V,W\), let \(Z=[V,W]^{1,0}\). Commuting covariant derivatives gives \(\nabla_Z^{\mathbb A}s=-F_{\mathbb A}(V,W)s\). The normalized projection of the left side is \(-2dh(Z)\), and \(\omega(V,W)=0\). Hence
\[
             2dh(Z)=v^\dagger F_B(V,W)v .                              \tag{1}
\]
If \(F_B^{0,2}\) vanishes throughout a bracket-generating Gerig patch, the right side is zero, and every such height is constant on that patch by the old bracket argument. Curvature in this component could supply the formerly excluded derivatives. A prescribed \(B\), a solution with \(s\ne0\), and signed control of \(b_v\) are still required. For \(U=J\alpha^\sharp\) the rate is \(dh(U)=-|\nabla h|^2-b_v(J\nabla h)\). On the earlier obstructed patches the real-primitive lower bound applies to \(\alpha-d^c_Jh=b_v\). On the measured negative disk boundary every primitive of its fixed trace still has a negative invariant mean. [Fixed-polar and mixed estimates](../../notes/DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md) · [Measured physical action](../../notes/DLP_R13_DRIVEN_FACE_ACTION_20261201.md)

Two algebraic checks delimit a proposed solve. With \(B=0\), each nonzero scalar coordinate of a solution separately solves the old equation on its nonvanishing set. If two pure solutions of a common \(\mathbb A\) form an invertible complex matrix \(S\), the Leibniz rule on columns gives \(\bar\partial_{J,d-2i\alpha}\det S=0\). Its scalar height \(-\tfrac12\log|\det S|\) solves \(dd^c_J h=\omega\), again excluded on the obstructed patch. A natural first test for a *single* doublet is to prescribe the positive chiral spin connection of the shell metric with its end frame, compute its \(F_B^{0,2}\) on the already positive Gerig collar, and apply (1). A nonzero curvature component alone gives no solution or sign.

## Three initial forms and one boundary test

For a fixed conformal class and pole the project's residue theorem gives a real-linear family \(u\mapsto\omega_u\) for \(u\in\Lambda^-_p\). Choose an oriented orthonormal basis in that one fixed coefficient space and real primitives \(d\alpha_i=\omega_i\) on the puncture. Exactness follows from \(H^2(X;\mathbb R)=0\). In a fixed prepared conformal class containing the specified pole form one can start with its residue as the first basis direction after normalization. The partner solutions then belong to that same class. Preparing an individual member can change the metric or form; any partners imported from an earlier class require a comparison. [Pole family, markings and evaluation](../../../../master-2/research-overview/OVERVIEW.md) · [One-circle preparation](../../manuscript/last_circle_and_smooth_recognition.tex)

Write \(\boldsymbol\alpha=\mathbf i\alpha_1+\mathbf j\alpha_2+\mathbf k\alpha_3\), with ordinary componentwise \(d\). On a known marked ball \(V\) with outward \(H,\nu\), define \(\iota_{K_i}\nu=\omega_i|_H\). For one constant unit coefficient \(u\), the actual characteristic is \(K_u=\sum u_iK_i\) and the primitive is \(\alpha_u=\sum u_i\alpha_i\). Set
\[
 S_{ij}(x)=\tfrac12\{\alpha_i(K_j)+\alpha_j(K_i)\},\qquad
 \alpha_u(K_u)=u^\mathsf T S(x)u .
\]
The real part of the quaternionic contraction alone would measure only the trace of this matrix, up to the sign from \(\mathbf i^2=-1\). A positive trace can coexist with changing positive directions across the boundary. The bound \(\min_H u^\mathsf T S(x)u>0\) certifies a positive primitive of the chosen member there. The same ball must enclose every zero of that member and its end must have the required marking. The question needs one common \(u\) over all of \(H\). Allowing a spatially varying \(u\) gives \(d(\sum u_i\alpha_i)=\sum u_i\omega_i+\sum du_i\wedge\alpha_i\).

Stokes gives \(\bar S_{ij}=\operatorname{Vol}_\nu(H)^{-1}\int_V\omega_i\wedge\omega_j\) for the \(\nu\)-mean. Thus the bulk data can pick a candidate direction. For example take a unit top eigenvector of \(\bar S\) and bound the variation of its scalar quadratic form over the boundary. On a Euclidean ball of radius \(R\) with the standard positive quaternionic triple and its radial primitives one has \(K_i=J_i n\) and \(S=(R/2)I_3\). In a curved ball the off-diagonal entries measure whether a single combination can improve the boundary minimum. Different primitive gauges can change the pointwise test. A negative invariant measure for the same chosen \(u\) retains its sign under all exact gauge changes. The signed Hopf means previously measured on the disk ball are three components of **one** trace in a round frame. Computing \(S\) requires the other actual pole forms on the same marking.
