# LCP-E13 · The characteristic return on the shifted Gerig sphere

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E13 request][request] specifies bounded GPT-6.2 Sol/ultra. The actual serving model and effort are unavailable. The frozen input cites `fe5ddadc2805` plus the first closing and register, and the checked-out first milestone is `7d7a0b949290`. The calculation uses the [B10 parameters][register], the [closing geometry][closing], the [E01 marking][marking] and the [E10 orientation convention][symmetric]. Gerig's original Example 1.7 and Taubes's core matching were read for this calculation.

**Result.** On the specified smooth shifted ball, every genuine matching with \(R_G/\sqrt\epsilon\ge 100\) has a simple positively oriented closed characteristic with action less than \(-\kappa\epsilon^2\pi/4\). Here \(\kappa=T^{-1}>0\) is the matching factor. This orbit obstructs the uniform positive finite-time average. The numerical threshold is sufficient for the orbit calculation within the matching regime.

## Exact scaled field

Use complex-oriented Euclidean coordinates \((z,w)\), and let \(D_\epsilon(Z,W)=(\sqrt\epsilon Z,\sqrt\epsilon W)\). Write
\[
 d=1/8,\qquad s=5/4,\qquad \lambda=R_G/\sqrt\epsilon,\qquad
 \mu=1/\lambda,\qquad H=\{|Z|^2+|W-d|^2=s^2\}.
\]
The zero circle \(W=0, |Z|=1\) is strictly inside this ball since \(1+d^2<s^2\); the entire ball is inside the unchanged core since \(s+d=11/8<\sqrt2\). The completed form \(\Omega_\epsilon\) therefore has pullback \(D_\epsilon^*\Omega_\epsilon=\kappa\epsilon^2\omega_\lambda\) on a neighborhood of \(H\), where, for \(\sigma=dA_Z+dA_W\),
\[
 \omega_\lambda=\omega_0+\lambda\omega_1,
 \qquad \omega_0=a\sigma+\operatorname{Re}(-i\bar Z\bar W\,dZ\wedge dW),
 \qquad \omega_1=\operatorname{Re}(iW\,dZ\wedge dW),
 \qquad a=|Z|^2-|W|^2-1.
\]
The notation \(\omega_0\) here denotes the scaled polynomial's \(\lambda\)-independent part. Its terms of coefficient degrees zero and two are closed separately, as is the degree-one \(\omega_1\). The ambient forms in this calculation are Euclidean self-dual. Taubes chooses \(0<\epsilon\ll10^{-10}\), \(R_G\sqrt\epsilon\gg1\) and a sufficiently large \(T\) in the actual matching. A large \(\lambda\) can be taken in this regime. [Gerig, Example 1.7, arXiv v3, p. 3][gerig] · [Taubes, §2, (2.2), (2.5) and (2.16)][taubes]

Let \(n=(Z,W-d)/s\) be the scaled Euclidean unit outward normal and \(\nu=\iota_n(dA_Z\wedge dA_W)|_{TH}\). If \(X_\lambda\) satisfies \(\iota_{X_\lambda}\nu=\omega_\lambda|_{TH}\), then \(X_\lambda=(\iota_n\omega_\lambda)^\sharp\). This follows by decomposing a self-dual form into its normal contraction and the three-dimensional Hodge dual of that contraction in the outward boundary orientation. Define the fast field \(Y_\mu=\mu X_\lambda\). For the outward Euclidean surface volume on the physical sphere, \(D_\epsilon^*\nu_{\rm phys}=\epsilon^{3/2}\nu\). Thus the physical field pulled back to \(H\) is exactly \(\kappa\sqrt\epsilon X_\lambda=\kappa R_GY_\mu\).

In the chart \(Z=r(W)e^{i\theta}\), \(W=u+iv\), put
\[
 \rho^2=s^2-d^2=99/64,\qquad a_0=\rho^2-1=35/64,
 \qquad r^2=\rho^2+2du-|W|^2,\qquad a=a_0+2du-2|W|^2.
\]
For fast time the exact equations are
\[
 \begin{split}
 \dot\theta=f(\theta,W,\mu)
 &=\frac{\mu}{s}(a_0+3du-3|W|^2)
   +\frac{\operatorname{Re}[e^{i\theta}(W^2-dW)]}{sr},\\
 \dot W=g(\theta,W,\mu)
 &=\frac{-ir e^{-i\theta}\bar W+i\mu[(r^2+a)W-ad]}{s}.
 \end{split}
\]
For example, setting \(m=W-\mu\bar Z\bar W\), the fast mixed form has real coefficients \(-\operatorname{Im}m\) on \(dx\wedge du\), \(-\operatorname{Re}m\) on \(dx\wedge dv\) and \(dy\wedge du\), and \(+\operatorname{Im}m\) on \(dy\wedge dv\), with \(Z=x+iy\). Contracting with \(n\) gives \(\dot W=(-i\overline{Zm}+i\mu a(W-d))/s\) and \(r^2\dot\theta=(\mu a r^2+\operatorname{Re}[(W-d)Zm])/s\), which give the equations above.

