# E02e · Concentration from the conformal-Laplacian Green function

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution on checkout `d47e08f55576` and [issue 13, revision 1](13_ISSUE_E02_GREEN_AND_RETENTION.md), issue blob `e8af4784ff91`. Configured helper gpt-6.2-sol/ultra per the issue, independently observed serving settings unavailable. The calculation uses the inherited twistor transport and closed curvature identities, and recomputes smoothness, the core and exterior estimates, the cutoff cost and the round calibration for the issued profile.

On a closed, connected, oriented smooth spin four-manifold with its fixed spin structure, let \(b\) be smooth Riemannian, in a positive Yamabe class and Euclidean in an oriented ball about \(p\). For the prescribed Green conformal factors there are smooth metrics of volume \(V=8\pi^2/3\) and smooth untwisted positive half-spinors of unit \(L^2\) norm on the given carrier. As \(t\downarrow0\) they have

\[
\begin{gathered}
F(g_t,\psi_t)=O(t^2),\qquad
\int_M R_{g_t}^2\,dV_{g_t}\longrightarrow 384\pi^2,\\
dV_{g_t}\rightharpoonup V\delta_p,\qquad
|\psi_t|^2_{g_t}\,dV_{g_t}\rightharpoonup\delta_p .
\end{gathered}
\]

For \(\chi=2,\ \tau=0\), the limiting trace-free Ricci cost is \(4e\), where \(e=\int_M |W_b^+|^2_{\mathrm{HS}}\,dV_b\) uses the Hilbert–Schmidt norm of the curvature endomorphism of \(\Lambda^+\). It is strictly below \(C(b)+32\pi^2\) by \(\frac1{12}\int_M R_b^2\,dV_b\). The scalar square concentrates at \(p\), while the trace-free Ricci square converges to the density of the scalar-flat metric \(G^2b\) on the puncture. No assumption on the background twistor kernel enters these calculations.

## Green normalization and smooth factors

Use \(\Delta_b=\operatorname{div}_b\nabla_b\) and \(L_b=-6\Delta_b+R_b\). Lee–Parker's §6, Lemma 6.1 gives a strictly positive Green function for the conformal Laplacian on a smooth compact Riemannian manifold with positive Yamabe constant of the given conformal class. In dimension four their normalization (6.1) is \(L_b G=24\pi^2\delta_p\) since \(|S^3|=2\pi^2\). On the Euclidean ball, flux gives \(-\Delta_{\mathbb R^4}\rho^{-2}=4\pi^2\delta_0\), where \(\rho=|x|\). Thus \(h=G-\rho^{-2}\) is distributionally harmonic there and is smooth and harmonic across \(0\) by interior elliptic regularity. This gives the exact smooth remainder in the flat setting of their Lemma 6.4(a). [Lee and Parker, *The Yamabe problem*, Bull. Amer. Math. Soc. 17 (1987), §6, pp. 63–67](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=27)

Set

\[
u_t=\frac{tG}{1+t^2G},\qquad
A_t=\left(\frac{V}{\int_M u_t^4\,dV_b}\right)^{1/4},\qquad
a_t=A_tu_t,\qquad g_t=a_t^2 b.
\]

Write \(q(x)=1+\rho^2h(x)\) and fix \(d>0\) so \(B_d\) lies in the Euclidean ball with \(1/2\le q\le2\). Then \(u_t=tq/(\rho^2+t^2q)\) on \(B_d\), extending smoothly and positively at \(p\) with \(u_t(p)=1/t\). The global formula is smooth and positive off \(p\). The marking of \(M\) and the spin structure are fixed.

On the core scale \(x=ty\), \(t u_t(ty)=q(ty)/(|y|^2+q(ty))\) converges to \((1+|y|^2)^{-1}\) smoothly on each fixed compact subset. Its fourth power, extended by zero outside \(|y|<d/t\), is bounded by a constant times \((1+|y|^2)^{-4}\). On each fixed exterior \(M\setminus B_\delta\), \(u_t=O(t)\) in every \(C^k\) norm. The radial integral \(\int_{\mathbb R^4}(1+|y|^2)^{-4}\,dy=\pi^2/6\) shows \(\int_M u_t^4\to\pi^2/6\) and \(A_t\to2\). The marked measure limit for \(dV_{g_t}\) follows from this normalization and the \(O(t^4)\) exterior volume. The rescaled core metric converges locally smoothly to \(4(1+|y|^2)^{-2}|dy|^2\).

## Scalar square and trace-free Ricci square

For the normalized metric,

\[
R_{g_t}^2\,dV_{g_t}=\ell_t^2\,dV_b,\qquad \ell_t=\frac{L_bu_t}{u_t}.
\]

Off \(p\), \(L_bG=0\). Applying the chain rule before dividing by \(u_t\) yields

\[
\ell_t=t^2\left(\frac{R_b G}{1+t^2G}
             +\frac{12|\nabla_bG|^2}{G(1+t^2G)^2}\right).
\]

