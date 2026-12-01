# QAF-E56 · Replay of the native clock and the held-cylinder budget

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author analytical replay of E53 and E55 at checkout **a87852fc3b6c** under the [R19 request](REQUEST_R19_E53_E56_20261201.md), blob **7f2733e435ca**. Exact serving variant and effort were unavailable to this writer. The replay uses [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) **472a0bb38806**, [E43](RETURN_E43_CLOCK_AND_EXIT_20261201.md) **17922ae18302**, [E44](RETURN_E44_ACTION_GENERATOR_20261201.md) **59b6760baf80**, [E50](RETURN_E50_ARC_AND_CLOCK_REPLAY_20261201.md) **ca9f9b8b29fd**, [E51](RETURN_E51_CURVED_HELD_CAP_20261201.md) **1786ad219549**, and [E52](RETURN_E52_CURVED_CAP_REPLAY_20261201.md) **e9a4297e098c**. I reconstructed the formulas below and then compared the author returns. The E54 construction has this writer as author. Its geometry receives a separate lead check.

## E53 · The unmoved physical box and the direct clock

In the oriented physical chart, \(I=r^2/2\), \(I_0=s^2/2\), \(s=1/128\), and \(j=e^{it}(\sqrt{2I-|W|^2},W)\). Denote the angle to the gate center by \(\theta(j)\). For \(0<t<T\) in the E38 prism,
\[
 t\le \theta(j)\le t+\arcsin(|W|/\sqrt{2I}).
\]
The lower inequality follows from the formula \(\cos\theta(j)=\sqrt{1-|W|^2/(2I)}\cos t\). For the upper one, insert \(e^{it}(1,0)\) as an intermediate point on the unit angular sphere. In the marked subbox of [E53](RETURN_E53_NATIVE_INPUT_20261201.md), blob **8b7bd6040f13**, \(5\theta_0/16\le t\le3\theta_0/8\), \(|W|\le s\sin(\theta_0/16)\). At the cut its angle lies in \([5\theta_0/16,7\theta_0/16]\). If
\[
 \delta<I_0\Bigl[1-\bigl(\sin(\theta_0/16)/\sin(\theta_0/8)\bigr)^2\Bigr],
\]
then for \(I\ge I_0-\delta\) the upper transverse angle is strictly less than \(\theta_0/8\). This keeps the whole band inside \(D_{\theta_0/2}\) and outside the relocation aperture \(D_{\theta_0/4}\). Only the actual relocation support's intersection with the cut is known to lie in that aperture. The separate shrinking of \(\delta\) by positive distance from the compact support is essential. The closed cut subbox is disjoint from that support, so compactness supplies the positive width, without a numerical value. The entire inverse relocation and its differential are identity there. The bound does not turn the free germ into part of the rounded held set or its enlargement, which miss \(D_{\theta_0/2}\).

In general write \(Y=h_{\tau_*}^{-1}\circ j\), \(L_a=\partial_aY\) in a source chart and \(\Omega=dA_{\rm seed}\). Both the physical normal column and tangential columns enter the first and second variational systems. The component chain rule is
\[
 F_{ab}=\Omega_Y(L_a,L_b),\qquad
 \partial_cF_{ab}=(D\Omega)_Y[L_c]\bigl(L_a,L_b\bigr)
                 +\Omega_Y(\partial_cL_a,L_b)+\Omega_Y(L_a,\partial_cL_b).
\]
Differentiating the flow ODE first and twice in its terminal point yields \(DV_\tau L_a\) and \(DV_\tau\partial_b L_a+D^2V_\tau[L_b,L_a]\) on the right-hand sides of the two variational equations. Together with physical terminal chart derivatives, this checks the order of the required jets on the moved and unmoved pieces. In particular on the unmoved box even the sign of \(F_{xy}\) needs the actual field or an enclosure beyond the pointwise positive square. For instance the pointwise tensor \(dI\wedge dx+dy\wedge dt\) has positive square in this orientation and has \(F_{xy}=0\). E38 supplies literal held germs and the signed first-hit construction. The prescribed formal derivative and the genuine holonomic derivative on the free box are separate data.