## Saddle circle, angular drift and finite-parameter orbit

At \(\mu=0\), \(\{W=0,\ |Z|=\rho\}\) is a compact circle of equilibria. The tangent has eigenvalue zero. On the normal quotient with real coordinates \((u,v)\) the linearization is
\[
 M_\theta=\frac\rho s
 \begin{pmatrix}-\sin\theta&-\cos\theta\\-\cos\theta&\sin\theta\end{pmatrix},
\]
with uniform eigenvalues \(\pm\rho/s\). The angular equation has the linear term \(\ell_\theta(W)=-d\operatorname{Re}(e^{i\theta}W)/(s\rho)\). The order-\(\mu\) normal forcing at \(W=0\) is \(-i\mu a_0d/s\). Solving for its cancellation by \(M_\theta W\) gives
\[
 h(\theta)=-\frac{a_0d}{\rho}e^{-i\theta},\qquad
 \frac{a_0}{s}+\ell_\theta(h)=\frac{a_0}{s}+\frac{a_0d^2}{s\rho^2}
 =c_*:=\frac{a_0s}{\rho^2}=\frac{175}{396}>0.
\]
The second contribution to \(c_*\) is from the normal tilt of the sphere.

To construct an actual orbit, use the Euclidean vector norm on \(\mathbb C\). In \(|W|\le1/10\) one has \(1\le r\le3/2\), \(|r-\rho|\le |W|/4\), \(|a-a_0|\le|W|/2\) and \(|r^2+a|\le4\). Subtracting the displayed leading terms from the exact equations gives
\[
 \begin{split}
 E_f&=f-\mu a_0/s-\ell_\theta(W),&
 |E_f|&\le 2|W|^2+\mu|W|,\\
 E_g&=g-M_\theta W+i\mu a_0d/s,&
 |E_g|&\le |W|^2+5\mu|W|.
 \end{split}
\]
Here the \(dW/r\) term in \(E_f\) is estimated by \(d|W||1/r-1/\rho|/s\), and the linear mixed term in \(E_g\) by \(|r-\rho||W|/s\).

Let \(D=\operatorname{diag}(1,-1)\) and \(P(\theta)\) be the real rotation by \(3\pi/4-\theta/2\), so \(M_\theta=(\rho/s)PDP^\top\) and \(P(\theta+2\pi)=-P(\theta)\). Seek the graph \(W=\mu(h+Pb)\), with \(b\) continuous and antiperiodic over \(2\pi\), in the closed sup-norm ball \(\|b\|_\infty\le1/10\). For \(0<\mu\le1/100\) this implies \(|W|\le\mu/5\). On the entire ball,
\[
 \left|f/\mu-c_*\right|\le \frac{1}{80} + \frac{7}{25}\mu < \frac1{20},
 \qquad f/\mu >1/3,
 \qquad \left|\frac{c_*\mu}{f}-1\right|\le\frac3{20}.
\]
Thus it is valid to use \(\theta\) as increasing time. With \(L=\rho/(sc_*\mu)\), the angular invariance equation becomes
\[
 b'-LD b=F(b):= L\left(\frac{c_*\mu}{f}-1\right)Db
       +\frac{P^\top E_g}{\mu f}-P^\top h'-P^\top P'b.
\]
All evaluations on the right use the graph of \(b\). This expression is antiperiodic. The sum of the last three terms has norm at most 4, since \(|E_g|\le(26/25)\mu^2\), \(|h'|\le1/10\) and \(\|P'\|=1/2\).

The operator \(\partial_\theta-LD\) has a bounded inverse \(I_L\) on antiperiodic functions. Its first component is minus the integral of the forcing against \(e^{-L(t-\theta)}\) from \(\theta\) to \(\infty\), and its second component integrates against \(e^{-L(\theta-t)}\) from \(-\infty\) to \(\theta\). The kernels preserve antiperiodicity and give \(\|I_L\|\le2/L\). For each fixed \(\mu>0\) this inverse maps bounded continuous sets to bounded \(C^1\) sets and is compact in the sup norm on a period interval. By \(L^{-1}=sc_*\mu/\rho\le5\mu/8\),
\[
 \|I_L F(b)\|_\infty\le \frac3{10}\|b\|_\infty+5\mu\le\frac{8}{100}<\frac1{10}.
\]
Schauder's fixed-point theorem gives a graph on the entire circle. It is smooth by the ODE, and its fixed-point estimate gives \(\|b\|_\infty\le50\mu/7<8\mu\). Since \(g=\mu M_\theta Pb+E_g\) on the graph and \(f>\mu/3\), one has \(|W'|=|g/f|\le30\mu\), where the prime denotes the \(\theta\) derivative. In particular \(W=\mu h+O(\mu^2)\) uniformly, and \(f=\mu c_*+O(\mu^2)>0\) on the graph. The angular graph is embedded and returns exactly once as \(\theta\) increases by \(2\pi\). Its physical characteristic period is
\[
 \mathcal T_{\rm phys}=\frac1{\kappa R_G}\int_0^{2\pi}\frac{d\theta}{f}
 =\frac1{\kappa\sqrt\epsilon}\left(\frac{2\pi}{c_*}+O(\mu)\right).
\]

