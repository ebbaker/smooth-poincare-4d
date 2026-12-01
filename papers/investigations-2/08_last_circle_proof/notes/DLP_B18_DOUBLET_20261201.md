# DLP-E36 · The positive half-spin doublet on the Gerig collar

1 December 2026, prepared for Edward B. Baker III with OpenAI Codex assistance. Base \(\texttt{d59b9740a3b5}\). The bounded execution packet inherits the selected model and effort. Exact serving variant and effort are unavailable. Inputs are the [frozen R18 request][r18] (SHA-256 prefix \(\texttt{57ebb884971b6}\) before adjudication), the [R01 central gauge and end data][r01], and the [marked translated pair][pair]. The calculation uses one point, commutators through length five, and exact modular Taylor arithmetic.

Every smooth local column satisfying \((D_B-iP\lambda_G I_2)^{0,1}s=0\) on an open subset of the unmodified zero-free core is zero there. The positive translated sphere's actual exterior collar contains such an open subset, including an open subset of the earlier scalar bracket locus. Its prescribed nowhere-zero doublet therefore fails the full covariant equation.

## The physical connection and its positive block

In the positively oriented scaled coordinates \(Z=x+iy\), \(W=u+iv\), let \(q=(x,y,u,v)\), \(Q=|q|^2\), and \(e_j=\partial_{q_j}\) for \(0\leq j\leq 3\). On the plateau \(Q<2\), the cutoff term and its derivatives vanish. Write
\[
 f=x^2+y^2-u^2-v^2-1,\qquad
 r=-(\lambda+x)v-yu,\qquad t=(\lambda-x)u+yv,\qquad \lambda=2^{80}.
\]
The normalized form \(\omega_G\) has coefficients \(f,r,-t\) against \(dx\wedge dy+du\wedge dv,\ dx\wedge du-dy\wedge dv,\ dx\wedge dv+dy\wedge du\), respectively. Its Euclidean skew representative and squared magnitude are
\[
 A(f,r,t)=
 \begin{pmatrix}0&-f&-r&t\\f&0&t&r\\r&-t&0&-f\\-t&-r&f&0\end{pmatrix},
 \qquad -A^2=S I_4,\qquad S=f^2+r^2+t^2.
\]
These signs use \((Aq)_j=\omega_G(q,e_j)\). The physical form is \(P\omega_G\) with \(P=2^{-200}\). On \(U=\{Q<2,\ S>0\}\), \(J=A/\sqrt S\) and the compatible Riemannian metric is \(g=P\sqrt S\,g_{\rm Euc}=e^{2\phi}g_{\rm Euc}\), where \(\phi=\tfrac12\log P+\tfrac14\log S\). [Gerig, Example 1.7, p. 3](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, §2, (2.5)–(2.7)](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3) · [Marked tensors][pair]

The normalized central primitive has coordinate coefficient column \(A(f_*,r_*,t_*)q\), where
\[
 f_*=\tfrac14(x^2+y^2-u^2-v^2-2),\qquad
 r_*=-\tfrac13\lambda v-\tfrac14(xv+yu),\qquad
 t_*=\tfrac13\lambda u+\tfrac14(-xu+yv).
\]
This is the frozen Euler primitive \(\lambda_G\). Indeed, each homogeneous closed two-form coefficient piece of degree \(k\) has primitive \(\iota_E\omega_k/(2+k)\) for the Euler field \(E=\sum_j q_j e_j\), by Cartan's formula. The central term is \(-iP\lambda_G I_2\) and its curvature is \(-iP\omega_G I_2\). On the parallel flat end, \(\alpha=d^c_J h\) for \(h=r_{\mathrm{end}}^2/4\) in the physical radial coordinate. For a vector \(V\) of \(J\)-eigenvalue \(-i\), \(-i\alpha(V)=dh(V)\), so the specified first constant column times \(e^{-h}\) solves the flat equation with phase one. [Original primitive and framing][r01] · [Marked tensors][pair]

