# E02i return · The scalar charge of a spinor mass atom

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. E02i revision 1, bounded execution under Master-3 B23 / SP4-NMS B02. Scientific input and checkout 4181028aab6d plus NMS note 05 (SHA-256 4a6c66715cc4f01f81e26283aefcc9a9f78a07de3f2435a8fde84ffc0f9381d8). Issued helper configuration gpt-6.2-sol/ultra. Serving model and effort independently unavailable. [Frozen request](19_ISSUE_E02_ATOM_AND_GAUGE_REPLAY.md) · [Lead derivation](../../notes/05_B02_SHARP_SPINOR_MASS_PRICE.md)

The atom bound and mass decomposition hold under the issued hypotheses for every sign of the limiting Yamabe constant. Each point with positive limiting spinor mass carries at least \(Y(S^4)^2=384\pi^2\) of positive scalar-curvature square. The diffuse weak scalar density contributes at least \(Y([b])^2\) in addition. The proof below reconstructs the estimates from the shared rearrangement, conformal transport and ellipticity inputs. Its scope is the conditional bound and its fixed-class one-pole calibration.

## Setting and subsequences

Let \(M\) be a closed, connected, oriented smooth spin four-manifold with \(\chi(M)=2\), \(\tau(M)=0\), and fixed spin structure. All metrics are Riemannian. In the frozen marking use smooth \(g_j=a_j^2b_j\) of volume \(V=8\pi^2/3\), with \(a_j>0\), \(b_j\to b\) globally in \(C^2\) and \(b\) smooth positive definite. Use smooth untwisted positive half-spinors \(\psi_j\), with the self-dual convention and \(c(X)^2=-|X|^2\). Assume \(\|\psi_j\|_{2,g_j}=1\), \(F_j=\frac12\|P_{g_j}\psi_j\|_{2,g_j}^2\to0\), \(C_j=\|\operatorname{Ric}_{g_j}^{\circ}\|_{2,g_j}^2\) bounded and \(\liminf_j\int_M a_j^2\,dV_{b_j}>0\).

Set \(\Delta_j=\operatorname{div}_{b_j}\nabla\), \(R_j=R_{b_j}\), \(dV_j=dV_{b_j}\), \(L_{b_j}=-6\Delta_j+R_j\), and \(q_j=L_{b_j}a_j/a_j=R_{g_j}a_j^2\). If \(e(b_j)=\int_M|W_{b_j}^+|_{\rm HS}^2\,dV_j\) in the curvature-operator convention, Gauss–Bonnet and signature yield
\[
 C_j=4e(b_j)-32\pi^2+\tfrac1{12}\int_M q_j^2\,dV_j .
\]
This uses \(\int|W^+|^2=\int|W^-|^2\), conformal invariance of the Weyl energy, and the identity \(q_j^2\,dV_j=R_{g_j}^2\,dV_{g_j}\) from \(dV_{g_j}=a_j^4\,dV_j\). Testing with \(a_j\) gives \(6\|da_j\|_{2,j}^2\le\|q_j-R_j\|_{2,j}\|a_j\|_{4,j}^2\). The scalar norm bound and normalization \(\int a_j^4\,dV_j=V\) give a uniform \(H^1(M,b)\) bound. [Chang–Gursky–Yang, (0.4) and Weyl norm convention](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3) · [Repository curvature convention](../../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L60)

Start on a subsequence giving any weak spinor mass limit \(\sigma\), and take a further subsequence realizing its curvature liminf. After extraction \(a_j\rightharpoonup a\) in \(H^1\), \(a_j\to a\) in \(L^2\) and almost everywhere, and \(q_j\rightharpoonup q\) in \(L^2(M,b)\). Take the weak measure limits \(\nu_+=\lim (q_j)_+^2\,dV_j\) and \(\nu=\lim q_j^2\,dV_j\) on this same subsequence. Metric densities converge uniformly. In particular \(a\ge0\) and the overlap gives \(a\ne0\).

## The positive threshold survives the localization