## Signed action, including the matching-parameter term

Write \(\beta_0\) for the radial primitive of \(\omega_0\). For the degree-one mixed term, use
\[
 \beta_1=\operatorname{Re}(-iW^2dZ/2),\qquad d\beta_1=\omega_1.
\]
With \(E\) the ambient Euler field the radial primitive \(\frac13\iota_E\omega_1\) differs from \(\beta_1\) by \(d\operatorname{Re}(iZW^2/6)\). In this gauge the \(\mu^{-1}\) coefficient multiplies a primitive vanishing quadratically at the planar circle. Any primitive on the physical sphere has the same periods as the restriction of \(\kappa\epsilon^2(\beta_0+\mu^{-1}\beta_1)\) pulled back by \(D_\epsilon\), since \(H^1(S^3;\mathbb R)=0\).

With \(\Gamma_0:\theta\mapsto(\rho e^{i\theta},0)\) positively oriented in angle, planar Stokes gives
\[
 \oint_{\Gamma_0}\beta_0=\pi\rho^2(\rho^2/2-1)=-\frac{2871\pi}{8192}.
\]
Let \(\Gamma_\mu\) be the actual graph. The ribbon \(\Phi(t,\theta)=(r(tW(\theta))e^{i\theta},tW(\theta))\) has boundary \(\Gamma_\mu-\Gamma_0\) with the computed characteristic orientation. On it, \(\|Dr\|\le (d+|W|)/r\le1/4\), \(|\partial_t\Phi|\le2\mu/5\) and \(|\partial_\theta\Phi|\le3\), using \(|W'|\le30\mu\). The Euclidean comass of \(\omega_0\) is bounded by \(|a|+r|W|<2\). These give
\[
 \left|\oint_{\Gamma_\mu}\beta_0-\oint_{\Gamma_0}\beta_0\right|
 \le\frac{24\pi}{5}\mu,
 \qquad
 \left|\mu^{-1}\oint_{\Gamma_\mu}\beta_1\right|
 \le\frac{3\pi}{25}\mu.
\]
The latter estimate uses \(|W|\le\mu/5\) and \(|dZ/d\theta|\le3\). Thus the normalized action is at most \(-2871\pi/8192+(123\pi/25)\mu<-\pi/4\) for \(\mu\le1/100\).

The first-order corrections in these two integrals also cancel separately. In the ribbon integrand for \(\omega_0\), the linear term is \(\mu a_0d\operatorname{Re}(h)\), since \(\omega_0(\rho e^{i\theta},0)=a_0\sigma\), \(\partial_t Z=(d/\rho)e^{i\theta}\operatorname{Re}(W)+O(\mu^2)\), and \(\partial_\theta\Phi=(i\rho e^{i\theta},0)+O(\mu)\). In \(\mu^{-1}\beta_1\) the order-\(\mu\) integral is \((\mu\rho/2)\int_0^{2\pi}\operatorname{Re}(h^2e^{i\theta})\,d\theta\). Both first harmonics have zero integral. In physical units,
\[
 \mathcal A(\Gamma_\mu)=\kappa\epsilon^2\left[-\frac{2871\pi}{8192}+O(\mu^2)\right].
\]

Physical time on the orbit, normalized by \(\mathcal T_{\rm phys}\), gives an invariant probability with mean \(\mathcal A/\mathcal T_{\rm phys}<0\) for the primitive evaluated on the characteristic. For every proposed finite averaging time the integral of that time-average function against this probability is the same negative mean. The strict uniform positive bound required for an outward Liouville primitive therefore fails on this shifted sphere. The calculation concerns the unchanged Gerig core at the stated parameters and markings. [Boundary action criterion][criterion]

[request]: ../research-progress/handoffs/REQUEST_E13_E14_SHIFTED_CHARACTERISTIC_20261129.md
[register]: ../research-progress/REGISTER.md#second-session--b10-predictions-frozen-before-executing-controls
[closing]: ../continuation-notes/CLOSING_20261129.md
[marking]: E01_MARKED_SCALE_20261129.md
[symmetric]: E10_GERIG_BALLS_20261129.md
[criterion]: ENCLOSING_BALL_AND_ACTION_20261129.md#two-spheres-with-different-jobs
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
