# NSV-E28 · Compact spectral correction of the restored trace

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent non-author E replay on base 7d7a0b949290. Actual serving model and effort are unavailable. The input is the original oriented smooth Riemannian minus marking, original pole and unit coefficient \(u_1\), and the single compact restoration \(Y\) at \(s=3/16\) with compact metric \(g_Y\). Working inputs by SHA-256 prefix are the [frozen E28 request](../research-progress/handoffs/REQUEST_R13_ANALYTIC_REPLAY_20261129.md) (\(8a285321a069\)), [B11 seed](../notes/B11_WIDER_PHYSICAL_FACE.md) (\(23692da5f610\)), and [E11 restoration](../notes/E11_RESTORED_CRADLE.md) (\(76ca9452e634\)). The flux floor and collar constant are inherited from the [E21a replay](E21_TRACE_RECONSTRUCTION.md).

R16 gives a finite spectral cutoff with a quantitative error and a positive flux for the resulting trace. The cutoff formula uses a local seed integral and an optional local bound for restoring the exact primitive at the end. The eigenmodes, trace and native cap witnesses remain unevaluated.

## Regularity of the actual seed defect

Write \(R=P^-dA^0\), where the B11 trial equals \(A_*\) for inverted radius \(r\ge16\). Use \(y\) for the compact product-normal coordinates, \(\rho=|y|\), \(x=y/\rho^2\), \(r=1/\rho\), and \(\theta=y/\rho=x/r\). Let \(Q(\theta)=I-2\theta\otimes\theta\) be the radial reflection. In the \(x\)-chart the conformal representative of \(g_Y\) has matrix \(Q(\theta)^T g_Y(\rho\theta)Q(\theta)\). This is smooth in \((\rho,\theta)\) to \(\rho=0\) with positive limit \(I\). Its star uses the physical orientation, opposite to raw Cartesian \(x\)-orientation. The middle-degree star and \(L^2\) norm of two-forms agree in \(g_Y\) and the blown-up metric \(h_Y\).

In Cartesian \(x\) coefficients \(dA_*\) is the constant two-form \(\beta_{u_1}\) plus \(\rho^2\) times a smooth angular tensor. In fact the extra primitive has degree \(-1\) in its Cartesian coefficients, as is seen from the linear angular numerators of \(A_*\) and their \(r^{-2}\) factors. Thus \(R\)'s inverted Cartesian coefficients are smooth functions of \((\rho,\theta)\) to \(\rho=0\). The [E15a physical negative-chiral bound](../notes/E15A_RESTORED_SEED.md) gives a uniform \(O(\rho^4)\) norm in a uniformly Euclidean metric. Each Cartesian coefficient therefore has radial Taylor coefficients zero in orders zero through three for every \(\theta\). Taylor's formula with integral remainder gives a smooth factorization \(R_x=\rho^4 S(\rho,\theta)\) in Cartesian coefficients. This argument is valid across both polar axes.

The Jacobian from \(y\) to \(x\) is \(\rho^{-2}Q(\theta)\); its two covector factors cancel \(\rho^4\). It follows that \(R_y=(\Lambda^2Q(\theta)^*)S(\rho,\theta)\) has bounded coefficients and coefficient derivatives \(O(\rho^{-1})\), since \(\partial_y\theta=O(\rho^{-1})\). The derivative squared is locally integrable against \(\rho^3d\rho\,d\theta\). Integrating by parts against a test section off a ball of radius \(\varepsilon\) leaves a boundary term \(O(\varepsilon^3)\) because \(R_y\) is bounded. This identifies the weak derivatives and proves \(R\in H^1(Y;\Lambda^-)\). In contrast, the full \(dA^0\) has a unit leading term in the inverted asymptotically Euclidean metric, so its squared norm diverges by integration against \(r^3dr\) at infinity.

All derivatives in
\[
 C^2=\|dR\|_{L^2(g_Y)}^2+\|d^*R\|_{L^2(g_Y)}^2
    =2\int_{\rho\le 7/10}|dR|_{g_Y}^2\,dV_{g_Y}
\]
are compact-metric derivatives. The second equality uses \(d^*R=*dR\) on ASD two-forms and the support of the seed. The integral involves only the known product metric and seed, including its fixed step and tail. It is finite even though this factorization permits angular dependence of \(R_y\) at \(\rho=0\).

## The factor of two and the spectral tail