In the spin lift of the orthonormal frame \(\widehat e_a=e^{-\phi}e_a\), use \(c_a c_b+c_b c_a=-2\delta_{ab}I\) and complex volume \(-c_0c_1c_2c_3\). Its \(+1\) block has \(c_0c_1=c_2c_3\), \(c_0c_2=-c_1c_3\) and \(c_0c_3=c_1c_2\). Use the following matrices for \(c_0c_1,c_0c_2,c_0c_3\), respectively:
\[
 \begin{pmatrix} i&0\\0&-i\end{pmatrix},\qquad
 \begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
 \begin{pmatrix}0&i\\i&0\end{pmatrix}.
\]
The first times the second is the third, and the three self-dual bivectors act in this block. The conformal Levi-Civita connection satisfies
\(\nabla_{e_j}\widehat e_a=(\partial_a\phi)\widehat e_j-\delta_{ja}\sum_b(\partial_b\phi)\widehat e_b\).
The lift of \(\langle\nabla_{e_j}\widehat e_a,\widehat e_b\rangle\) is the coefficient of \(c_a c_b/4\) with ordered summation. This sign gives \([c_a c_b,c_a]=2c_b\) for \(a\ne b\), as required by Clifford compatibility. Thus the full coordinate multiplier is
\[
 B_j-iP\lambda_G(e_j)I_2,\qquad
 B_j=\sum_{a\ne j}\frac{\partial_a S}{8S}\,c_a c_j.
\]
The constant physical scale cancels in \(B_j\) and remains in the central term.

## The redundant commutator