In particular \(\ell_t=O(t^2)\) on each fixed exterior, including where \(R_b\) has either sign. There the scalar-square integral is \(O(t^4)\). On \(B_d\) define the smooth function

\[
Q=\frac{\rho^6}{4}|\nabla G|^2
  =1-\rho^2 x\cdot\nabla h+\frac{\rho^6}{4}|\nabla h|^2 .
\]

The flat-ball formula and its scalar consequence are

\[
\ell_t=\frac{48t^2 Q}{q(\rho^2+t^2q)^2},
\qquad R_{g_t}=\frac{48Q}{A_t^2q^3}.
\]

Both formulas extend to \(p\) for each \(t>0\). The rescaled \(t^2\ell_t(ty)\) tends to \(48(1+|y|^2)^{-2}\), with its square dominated by a constant times \((1+|y|^2)^{-4}\). Therefore

\[
\lim_{t\downarrow0}\int_M R_{g_t}^2\,dV_{g_t}
 =48^2\int_{\mathbb R^4}(1+|y|^2)^{-4}\,dy=384\pi^2.
\]

The same estimate on the complement of any fixed ball gives weak convergence of the scalar-square measure to \(384\pi^2\delta_p\).

Write \(Z_g=\operatorname{Ric}_g-\frac14R_gg\). For \(a^2b\), with \(w=a^{-1}\), the covariant trace-free Ricci tensor is \(Z_b+2 w^{-1}(\nabla_b^2 w)^\circ_b\). This follows from the conformal Ricci formula by using \((\nabla_b^2\log a-d\log a\otimes d\log a)^\circ_b=-w^{-1}(\nabla_b^2 w)^\circ_b\). Its square with respect to \(a^2b\), times \(dV_{a^2b}\), equals its \(b\)-square times \(dV_b\). For \(j=1/G\), the tensor here is

\[
Z_{g_t}=Z_b+\frac{2(\nabla_b^2j)^\circ_b}{t^2+j}.
\]

On \(B_d\), \(j=\rho^2/q=\rho^2-\rho^4h/q\), so \(j\) is comparable to \(\rho^2\) and \(|(\nabla_b^2j)^\circ_b|_b=O(\rho^2)\) by smoothness of \(h/q\) and \(\nabla^2\rho^2=2b\). Since \(Z_b=0\) there, the ratio bounds \(|Z_{g_t}|_b\) by a constant times \(\rho^2/(t^2+\rho^2)\). The Ricci-square integral on \(B_\delta\) is at most a constant times \(\delta^4\), uniformly for \(0<\delta\le d\). On \(M\setminus\{p\}\), \(g_t/(A_t^2t^2)\) converges smoothly on compact subsets to \(g_*=G^2b\), which is scalar-flat by \(L_bG=0\). Dominated convergence in the \(b\)-density gives the finite limit

\[
\lim_{t\downarrow0} C(g_t)=
\int_{M\setminus\{p\}} |Z_{g_*}|_{g_*}^2\,dV_{g_*}.
\]

