# E01b · Frozen Weyl coefficient and compactly supported TT packets

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E reader configured as `gpt-6.2-sol`/ultra. Serving variant and realized effort were unavailable for independent verification. Inputs were checkout `515d7317ac2f`, the working-tree [B01 freeze](../../brainstorm/notes/01_B01_MARKED_TT_CHART.md), and [E01 request revision 1](01_ISSUE_E01_SYMBOL_AND_PACKETS.md). This is an analytical calculation on the single prescribed smooth closed oriented unit sphere, with its identity marking, fixed round pairing, positive chirality, and \(\epsilon=10^{-3}\).

For the positive gradient \(F\), the fourth-order symbol on the specified unit polarization is \(\sigma_4(DF(\epsilon h_*))(p,\xi)a=c_\epsilon a\), with
\[
c_\epsilon=\frac{\sqrt{1-\epsilon^2}}{8(1+\epsilon)^2},\qquad c_0=\frac18,\qquad c'_0=-\frac14.
\]
At the prescribed positive \(\epsilon\), \(c_\epsilon-c_0<0\). For the fixed-round residual \(R_\epsilon=DF(\epsilon h_*)-H\), real smooth perturbations of exactly vanishing round trace and divergence satisfy \(\|R_\epsilon u_N\|_{H^6}/\|u_N\|_{H^8}\asymp N^2\). Their supports lie in an arbitrarily small fixed neighborhood of the prescribed point.

## Frozen coefficient

