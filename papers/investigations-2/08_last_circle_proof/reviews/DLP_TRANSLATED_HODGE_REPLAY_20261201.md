# DLP-E08 · Independent replay of the translated-sphere Coulomb test

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E08 assignment requests Sol 6.2/ultra. Actual serving variant and effort are unavailable. Repository base `6945e9e9c890`. The [frozen request](../research-progress/handoffs/DLP_R05_TRANSLATED_HODGE_REQUEST_20261201.md) and [marked completion and dyadic input](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) have SHA-256 prefixes `e07a9936d810` and `e6edd1af3b87`. I reconstructed the calculation from those inputs and the primary inverse-curl formula without reading the E07 producer's derivation. The invariant-action signs are imported from the marked controls.

The unique round boundary Coulomb representative has strictly negative evaluation at the prescribed point on **each** matched sphere. The positive member retains its strictly positive least invariant mean. The calculation is on the fixed oriented smooth standard puncture and uses the actual outward Euclidean clock.

## Boundary Coulomb representative of the raw polynomial

Write \(H_{d,h}=\{|Z|^2+|W-d|^2=s^2\}\), \(s^2=2+h\), \(h\in\{0,(a+\delta)d^2\}\). The already selected dyadic \(d\) satisfies \(0<d<1/256\). The marked constants are \(\epsilon=2^{-60}\), \(\lambda=2^{80}\), \(\kappa=2^{-80}\), \(P=\kappa\epsilon^2\), \(a=1+4/(k^2-12)\), \(\delta=1/(100k)\) and \(k=\sqrt2\lambda\). In particular \(a+\delta<3/2\). In the scaled complex coordinates use the standard Euclidean tensor \(\sigma=dx\wedge dy+du\wedge dv\), \(Z=x+iy\) and \(W=u+iv\). Write the normalized form as
\[
 \Omega_G=\Omega_0+d(b\alpha_0),\qquad
 \Omega_0=q\sigma+\Re(iM\,dZ\wedge dW),\qquad
 q=|Z|^2-|W|^2-1,\quad M=\lambda W-\bar Z\bar W.
\]
Here \(b(Q)=\epsilon^{-1}\beta(Q/2)\), \(Q=|Z|^2+|W|^2\), and \(\alpha_0=\iota_E\sigma/2\) uses the scaled Euler field about the original center. The completed physical form is \(P\Omega_G\) in this chart. The polynomial \(\Omega_0\) is closed and Euclidean self-dual, hence co-closed. The whole sphere lies in the chart where \(\Omega_G\) has this form. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, §2, (2.2), (2.5)–(2.7)](https://doi.org/10.4310/MRL.2006.V13.N4.A6)

Let \(c=(0,d)\) be the translated center and \(Y=(Z,W)-c\). Centered radial homotopy gives the raw primitive
\[
 \gamma_0(c+Y)(\,\cdot\,)=\int_0^1 \ell\,\Omega_0(c+\ell Y)(Y,\,\cdot\,)\,d\ell .
\]
It differentiates to \(\Omega_0\). For each \(\ell\), the Euclidean dual of the integrand before multiplying by \(\ell\) is tangent to every centered sphere and has zero Euclidean divergence. In its divergence the derivative of \(Y\) gives the trace of a skew map. The derivatives of the coefficients give \(\ell\sum_j Y^j(d^*\Omega_0)_j=0\). The normal derivative contributes zero to divergence because the field is tangent to all centered spheres and the radial unit normal is constant along each radial ray. The trace of \(\gamma_0\) is therefore co-closed on \(H_{d,h}\) in its induced Euclidean metric. The prescribed transported unit round metric is the induced scaled Euclidean metric multiplied by \(s^{-2}\), so co-closure also holds in the prescribed metric. Any difference between two co-closed primitives of the same boundary form is a harmonic one-form, and \(H^1(S^3;\mathbb R)=0\). The Coulomb representative of \(P\Omega_G|_H\) is \(P(\gamma_0|_H+\gamma_b)\), where \(\gamma_b\) is the unique round co-closed primitive of \(d(b\alpha_0)|_H\).

## Fixed point and its physical field

At the prescribed point put \(W=-d/4\), \(Z=r=+\sqrt{s^2-25d^2/16}\), and \(t=W-d=-5d/4\). The point has \(Q=2+h-3d^2/2<2\) on both spheres, so the actual matching form vanishes locally there. The raw polynomial is self-dual at that point, so the normalized outward characteristic is \(X^\flat=\iota_{Y/s}\Omega_0\). The orientation follows by contracting the outward Euclidean volume: in general \(X^\flat=\iota_{Y/s}(*_4\Omega_G)\). The physical field pulled back to scaled coordinates is \(K=\kappa\sqrt\epsilon\,X\), using the physical two-form factor \(P\) and the physical boundary volume factor \(\epsilon^{3/2}\). It retains the step \(\tau=\pi\sqrt2/(\kappa\sqrt\epsilon)\) for the matched pair.

At this point \(q\) and \(M\) are real and equal
\[
 q=1+h-\frac{13d^2}{8},\qquad M=-\frac{(\lambda-r)d}{4}.
\]
The homotopy averages \(\bar q=\int_0^1\ell\,q(c+\ell Y)\,d\ell\) and \(\bar M=\int_0^1\ell\,M(c+\ell Y)\,d\ell\) are real. Since the ray has \(Z=\ell r\) and \(W=d+\ell t\), integration gives
\[
 \bar q=\frac{r^2-t^2}{4}-\frac{2dt}{3}-\frac{1+d^2}{2}
       =\frac h4-\frac{43d^2}{96},\qquad
 \bar M=d\left(\frac{\lambda}{12}-\frac r{48}\right).
\]
The imaginary-coordinate components of \(\iota_Y\Omega_0\) are \((qr+Mt,\,qt-Mr)\). For \(\gamma_0\) use the pair with \(q,M\) replaced by \(\bar q,\bar M\). Pairing with \(X\) cancels the mixed cross terms and gives
\[
 \gamma_0(X)=s\left(q\bar q-\frac{(\lambda-r)(4\lambda-r)}{192}d^2\right)
             <s d^2\left(1-\frac{\lambda^2}{64}\right).
\]
Here \(0<q<2\), \(|\bar q|<d^2/2\), \(r<2\) and \((\lambda-r)(4\lambda-r)>3\lambda^2\) for the fixed \(\lambda\). Thus the mixed coefficient has opposite signs at the endpoint and in the Coulomb average. Also \(|X|_{\mathrm{Eucl}}=\sqrt{q^2+M^2}<2+\lambda d/4<\lambda\) at the point.

## Error from the matching on the entire sphere

For a smooth closed two-form \(F\) on unit round \(S^3\), the metric dual of \(*F\) is divergence-free. In the DeTurck–Gluck parallel-transport formula, the Biot–Savart operator on this field gives the dual of the co-closed primitive. The formula has radial kernel \(\varphi(\theta)=-(\pi-\theta)\csc\theta/(4\pi^2)\), where \(\theta\) is round geodesic distance. Pointwise \(|P_{yx}V(x)\times\nabla_y\varphi|\le\|V\|_\infty|\varphi'|\) because the parallel transport \(P_{yx}\) is an isometry. The numerator of \(4\pi^2\sin^2\theta\,\varphi'(\theta)\) is \(\sin\theta+(\pi-\theta)\cos\theta\), which is nonnegative since it is zero at \(\pi\) and its derivative is \(-(\pi-\theta)\sin\theta\). Integrating the radial absolute value with the \(4\pi\sin^2\theta\) area factor gives \(4/\pi<2\). Therefore the primitive norm is bounded by \(2\|F\|_\infty\). [DeTurck and Gluck, Theorem 2(2) and §24](https://doi.org/10.1063/1.2827467)

Write \(\eta=Q/2-1\). Wherever matching is active on the sphere, \(0<\eta<2d\), since \(Q\le(s+d)^2\), \(s<3/2\) and \(h<3d^2/2\). Let
\[
 I=\int_0^1 \exp[-1/(v(1-v))]\,dv .
\]
On the middle half of that interval the integrand is at least \(e^{-16/3}\), giving \(I^{-1}\le2e^{16/3}<512\). For \(0<v\le\eta\), the integrand is at most \(e^{-1/v}\le v\). Consequently
\[
  0\le b(Q)\le\frac{\eta^2}{2\epsilon I}
      <\frac{2d^2}{\epsilon I},\qquad
 0\le b'(Q)\le\frac{\eta}{2\epsilon I}
      <\frac{d}{\epsilon I}.
\]
Both coefficients vanish on the rest of the sphere. In scaled Euclidean tangent norm, \(\|\sigma|_{TH}\|=1\), \(\|\alpha_0|_{TH}\|\le\sqrt Q/2<1\), and \(\|d_H Q\|\le2d\), since \(Q=s^2+2d\Re W-d^2\) on the sphere. Including the derivative term \(b'd_HQ\wedge\alpha_0|_{TH}\), the full normalized tangential matching variation therefore obeys
\[
 \big\|d(b\alpha_0)|_H\big\|_{\infty,\mathrm{Eucl}}
   <4I^{-1}\epsilon^{-1}d^2
   <2048\epsilon^{-1}d^2 .
\]
Under the sphere parametrization from unit \(S^3\), two-form norms acquire \(s^2\) and one-form norms acquire \(s\). It follows that \(\|\gamma_b\|_{\infty,\mathrm{Eucl}}<4096s\epsilon^{-1}d^2\). At the prescribed point \(|\gamma_b(X)|<s\lambda^2 d^2/256\), using \(\epsilon^{-1}/\lambda=2^{-20}\) and \(|X|<\lambda\).

## Strict sign and scope

With \(\beta_{\mathrm C}=P(\gamma_0|_H+\gamma_b)\), the physical evaluation satisfies the same strict bound on both spheres:
\[
 \beta_{\mathrm C}(K)
 < P\kappa\sqrt\epsilon\,s d^2\left(1-\frac{3\lambda^2}{256}\right)
 < -\frac{P\kappa\sqrt\epsilon\,s\lambda^2d^2}{128}.
\]
All bounds use the already selected \(d<1/256\). The matching correction is controlled globally even though the test point lies in the raw core. Since \(\beta_{\mathrm C}\) and the original trace differ by an exact form on \(S^3\), their invariant means agree. On the positive sphere the known strictly positive least mean and positive gauge survive. On the negative sphere the continued closed characteristic retains its negative action over its own physical period. The new exclusion is the pointwise positivity of the fixed round Coulomb choice on the positive matched sphere. [Positive gauge and negative period](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#signed-graph-genuine-adverse-passages-and-the-negative-control)
