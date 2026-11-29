# NSV-E29 · Explicit spectral cutoff on the restored background

29 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Independent non-author replay of the fixed E29 arithmetic and geometry packet. Actual serving variant and effort unavailable. Working base `7d7a0b949290`, with the frozen 29 November request and its current B11 and B12 inputs. The metric is the smooth oriented compact Riemannian metric \(g_Y\) of the singly restored second cradle. The pole, corrected end, normalized coefficient \(u_1\), and \(s=3/16\) mark are the original ones. [Frozen request](../research-progress/handoffs/REQUEST_R13_ANALYTIC_REPLAY_20261129.md) · [Seed](../notes/B11_WIDER_PHYSICAL_FACE.md) · [Proposed correction](../notes/B12_RESTORED_SPECTRAL_CORRECTION.md)

## The discarded pole ball

Use the product-normal chart \(y=(X,Y,y_3,y_4)\), \(\rho=|y|\), with \(x=y/\rho^2\) and \(r=|x|=1/\rho\). On \(\rho\le7/10\) the planar distance to the closest deleted disk is at least \(3/4-7/10=1/20>\sqrt{2}/128\). The outer circle is farther away. The maximum spherical colatitude there is \(7/10<\pi/3-5/64\), below both enlarged attaching bands. The product metric and chart therefore extend to an open neighborhood of this closed support. Write \(R=P^-dA^0\) for the anti-self-dual residual of the B11 seed on \(Y\setminus\{p\}\). For \(0<h\le1/64\) multiply by \(H((\rho-h)/h)\) in the pole chart and keep \(R\) farther out, giving the smooth compact ASD form \(R_h\). The taper is zero through \(h\) and one from \(2h\) onward. [Marked pole](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Physical face and rounding](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

On \(\rho\le 2h\) the seed is uncut, since \(r\ge32>16\). In the inverted chart the compact metric is \(r^{-4}\widehat g\), so a two-form has pointwise compact norm \(r^4\) times its \(\widehat g\)-norm. E15a gives \(|R|_{\widehat g}\le r^{-4}/70\), hence \(|R|_{g_Y}\le1/70\). The normal-coordinate volume density is at most the Euclidean one. Thus
\[
\|R-R_h\|_2\le\frac{\pi(2h)^2}{70\sqrt2}<h^2 .
\]
This and smoothness off the pole give \(R\in L^2(Y,g_Y)\), which is all the pole regularity the truncation estimate requires. [E15a pointwise end estimate](../notes/E15A_RESTORED_SEED.md#projection-and-tail-in-the-original-chart)

## Derivatives in the compact product chart

Put \(z=(y_3,y_4)\), \(w=|z|^2\), and let \(W=J_{34}y\) be the quarter turn of \(z\) in the last two coordinates with first two coordinates zero. The Cartesian metric is \(g=I+c(w)W\otimes W\), where \(c(w)=(\operatorname{sinc}^2\sqrt w-1)/w\). Its eigenvalues are \(1,1,1,\operatorname{sinc}^2\sqrt w\), with the last at least \((1-49/600)^2>4/5\). To bound the smooth quotient and its derivative, use \(\operatorname{sinc}\sqrt w=\int_0^1\cos(t\sqrt w)\,dt\) and the cosine product formula. For \(|b|\le2\), put
\[
Q_b(w)=\frac{1-\cos(b\sqrt w)}{w}=b^2\int_0^1(1-v)\cos(bv\sqrt w)\,dv.
\]
The integral gives \(|Q_b|\le b^2/2\) and \(|Q_b'|\le b^4/24\) using \(|\sin u|\le |u|\). Averaging \(Q_{t+u}\) and \(Q_{t-u}\) over \(t,u\in[0,1]\) gives \(|c|\le1/3\) and \(|c'|\le2/3\). In particular \(|\partial_i g_{jk}|\le 2(7/10)^3+2(7/10)<4\). Since each entry of \(g^{-1}\) is below 2 in magnitude, the coordinate formula for Christoffel symbols gives \(|\Gamma^i_{jk}|\le(1/2)\cdot4\cdot2\cdot3\cdot4=48\). Also \(|d\rho|_g=1\) for \(\rho>0\), since \(W\perp y\).

Write \(a=10/7\), \(b_0=16\), \(\varepsilon=10^{-6}\). The denominator in the flattened \(r^{-5}\) step \(\eta\) is bounded below by
\[
d_-=(a^{-4}-b_0^{-4})/4-\varepsilon[a^{-5}+(b_0-\varepsilon)^{-5}]>1/20.
\]
Indeed \(a^{-4}>6/25\), \(b_0^{-4}<10^{-4}\), and each term in the square brackets is below 1. The product \(G(r)=H((r-a)/\varepsilon)H((b_0-r)/\varepsilon)\) has \(|G|\le1\) and \(|G'|\le4\cdot10^6\) by \(|H'|\le2\). Differentiating \(\eta'=r^{-5}G/\int_a^{b_0}r^{-5}G\), with \(r>1\) on the transition, gives \(|\eta'|\le20\), \(|\eta''|<10^8\), also valid off the transition. [E15a smooth step and derivative bound](../notes/E15A_RESTORED_SEED.md#uniform-estimate-for-a-supported-radial-cutoff)

The compact seed is obtained from the displayed inverted \(A_*\) by pulling back \(U_x,V_x\) to \(\rho^{-4}U_y,\rho^{-4}V_y\), respectively. Explicitly,
\[
A^0=\frac{\eta(1/\rho)\rho^{-4}}{2\sqrt2}
\left[\left(1+\frac{\rho^2+w}{12}\right)U_y+\left(-1+\frac w{12}\right)V_y\right],
\qquad U_y=y_1dy^2-y_2dy^1,\quad V_y=y_3dy^4-y_4dy^3.
\]
Each component is \(S P_j\), with \(S=\eta(1/\rho)\rho^{-4}\) and \(P_j\) a polynomial of degree at most three with coefficients of magnitude at most 2. The displayed formula gives the tighter bound 20 for each \(P_j\) and each partial through order two on the ball. Each component has one linear monomial with coefficient of magnitude below 1 and at most four cubic monomials with coefficient magnitudes at most \(1/6\). Derivatives through order two multiply any cubic coefficient by at most 6. For the following independent estimate even the general 35-monomial bounds \(70,210,420\) suffice for orders zero, one and two. On \(h\le\rho\le7/10\),
\[
|\partial r|\le\rho^{-2},\quad |\partial^2r|\le4\rho^{-3},\quad
|\partial\rho^{-4}|\le4\rho^{-5},\quad |\partial^2\rho^{-4}|\le28\rho^{-6}.
\]
The product rule now gives \(|S|\le\rho^{-4}\), \(|\partial S|\le24\rho^{-6}\), and \(|\partial^2S|<3\cdot10^8\rho^{-8}\). Therefore the first and second Cartesian partials of \(A^0\) are bounded in magnitude by \(2\cdot10^3\rho^{-6}\) and \(3\cdot10^{10}\rho^{-8}\), respectively. Components of \(dA^0\) are bounded by \(4\cdot10^3\rho^{-6}\), and the connection formula bounds each component of \(\nabla dA^0\) by
\[
 (6\cdot10^{10}+8\cdot48\cdot4\cdot10^3)\rho^{-8}<7\cdot10^{10}\rho^{-8}.
\]
For \(dA^0\) use the Euclidean six-component norm and a metric norm factor of at most 2. For \(\nabla dA^0\) there are 24 Euclidean components with ordered alternating indices and a norm factor at most \(2^{3/2}\). Thus \(|dA^0|_g<2\cdot10^4\rho^{-6}\) and \(|\nabla dA^0|_g<10^{12}\rho^{-8}\).

The chiral projection is parallel and has operator norm one. The taper has gradient at most \(2/h\), so \(|\nabla R_h|_g<2\cdot10^{12}h^{-8}\) on its support. For a two-form \(\omega\), summing the three terms in each antisymmetrized derivative gives \(|d\omega|^2\le3|\nabla\omega|^2\). Also \(|d^*R_h|=|dR_h|\) by anti-self-duality in dimension four. The support has volume below 5. These estimates give
\[
 \bigl(\|dR_h\|_2^2+\|d^*R_h\|_2^2\bigr)^{1/2}
 < 2\cdot 10^{13} h^{-8}\le 10^{20}h^{-12}.
\]
The proposed constant and exponent therefore hold without a global metric derivative or a norm estimate for a differentiated spectral projector.

## Finite cutoff and nonzero trace

The compact Hodge Laplacian \(\Delta=dd^*+d^*d\) commutes with the Hodge star. On the ASD subbundle it is nonnegative, elliptic and formally self-adjoint, with zero kernel by \(b_2(Y)=0\). The spectral theorem on this smooth closed manifold gives a smooth orthonormal eigenbasis and finitely many modes through any finite threshold \(\Lambda\). For its projector \(\Pi_\Lambda\), orthogonal contraction on \(R-R_h\) and integration by parts for the smooth \(R_h\) give
\[
 e_\Lambda=\|(1-\Pi_\Lambda)R\|_2
 \le h^2+\Lambda^{-1/2}\bigl(\|dR_h\|_2^2+\|d^*R_h\|_2^2\bigr)^{1/2}
 \le h^2+10^{20}h^{-12}/\sqrt\Lambda.
\]
Here the first weighted spectral estimate sums \(|\langle R_h,\phi_j\rangle|^2\) over \(\lambda_j>\Lambda\), bounding it by \(\langle\Delta R_h,R_h\rangle/\Lambda\). [Dyatlov, Theorem 17.1 and vector-bundle extension in §17.1.1, and Hodge isomorphism in Theorem 18.17](https://math.mit.edu/~dyatlov/18.155/155-notes.pdf)

Set \(\delta=2^{-64\cdot 5^{200000}}\), \(h=\delta^{1/4}/4\) and \(\Lambda=(16\cdot10^{20}h^{-12})^2/\delta\). Then \(h\le1/64\) and each term in the upper bound for \(e_\Lambda\) is \(\sqrt\delta/16\). The finite spectral correction \(A^\Lambda=A^0-2d^*\Delta^{-1}\Pi_\Lambda R\) has this residual because \(\Delta=2P^-dd^*\) on ASD forms. Its correction is smooth on compact \(Y\), hence pulls back as \(O(r^{-2})\) in the inverted one-form coordinates. The primitive difference from the original restored solution still has E15a's end decay, so the Stokes error identity gives \(\|P^+dA^\Lambda-\Omega\|_2=e_\Lambda\) globally. In particular for \(F=\|\Omega\|_{L^2(W)}^2>\delta\) and \(\alpha_\Lambda=j^*A^\Lambda\) at the outer mark, with the restored outward orientation,
\[
 \int_T\alpha_\Lambda\wedge d_T\alpha_\Lambda
 =\|P^+dA^\Lambda\|_{L^2(W)}^2-\|P^-dA^\Lambda\|_{L^2(W)}^2
 \ge F-2e_\Lambda\sqrt F>\tfrac34 F.
\]
The strict inequality uses \(e_\Lambda\le\sqrt\delta/8<\sqrt F/8\). This proves a nonzero curvature trace at a fully specified finite cutoff, also modulo exact gauges and the closed longitude. Cutting the smooth correction off sufficiently near the pole leaves this trace fixed. Its coordinates and energy can be evaluated from the finite spectral data or a separately certified surrogate, which remain to be obtained on the actual metric. This replay supplies no evaluated trace, signed native moment, or strict cap-ratio comparison. [E15a Stokes error](../notes/E15A_RESTORED_SEED.md#exact-greenhodge-error-and-controls) · [E19 lower bound and E21a replay](E21_TRACE_RECONSTRUCTION.md#positive-propagation-on-the-untouched-face)

For a prescribed residual tolerance \(0<\epsilon\le2/64^2\), take \(h=\sqrt{\epsilon/2}\) and \(\Lambda=(2\cdot10^{20}h^{-12}/\epsilon)^2\). Each term of the residual bound equals \(\epsilon/2\), so \(e_\Lambda\le\epsilon\). For \(\epsilon=\sqrt\delta/(10^8\cdot274000)\), the full curvature error on the common collar is at most \(\sqrt2\epsilon\) by the global Stokes identity. The E15b estimate then bounds the error in the square-root optimized native cap energy by \(274000\sqrt2\epsilon=\sqrt2\cdot10^{-8}\sqrt\delta<2\cdot10^{-8}\sqrt F\). The error bound is centered on the trial trace, whose cap energy still requires a witness or evaluation. [Physical collar transfer](../notes/E15B_COMMON_COLLAR.md#extension-and-energy-bound)
