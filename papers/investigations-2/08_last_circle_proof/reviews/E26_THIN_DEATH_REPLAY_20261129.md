# LCP-E26 · Independent replay of death in an arbitrarily small enlargement of the birth core

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen task specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Checkout `7d7a0b949290`, request SHA-256 prefix `26bbbddd5e00`. The calculation was reconstructed from the frozen construction and the primary birth form independently of E25. [Frozen request][request] · [Taubes, §2, (2.2), (2.5), (2.6)][taubes] · [Gerig, arXiv v3, Example 1.7][gerig]

**Verdict.** Given the exact marked closed birth core in the stated extending chart, the proposed smooth exact deformation gives one twisted-circle death and a positive endpoint inside any specified open cap-free neighborhood of that core. The least model singular value on the shrinking annulus is of order \(a\) for fixed physical parameters, and the error of the fixed original exterior is bounded by an explicit multiple of \(a^2\) using its measured second radial derivatives. The whole zero trace stays in the region where the ramp coefficient is spatially constant.

## The model and its square

Work in the fixed orientation-preserving physical chart. Write \(q=|z|^2+|w|^2\), \(\omega_{\rm st}=d\alpha\) for the Euclidean standard form and its radial primitive, and \(V\) for the complex-oriented Euclidean volume. In the closed core \(q\le2\epsilon\), the given smooth closed form is \(\Omega=\kappa\mu_G\), with
\[
 \mu_G=(|z|^2-|w|^2-\epsilon)\omega_{\rm st}-\Im(M\,dz\wedge dw),\qquad
 M=R_Gw-\bar z\bar w.
\]
Retain \(\kappa>0\), \(\epsilon>0\) and \(R_G/\sqrt\epsilon\ge100\). For \(0<a<\epsilon/16\), set \(k=\epsilon+a\) and \(\eta=a/8\). Let \(\varphi_\eta\) be an even nonnegative smooth unit-mass kernel supported in \([-\eta,\eta]\) in the scalar coordinate \(x\). Define \(h(q)=(x_+*\varphi_\eta)(k-q/2)\). The kernel has zero first moment, so \(h\ge k-q/2\), with \(h=k-q/2\) for \(q\le2(k-\eta)\). The monotonicity and Lipschitz bound of \(x_+\) give \(-1/2\le h'\le0\). The smoothed function vanishes for \(q\ge Q=2(k+\eta)=2\epsilon+9a/4\). In particular \(0\le h\le k\) for physical \(q\ge0\).

For \(0\le s\le k+2\eta\), let \(u_s(q)=m_s(h(q))\), and put
\[
 g(s)=\int_0^s\zeta(v/\eta)\,dv,\qquad
 \partial_hm_s(h)=\zeta((s-h)/\eta).
\]
For \(s\le h\), integrating the ramp gives \(u_s=g(s)\) and \(\partial_q u_s=0\). For \(s\ge h+\eta\), one has \(u_s=h\). At intermediate values the derivative \(u_s'=\zeta((s-h)/\eta)h'\) is between \(-1/2\) and zero. More generally, whenever \(s>h\), the integral includes full weight for \(0\le v\le\min(h,(s-\eta)_+)\), so \(u_s\ge h-\eta\). The ramp is smooth at both transitions because \(\zeta\) is smooth and constant on the adjacent half-lines.

Let \(\widehat\Omega_s=\mu_G+d(u_s\alpha)\) denote the normalized model on \(q\le Q\). Set \(j=|w|^2\), \(B=q-\epsilon+u_s\), and \(D=B+qu_s'\). In a unitary frame starting with the complex radial line, \(dq\wedge\alpha\) is \(q\) times the positive area form on that line. The real \((1,1)\) part has eigenvalues \(D-2j,B-2j\), and the remaining real \((2,0)+(0,2)\) part has square \(2|M|^2V\) and vanishing wedge pairing with the first part. Thus
\[
 \frac{\widehat\Omega_s^2}{2V}
 =(B-2j)(D-2j)+|M|^2
 =BD-2j(B+D)+4j^2+|M|^2.\tag{1}
\]
This calculation also holds at the origin by continuity. The constants can all be bounded in physical units. Since \(q\le Q<(137/64)\epsilon\), \(B\le q+a\le(141/64)\epsilon\), \(D\le B\), and \(|M|\ge(R_G-|z|)|w|\ge98\sqrt\epsilon|w|\), (1) gives
\[
 \frac{\widehat\Omega_s^2}{2V}\ge BD+9595\epsilon j.\tag{2}
\]
Where \(s>h(q)\), we have
\[
 D\ge q/2-\epsilon+h-\eta\ge a-\eta=7a/8,\qquad B\ge D.
\]
On the annulus \(2\epsilon\le q\le Q\), \(B\ge\epsilon\) throughout. If \(s\le h(q)\) there, \(D=B\ge\epsilon\). Consequently (2) gives the uniform normalized lower bound \(7\epsilon a/8\) for the square coefficient on the whole annulus, including nonzero \(w\) and both ramp transitions.

## Singular value and the actual exterior

Use the Euclidean operator norm of the skew map associated to a two-form on the chart. The norm of the model on \(q\le Q\) is bounded by
\[
 |B-2j|+q|u_s'|+|M|\le L,\qquad L=12\epsilon+2R_G\sqrt\epsilon.
\]
For instance, \(|B-2j|\le q+\epsilon+k<6\epsilon\), \(q|u_s'|\le q/2<3\epsilon/2\), and \(|M|\le 2\sqrt\epsilon(R_G+2\sqrt\epsilon)\). In four dimensions the absolute Pfaffian is the product of the two singular values counted once each. Equations (1) and (2) therefore give \(\sigma_{\min}(\widehat\Omega_s)\ge7\epsilon a/(8L)\) on the entire annulus. To check its order, at terminal \(s=k+2\eta\) the whole ramp is saturated and \(u_s=h\). On \(q=2\epsilon,w=0\), we have \(h=a\), \(h'=-1/2\), and \(M=0\). The two model singular values there are exactly \(\epsilon+a\) and \(a\). Thus the infimum on the annulus over the full time interval lies between \(7\epsilon a/(8L)\) and \(a\), or between \(\kappa\) times these values in the physical form.

Fix any open cap-free neighborhood of the closed core. Compactness and the extending chart give \(\Delta>0\) so that the closed radial collar \(2\epsilon\le q\le2\epsilon+\Delta\) is still inside that neighborhood and chart. Let \(E=\kappa^{-1}\Omega-\mu_G\) in the chart, and evaluate all coefficient matrices in the fixed Cartesian frame along rays \((z,w)=\sqrt q\,\xi\), \(\xi\in S^3\). Define a measured constant on this fixed original collar by
\[
 M_2=\sup_{\xi\in S^3,\ 2\epsilon\le q\le2\epsilon+\Delta}
 \left\|\partial_q^2E(\sqrt q\,\xi)\right\|_{\rm op},
\]
where the derivative is with respect to the ray parameter \(q\) in those coefficients. Smooth identity on the closed core gives \(E=\partial_qE=0\) at its rim. Taylor's integral formula bounds \(\|E(\sqrt q\,\xi)\|_{\rm op}\le M_2(q-2\epsilon)^2/2\), hence by \(81M_2a^2/32\) on the active annulus. It suffices to choose
\[
 0<a<\min\left(\frac\epsilon{16},\frac{4\Delta}{9},\frac{14\epsilon}{81L M_2}\right),
\]
omitting the last bound when \(M_2=0\). The exterior error then lies below half the model least singular value. For every \(s\) the segment from \(\widehat\Omega_s\) to \(\widehat\Omega_s+E\) is pointwise nondegenerate and preserves the positive square sign. This is the actual normalized deformed form there. Arbitrarily large but finite radial derivatives on the fixed original collar merely reduce the admissible \(a\). The comparison neither requires a special exterior model nor treats the exterior error as uniform across different original forms.

## Exact zero trace, jets and support

On the closed core the actual deformed form is \(\kappa\widehat\Omega_s\). Where \(s>h(q)\), (2) and the strict bounds on \(B,D\) give positive square. Where \(s\le h(q)\), the form is Euclidean self-dual and its square vanishes only when \(w=0\) and \(q_*=\epsilon-g(s)\ge0\), since \(R_G>|z|\) and (1) then has \(D=B\). Conversely, every such candidate belongs strictly to the spatially constant side of the ramp. Indeed \(g(s)\ge s-\eta\) and
\[
 h(q_*)-s \ge k-\frac{\epsilon-g(s)}2-s
 \ge a-\eta+\frac{\epsilon-g(s)}2\ge7a/8.
\]
This rules out both an extra circle and a loss of regularity at either smooth ramp seam. For \(s\ge\eta\), \(g(s)=s-\ell_\zeta\) with \(\ell_\zeta=\int_0^\eta(1-\zeta(v/\eta))\,dv\in(0,\eta)\). With \(g(0)=0\) and \(g'(s)>0\) for \(s>0\), the death time is uniquely \(s_*=\epsilon+\ell_\zeta<k\), and \(g'(s_*)=1\). For \(s<s_*\) the sole zero is the circle \(w=0,\ |z|^2=\epsilon-g(s)\).

In an open neighborhood of the zero trace the form is exactly the physical birth polynomial with parameter \(\epsilon-g(s)\) and the same positive factor \(\kappa\). At a circle of radius \(\rho>0\) the radial derivative yields \(2\rho\omega_{\rm st}\), and the mixed derivative in the \(w\) directions is invertible. Thus the spatial derivative has rank three with positive Euclidean self-dual image. At \(z=\rho e^{i\theta}\), contraction with the clockwise tangent followed by Euclidean raising gives, after division by \(\kappa\), a radial eigenvalue \(2\rho\) and the real \(w\)-block \(\dot w\mapsto R_Ge^{-i\theta}\overline{\dot w}-\rho\dot w\). Its negative line \(ie^{-i\theta/2}\mathbb R\) has sign monodromy, so the surviving circle is twisted. At the event the spatial rank falls to two, while the time derivative \(\kappa\omega_{\rm st}\) supplies the third direction. Near the event the time graph is exactly \(w=0,s=s_*-|z|^2\), a nondegenerate maximum. At every later time the whole form is positive. [Primary birth model][taubes] · [Orientation and twist convention][scale]

The global deformation is \(\Omega_s=\Omega+\kappa d(u_s(q)\alpha)\) with the one-form extended by zero. It is smooth and closed, starts at the exact same \(\Omega\), and ends at \(\Omega+\kappa d(h(q)\alpha)\). Smoothness across the outer sphere \(q=Q\) follows from the flat zero plateau of \(h\) and \(m_s(0)=0\). Forms, coordinate marks, and any numerical end or cap data outside that support retain their original values. Exact agreement on the full closed core supplies the model for the interior and the matching jets at the outer rim for the stability estimate. A first jet along a specified disk or its boundary alone does not supply this hypothesis. This gives a conditional local removal theorem wherever an extending chart carries the full closed birth core.

[request]: ../research-progress/handoffs/REQUEST_E25_E26_THIN_DEATH_20261129.md
[scale]: ../notes/E01_MARKED_SCALE_20261129.md
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=2
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
