# LCP-E20 · Independent finite-parameter replay on the shifted sphere

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [E20 request][request] specifies bounded GPT-6.2 Sol/ultra. The actual serving model and effort are unavailable. Request base `fe5ddadc2805`, checkout `7d7a0b949290`, request SHA-256 prefix `ffab089c941e`. Reviewed the [E13 note][e13] at SHA-256 prefix `a47c53dc7e9a`, deriving the vector field from the primary formula and rechecking the finite estimates.

**Verdict.** The sufficient bound \(\lambda\ge100\) replays for the exact shifted sphere in the genuine matching regime. There is a simple closed characteristic in the positive characteristic orientation, with physical action at most \(-\kappa\epsilon^2\pi(1/4+262471/5120000)\). The constants require no correction.

## Orientation and exact field

Take \(s=5/4\), \(d=1/8\), \(H=\{|Z|^2+|W-d|^2=s^2\}\), \(\rho^2=s^2-d^2=99/64\), \(a_0=\rho^2-1=35/64\), and \(\mu=1/\lambda=\sqrt\epsilon/R_G\). The largest centered radius on the closed shifted ball is \(s+d=11/8<\sqrt 2\) and the zero circle is strictly inside the shifted ball. The whole calculation uses Taubes's raw core, where the physical pullback is \(\kappa\epsilon^2\omega_\lambda\). The dimensionless lower bound here concerns the orbit within the matching regime described by the primary sources. [Gerig, Example 1.7][gerig] · [Taubes, §2, (2.2), (2.5), (2.16)][taubes]

Use the complex Euclidean orientation and the outward unit normal \(n=(Z,W-d)/s\). For self-dual \(\omega_\lambda\), the field \(X_\lambda\) satisfying \(\iota_{X_\lambda}\nu=\omega_\lambda|_{TH}\) is \((\iota_n\omega_\lambda)^\sharp\), where \(\nu=\iota_n\mathrm{vol}|_{TH}\). In a positive orthonormal frame with first vector \(n\), the star of the normal wedge with a tangential one-form is its tangential three-dimensional star. This gives the plus sign. Put \(Y_\mu=\mu X_\lambda\) for the fast field. Writing \(Z=r(W)e^{i\theta}\), \(W=u+iv\), its mixed coefficient is \(m=W-\mu\bar Z\bar W\) in \(-\operatorname{Im}(m\,dZ\wedge dW)\). Contracting with \(n\) yields
\[
 s\dot Z=i\mu a Z+i\overline{(W-d)m},\qquad
 s\dot W=i\mu a(W-d)-i\overline{Zm},
\]
where \(r^2=\rho^2+2du-|W|^2\) and \(a=a_0+2du-2|W|^2\). Taking the imaginary part of \(\bar Z\dot Z/r^2\) and substituting \(m\) recovers E13's exact fast-time equations
\[
 f=\dot\theta=\frac{\mu}{s}(a_0+3du-3|W|^2)
 +\frac{\operatorname{Re}(e^{i\theta}(W^2-dW))}{sr},
 \qquad
 g=\dot W=\frac{-ir e^{-i\theta}\bar W+i\mu[(r^2+a)W-ad]}{s}.
\]

The normal linearization at \(\mu=W=0\) sends \(W\) to \(M_\theta W=-i(\rho/s)e^{-i\theta}\bar W\). Rotation \(P\) by \(3\pi/4-\theta/2\) diagonalizes it as \((\rho/s)PDP^\top\) with \(D=\operatorname{diag}(1,-1)\). The order-\(\mu\) forcing is \(-i\mu a_0d/s\). Its cancellation determines \(h=-a_0d e^{-i\theta}/\rho\). The angular linear term is \(\ell_\theta(W)=-d\operatorname{Re}(e^{i\theta}W)/(s\rho)\). Consequently the leading angular speed divided by \(\mu\) on the displaced graph is
\[
 c_*=a_0/s+\ell_\theta(h) = a_0s/\rho^2=175/396 .
\]

## Finite graph and period

For \(q=|W|\le1/10\), the identities for \(r^2\) and \(a\) give
\[
 1\le r\le3/2,\quad |r-\rho|\le q/4,\quad
 |a-a_0|\le q/2,\quad |r^2+a|\le4.
\]
For instance, the bound on \(|r-\rho|\) follows from \((2dq+q^2)/(r+\rho)\le 7q/40\). Using \(1/r-1/\rho=(\rho-r)/(r\rho)\), the exact equations give
\[
 E_f=f-\mu a_0/s-\ell_\theta(W),\quad |E_f|\le2q^2+\mu q,
 \qquad
 E_g=g-M_\theta W+i\mu a_0d/s,\quad |E_g|\le q^2+5\mu q.
\]
The quadratic part of \(E_f\) is bounded by \((1+d/4)q^2/s\), and its remaining part by \(3\mu(d+1/10)q/s\). The two corresponding bounds for \(E_g\) are \(q^2/(4s)\) and \(\mu(4+d/2)q/s\).

