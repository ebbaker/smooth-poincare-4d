# LCP-E31 · Independent replay of the translated critical return

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies a bounded non-author GPT-6.2 Sol/ultra replay. Actual serving model and effort are unavailable. Inputs are checkout `7d7a0b949290`, the uncommitted [E13][shifted], [E28][critical], [E29][outward] and [round 17][register], and the [original marking][marking]. The return and action were reconstructed independently of E30. The raw polynomial is from Gerig's Example 1.7. The matching is the cutoff derivative prescribed by Taubes in (2.6)–(2.7). [Gerig, arXiv v3, p. 3][gerig] · [Taubes, §2, (2.6)–(2.7)][taubes]

**Verdict.** Fix the complete marked matching and one finite \(\lambda\ge100\). The planar critical orbit has two negative reciprocal real multipliers, one of modulus greater than one. It continues to a unique simple characteristic in a local return neighborhood for each sufficiently small real translation \(d\) and squared-radius increment \(h\). For \(d\ne0\) small, its action on the sphere with \(h=0\) is strictly negative. A unique smooth even radius tuning near \((0,0)\) makes this orbit's action zero. The tuned orbit meets the flat matching seam twice, transversely. These are local return and orbit-action results on the fixed marked Gerig input.

## Actual normalized characteristic and physical time

