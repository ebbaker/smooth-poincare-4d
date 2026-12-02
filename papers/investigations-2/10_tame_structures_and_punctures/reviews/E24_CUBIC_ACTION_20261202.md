# TAM-E24 · Signed mollification and relative action at the cubic bound

2 December 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance as an independent non-author reading. Actual serving variant and reasoning effort are unavailable to this reader. Checkout `44c0369197dd90aa55b7dd208a9f2394049eaf0e`. Inputs are the [R07 freeze](../research-progress/REGISTER.md#r07--2-december-2026--pre-execution-endpoint-contest), SHA-256 prefix `64bf640987d520b2e` for the heading through its question paragraph, and [E13](E13_RELATIVE_ACTION_20261202.md), SHA-256 prefix `d6a647c31b188e14`. This bounded analytical replay assumes the rescaled distributional convergence in R07 and uses the relative action alternative and uniform mass bound from E13.

**Verdict.** Suppose a smooth closed real two-form \(F\) on a punctured positive coordinate ball in real dimension four tames a fixed smooth almost complex structure \(J\) across the puncture. Assume \(|F(x)|\le C|x|^{-3}\) and that the coefficientwise rescaling \(G_t(y)=t^3F(ty)\) tends to zero in distributions on every fixed rescaled ball as \(t\downarrow0\). On every sufficiently small prescribed coordinate ball there is a smooth exact form taming the same \(J\), with a primitive equal to the prescribed outer primitive on a collar. The signed convolution error tends to zero in integrated absolute value uniformly over the normalized E13 tests. The current measures may be singular.

## Closed extension and signed error

Choose Euclidean coordinates with \(J_0=J(0)\) orthogonal and with the given orientation. Write \(\omega_0(v,w)=\langle J_0v,w\rangle\) and choose \(R\) small enough that \(\omega_0(v,J(x)v)\ge c>0\) for unit \(v\) near \(K=\overline B_R\). Keep a buffer outside \(K\) within the original ball. A normalized test \(T\) is represented by a probability measure \(\nu_T\) on the oriented \(J\)-plane bundle over \(K\). Its normalized evaluation on the plane of a unit vector \(v\) is

\[
 e_x(\alpha;v)=\frac{\alpha(v,J(x)v)}{\omega_0(v,J(x)v)}.
\]

The ratio is independent of the choice of \(v\) in that plane. For its base marginal \(\mu_T\), E13 gives \(\mu_T(\overline B_s)\le M s^2\) for \(0<s<s_0<R\), with \(M\) and \(s_0\) fixed for all normalized tests.

The cubic bound gives an \(L^1_{\rm loc}\) extension with \(L^1\) mass \(O(r)\) in \(B_r\). Take a smooth cutoff \(\zeta\) zero near zero and one outside \(B_2\). The forms \(\zeta(x/r)F(x)\) converge in \(L^1_{\rm loc}\) to \(F\). Their derivatives are \(d_x(\zeta(x/r))\wedge F\). Against a compactly supported smooth one-form \(\psi\), substituting \(x=ry\) gives the integral of \(d\zeta(y)\wedge G_r(y)\wedge\psi^{[r]}(y)\), where \(\psi^{[r]}\) has coefficients \(\psi_i(ry)\) in the \(dy_i\) basis. The powers \(r^{-1}\), \(r^{-3}\), and \(r^4\) cancel. On the fixed support of \(d\zeta\), replacing \(\psi^{[r]}\) by the constant coefficient form at zero costs \(O(r)\) by the common bound on \(G_r\). The resulting fixed smooth compactly supported test tends to zero by hypothesis. Thus \(dF=0\) as a distribution.

Take a nonnegative smooth mollifier \(\rho\) of integral one supported in \(B_1\) and write \(F^\varepsilon=\rho_\varepsilon*F\) on a neighborhood of \(K\). It is smooth and closed. In coordinates, identify vectors based at different points by translation. For unit \(v\) at \(x\) write

\[
 \begin{aligned}
 F^\varepsilon(x)(v,J(x)v)
 &=\int \rho_\varepsilon(x-z) F(z)(v,J(z)v)\,dz+E_\varepsilon(x,v),\\
 E_\varepsilon(x,v)
 &=\int \rho_\varepsilon(x-z)
      F(z)(v,(J(x)-J(z))v)\,dz .
 \end{aligned}
\]

The first term is nonnegative by taming on the punctured ball. The second term keeps its sign inside the integral. For fixed \(L\ge2\), put \(x=\varepsilon X\), \(z=\varepsilon Z\), with \(|X|\le L\). Then

\[
 \varepsilon^2 E_\varepsilon(\varepsilon X,v)
  =\int \rho(X-Z)G_\varepsilon(Z)
       \left(v,\frac{J(\varepsilon X)-J(\varepsilon Z)}{\varepsilon}v\right)dZ .
\]

On \(|Z|\le L+1\) the difference quotient is \(DJ(0)[X-Z]+O_L(\varepsilon)\) uniformly in \(X,Z\). The error in the integral is \(O_L(\varepsilon)\) since \(|G_\varepsilon(Z)|\le C|Z|^{-3}\) gives a common \(L^1(B_{L+1})\) bound. With \(DJ(0)[X-Z]\) inserted, the coefficient tests are smooth, supported in \(\overline B_{L+1}\), and form a compact family in the uniform norm as \((X,v)\) ranges over \(\overline B_L\times S^3\). A finite uniform-norm net of smooth tests reduces convergence on this family to convergence against finitely many fixed smooth tests and the common \(L^1\) bound. Consequently

\[
 \alpha_L(\varepsilon)
 :=\varepsilon^2\sup_{|x|\le L\varepsilon,\,|v|=1}
        |E_\varepsilon(x,v)|\longrightarrow0
 \qquad (\varepsilon\downarrow0,\ L\text{ fixed}).
\]

For a \(J\)-plane \(P\) at \(x\), let \(D_\varepsilon(x,P)\) be the maximum of \(|E_\varepsilon(x,v)|/\omega_0(v,J(x)v)\) over unit \(v\in P\). The maximum is continuous for fixed \(\varepsilon\) by local trivialization of the unit circle bundle. This allows the two terms of the decomposition to depend on the unit representative while retaining a well-defined bound on each plane. The integral of \(D_\varepsilon\) on \(|x|\le L\varepsilon\) against any \(\nu_T\) is bounded by \(c^{-1} M L^2\alpha_L(\varepsilon)\).

Fix \(a>0\) with \(2a<s_0\). For \(L\varepsilon<|x|\le a\), the support of the kernel gives \(|z|\ge |x|/2\), and the Lipschitz bound for \(J\) gives \(|J(x)-J(z)|\le C_J\varepsilon\). Thus \(|E_\varepsilon(x,v)|\le C'\varepsilon |x|^{-3}\). On a dyadic slab \(r<|x|\le\min(2r,a)\) with \(r=2^k L\varepsilon<a\), the integral of \(D_\varepsilon\) is at most \(C''\varepsilon/r\) by the same mass bound. The sum over these slabs is at most \(2C''/L\), independent of \(T\). First take \(\varepsilon\downarrow0\) at fixed \(L\), then \(L\to\infty\). This proves

\[
 \lim_{\varepsilon\downarrow0}\ \sup_T
   \int_{|x|\le a}D_\varepsilon(x,P)\,d\nu_T=0 .
\]

## Matching and strict relative action

Fix \(a<b<R\). For \(s=|x|>a/2\) and small \(\varepsilon\), the translation paths \(x-th\), \(0\le t\le1\), \(|h|\le\varepsilon\), stay away from the puncture on the working annulus. Set

\[
 \eta_\varepsilon=
 \int\rho_\varepsilon(h)\int_0^1
                \tau_{t h}^{*}(\iota_{-h} F)\,dt\,dh,
 \qquad \tau_{t h}(x)=x-th .
\]

Differentiate \(\tau_{t h}^*F\) in \(t\) and apply Cartan's formula using \(dF=0\) along the paths. Integration gives \(F^\varepsilon-F=d\eta_\varepsilon\) there. Smoothness of \(F\) on a slightly larger fixed annulus gives \(\|\eta_\varepsilon\|_{C^1}=O(\varepsilon)\). Choose a fixed radial cutoff \(\chi\) equal to one on a neighborhood of \(s=a\) and zero for \(s\ge b\). Use \(F^\varepsilon\) for \(s\le a\), and \(F+d(\chi\eta_\varepsilon)\) for \(s\ge a\). The two definitions agree on an open overlap. Call the resulting smooth closed form \(H_\varepsilon\). It equals \(F\) for \(s\ge b\) and converges uniformly to \(F\) on every compact subset of \(K\setminus\{0\}\).

A smooth primitive of \(H_\varepsilon\) exists by the radial Poincaré formula on the ball. On the outer collar its difference from the prescribed primitive \(A\) is a closed one-form. The collar retracts onto \(S^3\), so this difference is \(df\) there. Subtracting the differential of a cutoff extension that equals \(f\) near the wall gives a primitive \(A_\varepsilon=A\) near the wall. For any smooth extension \(A_b\) of \(A\)'s wall germ, \(A_\varepsilon-A_b\) is a compactly supported interior variation. Therefore every E13 test has \(T(H_\varepsilon)=T(dA_b)\).

Choose \(\delta<a\) with \(M\delta^2\le1/2\). The compact shell \(\delta\le |x|\le R\) carries at least half the normalized mass for every \(T\). On its \(J\)-plane bundle \(F\) has strictly positive minimum normalized evaluation \(m_\delta\). Uniform convergence gives normalized evaluation of \(H_\varepsilon\) at least \(m_\delta/2\) there for all sufficiently small \(\varepsilon\). On \(|x|<\delta\), the nonnegative averaging term and the integrated error bound give a lower bound \(-o(1)\) uniform in \(T\). Thus \(T(dA_b)\ge m_\delta/4-o(1)\) for all normalized tests. The E13 relative separation gives a smooth primitive with strictly positive curvature evaluation on the entire \(J\)-plane bundle and the same prescribed germ. The construction works inside any sufficiently small wall and uses no derivative bound on the rescaled curvature.

## Bearing

This confirms the second implication in R07 under its distributional premise. The convolution is tested against smooth translated kernels before using the mass estimate for arbitrary currents. The local proof also applies on the spin of the Poincaré homology sphere and the integral homology four-sphere with Higman's fundamental group. On those controls a global marked member with the qualifying germ would yield a marked filling. Recognition would then contradict the nontrivial fundamental group of either control. On a homotopy sphere of unknown smooth type, existence of such a global marked member remains open. [Recognition and controls](E09_REMOVAL_20261202.md)

**Signed.** OpenAI Codex, independent reader for TAM-E24, 2 December 2026.
