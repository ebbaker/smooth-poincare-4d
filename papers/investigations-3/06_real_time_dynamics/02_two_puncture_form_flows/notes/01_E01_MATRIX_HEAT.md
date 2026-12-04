# SP4-RTF-E01a · The matrix heat variation

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Helper configured as gpt-6.2-sol / ultra. Baseline tracked input `515d7317ac2f`, with the [B01 freeze](../brainstorm/notes/01_B01_MARKED_CAUCHY_CONTROL.md) and [E01 issue, revision 1](../research-progress/handoffs/01_ISSUE_E01_20261204.md). Analytic first variation on the standard marked sphere.

## The initial matrix and its normalization

Put \(p=\infty\) and \(q=0\) on the standard oriented smooth \(S^4\). Work on its affine \(X=\mathbb H\) with Euclidean metric \(g_0\) and positive orientation \((1,\mathbf i,\mathbf j,\mathbf k)\). Solve through \(q\) and then restrict to \(V=X\setminus\{q\}\). Set \(J_i=L_{e_i}\) for the ordered imaginary units. The frozen forms \(\beta_i(v,w)=\langle J_i v,w\rangle\) are self-dual and satisfy \(\beta_i\wedge\beta_j=2\delta_{ij}dV_0\).

For any constant two-form \(\beta\), the Euclidean formal adjoint satisfies \(d_0^*(f\beta)=-\iota_{\nabla f}\beta\), by \(d_0^*=-\sum_\alpha\iota_{E_\alpha}\partial_{x^\alpha}\) in the constant orthonormal coordinate frame \(E_\alpha\). For \(b=da_1^0=d[d_0^*(\chi\beta_1)]\) and \(H=\nabla^2\chi\) viewed as an endomorphism,
\[
 b(v,w)=-\langle J_1Hv,w\rangle+\langle J_1Hw,v\rangle .
\]
The two-form inner product is half the sum over ordered pairs in the orthonormal frame. Thus
\[
 \langle b,\beta_j\rangle_{g_0}
 =-\sum_\alpha\langle J_1HE_\alpha,J_jE_\alpha\rangle
 =-\operatorname{tr}(H J_1^{\mathsf T}J_j)
 =-\delta_{1j}\Delta_x\chi .
\]
Here \(J_1^{\mathsf T}J_1=I\), while \(J_1^{\mathsf T}J_j\) is skew for \(j\ne1\) by the quaternion relations, and \(\Delta_x=\sum_\alpha\partial_{x^\alpha}^2\). Self-duality gives \(b\wedge\beta_j=\langle b,\beta_j\rangle_{g_0}dV_0\). The same pairing identity with the opposite sign holds for \(d(\iota_{\nabla f}\beta_k)\) in place of \(b\), giving \(+\delta_{kj}\Delta_x f\).

