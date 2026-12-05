# The least curvature cost of losing the conformal volume

4 December 2026, America/New_York. Drafted for Edward B. Baker III with OpenAI Codex assistance. Master-3 B23 / SP4-NMS B02. Lead thread configuration gpt-6.2-astra/ultra, input d47e08f55576. E02e independently computed the positive, flat-ball Green trial. The sharp lower bound, curved-chart extension, nonpositive classes and unrestricted comparison below are lead derivations. [Freeze](../research-progress/handoffs/13_ISSUE_E02_GREEN_AND_RETENTION.md) · [E02e](../research-progress/handoffs/14_RETURN_E02_GREEN.md) · [NMS §§5–7](../manuscript/selection.tex)

## A loss with an exact price

Fix a smooth conformal class \([b]\) on a closed connected oriented smooth spin Riemannian four-manifold with \(\chi=2,\ \tau=0\). Fix the spin structure. Write \(e=\int|W_b^+|_{\rm HS}^2\,dV_b\) in the curvature-operator convention, \(Y=Y([b])\), \(Y_-=\max(0,-Y)\), and \(Y_0=12\sqrt V=8\sqrt6\,\pi\), where \(V=8\pi^2/3\). Take \(g=a^2b\) of volume \(V\) and smooth untwisted positive spinors of unit \(L^2(g)\) norm. Use \(F=\|P_g\psi\|_2^2/2,\ C=\|\mathrm{Ric}_g^\circ\|_2^2\), with \(c(v)^2=-|v|^2\). Define complete loss of conformal volume in this marking by \(\int_M a_j^2\,dV_b\to0\). This quantity is the integral of the geometric mean of the two volume densities. Its vanishing is unchanged under replacement of \(b\) by another fixed smooth representative, or simultaneous pullback of both metrics. Concentration of all volume at a marked point implies it, by Cauchy–Schwarz inside and outside a shrinking ball.

**Claim.** Among all smooth pairs in the class with \(F_j\to0\) and complete loss of conformal volume, the infimum of \(\liminf C(g_j)\) is
\[
                         D([b])=4e+\frac{Y_-^2}{12}.                 \tag{1}
\]
A realizing sequence can put both the volume and the spinor mass at any prescribed point. The lower bound needs no spinor. The infimum over classes therefore gives an upper bound for the unrestricted slope \(m(M)\).

## Lower bound and the quantitative estimate