On the closed sup-norm ball of continuous antiperiodic \(b\) with \(\|b\|_\infty\le1/10\), put \(W=\mu(h+Pb)\). Then \(q\le\mu/5\). For \(0<\mu\le1/100\),
\[
 |f/\mu-c_*|\le1/80+(7/25)\mu\le153/10000<1/20,
 \qquad 1/3<f/\mu<1/2,
 \qquad |c_*\mu/f-1|<3/20.
\]
The equation \(W'=g/f\), where the prime denotes \(d/d\theta\), is therefore well defined on the ball. With \(L=\rho/(sc_*\mu)\), it reads
\[
 b'-LDb=L(c_*\mu/f-1)Db+P^\top E_g/(\mu f)-P^\top h'-P^\top P'b.
\]
All terms on the right are antiperiodic, since \(P\) and \(b\) change sign over \(2\pi\) while \(W,f,g\) are periodic. The last three terms together have norm at most \(78/25+1/10+1/20<4\). The inverse of \(\partial_\theta-LD\) integrates the first component against the negative future kernel and the second against the positive past kernel, both with absolute mass \(1/L\). It preserves antiperiodicity and has operator norm at most \(2/L\). For fixed \(\mu>0\) bounded forcing gives bounded \(C^1\) output, hence compact output in the sup norm on the period interval. The nonlinear forcing depends continuously on \(b\), and \(L^{-1}\le5\mu/8\). Thus the fixed-point map takes the ball into itself with bound
\[
 (3/10)\|b\|_\infty+5\mu\le2/25<1/10.
\]
Schauder gives a fixed graph, smooth by the ODE. At that graph \(\|b\|_\infty\le50\mu/7<8\mu\). Consequently \(|W'|\le3(8+26/25)\mu<30\mu\) by the exact forcing decomposition and \(\rho/s<1\). In particular \(W=\mu h+O(\mu^2)\) and \(f=\mu c_*+O(\mu^2)\) uniformly. Since \(r>0\), the angle of \(Z\) distinguishes all graph points over one period. Increasing \(\theta\) traverses the orbit once in positive characteristic time.

Under the homothety \(D_\epsilon\), the physical outward surface volume has pullback \(\epsilon^{3/2}\nu\). The physical characteristic vector field pulls back to \(\kappa\epsilon^{1/2}X_\lambda=\kappa R_GY_\mu\). Its precise period is \((\kappa R_G)^{-1}\int_0^{2\pi}d\theta/f\), lying strictly between \(4\pi/(\kappa\sqrt\epsilon)\) and \(6\pi/(\kappa\sqrt\epsilon)\). Its asymptotic is \((\kappa\sqrt\epsilon)^{-1}(2\pi/c_*+O(\mu))\).

## Action margin at the stated cutoff

Write \(\omega_\lambda=\omega_0+\mu^{-1}\omega_1\), where \(\omega_1=\operatorname{Re}(iW\,dZ\wedge dW)\). A primitive of \(\omega_1\) is \(\beta_1=\operatorname{Re}(-iW^2dZ/2)\), as direct differentiation shows. The radial primitive differs by \(d\operatorname{Re}(iZW^2/6)\) with the radial primitive first. For a primitive \(\beta_0\) of \(\omega_0\), planar Stokes at \(W=0\), \(|Z|=\rho\), in increasing angle gives \(\oint\beta_0=\pi\rho^2(\rho^2/2-1)=-2871\pi/8192\).

Join the planar loop to the graph by \(\Phi(t,\theta)=(r(tW)e^{i\theta},tW)\), using \(dt\wedge d\theta\) on the ribbon. On this ribbon \(\|Dr\|\le(d+|W|)/r\le1/4\). The bounds \(q\le\mu/5\), \(|W'|\le30\mu\) then give \(|\partial_t\Phi|\le2\mu/5\) and \(|\partial_\theta\Phi|\le3\). The latter also bounds \(|Z'|\) on the graph. The comass of \(\omega_0\) is at most \(|a|+r|W|<2\). Therefore the ribbon contribution to the \(\beta_0\) integral has absolute value at most \((24\pi/5)\mu\), and the \(\mu^{-1}\beta_1\) integral has absolute value at most \((3\pi/25)\mu\). These give the normalized upper bound
\[
 -\frac{2871\pi}{8192}+\frac{123\pi}{25}\mu
 \le -\pi\left(\frac14+\frac{262471}{5120000}\right).
\]
The worst-case rational inequalities for the angular bounds, fixed-point radius and action margin were also checked with exact rational arithmetic. The asymptotic improvement in E13 has the indicated sign and order. In the ribbon integral the first-order integrand is \(\mu a_0d\operatorname{Re}(h)\), and in \(\mu^{-1}\beta_1\) it is \((\mu\rho/2)\operatorname{Re}(h^2e^{i\theta})\). Both integrate to zero since \(h\) is a constant multiple of \(e^{-i\theta}\).

The physical action is the normalized action times \(\kappa\epsilon^2>0\). The difference of any two sphere primitives is exact since \(H^1(S^3;\mathbb R)=0\), so the orbit has that sign for every primitive. Physical time on the orbit divided by its period gives an invariant probability whose mean primitive evaluation is the negative action divided by the positive period. This rules out a uniform positive finite-time average on this sphere. [Boundary action criterion][criterion]

[request]: ../research-progress/handoffs/REQUEST_E19_E20_FINITE_AND_DEGREE_20261129.md
[e13]: ../notes/E13_SHIFTED_RETURN_20261129.md
[criterion]: ../notes/ENCLOSING_BALL_AND_ACTION_20261129.md#two-spheres-with-different-jobs
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