On two-forms let \(\Delta=dd^*+d^*d\). On a smooth ASD two-form \(\sigma\), \(d^*\sigma=*d\sigma\) and \(d^*d\sigma=-*dd^*\sigma\). Consequently
\[
 \Delta\sigma=(1-*)dd^*\sigma=2P^-dd^*\sigma .
\]
The Hodge Laplacian commutes with the star. Its restriction to \(\Lambda^-\) on the closed smooth \(Y\) is a nonnegative self-adjoint elliptic operator with smooth orthonormal eigenforms \(\phi_j\) and finite-dimensional ranges at bounded spectral cutoff. E11 shows \(H^2(Y;\mathbb R)=0\), so all its eigenvalues \(\mu_j\) are positive. The inspected version numbers the compact spectral and harmonic representative inputs as Theorem 17.1 with the vector-bundle extension in §17.1 and Theorem 18.17. [Dyatlov, 19 November 2026 lecture notes](https://math.mit.edu/~dyatlov/18.155/155-notes.pdf)

For \(\lambda>0\), define \(\Pi_\lambda\) to include every eigenspace with \(\mu_j\le\lambda\). Set
\[
 a_\lambda=-2d^*\Delta^{-1}\Pi_\lambda R,\qquad B_\lambda=A^0+a_\lambda .
\]
The finite sum makes \(a_\lambda\) smooth across the compact pole and gives \(P^-dB_\lambda=(1-\Pi_\lambda)R\). Writing \(R_j=\langle R,\phi_j\rangle\), one has \(\sum_j\mu_j|R_j|^2=C^2\). For smooth ASD sections the equality follows from integration by parts and Parseval. Smooth ASD approximation in \(H^1\), using the smooth projection onto \(\Lambda^-\) on a smooth approximation of \(R\), passes the equality to \(R\): the corresponding sequences of weighted coefficients are Cauchy in \(\ell^2\), and ordinary \(L^2\) convergence identifies each coefficient. Hence
\[
 \|P^-dB_\lambda\|^2=\sum_{\mu_j>\lambda}|R_j|^2
     \le C^2/\lambda .
\]
The estimate of this residual requires no numerical lower bound on the first eigenvalue. Evaluating the correction itself requires the eigenspaces and their coefficients on the specified \(Y\).

## End matching and the stopping relation

The compact smooth \(a_\lambda\) and \(da_\lambda\) have inverted coefficients \(O_\infty(r^{-2})\) and \(O_\infty(r^{-4})\). E11 gives \(A_Y=A_*+O_\infty(r^{-3/2})\) and \(d(A_Y-A_*)=O_\infty(r^{-5/2})\), with \(\Omega=dA_Y\) the normalized exact SD field. For \(B_\lambda\) or its exact-end modification below, Stokes on the primitive difference \(A_Y-B\) gives \(\int d(A_Y-B)\wedge d(A_Y-B)=0\): the boundary integral at radius \(r\) is \(O(r^3r^{-3/2}r^{-5/2})=O(r^{-1})\). With \(E_B=\|P^-dB\|\), the two chiral errors thus satisfy
\[
 \|\Omega-P^+dB\|=E_B,\qquad \|\Omega-dB\|=\sqrt2\,E_B .
\]

For any fixed finite \(\lambda\), choose \(0<\varepsilon<1/16\) and let \(\chi_\varepsilon(\rho)=H(2\rho/\varepsilon-1)\), with the flat-ended step of [E15a](../notes/E15A_RESTORED_SEED.md). It is zero for \(\rho\le\varepsilon/2\), one for \(\rho\ge\varepsilon\), and \(|d\chi_\varepsilon|_{g_Y}\le4/\varepsilon\). Here \(|d\rho|_{g_Y}=1\) in the product-normal chart and \(H'\le2\). Then \(B=A^0+\chi_\varepsilon a_\lambda\) equals \(A_*\) on the far end and equals \(B_\lambda\) at both marks and on the common collar. Let \(M_1,M_2\) be upper bounds on \(|a_\lambda|_{g_Y},|da_\lambda|_{g_Y}\) on the compact \(1/16\)-ball. The product ball volume is at most \(\pi^2\varepsilon^4/2\), by the sphere normal volume density bound \(\sin v/v\le1\). Differentiating \((1-\chi_\varepsilon)a_\lambda\) gives
\[
 E_B\le C/\sqrt{\lambda}+
 \frac{\pi}{\sqrt2}\bigl(4M_1\varepsilon+M_2\varepsilon^2\bigr).
\]
The extra term tends to zero for each fixed \(\lambda\). The period-one \(dt\) remains available as a closed shift on \(Y\) with representative vanishing near the pole, by the isomorphism \(H^1(Y;\mathbb R)\to H^1(T;\mathbb R)\) and a local exact gauge as in [E11](../notes/E11_RESTORED_CRADLE.md#the-free-longitude-period). It has no effect on the residual or trace flux.

Put \(\delta=2^{-64\cdot5^{200000}}\) and \(F=\|\Omega\|_{L^2(W)}^2>\delta\) by [E19 and its replay](E21_TRACE_RECONSTRUCTION.md#positive-propagation-on-the-untouched-face). A sufficient pair of stopping inequalities for an exact-end trial is
\[
 \lambda>64 C^2/\delta,\qquad
 \frac{\pi}{\sqrt2}\bigl(4M_1\varepsilon+M_2\varepsilon^2\bigr)<\sqrt{\delta}/8 .
\]
This gives \(E_B<\sqrt{\delta}/4\). Any certified upper bound on \(C\) suffices in the cutoff inequality. If only the trace is required, \(\lambda>16 C^2/\delta\) suffices for the unmodified \(B_\lambda\). In either case put \(\tau=j^*B\) and \(F_\tau=\int_T\tau\wedge d\tau\). Stokes on \(W\) with the marked outward orientation yields
\[
 \begin{aligned}
 F_\tau
 &=\|P^+dB\|_{L^2(W)}^2-\|P^-dB\|_{L^2(W)}^2\\
 &\ge(\sqrt F-E_B)^2-E_B^2
 =F-2\sqrt F\,E_B
 >F/2>\delta/2 .
 \end{aligned}
\]
The lower bound on the positive-chiral norm is used with \(\sqrt F-E_B>0\). Since \(F_\tau>0\), Stokes also gives \(D_W(\tau)\ge F_\tau\) and \(D_{\min}(\tau)\ge F_\tau\). The stopping inequalities are symbolic finite thresholds using the local energy and cutoff bounds. They give no evaluated eigenvalue, eigenform or trace.

## Native cap witnesses on the same trace

Let \(\alpha=j^*A_Y\), let \(\mathcal A\) be the common physical annulus, and set \(q=\|P^+dB\|_{L^2(W)}\). For any certified \(e\ge E_B\) the [physical trace bound](../notes/E15B_COMMON_COLLAR.md) and the local exact curvature difference give
\[
 |\sqrt F-q|\le e,\qquad
 \big|\sqrt{D_{\min}(\alpha)}-\sqrt{D_{\min}(\tau)}\big|
 \le d_e,\qquad
 d_e=274000\sqrt2\,e .
\]
One may replace \(\sqrt2 e\) with \((e^2+\|P^-dB\|_{L^2(\mathcal A)}^2)^{1/2}\). The trace comparison uses full exact curvature on \(\mathcal A\).

For the native cap \(U\), choose a smooth primitive \(P\) extending \(\tau+m\,dt+df\), with any constant \(m\) and single-valued smooth \(f\), and any smooth one-form \(G\) as a dual probe on \(U\). With the physical metric the certified comparison is
\[
 \ell_0=2\int_T\tau\wedge dG-\|dG\|_U^2
 \ \le\ D_{\min}(\tau)\ \le\ \|dP\|_U^2=u_0 .
\]
Indeed \(\int_T\tau\wedge dG=\int_U dP\wedge dG\), since the closed trace adjustments have zero pairing with \(dG\). The difference between the endpoints equals \(\|dP-*dG\|_U^2\), and the same lower bound applies to every extension and longitude. Taking square roots after intersecting the lower bound with zero gives
\[
 \begin{aligned}
 f_- &= \max\{\sqrt{\delta},q-e\}, & f_+ &= q+e,\\
 n_- &= \max\{0,\sqrt{\max\{0,\ell_0\}}-d_e\}, &
 n_+ &= \sqrt{u_0}+d_e .
 \end{aligned}
\]
These bound \(\sqrt F\) and \(\sqrt{D_{\min}(\alpha)}\), respectively. With \(k=1+2/44799\), a sufficient strict pass is \(n_+<\sqrt{k}\,f_-\), and \(n_-\ge\sqrt{k}\,f_+\) certifies failure of the strict test. Thus a positive approximate trace flux is compatible with either outcome. Evaluated restored trace data and sufficiently tight native cap witnesses are still required. Any positive native signed minimum also requires its own trial on \(M\), corrected residual, signed shell samples, interpolation allowance and the remaining cover for the same \(u_1\). [Native signed test](../../../../master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md)