On a coordinate ball \(B_D\) put \(A=\sqrt{\det b_j}\,b_j^{-1}\), \(J=\sqrt{\det b_j}\), and take \(A\ge\lambda I\) with \(\lambda>0\). Suppose a nonnegative smooth compactly supported \(h\) satisfies
\[
 -\operatorname{div}(A\nabla h)\le\lambda(zh+E),
 \qquad z,E\ge0,\qquad
 \|z\|_{2,dx}\le Y_0/6-\delta,\quad \|E\|_{2,dx}\le H
\]
with \(Y_0=Y(S^4)=8\sqrt6\,\pi\), fixed \(\delta>0\), and sources bounded for each input. The zero-trace solution for \(A/\lambda\) with source \(zh+E\) bounds \(h\) above by weak maximum comparison. Talenti's Theorem 1(iv) applies since \(A/\lambda\) is uniformly elliptic with lower bound \(I\), the zeroth-order coefficient is zero, and the source lies in \(L^{4/3}\) on the four-ball. It bounds the solution's spherical rearrangement by the Euclidean zero-trace Poisson solution with source \((zh+E)^*\). [Talenti, published Theorem 1(iv), pp. 702–703](https://www.numdam.org/item/ASNSP_1976_4_3_4_697_0.pdf#page=7)

For each \(s\le D\), the integral of \((zh+E)^*\) on \(B_s\) is the supremum of the original source integral over sets of volume \(|B_s|\). In the layer-cake integral of the product, a common intersection with any one such set has measure at most the minimum of the three set volumes. Concentric superlevel sets realize this minimum for \(z^*h^*\) on \(B_s\), and the single-factor estimate also bounds the \(E\) integral by that of \(E^*\). Thus the cumulative rearranged source is bounded by that of \(f=\mathbf 1_{B_D}(z^*h^*+E^*)\). Set \(m(s)=\int_{B_s}f\,dx\), \(\sigma_3=|S^3|=2\pi^2\), and
\[
 U(\rho)=L+\int_\rho^\infty \frac{m(s)}{\sigma_3 s^3}\,ds .
\]
The radial Dirichlet Poisson solution integrates the cumulative source only up to \(D\), giving \(U\ge h^*\) on the ball. Also \(U\ge L\) and \(-\Delta U=f\) on \(\mathbb R^4\). Consequently \(\|\Delta U/U\|_2\le \|z\|_2+H/L\). A fixed \(L\ge\max(1,2H/\delta)\) gives the strict bound \(Y_0/6-\delta/2\).

Write \(t=\log(\rho/D)\) and \(p=\partial_t\log U\). The cumulative source formula gives locally absolutely continuous \(p\), including across \(\rho=D\). At the inner endpoint \(p,p'=O(e^{2t})\) almost everywhere by individual source boundedness. Outside the ball \(U=L+k\rho^{-2}\) with \(k=m(D)/(2\sigma_3)\ge0\). Hence \(p,p'=O(e^{-2t})\) at \(+\infty\) for each input. These decay rates justify the vanishing boundary term from \(p^3/3+p^2\) in
\[
 3\|\Delta U/U\|_2^2
 =3\sigma_3\int_\mathbb R(p'+p(p+2))^2\,dt
 =3\sigma_3\int_\mathbb R\!\big(p'^2+p^2(p+2)^2\big)\,dt .
\]
If \(p\) reaches \(-z_0\) with \(0\le z_0\le2\), using \(x^2+y^2\ge 2|xy|\) and integrating \(|s(s+2)|\) across the outward and return parts of the excursion gives the lower bound \(12\sigma_3(z_0^2-z_0^3/3)\). This increases to \(32\pi^2=3(Y_0/6)^2\) at \(z_0=2\). The strict bound therefore gives \(p+2\ge c_\delta>0\) and \(\|p\|_{L^2(dt)}\le K_\delta\). At \(\rho=D\) the exterior formula gives \(p(0)+2=2L/U(D)\), so \(U(D)\le2L/c_\delta\) uniformly. Cauchy–Schwarz inward gives \(U(De^t)\le(2L/c_\delta)e^{K_\delta\sqrt{-t}}\) for \(t\le0\). For each finite \(s>0\) its \(s\)-th power is integrable against \(D^4 e^{4t}dt\) with a uniform bound. In particular the uniform estimate at \(D\) follows from the strict excursion bound even though the endpoint decay constants at infinity are individual. [NMS radial identity and excursion](../../manuscript/concentration.tex#L310)

For \(h=\eta a_j\), where \(0\le\eta\le1\) is a fixed chart cutoff, expanding the divergence gives the principal term \(J(q_j-R_j)h/6\). The other terms are \(-2\langle A\nabla\eta,\nabla a_j\rangle-a_j\operatorname{div}(A\nabla\eta)\). Their absolute value divided by \(\lambda\) has bounded \(L^2(dx)\) by the uniform \(H^1\) bound. Use \(z=J(q_j-R_j)_+/(6\lambda)\) and bound
\[
 \|z\|_{2,dx}\le
 \frac{\sup_{B_D}\sqrt J}{6\lambda}
 \left(\|(q_j)_+\|_{2,j;B_D}+\|(R_j)_-\|_{2,j;B_D}\right).
\]
At a point \(x\) with \(\nu_+(\{x\})< Y_0^2\), take coordinates orthonormal for \(b(x)\) and shrink the ball through continuity radii for \(\nu_+\). The coefficient \(\sup\sqrt J/\lambda\) can be taken arbitrarily close to one for large \(j\), \(\|(R_j)_-\|_{2,j;B_D}\) uniformly tends to zero with the radius, and \(\|(q_j)_+\|_{2,j;B_D}^2\) tends to \(\nu_+(B_D)\). The strict gap in the atom bound allows a single choice of radius and \(\delta\). This gives all finite positive moments of \(a_j\) on the smaller ball where \(\eta=1\).

## The signed Poisson comparison gives global inverse moments

Put \(w_j=\log a_j\). Integrating \(-6\Delta_jw_j=q_j-R_j+6|dw_j|_{b_j}^2\) gives a uniform \(\|dw_j\|_{2,j}\) bound. Uniform Poincaré controls \(w_j-\bar w_j\) in \(L^2\), where \(\bar w_j\) is the \(dV_j\)-mean. Jensen gives \(\bar w_j\le\frac14\log(V/\operatorname{Vol}_{b_j}M)\). For the lower bound take \(\int a_j^2\,dV_j\ge I>0\) and \(d>0\) such that \(d^2\sup_j\operatorname{Vol}_{b_j}M\le I/2\). Cauchy–Schwarz on \(\{a_j\ge d\}\) gives its \(b_j\)-volume at least \(I^2/(4V)\). On that set \(w_j\ge\log d\), so the centered \(L^2\) bound controls \((\log d-\bar w_j)_+\). This gives a uniform \(H^1\) bound for the uncentered log. [E02g overlap estimate](17_RETURN_E02_CRITICAL_WEIGHTS.md#logarithmic-estimate-and-the-initial-inverse-moment)

The function \(u_j=-w_j\) satisfies
\[
 -\Delta_j u_j=(R_j-q_j)/6-|dw_j|_{b_j}^2\le(R_j-q_j)/6.
\]
On any fixed chart the signed cutoff \(\eta u_j\) is a zero-trace subsolution for \(A/\lambda\) with nonnegative source \(f_j\) uniformly bounded in \(L^2(dx)\), by taking the positive part of the potential term \(J\eta(R_j-q_j)/(6\lambda)\) and the absolute values of the two cutoff terms. Testing the positive part of the difference gives \(\eta u_j\le H_j\), where \(H_j\ge0\) solves the corresponding Dirichlet equation. Talenti compares \(H_j^*\) with the radial Poisson solution \(v_f\) for \(f_j^*\). Swapping integrals in its radial formula gives
\[
 0\le v_f(\rho)\le \tfrac12\rho^{-2}\int_0^\rho f_j^*(s)s^3ds+
                     \tfrac12\int_\rho^D f_j^*(s)s\,ds
 \le C\|f_j\|_2\big(1+\sqrt{\log(D/\rho)}\big).
\]
The first term uses Cauchy–Schwarz with weight \(s^3\), and the second uses \(\int_\rho^D ds/s\). For each finite \(s>0\), equimeasurability bounds \(\int_{\{\eta=1\}}e^{su_j}\) by \(\int_{B_D} e^{s v_f}\), uniformly finite since the radial volume in the log variable decays exponentially. A finite covering gives all global \(L^s\) bounds for \(a_j^{-1}\), including at points of large \(\nu_+\)-mass. Fatou and the almost everywhere convergence give \(a>0\) almost everywhere. [Talenti, Theorem 1(iv) and radial Poisson formula in §3](https://www.numdam.org/item/ASNSP_1976_4_3_4_697_0.pdf#page=7)

## The limiting spinor measure

Use the unitary conformal spin map \(\beta_{a_j}\) and set \(\psi_j=a_j^{1/2}\beta_{a_j}v_j\). The spin connection scalar term cancels against the derivative of \(a_j^{1/2}\), and the Clifford-contraction projection kills the remaining conformal connection term. This gives twistor derivative weight \(a_j^{-1/2}\) in conformally aligned orthonormal frames. Consequently
\[
 \int_M a_j^5|v_j|^2\,dV_j=1,\qquad
 \int_M a_j^3|P_{b_j}v_j|^2\,dV_j=2F_j .
\]
Since \(1/(8/5)=1/2+1/8\), factoring \(a_j^{-5/2}\) or \(a_j^{-3/2}\) in Hölder uses respectively the global inverse exponents \(20\) and \(12\). The result is bounded \(v_j\) and vanishing \(P_{b_j}v_j\) in \(L^{8/5}\) on the whole carrier. [Friedrich, §1](https://dml.cz/bitstream/handle/10338.dmlcz/701462/WSGP_09-1989-1_7.pdf#page=3) · [NMS conformal quotient](../../manuscript/normalized_metric_spinor.tex#L107)

Symmetric \(b,b_j\) spin frames identify the bundles. The compared \(P_{b_j}-P_b\) tends to zero in \(W^{1,8/5}\to L^{8/5}\) operator norm because the principal coefficients depend on \(b_j\) and the lower coefficients involve at most first derivatives. The injective twistor symbol has squared norm \(\frac34|\xi|^2|v|^2\), so the elliptic estimate for \(P_b\) absorbs this difference and bounds \(v_j\) globally in \(W^{1,8/5}\). The critical exponent is \(8/3\), so Rellich supplies strong \(L^{5/2}\) on a subsequence. The distributional limit satisfies \(P_bv=0\) globally, and elliptic regularity for \(P_b^*P_b\) makes \(v\) smooth. [E02g spin comparison and parametrix](17_RETURN_E02_CRITICAL_WEIGHTS.md#spinor-transfer)

The set \(S=\{x:\nu_+(\{x\})\ge Y_0^2\}\) is finite. On compact sets in \(M\setminus S\), the local positive moments and strong \(L^2\) convergence interpolate to strong \(L^{25}\) convergence of \(a_j\). Thus \(a_j^5\) converges strongly in \(L^5\), and \(|v_j|^2\) converges strongly in \(L^{5/4}\). Their product times \(dV_j/dV_b\) converges in \(L^1_{\rm loc}\) there. Exhaustion of \(M\setminus S\) against the finite limit \(\sigma\) gives integrability of \(a^5|v|^2\) on \(M\), since \(S\) has zero \(b\)-volume. The measure therefore splits as \(a^5|v|^2dV_b+\sum_{x\in T}\beta_x\delta_x\), where \(T\subset S\) consists of the actual spinor mass atoms and \(\beta_x=\sigma(\{x\})>0\).

## The diffuse cost and the distinct point charges

Passing against smooth tests, the strong \(L^2\) convergence of \(a_j\), weak \(L^2\) convergence of \(q_j\) and convergence of metric coefficients give \(L_b a=qa\). The equation extends to \(H^1\) tests by the continuous \(H^1\to L^4\) embedding. For \(Y=Y([b])>0\), use \(a\) as test and apply \(Y\|a\|_4^2\le\int qa^2\le\|q_+\|_2\|a\|_4^2\) with \(a\ne0\).

For \(Y<0\), use \(u^2/(a+\delta)\) as test for smooth real \(u\) and \(\delta>0\). This belongs to \(H^1\) by the Lipschitz composition rule on \(a\ge0\). In the gradient term use
\[
 \nabla a\cdot\nabla\!\left(\frac{u^2}{a+\delta}\right)
 =|\nabla u|^2-\left|\nabla u-\frac{u\,\nabla a}{a+\delta}\right|^2 .
\]
Dropping the square and taking \(\delta\downarrow0\) by dominated convergence and \(a>0\) almost everywhere yields \(6\int |du|^2+\int R_bu^2\ge\int qu^2\ge-\|q_-\|_2\|u\|_4^2\). Infimizing the Yamabe quotient gives \(Y\ge-\|q_-\|_2\). Thus \(\|q\|_2^2\ge Y^2\) also for negative \(Y\), and the zero case follows from nonnegativity.

Lower semicontinuity with any continuous nonnegative test \(\phi\) applied to \(\sqrt\phi\,(dV_j/dV_b)^{1/2}q_j\) shows \(\nu\ge q^2\,dV_b\). Also \(\nu\ge\nu_+\). On \(M\setminus T\), the first inequality contributes the entire diffuse lower bound because \(q^2\,dV_b(T)=0\). On \(T\), the second contributes at least \(Y_0^2\) at each distinct point irrespective of \(\beta_x\). Since \(e(b_j)\to e(b)\), this proves
\[
 \liminf C_j\ \ge\
 4e(b)-32\pi^2+\frac{Y([b])^2+|T|Y_0^2}{12}.
\]

## One-pole sharpness

In a fixed class take its smooth volume-\(V\) Yamabe representative \(b_Y\), with \(\int R_{b_Y}^2=Y^2\). In a normal ball put \(w_r=r/(r^2+\rho^2)\) and \(a_r=A_r(1+\theta w_r)\), with fixed compactly supported chart cutoff \(\theta=1\) on a smaller ball \(B_{\rm in}\) and \(A_r\) the global volume normalization. Rescaling gives \(\int w_r^4\to\pi^2/6\) on the inner ball and \(A_r^4\to16/17\). This also gives \(\liminf\int a_r^2>0\). The radial normal-coordinate Laplacian and \(\Delta_{\mathbb R^4}w_r=-8w_r^3\) give
\[
 q_r=R_{b_Y}+48w_r^2\mathbf 1_{B_{\rm in}}+o_{L^2}(1),
\]
with pointwise error \(O(w_r)\) on that ball and \(O(r)\) on the fixed transition, and \(w_r\) tending to zero in \(L^2\). The \(48w_r^2\) term has \(L^1\) norm tending to zero and squared norm tending to \(48^2\pi^2/6=Y_0^2\). Hence the scalar-square limit is \(Y^2+Y_0^2\), and positivity of \(48w_r^2\) puts the full point charge in the positive part. A radial-frame constant chiral spinor cut off between \(\sqrt r\) and \(2\sqrt r\) has weighted denominator of order \(r^{-1}\) and numerator \(O(r)\). The denominator follows by rescaling \(w_r^5\), and the numerator follows from \(P_{b_Y}\xi=O(\rho)\) and the \(O(r^{-1/2})\) cutoff gradient on the annulus where \(a_r\) is bounded. Its normalized physical spinor mass converges to the unit atom since its support shrinks to the pole, and its defect is \(O(r^2)\). This realizes the bound for one atom in each fixed class with positive overlap. [Yamabe existence, Lee–Parker §11](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=49) · [Wide-profile estimates](../../manuscript/concentration.tex#L165)