Set \(\nu=dt\wedge dx\wedge dy\) and \(F=dI\wedge p+b\). From \(dF=0\) one gets \(\partial_I b=d_Qp\), and \(F^2=2dI\wedge p\wedge b\) gives \(\kappa=p(X)>0\) for \(\iota_X\nu=b\). On the physical cut let \(C_1(t,W)=\int_{-T}^t p_t(v,W)\,dv\). The transverse coefficients of \(p-d_QC_1\) are \(\int_{-T}^t\partial_I(F_{tx},F_{ty})(v,W)\,dv\), since \(p_x=p_y=0\) at entry. The signs in
\[
 X=(F_{xy},F_{yt},F_{tx}),\qquad
 XC_1=\kappa-(F_{yt},F_{tx})\cdot
                \int_{-T}^t\partial_I(F_{tx},F_{ty})(v,W)\,dv
\]
follow from \(\iota_{\partial_x}\nu=dy\wedge dt\) and \(\iota_{\partial_y}\nu=dt\wedge dx\). The literal thick germ makes the integrand zero outside \(D_{\theta_C}\), including on its rim. The vertical \(t\)-chord intersections with \(D_{\theta_G}\subset D_{\theta_C}\), where \(\theta_G=\theta_0/4\), are nested. Splitting at the smaller chord gives
\[
 XC_1\ge m_\kappa-|X^\perp|
          [M_G\ell_{\theta_G}+M_U(\ell_{\theta_C}-\ell_{\theta_G})] .
\]
The part with \(M_U\) is unmoved at the cut by the compact support condition. A uniform \(\gamma>0\) for this lower bound limits the residence by \(\operatorname{osc}_Q C_1/\gamma\); the estimate of the oscillation follows from \(|C_1-(t+T)|\le2\theta_C\|F_{It}-1\|_\infty\). Forward motion after exit through the standard face is \(\partial_t\), so a larger horizon supplies a strict finite-horizon margin. For rays outside the projected \(D_{\theta_C}\) one obtains the exact values \(XC_1=1\), time \(2T\), identity exit and horizon margin \(H-2T\). The global \(m_\kappa\)-based lower bound itself evaluates to \(m_\kappa\) there. This distinguishes the exact exterior check from the possibly weaker global bound.

These reconstructions agree with the E53 certificate and its data disposition. The first missing quantitative input is the genuine seed curvature on the explicit unmoved free box. The exact clock on the fixed exterior, a strict horizon, the energy and the absolute marked exit remain unevaluated.

## E55 · Exact cylindrical clearance and the generator margins

In E38's certified literal prism let \(\xi=2(s-r)/s\) inward, let \(p=2m\), and write \(\beta_r=1-\xi/2\). Since \( |z|=\pi-\theta\), the inward section of \(C\) is the complement of \(D_{\theta(\xi)}\) for \(0\le\xi\le c_0^{1/p}\), with
\[
 \theta(\xi)=\pi-L_+(c_0-\xi^p)^{1/p}.
\]
It is the antipode at the endpoint and empty farther in. Setting \(\theta=\pi\) farther in also gives the correct clearance test within this chart since its angular cosine is positive. The exact worst angular cosine at each radius for the closed cylinder \(|t|\le T_0,|W|\le R\) is \(\sqrt{1-R^2/(s\beta_r)^2}\cos T_0\). Thus the strict test for the entire inward width \(d\) is
\[
 \cos T_0>M_R(d),\qquad
 M_R(d)=\max_{0\le\xi\le2(1-\sqrt{1-d/I_0})}
 \frac{\cos\theta(\xi)}{\sqrt{1-k/\beta_r^2}},
 \qquad k=R^2/s^2 .
\]
The prism ensures the denominator is positive. The positive numerator at zero ensures \(M_R(d)>0\). Compactness gives an outward supporting strip for every strict cylinder. A positive time exists exactly when \(M_R(d)<1\) in the strict test. Together with the independent prism bound \(T_0<T\), this gives the continuous clipped time \(T_R(d)\) in [E55](RETURN_E55_HELD_BUDGET_20261201.md), blob **f48a7b03f8af**. Since all choices of time below \(T_R(d)\) are allowed, the exact geometric supremum of the product is \(2\max_{[0,\Delta]}dT_R(d)\). Approximating a maximizing endpoint with strict choices is valid by continuity. Equality supplies no strict margin.