Use \(X=e_0+iJe_0,\ Y=e_2+iJe_2\). Both have \(J\)-eigenvalue \(-i\), so \(L_Xs=L_Ys=0\) is necessary on any solution, with
\[
 L_V=V+\sum_j V^j\bigl(B_j-iP\lambda_G(e_j)I_2\bigr),\qquad V=X,Y.
\]
Form
\[
 L_2=[L_X,L_Y],\qquad L_{k+1}=[L_Y,L_k]\quad (k=2,3,4),
 \qquad [L,L']=LL'-L'L.
\]
If \(L=V+M\) and \(L'=W+N\), their commutator is first order:
\[
 [L,L']=[V,W]+V(N)-W(M)+[M,N].
\]
Consequently the lifted words annihilate any smooth solution. Write their vector parts as \(V_j\) and their matrix multipliers as \(M_j\), with \(j=X,Y,2,3,4,5\). Let \(\Delta=\det(V_X,V_Y,V_2,V_5)\), and let \(\Delta_j\) for \(j=X,Y,2,5\) replace the column \(V_j\) by \(V_3\) in this same determinant. The adjugate identity gives the operator equality
\[
 \Delta L_3-\sum_{j=X,Y,2,5}\Delta_j L_j
   = \mathcal M,\qquad
 \mathcal M=\Delta M_3-\sum_{j=X,Y,2,5}\Delta_j M_j.
\]
The coefficients on the left multiply after differentiation. In particular \(\mathcal M s=0\) without dividing by \(\Delta\).

## Exact witness at the origin

At \(q=0\), \(Q=0\) and \(S=1\), so the positive branch of \(\sqrt S\) has value one and its Taylor coefficients belong to \(\mathbb Q\) there. The finite-field calculation maps \(i\) to \(10\) modulo \(101\), with \(10^2=-1\) in the field. It maps \(\lambda\) to \(84\) and \(P=2^{-200}\) to \(1\). The coordinate multipliers require powers of \(2\), \(3\) and \(S(0)\) in denominators, with \(k!\) for \(k\leq 4\) in the binomial expansion. All are units at this prime. The two initial operators use Taylor degree four. Successive commutators reduce the needed degree by one, since the longest word uses four differentiations of their coefficients. The polynomial \(S\) has degree four, so its derivative in \(B_j\) is exact before multiplication by the expansion of \(S^{-1}\).

The [checker](../numerics/dlp_b18_doublet.py) gives the following residues. Vector entries use coordinate order \(x,y,u,v\). Matrix entries are listed in row order.

| Operator | Vector part | Matrix multiplier |
|---|---|---|
| \(L_X\) | \((1,91,0,0)\) | \((0,0,0,0)\) |
| \(L_Y\) | \((0,0,1,91)\) | \((0,0,0,0)\) |
| \(L_2\) | \((0,0,84,32)\) | \((0,87,0,0)\) |
| \(L_5\) | \((79,25,0,0)\) | \((2,0,0,65)\) |
| \(L_3\) | \((75,58,0,0)\) | \((97,0,0,72)\) |

For a check on the central sign, \(V_2(0)=(0,0,\lambda,i\lambda)\) and \(\omega_G(X,Y)=0\) identically. The central part of \(M_3(0)\) comes from \(-iP\omega_G(Y,V_2)(0)=-2P\lambda\), whose residue is \(34\), equal to half the trace of the displayed multiplier. For a check on the positive spin lift, \(dS(0)=0\) and \(\operatorname{Hess}S(0)=\operatorname{diag}(-4,-4,4+2\lambda^2,4+2\lambda^2)\). Therefore the spin curvature at \((X,Y)\) there is \(\tfrac{\lambda^2}{2}(c_0c_2-ic_0c_3)\), with upper-right entry \(\lambda^2\). This gives the displayed \(87\) for \(M_2(0)\).

The determinant and four replacement minors are \(44\) and \((68,0,0,0)\), respectively. Hence
\[
 \mathcal M(0)\equiv
 \begin{pmatrix}26&0\\0&37\end{pmatrix}
 \pmod{101},\qquad \det \mathcal M(0)\equiv53\pmod{101}.
\]
Both \(\Delta(0)\) and \(\det\mathcal M(0)\) are nonzero in characteristic zero. This is a rank obstruction for the full column equation, including the part orthogonal to any proposed unit column.

## Transfer to the actual collar

The only removed set in \(Q<2\) is \(W=0,\ |Z|=1\). Indeed \(r+it=0\) with \(W\ne 0\) would imply \(|Z|=\lambda\). The core \(U\) is connected. When \(W\ne 0\), first contract \(Z\) to zero, then move within the punctured \(W\)-disk. At an allowed point of \(W=0\), a short move in \(W\) reaches that connected subset. The coefficients of \(\Delta\) and \(\mathcal M\) are real analytic on \(U\), with the positive square root throughout. Their nonzero product \(\Delta\det\mathcal M\) has a dense open nonvanishing locus there by the analytic identity theorem. For any smooth solution on any open subset of \(U\), \(\mathcal Ms=0\) forces zero on the intersection with that locus, and continuity forces zero throughout its domain in \(U\). This argument uses analytic coefficients and a smooth candidate confined to its own domain.

At the lower real \(W\)-axis point of \(H_+\) one has \(Z=0,\ W=d-\rho_+\), where \(\rho_+=\sqrt{2+h_+}\). The frozen bounds \(0<d<1/256\), \(0\leq h_+<2d^2\) imply \(W\ne 0\) and
\[
 Q=2+h_++d^2-2d\rho_+<2+3d^2-2\sqrt2\,d<2.
\]
A neighborhood of this point stays inside \(U\), so every ordinary exterior collar of the marked sphere contains a nonempty open subset of \(U\). It meets the open dense nonvanishing locus above and the open dense E01b bracket locus. The conclusion holds for every displacement satisfying these bounds and needs no coefficient continuation through the smooth cutoff. The failure occurs at the local full spinor equation before construction of a spinor-dependent real primitive or testing its outward trace. [Actual collar and bracket overlap][brackets]

[r18]: ../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r18--b18-single-doublet-test-issued-1-december-2026
[r01]: ../research-progress/handoffs/DLP_R01_REQUEST_20261201.md
[pair]: TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[brackets]: DLP_CORE_BRACKETS_20261201.md#where-the-actual-collars-meet-the-obstruction