At time zero write \(W_{ij}=\omega_i^\varepsilon\wedge\omega_j^\varepsilon/(2dV_0)\). Fine–Yao normalize \(Q=(\det W)^{-1/3}W\), since their induced volume \(\mu\) makes \(Q_{ij}=\omega_i^\varepsilon\wedge\omega_j^\varepsilon/(2\mu)\) have determinant one. At \(\varepsilon=0\) the induced metric is \(g_0\), and \(W=Q=I\). [Fine–Yao, arXiv:1704.07620v2, Definition 2.3 and Lemma 2.4](https://arxiv.org/pdf/1704.07620v2#page=5)

With a dot denoting \(\partial_\varepsilon|_0\), the two terms in the product rule and the wedge normalization give
\[
 \dot W_{ij}=\tfrac12\bigl(\delta_{i1}\langle b,\beta_j\rangle_{g_0}
                     +\delta_{j1}\langle b,\beta_i\rangle_{g_0}\bigr)
             =-(\Delta_x\chi)\delta_{i1}\delta_{j1}.
\]
In particular the two equal terms on the \(11\)-diagonal cancel the denominator \(2\). Volume normalization gives \(\partial_\varepsilon(\mu/dV_0)|_0=-\Delta_x\chi/3\), and hence
\[
 \boxed{S(0)=\dot Q(0)=-(\Delta_x\chi)D,\qquad
        D=\operatorname{diag}(2,-1,-1)/3.}
\]
This smooth, symmetric, trace-free tensor is supported in \(2\le r\le3\). At \(r=5/2\) the bump has the form \(\exp[-1/(1/4-(r-5/2)^2)]\), so \(\chi'(5/2)=0\), \(\chi''(5/2)=-32e^{-4}\), and \(\Delta_x\chi(5/2)=\chi''(5/2)+(3/r)\chi'(5/2)=-32e^{-4}\). In particular \(S_{11}(0, x)=(64/3)e^{-4}\) on that sphere.

## Linear evolution and the held exterior

The geometric triple equation is \(\partial_t\omega=d\tau\) with \(\tau=Qd^*_{g_\omega}(Q^{-1}\omega)\). The constant triple is stationary, with \(\tau=0\) and \(dQ=0\). In the matrix equation (3.8) both torsion terms are quadratic in \(\tau\). The distinction in (3.4) between the harmonic-map Laplacian of \(Q\) and the componentwise \(\Delta_{g_\omega}Q\) is quadratic in \(dQ\). The first variation of the scalar Laplacian due to changing the metric kills the constant background matrix. Therefore the matrix variation satisfies \(\partial_t S=\Delta_x S\). [Fine–Yao, arXiv:2001.11755v2, equations (3.1), (3.4) and (3.8)](https://arxiv.org/html/2001.11755v2#S3.SS1)

The sign can also be checked in (3.1). Each \(\omega_j\) is closed and self-dual for its induced metric, so \(d^*_{g_\omega}\omega_j=0\). With \(Q^{kj}=(Q^{-1})_{kj}\) we have \(\tau_i=-\sum_{k,j}Q_{ik}\iota_{\nabla_{g_\omega}Q^{kj}}\omega_j\). The first variation of \(Q^{-1}\) is \(-S\), giving \(\dot\tau_i=\sum_j\iota_{\nabla S_{ij}}\beta_j\). Consequently \(\langle\partial_t\dot\omega_i,\beta_j\rangle_{g_0}=\Delta_x S_{ij}\) by the pairing identity above. Taking the half-symmetric derivative of \(W\) and subtracting its trace part returns \(\partial_t S=\Delta_x S\), with unit diffusivity since \(S\) is symmetric and trace-free. [Fine–Yao, arXiv:2001.11755v2, equations (3.1)–(3.2)](https://arxiv.org/html/2001.11755v2#S3.SS1)

In the frozen whole-space heat Cauchy realization the solution is \(S(t)=G_t*S(0)\) with \(G_t(x)=(4\pi t)^{-2}\exp(-|x|^2/(4t))\). At every \(t>0\) its entries are real analytic in \(x\). Indeed convolution against the compactly supported initial entries extends holomorphically by replacing \(|x-y|^2\) in \(G_t\) by \(\sum_\alpha(z^\alpha-y^\alpha)^2\). Vanishing of \(S(t)\) on \(r>5\), or on any nonempty open set, would force vanishing on all of \(\mathbb R^4\) by the identity theorem. The Fourier identity \(\widehat{S(t)}(\xi)=e^{-t|\xi|^2}\widehat{S(0)}(\xi)\), in the convention with frequency \(\xi\) in \(e^{-ix\cdot\xi}\), would then force \(S(0)=0\). This contradicts the calculation above. Thus there is a nonzero matrix variation somewhere on every exterior tail at every fixed \(t>0\).

For this bump there is also a pointwise sign on the held tail throughout the comparison interval. Integration by parts gives \(S(t)=-(\Delta_x G_t*\chi)D\), and differentiation gives \(\Delta_x G_t(z)=G_t(z)(|z|^2-8t)/(4t^2)\). If \(|x|\ge3+\sqrt{8t}\) and \(\chi(y)>0\), then \(|y|<3\) and \(|x-y|>\sqrt{8t}\). The convolution \((\Delta_xG_t*\chi)(x)\) is strictly positive there, since \(\chi\) is nonnegative and positive on the open annulus. Hence \(S_{11}(t,x)<0\) at every \(|x|\ge5\) when \(0<t\le1/2\).

## Gauges and recognition scope

Primitive changes by \(df_i\) fix the forms and \(Q\). Under an orientation-preserving diffeomorphism the ordered matrix entries pull back as scalar functions, since the induced volume pulls back with the triple. The infinitesimal action of a possibly time-dependent spatial vector field \(Y\) on \(S\) adds \(\mathcal L_Y I=0\). In particular the obstruction persists in the marked infinitesimal quotient. Exact exterior calibration of the ordered triple would require \(Q=I\) there, and its necessary tangent condition \(S=0\) on the held tail already fails in this linear Cauchy class.

Initially \(d A_i^0=\beta_i\) by the dilation Lie derivative of a constant two-form. The perturbed triple is exact with primitives \(A_i^0+\varepsilon a_i^0\), and for small \(|\varepsilon|\) its positive wedge Gram matrix persists by compactness of the perturbation support and openness of positive definiteness. Both cuts are calibrated initially. On \(0<r\le1\), \(\omega_u^\varepsilon(0)(v,L_uv)=|v|^2\) for every unit imaginary quaternion \(u\), so the chart observer has \(m(0,x)=1\). This meets the simultaneous-repair hypothesis initially on the known carrier. TAM requires taming for all \(u\) throughout a punctured \(q\)-ball, and the parent recognition criterion also uses positive exact data and the marked calibrated end. [TAM, Theorem 7.6](../../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex#L333) · [TAM, Theorem 7.10](../../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex#L379) · [Master-2, hypercomplex recognition (3)](../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L502) · [Parent criterion](../../research-overview/OVERVIEW.md)

The positive-time test is for the necessary exterior matrix condition alone. The matrix observes wedge distortion, and TAM's \(m\) depends on the alignment of the forms with the held quaternionic chart. The calculation gives a tangent obstruction about the flat triple with the specified smooth-through-\(q\) heat realization and no forcing. It leaves nonlinear existence and exterior behavior, asymptotic repair, and transfer to native data on an arbitrary smooth homotopy sphere open.