In particular the exterior can retain a nonzero Ricci-square contribution even though its volume and scalar-square integral vanish. The integrated Weyl square retains its original density by pointwise conformal invariance. [NMS conformal curvature identities](../../manuscript/concentration.tex#L22)

Subtract Chern–Gauss–Bonnet for \(g_t\) and \(b\). With \(|W|^2_{\mathrm{HS}}=\tfrac14W_{ijkl}W^{ijkl}\), the Euler integrand is \(|W|_{\mathrm{HS}}^2+R^2/24-|Z|^2/2\), and the Weyl integrals cancel. The limiting comparison is

\[
\lim_{t\downarrow0} C(g_t)
 =C(b)+32\pi^2-\frac1{12}\int_M R_b^2\,dV_b .
\]

The last integral is strictly positive because \(R_b\equiv0\) would give \(Y([b])\le0\) by the constant test function. If \(\chi=2,\ \tau=0\), the signature identity gives \(\int |W^-|_{\mathrm{HS}}^2=\int |W^+|_{\mathrm{HS}}^2=e\). Substitution in the closed Euler formula gives \(C(g_t)=4e+\frac1{12}\int R_{g_t}^2-32\pi^2\), so the scalar-square limit gives \(4e\). These identities are applied to smooth closed metrics. [Chang–Gursky–Yang, (0.4) and Remark 2](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3) · [Atiyah–LeBrun, (2.2) in the smooth case](https://arxiv.org/pdf/1203.6389#page=4)

## The normalized cutoff spinor

Use the convention that self-dual forms act on \(S^+\) and \(c(X)^2=-|X|^2\). Fix a unit positive spinor \(v_0\) radially parallel from \(p\) in the flat ball, hence parallel in the Cartesian spin frame there. Let \(\eta\) be a smooth function valued in \([0,1]\), equal to one on \([0,1]\) and zero on \([2,\infty)\). Let \(v_t=\eta(\rho/\sqrt t)v_0\), extended by zero. For sufficiently small \(t\) its support is contained in \(B_d\). It is smooth at \(p\) and at the support boundary. The isometric identification \(\beta_{a_t}\) is induced by rescaling the oriented spin frames from \(b\) to \(a_t^2b\). Set

\[
D_t=\int_M a_t^5 |v_t|_b^2\,dV_b,\qquad
\psi_t=D_t^{-1/2}a_t^{1/2}\beta_{a_t} v_t,\qquad
2F(g_t,\psi_t)=D_t^{-1}\int_M a_t^3|P_bv_t|_b^2\,dV_b.
\]

The weight \(a_t^{1/2}\) is the twistor transport. In the rescaled orthonormal frame the twistor term has pointwise norm \(a_t^{-1/2}|P_bv_t|_b\) before division by \(D_t^{1/2}\). [Friedrich, *On the conformal relation between twistors and Killing spinors*, §1, pp. 59–60](https://dml.cz/handle/10338.dmlcz/701462) · [NMS weighted quotient](../../manuscript/normalized_metric_spinor.tex#L108)

On \(x=ty\), dominated convergence using the fifth power of the profile and \(\eta(\sqrt t\,|y|)\to1\) gives \(tD_t/A_t^5\to\int_{\mathbb R^4}(1+|y|^2)^{-5}\,dy=\pi^2/12\). The derivative term lives on \(\sqrt t\le\rho\le2\sqrt t\). Clifford projection of the derivative of the cutoff gives \(|P_b v_t|^2=\frac34t^{-1}|\eta'(\rho/\sqrt t)|^2\). On this annulus, \(u_t(\sqrt t\,z)\to |z|^{-2}\) uniformly. Changing variables \(x=\sqrt t\,z\) in the numerator therefore gives

\[
\lim_{t\downarrow0}\frac{1}{t A_t^3}\int_M a_t^3|P_bv_t|^2\,dV_b
 =\frac34\,2\pi^2\int_1^2 |\eta'(s)|^2 s^{-3}\,ds.
\]

Together these yield \(F(g_t,\psi_t)/t^2\to\frac94\int_1^2 |\eta'(s)|^2s^{-3}\,ds>0\). The unit spinor mass is supported in \(B_{2\sqrt t}\) in the original marking, so its measure converges to \(\delta_p\).

## Round calibration and implication for the comparison

The core limit is the unit round sphere in stereographic coordinates, with scalar curvature \(12\). Its scalar-square integral is \(12^2 V=384\pi^2\) and its trace-free Ricci curvature vanishes. For a round-class background meeting the exact flat-ball hypothesis, use \(b=f^2|dx|^2\) in stereographic coordinates centered at \(p\), conformally patched to have \(f=1\) near \(p\) and \(f=2/(1+|x|^2)\) near the opposite point. Then \(G=f^{-1}|x|^{-2}\) has the required pole, extends smoothly and positively at the opposite point and solves \(L_bG=0\) off \(p\) by scalar conformal covariance. It is the normalized Green function by invertibility. The flat remainder is \(h=0\) in the flat ball and \(G^2b=|x|^{-4}|dx|^2\) is Euclidean under inversion. Thus the exterior Ricci-square limit is zero and \(C(g_t)\to0\) as \(e=0\). For an additional curvature calibration on the unit round metric itself, the same Green normalization gives \(G=(1+|x|^2)/(4|x|^2)\). In this case the normalized \(g_t\) is exactly

\[
g_t=\frac{4\lambda^2}{(\lambda^2+|x|^2)^2}|dx|^2,\qquad
\lambda=\frac{t}{\sqrt{4+t^2}}.
\]

This is the round dilation family, for which \(C(g_t)=0\) at every \(t\) despite volume concentration in the original marking. The cutoff spinor estimate above uses the flat-ball background.

For the fixed backgrounds in the issue, the strict saving over \(C(b)+32\pi^2\) is available even when \(\ker P_b^+=0\). The factors go to zero on every fixed exterior, placing this family outside the one-chart inflation theorem. In the unrestricted slope notation this gives \(m(M)\le4e\) for each such background on \(\chi=2,\tau=0\). If equality with \(m(M)\) holds, choosing \(t=\varepsilon\) gives \(F+\varepsilon C=\varepsilon m(M)+o(\varepsilon)\) with complete spinor-mass loss off the pole in the fixed marking. Establishing equality with \(m(M)\), excluding other losses, selecting a marked limit and extending the bound by flattening arbitrary positive backgrounds are separate questions. The same-carrier issue has therefore passed its prescribed smoothness, sign and vanishing-error checks for the fixed flat-ball class. [NMS slope definition and theorem](../../manuscript/selection.tex#L1) · [One-chart threshold](11_RETURN_E02_CHART_AND_EQUALITY.md)