Set \((z,w)=\sqrt\epsilon(Z,W)\), \(W=u+iv\), \(s=\sqrt{2+h}\), and parametrize the section tube by \(Z=r e^{i\theta}\), \(r^2=s^2-|W-d|^2\). Write
\[
 Q=|Z|^2+|W|^2=s^2+2du-d^2,\quad
 \sigma=dA_Z+dA_W,\quad a=r^2-|W|^2-1,\quad M=\lambda W-\bar Z\bar W.
\]
On a neighborhood of the base sphere the physical pullback is \(\kappa\epsilon^2\widehat\omega\), where \(\kappa=T^{-1}>0\) and
\[
 \widehat\omega=\omega_\lambda+\mathrm d(b\alpha_{\rm st}),\qquad
 \omega_\lambda=a\sigma+\operatorname{Re}(iM\,dZ\wedge dW),\qquad
 b(Q)=\epsilon^{-1}\beta(Q/2),\quad \alpha_{\rm st}=\tfrac12\iota_E\sigma.
\]
Here \(E\) is the original Euler field. With the complex Euclidean bulk orientation and outward unit normal \((Z,W-d)/s\), the normalized surface volume in this chart is \(s\,d\theta\wedge du\wedge dv\). Indeed, restricting the normal contraction of \(r\,dr\wedge d\theta\wedge du\wedge dv\) gives the factor \(r(r-(u-d)r_u-vr_v)/s=s\). Define \(K\) by contraction into this volume equaling the tangential restriction of \(\widehat\omega\). The polynomial part and \(b\sigma\) are self-dual pointwise, so their contributions are their normal contractions raised by the Euclidean metric. For the remaining term, pull back
\[
 \mathrm d b\wedge\alpha_{\rm st}
 =d\,b_Q\bigl(r^2 du\wedge d\theta+u\,du\wedge dv\bigr)
\]
to the tube, with \(d\) in the right side the real translation and \(b_Q=\beta'(Q/2)/(2\epsilon)\). This yields the exact equations in normalized Euclidean time
\[
 \begin{split}
 K\theta&=\frac{1}{s}\left(a+b+\frac{\operatorname{Re}((W-d)ZM)}{r^2}+d b_Q u\right),\\
 KW&=\frac{1}{s}\left(-i\overline{ZM}+i(a+b)(W-d)-i d b_Q r^2\right).
 \end{split} \tag{1}
\]
In the raw term, \(-i\overline{ZM}\) is the mixed normal contraction on the \(W\)-plane, including \(+i r^2W\) from \(-\bar Z\bar W\). The shell term containing \(b_Q\) therefore contributes to the full characteristic on the nonconcentric spheres. It disappears from the tangential two-form at \(d=0\).

The fixed physical Euclidean field pulls back to \(\kappa\sqrt\epsilon K\) by the volume factor \(\epsilon^{3/2}\). Along a positive one-turn graph its physical period is
\[
 \mathcal T(d,h)=\frac{1}{\kappa\sqrt\epsilon}\int_0^{2\pi}(K\theta)^{-1}\,d\theta.
\]
At \(d=0\) the graph is \(W=0\), \(K\theta=[s^2-1+b(s^2)]/s\), and \(\mathcal T(0,0)=2\pi\sqrt2/(\kappa\sqrt\epsilon)\). Physical action equals normalized action times \(\kappa\epsilon^2\). The invariant probability is the physical-time orbit measure divided by \(\mathcal T\), so its mean for a primitive evaluation is the physical action divided by \(\mathcal T\).

For the actual comparison one can choose a smooth compactly supported bump \(\chi\) equal to one near the base sphere and supported in a cap-free neighborhood disjoint from the core zero. The map \(x\mapsto x+\chi(x)[d e_u+(s/\sqrt2-1)x]\) in the scaled chart is a diffeomorphism for sufficiently small parameters by the global Lipschitz bound on its displacement. It is the required affine map near the sphere and identifies the bounded sides. Thus the spheres are boundaries of actual parametrized enclosing balls in the fixed chart. Equations (1) evaluate the original ambient form at the moved points.

## Return, normal frequencies and wiggling graph

At the critical orbit \(K\theta=1/\sqrt2>0\). On a sufficiently small fixed chart tube the denominator in \(W'=KW/K\theta\) is positive, where prime denotes \(d/d\theta\). For the finite interval \([0,2\pi]\), smooth flow dependence near the base solution gives a smooth return map for sufficiently small initial section data and parameters. This argument uses the actual smooth cutoff on the whole tube. The shell coefficient and all of its derivatives vanish at \(Q=2\), since it is identically zero for \(Q\le2\). The Taylor terms linear in \(W,d\) at \(h=0\) consequently give
\[
 W'=i(3W-Le^{-i\theta}\bar W-d),\qquad L=\sqrt2\lambda.
\]
The factor \(3=1+2\) comes from the pure normal term and the quadratic mixed coefficient. In the rotating frame \(W=e^{-i\theta/2}U\), the homogeneous equation is \(U'=i(\tfrac72 U-L\bar U)\). With real and imaginary parts as coordinates its matrix is
\[
 B=\begin{pmatrix}0&-(L+7/2)\\ 7/2-L&0\end{pmatrix},\qquad
 \gamma=\sqrt{L^2-49/4}>0.
\]
The true section derivative at one turn is \(-e^{2\pi B}\), since the frame changes sign. Its multipliers are \(-e^{2\pi\gamma}\) and \(-e^{-2\pi\gamma}\). In physical time the rotating-frame growth rates are \(\pm\kappa\sqrt\epsilon\,\gamma/\sqrt2\). The continued multipliers remain negative and hyperbolic on a sufficiently small neighborhood by continuity. They are reciprocal because the local return preserves the restriction of the closed boundary two-form to the transverse section. Preservation follows from the Lie derivative identity along \(K\), with variable return time adding only a vector in the kernel.

Neither multiplier equals one. The return's fixed-point equation therefore has a unique smooth solution near the base section point by the implicit function theorem. Its orbit is a smooth one-turn graph, hence embedded and simple since \(\theta\) is strictly increasing. The derivative \(V=\partial_d W_{d,0}|_0\) is the unique periodic solution of \(V'=i(3V-Le^{-i\theta}\bar V-1)\). The constant and first negative angular modes give
\[
 V=p+q e^{-i\theta},\qquad
 3p-Lq=1,\quad 4q-Lp=0,\quad
 p=-\frac4{L^2-12},\qquad q=-\frac L{L^2-12}.
\]
Reflection \((Z,W)\mapsto(Z,-W)\) preserves the local matched form and outward Euclidean orientation, and takes the sphere at \((d,h)\) to that at \((-d,h)\). Uniqueness gives \(W_{-d,h}=-W_{d,h}\). Since the entire centered family has \(W_{0,h}=0\), for any fixed finite \(k\) there is a compact neighborhood of the continuation on which
\[
 W_{d,h}=d V+O_{C^k}(|dh|+|d|^3).
\]
The period is even in \(d\), so \(\mathcal T(d,h)=\mathcal T(0,0)+O(|h|+d^2)\) in physical units.

## Action Hessian and tuning

For the normalized orbit \(C_{d,h}(\theta)=(r e^{i\theta},W_{d,h}(\theta))\), let \(A(d,h)=\oint_{C_{d,h}}\widehat\alpha\), with \(d\widehat\alpha=\widehat\omega\). A primitive exists on the coordinate collar by the raw Euler homotopy primitive plus \(b\alpha_{\rm st}\). On each sphere the action is the same for every primitive since its first real cohomology vanishes. For \(\eta=d,h\), closed-curve variation gives
\[
 A_\eta=\int_0^{2\pi}\widehat\omega(\partial_\eta C_{d,h},\partial_\theta C_{d,h})\,d\theta.
\]
The displacement of \(W_{d,h}\) at fixed parameters is tangent to the sphere, and the other slot is characteristic, so this contribution vanishes exactly. At fixed \(W\) the remaining displacement is radial in the \(Z\)-plane, with \(r_d=(u-d)/r\), \(r_h=1/(2r)\). Consequently, with \(G=\widehat\omega(\partial_r,\partial_\theta C_{d,h})/r\) evaluated on the orbit,
\[
 A_d=\int_0^{2\pi}(u-d)G\,d\theta,\qquad A_h=\tfrac12\int_0^{2\pi}G\,d\theta. \tag{2}
\]
At the base, \(G=1\) and \(u=0\). The radial derivative is \(\pi\) and
\[
 A_{dd}(0,0)=\int_0^{2\pi}(\operatorname{Re}V-1)\,d\theta
 =2\pi(p-1).
\]
One direct check is to retain the moving \(W\) terms in the variation. Their first-order contribution to the integrand for \(A_d\), after dividing by \(d\), gives the full expression
\[
 -|V-1|^2+\operatorname{Im}(\bar V V')
    +L\operatorname{Re}(e^{i\theta}V^2)-2|V|^2
 =-1+\operatorname{Re}V.
\]
The equality uses the angular equation for \(V\). It checks the mixed and normal-area signs of (2) without suppressing their effects on the graph. An independent radial check is \(A(0,h)=\pi(2+h)[h/2+b(2+h)]\), from integrating the planar disk or the radial primitive. The shell factor is flat at zero.

Reflection makes \(A\) even in \(d\). With \(c=1-p=1+4/(2\lambda^2-12)\), Taylor's theorem for the smooth actual family gives
\[
 A(d,h)=\pi h-\pi c d^2+O(h^2+|h|d^2+d^4).
\]
For example, on a closed rectangle contained in the continuation domain the three separate error coefficients may be taken as \(\tfrac12\sup|A_{hh}|\), \(\tfrac12\sup|A_{ddh}|\), and \(\tfrac1{24}\sup|A_{dddd}|\). They are finite suprema for the fixed input and are unevaluated here. The leading coefficients above are exact. After shrinking this rectangle \(A_h\ge\pi/2\) by continuity or by (2). The scalar implicit function theorem gives a unique smooth zero \(h(d)\) near the base, even in \(d\), with
\[
 h(d)=c d^2+O(d^4),\qquad
 \operatorname{sgn}A(d,h)=\operatorname{sgn}(h-h(d))
\]
throughout a smaller rectangle containing the whole local tuning graph. At \(h=0\) its action is \(-\kappa\epsilon^2\pi c d^2+O(\kappa\epsilon^2 d^4)\). The physical-time invariant mean at that radius is
\[
 -\frac{\kappa^2\epsilon^{5/2}c}{2\sqrt2}\,d^2+O(\kappa^2\epsilon^{5/2}d^4).
\]
It is strictly negative for all sufficiently small nonzero \(d\), and excludes a nonnegative characteristic primitive or a uniform positive finite-time average there. This uses a measure on the continued orbit with its positive orientation and exact gauge invariance of its action.

## Seam and scope

All the small levels with nonzero \(d\) and \(h=O(d^2)\) meet both sides of the geometrical seam \(Q=2\), since their extrema are \((s\pm|d|)^2\). Seam crossings along the continued orbit depend on the radius.

- At \(h=0\), \(Q-2=d^2(2p+2q\cos\theta-1)+O_{C^1}(d^4)\). The coefficient is strictly negative for every angle because \((L+4)/(L^2-12)<1/100\) when \(\lambda\ge100\). Thus the adverse orbit is entirely on the raw side for small nonzero \(d\).
- At \(h=h(d)\), \(Q-2=d^2(p+2q\cos\theta)+O_{C^1}(d^4)\). The leading coefficient has two simple zeros at \(\cos\theta=-2/L\). A small \(C^1\) perturbation preserves the two crossings and their transverse signs. Thus the actual tuned graph crosses the seam twice for all sufficiently small nonzero \(d\).

For the fixed cutoff, each \(b^{(j)}(Q)\) is bounded by a constant times \(|Q-2|^N\) on a small compact interval, for each fixed \(j,N\). A Taylor bound is provided by the supremum of \(|b^{(j+N)}|/N!\) there. Along either graph the seam terms accordingly have arbitrarily high order in \(d\). Their exact inclusion in (1) justifies the smooth return and the symmetry remainder across the genuine matching. Sizes of the neighborhoods and remainder bounds depend on the fixed parameters and cutoff, including its derivatives, and may shrink as the return becomes more strongly hyperbolic. The exact leading formulas and the displayed bound on \(|V|\) hold for every finite \(\lambda\ge100\).

Tuning is unique for this selected local return branch and the prescribed scalar radius parameter. An extension to all invariant measures on the tuned sphere requires a global boundary argument. An extension to arbitrary smooth type also requires an actual enclosing sphere with controlled boundary form.

[request]: ../research-progress/handoffs/REQUEST_E30_E31_TRANSLATED_CRITICAL_RETURN_20261129.md
[register]: ../research-progress/REGISTER.md#third-session--b21-before-the-translated-critical-return
[shifted]: ../notes/E13_SHIFTED_RETURN_20261129.md
[critical]: ../notes/E28_CRITICAL_PRIMITIVE_20261129.md
[outward]: E29_OUTWARD_REPAIR_REPLAY_20261129.md
[marking]: ../notes/E01_MARKED_SCALE_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
