# 02 · SP4-RTH-E01b · Marked support and decay

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Helper session configured as `gpt-6.2-sol` / ultra. The serving variant and realized effort were unavailable independently of that configuration. Input checkout `515d7317ac2f`, with the frozen B01 v1 and E01 v1. This is an analytic calculation on the oriented positive Riemannian round stereographic control with its original pole chart. [B01](../brainstorm/notes/01_FLAT_MARKED_CAUCHY_PROBLEM_20261204.md) · [E01](../research-progress/handoffs/01_ISSUE_RTH_E01_20261204.md) · [Sole register](../research-progress/REGISTER.md)

Work on \(X=\mathbb H\) with its Euclidean norm, density \(d^4x\), and labelled left quaternionic triple \(U=(L_i,L_j,L_k)\). Write \(D=\sum_{j=0}^3S_j\partial_j\), \(L=D^*D\), and \(A(\xi)=S_\xi^*S_\xi\), where \(S_\xi=\sum_j S_j\xi_j\) is the real symbol and \(A\) is the Fourier symbol of \(L\). Take \(a_{tt}+\gamma a_t+La=0\) for \(\gamma=0,1\). Both smooth transverse runs have \(a_{\rm in}=L(\chi b)\), \(a_t(0)=0\), \(b=([H,U_a])_a\), \(H=\operatorname{diag}(0,1,-1,0)\), and the frozen nonnegative radial bump \(\chi\) supported in \(\overline B_1\). The pairings are the real Hilbert–Schmidt sum on triples and the Euclidean norm on two-forms formed by summing over unordered orthonormal pairs. [Master note 07](../../../../master-3/brainstorm/notes/07_FLAT_TRIPLE_SYMBOL_20261204.md)

## A Laplace moment of the shear