I recomputed the radial maximizer. On the interval \(0<\theta<\pi/2\) the derivative of the logarithm of the positive ratio is
\[
 -\tan\theta\,\theta'+\frac{k}{2\beta_r(\beta_r^2-k)},\qquad
 \theta'=L_+\xi^{p-1}(c_0-\xi^p)^{1/p-1}.
\]
For \(0<R<s\sin\theta_C\) the small-angle bound in E38 gives \(k<1/512^2\) and \(\beta_r>1/2\) until \(\theta=\pi/2\). The right-hand positive term has logarithmic derivative \(1/(2\beta_r)+\beta_r/(\beta_r^2-k)<4\). The logarithmic derivative of \(\tan\theta\,\theta'\) is at least \((p-1)/\xi>5\), since the E38 sublevel inequality forces \(m\ge3\). To check this last bound directly, \(L_0/L_+>63/64\) and for \(m\le2\) the left side of that inequality is at least \(1/16+(63/64)^4>1\). Hence the ratio of the two terms is strictly increasing from zero to infinity on this interval. The maximizer is the unique turning radius clipped to the inward endpoint. Beyond \(\theta=\pi/2\) the numerator is nonpositive, so no extra candidate occurs. For \(R=0\), the maximum is at the cut and the geometric product is \(2\Delta\theta_C\).

On a constant angular cone, set \(q(t)=1-\cos^2\beta\,\sec^2 t\) as in E55. The cone width is \(I_0(1-k/q)\), with negative first and second derivatives for interior \(t>0\). The derivative of its time product vanishes at \(q(q-k)+tkq'=0\); strict concavity and the zero endpoint products give one interior maximum. If the radial bound clips the width, the product grows linearly until the clipping time, and thereafter follows the concave product. Its maximum is at the larger of that time and the interior root. This independently gives the cone lower certificate.

For the final comparison, the clearance condition uses the Hamiltonian support radius with slack. The curved side and its domain can be larger, so long as its support and the native mismatch have a common buffer inside the comparison ball in a **thin** two-sided collar. On the generator's support, the cut inequality \(\sqrt{1-R^2/s^2}\cos T_0>\cos\theta_b\) puts both curved faces strictly beyond its active times. The bigger outer annulus is standard for the model. The native faces are standard by \(\theta_a<\theta_b\), with their side standard by \(\rho>l_a\). This separates the collar needed for the flow comparison from the full additive inward width. No depth of the latter has to be reserved for radial extension of the curved side.

For the given generator let \(-h=\min H<0\). With radial cutoff derivative nonnegative and integral one on width \(d\), evaluation at a point attaining \(-h\) forces \(\chi'<1/h\) throughout the rising cutoff. Integrating shows \(h<d\). For \(h<d\), a smooth bump derivative of integral one close to constant on the interior supplies the converse within this chosen cutoff form. E44's dilation sufficiency uses \(A_-=-\min S<2T_0d\), and the strict slack leaves a finite initialization and the endpoint plateaus. This is a sufficiency result for the chosen action generator. The geometric optimization does not supply a necessity theorem for other generators. The folded control checks the distinction: with \(\omega=dJ\wedge d\phi\), the generator \(h(J)\) gives \(-h'(J)\partial_\phi\). Its exit is rotation by \(-\pi\) on the plateau near \(J_*\), and its action is \(h-Jh'\). Oddness of \(h\) about \(J_*\) gives \(\int h(J)\,dJ=0\), hence the integrated action vanishes by parts. The bound \(O(J_*)\) is from \(J\le5J_*/4\) and a bounded derivative of the fixed cutoff profile. The support radius scales as \(\sqrt{J_*}\), and the available product tends to \(2\Delta\theta_C>0\). This replay checks a folded **comparator** instance of the strict decision test.

The symbolic budget and its scope agree with E55. Its numerical value requires the actual literal-prism and rounded-set parameters. A native application additionally requires complete traversal and the native absolute marked exit support and normalized action bound, or the measured mixed derivative and mixed potential on that branch. The flux and the relocation aperture do not supply these values. These replays do not release E40 or E41.

## Action control from a certified horizon

The lead's folded-or-unfolded sufficient test follows directly from the marked action. On \(I_0\) the positive crossing direction satisfies \(\iota_X(dt\wedge\omega)=b\), and both fixed flat faces have tangential primitive \(\eta=(x\,dy-y\,dx)/2\). Differentiating the native path integral cancels the interior term by the characteristic equation and gives \(dS=\psi^*\eta-\eta\), with the original side-zero normalization. If \(\psi\) equals the identity outside \(\overline B_R\) for \(0<R<L\), then \(S=0\) at the radius-\(R\) rim by integration from the common fixed side. Bijectivity and the fixed complement imply \(\psi(\overline B_R)=\overline B_R\). On the outward radial segment from \(w\) to that rim, its unit tangent \(e\) obeys \(\eta(e)=0\) and \(|(\psi^*\eta)(e)|\le R\sup_{\overline B_R}\|D\psi\|/2\). At the center use any ray. Thus
\[
 |S(w)|\le \frac{R(R-|w|)}{2}\sup_{\overline B_R}\|D\psi\|,
 \qquad w\in\overline B_R .
\]

Suppose the actual marked \(X\)-time is bounded by a certified horizon \(h\) for all labels, and \(\|D X\|\le K\) in the Euclidean norm of the physical \((t,x,y)\) coordinates throughout \(Q\). At the variable terminal time \(\tau(w)\), the transverse differential of the exit is precisely the transverse projection of the fixed-time flow differential on transverse entry vectors. The extra term \(X(\Phi_{\tau(w)}(-T,w))\,D_w\tau\) has zero transverse projection since \(X=\partial_t\) at the exit. The transverse inclusion and projection have norm one, and the variational equation prior to arrival gives \(\|D\psi\|\le\exp(Kh)\). Consequently
\[
 \frac{R^2}{2}\exp(Kh)<\mathcal B_\Delta(R)
\]
certifies the strict action inequality for the dilation branch, with slack in the generator support radius as in E55. The argument uses the derivative of the actual marked characteristic field and the common ordered face horizon, and applies without a mixed-projection sign assumption. It supplies a conditional route from an actual derivative and horizon certificate to the absolute action requirement.
