# 08 · NMS-E02c return · Sharp radial cost and the variational comparison

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Bounded E replay following the issue's Sol/ultra recommendation, with actual serving model and effort independently unavailable. Checkout `cb36326f658c`. Inputs are [issue 07](07_ISSUE_THRESHOLD_AND_MARKED_REPLAY.md) (`888b98a487a1`), [B02](../../notes/01_B02_RADIAL_COST_AND_ATTAINMENT.md) (`5307e42d1cfc`), and the shared [E02a issue](04_ISSUE_E02_COMPACTNESS_AND_SHEAR.md) (`374124fb578e`) and [return](05_RETURN_E02_BUBBLE.md) (`1bb8b6d6cfcf`). The fixed flat-ball calculation below uses a direct radial integral for the sharpness direction. The extension to arbitrary backgrounds uses the E02a return. [Sole register](../REGISTER.md)

## Restricted lower bound

Fix the closed oriented smooth Riemannian spin four-manifold, metric \(b\) of volume \(V=8\pi^2/3\), marked Euclidean ball \(B_D\), and positive chirality of B02. Assume \(\ker P_b|_{S^+}=0\). For a smooth radial \(u\ge 0\) vanishing outside \(B_D\), put \(f=e^u\), \(a=Af\), \(A^4=V/\int_M f^4dV_b\) and \(g=a^2b\). All allowed spinors are smooth and have unit \(L^2(g)\) norm. Write \(t=\log(\rho/D)\), \(p=\partial_tu\), \(q(v)=v(v+2)\), and \(\sigma=2\pi^2\). The smoothness at the center and zero extension across the boundary give \(p(-\infty)=p(0)=0\) and \(p,p'=O(e^{2t})\) as \(t\to-\infty\).

On \(B_D\), the conformal Ricci formula gives \(\operatorname{Ric}^{\circ}_g=-2(\operatorname{Hess}_bu-du\otimes du)^{\circ}_b\). The trace-free radial tensor \(d\rho^2-b/4\) has squared norm \(3/4\) and its coefficient in \((\operatorname{Hess}_bu-du\otimes du)^{\circ}_b\) is \(\rho^{-2}(p'-q(p))\). The tensor-square weight \(a^{-4}\) cancels the volume weight \(a^4\). Outside the ball, constant scaling leaves the integral unchanged. Thus for \(B=C(g)-C(b)\),

\[
B=3\sigma\int_{-\infty}^{0}(p'-q(p))^2dt
 =3\sigma\int_{-\infty}^{0}(p'^2+q(p)^2)dt .
\]

Indeed \(\int p'q(p)dt=[p^3/3+p^2]_{-\infty}^{0}=0\). If \(p\) takes the value \(-z\) for \(0\le z\le2\), apply total variation to the primitive of \(|q|\) on both sides of such a time. The excursion gives

\[
B\ge 6\sigma\int|p'||q(p)|dt
 \ge 12\sigma\int_{-z}^0|v(v+2)|dv
 =12\sigma(z^2-z^3/3).
\]

The last expression increases strictly on \([0,2]\) and ends at \(32\pi^2\). For any \(0<\kappa<32\pi^2\), choose \(z_0<2\) with the excursion bound at \(z_0\) strictly above \(32\pi^2-\kappa\). Continuity and the zero endpoint prevent \(p\le-z_0\) anywhere under that budget. Setting \(\delta=2-z_0>0\), one gets \(\int p^2dt\le B/(3\sigma\delta^2)\). Integration from \(t=0\) gives \(0\le u(t)\le K\sqrt{-t}\) with \(K\) uniform under the budget. For fixed \(k>0\), the integral of \(e^{ku}\) on the ball is bounded by \(\sigma D^4\int_0^\infty e^{-4y+kK\sqrt y}dy\). The exterior integral is fixed. In particular the \(k=4\) bound and \(f\ge1\) give \(0<A_*\le A\le1\), and \(k=10\) gives a uniform \(L^{10}(b)\) bound for \(a\). Also \(a\ge A_*\).

For every smooth spinor being tested there is a nonzero smooth \(v\) on \(b\) giving it by normalized conformal transport. The twistor weight in orthonormal derivative slots is \(a^{-1/2}\) under the spinor transport \(a^{1/2}\beta_a\). Thus the squared quotient is \(2F=\int a^3|P_bv|^2/\int a^5|v|^2\), with both integrals on \(b\). The symbol of \(P_b^*P_b\) is \(\tfrac34|\xi|^2\operatorname{Id}\) by the Clifford projection. Ellipticity on the closed background, the spectral gap from its trivial kernel, and \(H^1\hookrightarrow L^4\) give \(\|v\|_4\le S_b\|P_bv\|_2\). Hölder with exponents \(2,2\) in the denominator yields

\[
2F\ge \frac{(\inf a)^3\|P_bv\|_2^2}{\|a\|_{10}^5\|v\|_4^2}
 \ge \frac{A_*^3}{S_b^2\|a\|_{10}^5}>0
\]

uniformly under the stated budget. Taking \(s\downarrow0\) and then \(\kappa\downarrow0\) gives the lower bound in (1). If \(P_b\) has a nonzero positive kernel, the normalized kernel spinor with \(u=0\) gives \(F=B=0\). The exact radial identity gives \(B\ge0\) for every competitor, so the threshold in that case is zero. [RTD §7, conformal quotient](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L40) · [Fixed-class elliptic estimate](../../../../investigations-1/03_first_order_twistor/02_dirac_and_twistor_spinors/manuscript/dirac_twistor_and_yamabe_rigidity.tex#L446)

## Restricted sharpness

Choose the E02a cutoff with \(2d<D\), and take \(f_r=1+\theta w_r\) with \(w_r=r/(r^2+\rho^2)\), \(\theta=1\) on \(B_d\) and \(\theta=0\) outside \(B_{2d}\). Then \(\log f_r\) is admissible. The same vanishing primitive gives \(B=3\sigma\int(p'+q(p))^2dt\). Since \(\Delta f_r/f_r=\rho^{-2}(p'+q(p))\) in four Euclidean dimensions, this is \(3\int_{B_D}(\Delta f_r/f_r)^2dx\). On \(B_d\), radial differentiation gives \(\Delta w_r=-8w_r^3\). On \(B_{2d}\setminus B_d\), the first two derivatives and value of \(w_r\) are \(O(r)\), so the contribution to \(B\) is \(O(r^2)\). In the inner integral the substitution \(x=ry\) gives

\[
\int_{B_d}\left(\frac{w_r^3}{1+w_r}\right)^2dx
 =\int_{|y|<d/r}\frac{(1+|y|^2)^{-4}}{[1+r(1+|y|^2)]^2}dy
 \longrightarrow \int_{\mathbb R^4}(1+|y|^2)^{-4}dy=\frac{\pi^2}{6}.
\]

The integrands are dominated by \((1+|y|^2)^{-4}\), and the last constant follows by radial integration. Hence \(B\to3\cdot64\cdot\pi^2/6=32\pi^2\). Volume normalization keeps \(A_r\) bounded above and below, since \(\|w_r\|_{L^4(B_{2d})}^4\le\pi^2/6\) and \(f_r\ge1\). The constant spinor in the flat ball multiplied by the E02a cutoff at \(\sqrt r\) and \(2\sqrt r\) gives a smooth trial \(v_r\). Its twistor residual is supported on the cutoff annulus, where \(f_r\) is bounded and \(|P_bv_r|\le C r^{-1/2}\), so the numerator is \(O(r)\). On \(B_r\) the denominator has density at least \(c r^{-5}\) and volume of order \(r^4\). Thus \(F=O(r^2)\). For each \(s>0\) arbitrarily small \(r\) are allowed in the infimum at \(F\le s\), proving the matching upper bound in (1). [E02a profile](04_ISSUE_E02_COMPACTNESS_AND_SHEAR.md)

## Unrestricted comparison and near-minimality

Over all normalized smooth pairs on the original carrier, let \(J(s)=\inf_{F\le s}C\), \(m=\lim_{s\downarrow0}J(s)\), \(c=\inf_b C(b)\) over all normalized smooth metrics, and \(I_\varepsilon=\inf(F+\varepsilon C)\). Here the shared E02a return supplies a separate input for **every fixed smooth background**, including those curved in the marked chart. It gives smooth pairs on that carrier with \(F\to0\) and \(C\to C(b)+32\pi^2\). Its curvature computation uses the four-dimensional Chern–Gauss–Bonnet difference in a conformal class, \(\Delta C=\tfrac1{12}\Delta\int R^2\), with the Weyl term conformally invariant. Therefore \(J(s)\) is finite for every \(s>0\), \(c\le m\le c+32\pi^2\), and the monotonicity of \(J(s)\) as \(s\downarrow0\) gives the stated finite limit. [E02a on the arbitrary background](05_RETURN_E02_BUBBLE.md) · [Chang–Gursky–Yang, (0.4) and Remark 2](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

For \(\varepsilon>0\), the definition of \(J\) allows a pair with \(F\le\varepsilon^2\), \(C\le m+\varepsilon\), hence \(I_\varepsilon/\varepsilon\le m+2\varepsilon\). Choose any pairs with objective value \(I_\varepsilon+o(\varepsilon)\) along \(\varepsilon\downarrow0\). Nonnegativity of \(F,C\) gives \(F=O(\varepsilon)\) and \(\limsup C\le m\). For each fixed \(s>0\) they eventually satisfy \(C\ge J(s)\), so \(\liminf C\ge m\). These inequalities force \(I_\varepsilon/\varepsilon\to m\), \(C\to m\), and \(F=o(\varepsilon)\). This establishes (2) without selecting an attained minimum or using stationarity.

The same infimum argument in the restricted class has slope \(C(b)+32\pi^2\) by (1). Choosing \(r=o(\sqrt\varepsilon)\) in the sharpness family gives \(F=o(\varepsilon)\) and objective within \(o(\varepsilon)\) of the restricted infimum. The E02a separator then rules out uniform convergence to a positive metric after smooth pullbacks, as its area vanishes with positive volume on each side. The unrestricted slope can be smaller. On the standard sphere the unit-radius round metric has volume \(V\), \(C=0\), and a nonzero positive twistor, so \(m=c=0\). The first missing implication for the general variational construction is compactness of a selected unrestricted near-minimizing sequence on its original carrier, at the uniform and strong \(W^{1,4}\) metric topology with smooth positive limit specified by RTS. [E02a separating volumes](05_RETURN_E02_BUBBLE.md#separating-volumes-and-cheeger-comparison) · [RTD round control](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L108) · [RTS Proposition 6.1](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L468)