Use \(\Delta=\operatorname{div}\nabla\), \(L_b=-6\Delta_b+R_b\). The scalar transformation and the closed signature and Euler formulas give
\[
 R_g=a^{-3}L_ba,\qquad
 C(g)=4e+\tfrac1{12}\int R_g^2\,dV_g-32\pi^2 .                    \tag{2}
\]
For every smooth metric in this class \(Y\ge-\|(R_g)_-\|_{2,g}\), by Hölder in the defining Yamabe quotient. For each \(0<\delta<Y_0\), Aubin's almost-sharp Sobolev inequality on the fixed compact background gives a finite \(K_{\delta,b}>0\) with
\[
 (Y_0-\delta)\sqrt V
 \le \int a L_ba\,dV_b+K_{\delta,b}\int a^2\,dV_b
 \le \sqrt V\,\|(R_g)_+\|_{2,g}+K_{\delta,b}\int a^2\,dV_b .
\]
Here \(\|a\|_{4,b}^2=\sqrt V\), and the constant absorbs the bounded zeroth-order coefficient. The sharp Euclidean coefficient for \(6\int|\nabla a|^2\) is \(Y_0\). Let the overlap tend to zero and then \(\delta\downarrow0\). The positive and negative parts contribute at least \(Y_0^2\) and \(Y_-^2\) respectively to the limiting scalar square. Substitution in (2) proves the lower bound. [Aubin, Theorem 9, \(n=4,\ q=q'=r=2\)](https://doi.org/10.4310/jdg/1214433725) · [Lee–Parker, Theorem 2.3 and §3](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=9) · [Chern–Gauss–Bonnet conventions](../manuscript/concentration.tex)

In particular, if \(C(g)\le D([b])-\eta\), \(0<12\eta<Y_0^2\), then \(\|(R_g)_+\|_2^2\le Y_0^2-12\eta\). Choose \(0<\delta<Y_0-\sqrt{Y_0^2-12\eta}\). Every such metric satisfies
\[
 \int a^2\,dV_b\ \ge\
 \frac{\sqrt V}{K_{\delta,b}}
 \big(Y_0-\delta-\sqrt{Y_0^2-12\eta}\big)>0 .                      \tag{3}
\]
This controls complete volume loss relative to that background. It allows the spinor alone to concentrate. For varying representatives the estimate requires control of \(K_{\delta,b}\) in the chosen comparisons.

## Sharpness in a positive class

On a background Euclidean near \(p\), use the positive Green function \(G\) of \(L_b\) with leading term \(\rho^{-2}\). E02e computes the trials \(a=A_t tG/(1+t^2G)\) on the entire carrier. Their scalar-square integral tends to \(384\pi^2\) and \(F=O(t^2)\). The scalar-square measure accumulates at the pole. The trace-free Ricci square can survive in the shrinking exterior, where after constant rescaling the metrics approach \(G^2b\). The two curvature measures enter (2) differently. [Full calculation and round calibrations](../research-progress/handoffs/14_RETURN_E02_GREEN.md)

For a general positive class, keep the class fixed. Choose a conformal normal representative at the prescribed point. The positive Green function, with the same pole normalization, has \(G=\rho^{-2}+H\) with \(H=A+O''(\rho)\) in dimension four. The remainder estimate includes derivatives through order two. Choose \(0<d\) in this chart and a radial cutoff \(\theta_d=1\) on \(B_d\), zero off \(B_{2d}\), with \(k\)-th derivatives \(O(d^{-k})\) for \(k=1,2\). Set
\[
 w_t=\frac{t}{t^2+\rho^2},\qquad
 u_{t,d}=\theta_dw_t+(1-\theta_d)tG,\qquad
 a_{t,d}=(V/\int u_{t,d}^4\,dV_b)^{1/4}u_{t,d}.
\]
Each metric is smooth and positive, including at the original pole. On the exterior \(L_bu_{t,d}=0\). On \(B_d\), \(L_bw_t/w_t=48w_t^2+O(1)\), by the normal radial Laplacian and \(\rho|w_t'|\le2w_t\). The \(O(1)\) term has \(L^2\) norm \(O(d^2)\). For each fixed \(d\), \(\|w_t^2\|_{2,B_d}^2\to\pi^2/6\) by rescaling. On \(d\le\rho\le2d\), \(u_{t,d}/t\) converges in \(C^2\) to \(U=\theta_d\rho^{-2}+(1-\theta_d)G\). There \(U\asymp d^{-2}\), and \(|L_b U|\le C d^{-2}\). Indeed \(L_bG=0\), \(L_b\rho^{-2}=O(d^{-2})\), the difference \(\rho^{-2}-G\) is bounded, and its first derivatives are bounded. The limiting annular \(L^2\) norm of \(L_bu/u\) is consequently \(O(d^2)\). Sending \(t\downarrow0\) first and then \(d\downarrow0\) makes the full scalar-square integral tend to \(384\pi^2\). The upper estimates and the preceding lower bound also yield this conclusion along a diagonal. [Lee–Parker, Lemmas 6.1 and 6.4(a)](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=28)

For fixed \(d\), the normalization tends to 2, and all volume concentrates at \(p\). Use the NMS radially parallel spinor cut off at \(\sqrt t\) and \(2\sqrt t\), inside \(B_d\). In the weighted quotient the unnormalized denominator is at least \(c/t\) on \(B_t\). The cutoff part of the numerator is \(O(t)\) since the weight on its annulus is bounded and \(|d\zeta|=O(t^{-1/2})\). The parallel-frame error is \(O(t^3(1+|\log t|))\) by integrating \(w_t^3\rho^5\,d\rho\). Hence \(F=O(t^2)\). Choose the diagonal with \(2\sqrt t<d\) and exterior volume tending to zero off shrinking balls. This proves the positive-class upper bound without changing the original conformal class. [Twistor quotient](../manuscript/normalized_metric_spinor.tex) · [Normal-frame error](../manuscript/concentration.tex)

## Sharpness in a nonpositive class

For \(Y\le0\), take a volume-\(V\) smooth Yamabe minimizer \(b\), so \(R_b=Y/\sqrt V\). This case lies strictly below the round Yamabe constant. Use \(u_{t,k}=k+\theta w_t\) with a fixed chart and cutoff as in NMS §3 and a fixed \(k>0\). For each such \(k\), the core computation gives \(-6\Delta_b u/u=48w_t^2+O_k(w_t)\) where \(\theta=1\), and \(O_k(t)\) on the fixed transition. The \(L^2\) norm of \(w_t\) tends to zero. The cross term against \(R_b\) vanishes since \(\|w_t^2\|_1\to0\). Consequently \(\int R_g^2\to Y^2+384\pi^2\). The same cutoff spinor gives \(F=O_k(t^2)\), by the denominator and numerator estimates above with \(k+w_t\) in the weights. [Lee–Parker, Theorem 4.5](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=19) · [NMS §3](../manuscript/concentration.tex)

The volume normalization tends to \(A_k=(V/(k^4V+\pi^2/6))^{1/4}\) for fixed \(k\). Off each fixed pole ball the factor tends uniformly to \(A_k k\). Taking \(k\downarrow0\) after \(t\downarrow0\) gives a diagonal with all volume and spinor mass at \(p\), including when \(Y=0\). This proves (1) for the remaining signs.

## Which unrestricted sequences are excluded

Let \(I_\varepsilon=\inf(F+\varepsilon C)\) on the original smooth normalized pairs. The slope theorem and (1) give
\[
 m(M)\le\inf_{[b]}D([b]),\qquad
 C(b)+32\pi^2-D([b])=
 \frac{\int R_b^2\,dV_b-Y_-^2}{12}.                                \tag{4}
\]
In a positive class this difference is strictly positive. In particular the fixed NMS wide-neck metrics on **every fixed positive Yamabe background** are excluded as unrestricted \(o(\varepsilon)\)-minimizers, for any choice of \(r_j\downarrow0,\ \varepsilon_j\downarrow0\) and any unit spinors. Their limiting \(C\) is too large by at least the right side of (4). On a kernel-free positive background Euclidean on the inflation ball, the NMS §4 lower bound excludes the entire one-sided, fixed-exterior chart class at \(F\to0\) by the same margin. Neither assertion requires knowledge of the smooth type. [Slope](../manuscript/selection.tex) · [Fixed chart theorem](../manuscript/concentration.tex)

If equality holds in \(m(M)=\inf_{[b]}D([b])\), choose classes whose prices tend to \(m\) and the trials above at the same marked pole, with \(F_j\le\varepsilon_j^2,\ |C_j-D([b_j])|\le1/j\), and volume and spinor mass outside a prescribed shrinking ball at most \(1/j\). Then \(F_j+\varepsilon_j C_j-I_{\varepsilon_j}=o(\varepsilon_j)\). This produces poor retention in this marking upon equality. Strict inequality rules out a diagonal realizing these particular prices. It does not compare the slope to every varying-class degeneration. Round dilations already illustrate equality and the importance of permitting appropriate pullbacks. A class with a nonzero Weyl tensor but positive Yamabe constant can also have arbitrarily small \(e>0\) on the standard carrier, by a small smooth perturbation of the round metric with a nonzero Weyl jet. Its positive twistor kernel is trivial by signature and twistor integrability. Thus even a fixed kernel-free positive class can lose all conformal volume for absolute cost below \(32\pi^2\) once exterior deflation is allowed.

For the separate geometric estimate that addresses spinor mass and the comparisons at \(Q\), the framed \(P_9\) and both group controls, see the [selection argument](04_B02_DIRICHLET_SELECTION.md).