At \(\xi=e^0\), let \(W_u=\operatorname{span}(1,u)^\perp\) for \(u=i,j,k\). For a triple variation with components \(B_u\) satisfying \(B_uL_u=-L_uB_u\), the symbol on \((1,w)\) and \((u,w)\), \(w\in W_u\), equals \(-L_uB_uw\) and \(-B_uw\), respectively. It vanishes on \((1,u)\) and on pairs in \(W_u\). Thus
\[
\langle S_{e^0}b,S_{e^0}c\rangle
=2\sum_u\langle b_u|_{W_u},c_u|_{W_u}\rangle_{\rm HS}
\qquad(c\in T).
\]
Write \(c=([H',U_a])_a\) and let \(d,d'\) be the diagonals of \(H,H'\). Each \(L_u\) is a signed permutation pairing \(1\) with \(u\) and pairing the other two imaginary basis vectors. In those matrix entries the commutator with \(H'\) uses only its diagonal. The commutator with \(H\) has no other entries. Hence
\[
\begin{aligned}
\langle b,c\rangle
&=2\!\sum_{0\le i<j\le3}(d_i-d_j)(d'_i-d'_j),\\
\langle S_{e^0}b,S_{e^0}c\rangle
&=4\!\sum_{1\le i<j\le3}(d_i-d_j)(d'_i-d'_j).
\end{aligned}
\]
The pair sums are \(4\sum_{j=1}^3d_jd'_j\) and \(3\sum_{j=1}^3d_jd'_j\), since \(d_0=0\) and the spatial entries sum to zero. It follows that \(A(e^0)b=\lambda b\) for \(\lambda=3/2\), with \(\|b\|^2=16\).

A common support bound on every bounded time interval suffices for differentiating the moment. One obtains it directly from the local equation. The local energy density \(e=(|a_t|^2+|Da|^2)/2\) satisfies \(\partial_t e=\operatorname{div}F-\gamma|a_t|^2\) with \(F\cdot n=\langle S_n a_t,Da\rangle\). Set \(c_*=\sup_{|n|=1}\|S_n\|\), so \(|F\cdot n|\le c_* e\). On a backward ball of radius \(c_*(t-s)\) with time \(s\in[0,t]\), the shrinking boundary contribution is \(F\cdot n-c_*e\le0\). If the ball at \(s=0\) is disjoint from the initial support, then \(e=0\) in the cone. In particular \(a_t=0\) along its center for \(s<t\), so the initial zero value persists there up to \(t\) by smoothness. Consequently \(\operatorname{supp}a(t)\subseteq\overline B_{1+c_*t}\).

Fix \(\kappa>0\) and let \(m_\kappa(t)=\int_X e^{\kappa x^0}\langle b,a(t,x)\rangle\,d^4x\). Since \(L=-\sum_{i,j}S_i^*S_j\partial_i\partial_j\), the test field satisfies \(L(e^{\kappa x^0}b)=-\kappa^2\lambda e^{\kappa x^0}b\). Integration by parts gives
\[
m_\kappa''+\gamma m_\kappa'-\kappa^2\lambda m_\kappa=0,\qquad
m_\kappa'(0)=0,\qquad
m_\kappa(0)=-\kappa^2\lambda\|b\|^2\int_X e^{\kappa x^0}\chi(x)\,d^4x<0 .
\]
The roots \(r_\pm=(-\gamma\pm\sqrt{\gamma^2+4\kappa^2\lambda})/2\) satisfy \(r_-<0<r_+\) for both runs. The coefficient of \(e^{r_+t}\) is \(-r_-m_\kappa(0)/(r_+-r_-)\ne0\). With \(E(t)=\int_X e(t,x)\,d^4x\), the whole-space identity gives \(\sup_t\|a_t(t)\|_2\le\sqrt{2E(0)}\) and \(\|a(t)\|_2\le\|a_{\rm in}\|_2+t\sqrt{2E(0)}\). At each time \(t\) when \(\langle b,a(t)\rangle\) is supported in \(\overline B_R\), Cauchy–Schwarz gives
\[
|m_\kappa(t)|\le \|e^{\kappa x^0}\|_{L^2(B_R)}\|b\|\|a(t)\|_2=O_R(1+t)
\]
at fixed \(\kappa\). For each prescribed \(R\), the exponentially growing moment exceeds this bound at all sufficiently large \(t\). Both runs therefore have nonzero shear somewhere outside \(\overline B_R\) at every such time.

For a variation \(a=([K,U_u])_u\), the trace-free metric variation in the affine coordinates is \(h(a)=-2\operatorname{sym}_0K\) with respect to \(\delta_x\). This follows by pulling \(\delta_x\) back by \(\exp(-sK)\) for the triple conjugated by \(\exp(sK)\), then normalizing its volume to \(d^4x\). If \(h(a)=0\), \(K\) is a scalar plus a skew matrix and \(a\) is componentwise skew. Since \(b\) is componentwise symmetric, \(\langle b,a\rangle=0\) there. Thus the moment excludes one all-time exterior collar of exact round agreement for the *linearized metric* as well as for the triple, in the fixed marking.

## Damped modes and the low-frequency limit

On the transverse sector, all eigenvalues of \(A(\xi)\) at \(\xi\ne0\) are positive and lie between \(c_0|\xi|^2\) and \(C_0|\xi|^2\) for fixed \(c_0,C_0>0\). This is the quotient calculation and homogeneity of the real symbol. An eigenmode with eigenvalue \(\Lambda\) satisfies \(q''+\gamma q'+\Lambda q=0\), with \((|q'|^2+\Lambda|q|^2)'=-2\gamma|q'|^2\). At \(\gamma=1\) every fixed \(\Lambda>0\) decays, including the double root case. The initial spectral energy is integrable and dominates the energy at all times. Plancherel and dominated convergence give \(E(t)\to0\) for each transverse energy datum. A Fourier value at exactly \(\xi=0\) carries no \(L^2\) mass. The roots at small \(\Lambda\) include \((-1+\sqrt{1-4\Lambda})/2=-\Lambda+O(\Lambda^2)\). The associated spectrally localized modes have damping rates arbitrarily close to zero, so there is no positive uniform exponential gap in the transverse energy norm. For \(\gamma=0\), \(E(t)=E(0)>0\) on the frozen datum, since \(a_{\rm in}\ne0\) by its moment and \(D\) is injective on transverse \(H^1\) states by its symbol.

For the frozen damped datum the initial velocity is zero, which gives \(|q(t)|\le |q(0)|\) and \(|q'(t)|\le\sqrt{\Lambda}|q(0)|\). Its position and velocity therefore converge to zero in every fixed affine \(H^s\), \(s\ge0\), by dominated convergence against the corresponding Sobolev density of the smooth compactly supported position. This additional convergence uses the specified data in the same equation.

## The original pole chart

For \(y=x^{-1}\), write \(\partial x/\partial y=|y|^{-2}Q_y\), with \(Q_y\) an orthogonal matrix depending on the direction of \(y\). The variation of the round representative, obtained by multiplying by \(4(1+|x|^2)^{-2}\) in the affine chart, is
\[
h_{\rm rd}(t,y)=\frac{4}{(1+|y|^2)^2}\,Q_y^\top h(a(t,y^{-1}))Q_y.
\]
For any \(T<\infty\), the variation is identically zero on \(|y|<(1+c_*T)^{-1}\) for every \(0\le t\le T\), hence extends smoothly at the original pole. There is no such common neighborhood for all \(t\ge0\). For \(\gamma=1\) affine Sobolev convergence implies uniform convergence of \(h_{\rm rd}\) to zero in this chart since the factor is bounded and \(Q_y\) is orthogonal. The resulting limit on the round carrier is the constant integrable triple in \(x\), with the known positive smooth round representative in \(y\).

One differentiation of the pole formula already involves terms bounded by constants times \(|x||h(a)|\) and \(|x|^2|\nabla_x h(a)|\), besides the smooth scalar factor and its derivative. The unweighted energy and the affine \(H^s\) argument supply no estimates for these weighted expressions. They leave higher marked regularity of convergence undetermined by this test. PHI needs a smooth integrable triple on the entire punctured native carrier and a smooth positive representative of its class across the original point. Smooth extension of the representative suffices even when the triple depends on direction at the pole. The first failed inference is from the affine energy balance or its decay to control adequate for that extension on an unknown carrier. The round limit here has its own explicit extension. For B02, retain this finite-time support and damped \(C^0\) result on the calibration, and require a hypothesis that controls the actual marked metric derivatives before any transfer by convergence. [PHI-E01, recognition and marked round converse](../../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E01_20261202.md) · [Dunajski, arXiv:math/9808137v1, §1, p. 1, real Riemannian curvature implication](https://arxiv.org/pdf/math/9808137#page=1)