Write \((\cdot,\cdot)_0\) for the fixed round \(L^2\) pairing and \(B_g\) for the differential operator representing the unrestricted Hessian of \(E_+\) in that pairing. The signature formula and \(\tau(S^4)=0\) give \(E_+=\tfrac18\int |W|^2\,dV_g\), with the four-index norm on the right. The four-dimensional Chern–Gauss–Bonnet identity gives
\[
E_+(g)=\frac14\int_{S^4}\left(|\mathrm{Ric}_g|^2-\frac13 s_g^2\right)dV_g+4\pi^2\chi(S^4).
\]
The top order in its Hessian comes from pairing the two second-order curvature variations. The remaining bilinear terms have at most three derivatives in total. Varying contractions and volume uses no derivatives of the variations. Taking two variations of curvature uses at most two derivatives in total because curvature is affine in the second metric jet and quadratic in the first metric jet. [Native Bach normalization and signature identity](../../../../../investigations-1/02_bach_flow/research-overview/OVERVIEW.md#modified-bach-equation-and-its-round-benchmark) · [Gursky–Viaclovsky, arXiv:1105.4648v2, §1.1, equations (1.1)–(1.3)](https://arxiv.org/html/1105.4648v2#S1.SS1)

With the symbol convention \(\partial_j\mapsto i\xi_j\), set \(q=|\xi|_g^2\). The Ricci and scalar curvature linearizations have second-order symbols
\[
\begin{aligned}
r_g(\xi)b&=\tfrac12\big(qb+(\operatorname{tr}_g b)\xi\otimes\xi
-\xi\otimes b(\xi^{\sharp_g},\cdot)-b(\xi^{\sharp_g},\cdot)\otimes\xi\big),\\
s_g(\xi)b&=q\operatorname{tr}_g b-b(\xi^{\sharp_g},\xi^{\sharp_g}).
\end{aligned}
\]
Here \(s_g(\xi)\) denotes the symbol of scalar curvature variation. Let \(\rho_g=dV_g/dV_0\). Integrating by parts in the fixed pairing yields the symbol identity for real polarizations \(u,b\)
\[
\left\langle\sigma_4(B_g)(x,\xi)u,b\right\rangle_0
=\frac{\rho_g}{2}\left(\langle r_g(\xi)u,r_g(\xi)b\rangle_g
-\frac13 (s_g(\xi)u)(s_g(\xi)b)\right).
\]
The tensor contractions on the right use \(g\), and the output on the left is represented using \(g_0\).

At \(p=e_1\), \(g_\epsilon\) is \(\operatorname{diag}(1+\epsilon,1-\epsilon,1,1)\) in the marked round basis. The prescribed \(a\) has only \(34\) and \(43\) entries, is unit for both metrics, and is transverse and traceless for both symbols at \(\xi=\theta^1\). Thus \(r_g(\xi)a=qa/2\), \(s_g(\xi)a=0\) and \(\langle a,r_g(\xi)b\rangle_g=q\langle a,b\rangle_g/2\) for every \(b\). Since \(\langle a,b\rangle_g=\langle a,b\rangle_0\) at this input, the round Riesz representative on \(a\) is \(\sigma_4(B_g)a=\rho_g q^2a/8\).

On the affine chart \(DF=P_0 B_g|_T\). Its ambient extension \(P_0B_gP_0\) has principal projections onto the round trace-free tensors with \(b(\xi^{\sharp_0},\cdot)=0\). To see this, write \(P_{\mathrm{tf}}\) for the round algebraic trace-free projection, \(D\) for negative divergence on round trace-free tensors and \(D^*\) for its round adjoint, the trace-free symmetric gradient. The quotient by \(\ker D^*\) gives the Green operator \(G=(DD^*)^\dagger\) of order \(-2\). The symbol of \(D^*\) is injective at every nonzero covector because the trace-free symmetric product of that covector with a one-form vanishes only for the zero one-form. The elliptic parametrix for \(DD^*\) differs from \(G\) by a smoothing operator. Consequently \(P_0=(I-D^*GD)P_{\mathrm{tf}}\) is order zero, with the stated orthogonal projection as its principal symbol, and is bounded on each round Sobolev space used below. Both principal projections fix \(a\). Substituting \(\rho_g=\sqrt{1-\epsilon^2}\) and \(q=(1+\epsilon)^{-1}\) now gives \(c_\epsilon\). Its round value agrees with the principal coefficient of the native Hessian \(H=(L+2)(L+4)/8\), \(L=\nabla_0^*\nabla_0\). For the selected positive \(\epsilon\), the numerator of \(8c_\epsilon\) is less than one and the denominator is greater than one. [Taylor, author-hosted *Pseudodifferential Operators and Nonlinear PDE*, §§0.3–0.5 and 0.12](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/NLIN.pdf) · [Series 1, `thm:metric-Hessian-factorization`](../../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex)

## Exact TT localization and Sobolev test

The round unrestricted Hessian \(B_{g_0}\) takes all smooth tensors to round TT tensors. In fact the round metric is a critical point since \(W^+_{g_0}=0\). Differentiate the identities \(DE_+(g)[fg]=0\) and \(DE_+(g)[\mathcal L_Xg]=0\), coming from conformal invariance and orientation-preserving diffeomorphism invariance. At \(g_0\) this gives \((B_{g_0}b,fg_0)_0=(B_{g_0}b,\mathcal L_Xg_0)_0=0\) for all smooth \(b,f,X\). The first identity gives zero trace and the second gives zero divergence by integration by parts. The operator is differential and preserves support.

Choose a coordinate ball at \(p\) with \(d x^1(p)=\xi\), and extend \(a\) smoothly to \(\widetilde a\) there. Let \(\chi\) be a real bump supported in the ball and equal to one near \(p\). Extend the input in the following formula by zero. For positive integers \(N\), set
\[
u_N=8N^{-4}B_{g_0}\big(\chi\widetilde a\cos(Nx^1)\big).
\]
These packets are compactly supported, globally smooth and exactly round TT for every \(N\). Their leading term is \(A\cos(Nx^1)\) where \(A=\chi V\) and \(V=8\sigma_4(B_{g_0})(x,dx^1)\widetilde a\). The coefficient calculation at zero gives \(V(p)=a\). By the product rule the other terms are fixed smooth compactly supported amplitudes with sine or cosine phases and factors \(N^{-j}\), \(1\le j\le4\). Thus \(\|u_N\|_{H^8}\asymp N^8\). For the lower bound, the leading eighth derivatives have squared norms after division by \(N^{16}\) converging to \(\frac12\int |dx^1|_0^{16}|A|_0^2 dV_0>0\), by averaging the oscillatory square. For the negative norm, six integrations by parts in \(x^1\) against an arbitrary smooth \(H^6\) test tensor give \(\|u_N\|_{H^{-6}}\lesssim N^{-6}\). Each compact amplitude is fixed as \(N\) varies.

Extend the polynomial \(H\) to all symmetric tensors using the round rough Laplacian. The TT property gives \((R_\epsilon u_N,u_N)_0=((B_{g_\epsilon}-H)u_N,u_N)_0\). Set \(S(x,\zeta)=\sigma_4(B_{g_\epsilon}-H)(x,\zeta)\). Since \(\langle S(p,\xi)V(p),V(p)\rangle_0=c_\epsilon-c_0<0\), choose the ball small enough that \(\langle S(x,dx^1)V(x),V(x)\rangle_0<0\) throughout the support of \(\chi\). Expanding the differential quadratic form and averaging \(\cos^2(Nx^1)\) gives
\[
\lim_{N\to\infty} N^{-4}(R_\epsilon u_N,u_N)_0
=\frac12\int\chi^2\langle S(x,dx^1)V(x),V(x)\rangle_0\,dV_0<0.
\]
Terms with a derivative on an amplitude, a lower-order coefficient, or an \(N^{-j}\) correction contribute \(O(N^3)\) before scaling. This localizes the nonzero frozen symbol while testing the exactly projected operator on the closed sphere.

Duality gives \(\|R_\epsilon u_N\|_{H^6}\gtrsim N^4/\|u_N\|_{H^{-6}}\gtrsim N^{10}\). The order-four differential bound and the Sobolev boundedness of \(P_0\) give \(\|R_\epsilon u_N\|_{H^6}\lesssim\|u_N\|_{H^{10}}\lesssim N^{10}\). These estimates use round Sobolev norms. Their constants may depend on the single frozen metric and the selected cutoff, and are independent of \(N\). In particular, unit \(H^8\) packets give an unbounded \(H^6\) residual, growing as \(N^2\).

## First unproved implication

The calculation rules out the bounded fixed-round forcing derivative \(H^8(T)\to H^6(T)\) at the frozen nonzero chart point. The live-Hessian approach to a Cauchy theorem still needs an estimate that controls the projected principal spatial form, its time dependence and the commutators at \(H^8\times H^6\), on a neighborhood of positive metrics in the selected chart. The evidence here is the frozen spatial test of one smooth background family at one nonzero value and one prescribed symbol direction.
