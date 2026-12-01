# QAF-E19 · Non-author replay of both one-sphere filling tests

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request designates GPT-6.2 Sol/ultra. The executing helper's exact serving variant and effort are unavailable. Baseline **ec84b4dcc674**. SHA-256 prefixes are **b59936d42b05** for the replay request, **5b35ad63b802** and **b6a06d561cd0** for the two source requests, **56c1e2aeefc6** for E15, and **9f18115a5758** and **c391acc9104a** for the author-final E17 and E18. Exact conditional replay in the original smooth oriented coordinate ball about \(q\). [Replay request](REQUEST_E19_ONE_CUT_REPLAY_20261201.md) · [E17 request](REQUEST_E17_HOPF_BOUNDARY_20261201.md) · [E18 request](REQUEST_E18_TANGENTIAL_PINCH_20261201.md)

## Fixed sphere and exact Hopf condition

Use the original positive Cartesian chart about \(q=0\), the chart inclusion of the closed ball \(\overline B_s\), and \(j_r(n)=rn\) on its spheres. Let \(A_e\) be the given smooth real exterior primitive, defined also on an actual two-sided neighborhood of \(r=s\), with \(F_e=dA_e\) of positive square at the cut. Let \(\nu\) be the outward unit-sphere volume. For \(\sigma=dx^1\wedge dx^2+dx^3\wedge dx^4\), \(\lambda=\tfrac12\iota_E\sigma\) and \(\alpha=j_1^*\lambda\), set \(b_0=d\alpha\), \(b=j_s^*F_e\). The unitary action, or the frame \((e_2,e_3,e_4)\) at \(n=e_1\), gives
\[
 d^4x=r^3dr\wedge\nu,\qquad
 |\alpha|=\tfrac12,\quad |b_0|=1,\quad \alpha\wedge b_0=\tfrac12\nu.
\]
The Reeb field is \(R(n)=2Jn\), where \(J\) is the orthogonal complex structure of \(\sigma\). Write \(\xi=\ker\alpha\). The candidate \(h=(\alpha\wedge b)/(\alpha\wedge b_0)\) is smooth and satisfies \(b|_\xi=h\,b_0|_\xi\), since \(\xi\) is two-dimensional and \(b_0|_\xi\) its area. In the decomposition \(\mathbb RR\oplus\xi\), the other two entries of \(d(h\alpha)\) are \(-dh(Y)\) on \((R,Y)\) for \(Y\in\xi\). Thus \(h>0\) and \(b(R,Y)=-dh(Y)\) give exactly the test \(b=d(h\alpha)\) with a positive \(h\) in this angular mark. The test uses exterior curvature alone.

If it passes, fix \(0<c<\min\sqrt h/s\) and a smooth nondecreasing radial cutoff \(\chi\) that is zero for \(r\le s/4\) and one for \(r\ge3s/4\). Set
\[
 k=r\big[c+\chi(r)(\sqrt h/s-c)\big],\qquad K(rn)=k(r,n)n.
\]
The two bounds \(k/r\ge c\) and \(k_r=c+(\chi+r\chi')(\sqrt h/s-c)\ge c\) hold through and slightly beyond the cut. The positivity of the radial derivative makes \(K\) one-to-one on each ray and gives a smooth inverse there. Its image on the closed ball has boundary radius \(\sqrt{h(n)}\) and contains the whole radial segment down to zero on each ray. The Cartesian expression \(K(x)=cx\) near zero extends the embedding and inverse smoothly there. The angular part of \(dk\) drops out of \(dk\wedge\nu\), so \(K^*d^4x=k^3k_r\,dr\wedge\nu\). The cap primitive is \(A_c=K^*\lambda=k^2\alpha\), since \(\lambda\) annihilates radial vectors. Consequently \(j_s^*dA_c=d(h\alpha)=b\) and
\[
 (dA_c)^2=2(k/r)^3k_r\,d^4x\ \ge 2c^4\,d^4x .
\]
The cap curvature at the center is \(c^2\sigma\). The same formula for \(K\) defines the preliminary cap on a two-sided collar of \(r=s\).

## Quantitative tangential condition

In E18 take a single \(c>0\) and suppose \(D=b/(cs^2)-b_0\) has round unit-sphere norm \(\delta\le1/10\). The two-form \(D\) is closed. Average its rotations over \(SO(4)\) with Haar probability. The result is invariant, and at each point the isotropy \(SO(3)\) acting on the three-dimensional tangent space has no fixed two-form. Thus the average vanishes. For a rotation \(g\) use the Borel choice of a skew logarithm \(B_g\) of norm at most \(\pi\) from E15. The logarithm comes from the principal logarithm on the orthogonal complement of the \(-1\)-eigenspace and \(\pi\)-turns on Borel-selected ordered planes in that even-dimensional eigenspace. Let \(g_v=\exp(vB_g)\), \(Y_g(n)=B_gn\). Cartan's differentiation along \(g_v\) gives
\[
 d\eta=D,\qquad
 \eta=-\int_{SO(4)}\int_0^1g_v^*(\iota_{Y_g}D)\,dv\,dg,\qquad
 \|\eta\|_\infty\le\pi\delta.
\]
Each integrand is smooth in the sphere variable with uniform bounds for its derivatives of any fixed order, since \(B_g\) ranges in a bounded set, the rotations are isometries, and \(D\) is smooth on a compact sphere. This makes the averaged primitive smooth. [Rotation homotopies and the Borel choice](RETURN_E15_SHELL_20261201.md#tangential-primitive-at-the-inner-rim)

For \(\alpha_t=\alpha+t\eta\) and \(b_t=b_0+tD\), \(0\le t\le1\), the product estimates on the oriented round three-sphere give
\[
 \frac{\alpha_t\wedge b_t}{\nu}
 \ \ge\ \tfrac12-(\pi+\tfrac12)\delta-\pi\delta^2
 \ \ge\ \tfrac9{20}-\tfrac{11\pi}{100}
 \ >\tfrac{73}{700},\qquad
 \left|\frac{\eta\wedge b_t}{\nu}\right|
 \ \le\ \pi\delta(1+\delta)<\tfrac{121}{350}.
\]
These strict rational estimates follow from \(\pi<22/7\). Choose \(t=\tau(\ell)\) with \(\ell=\log(r/s)\), taking \(\dot\tau\) to be a smooth nonnegative bump supported in \((-5,-1)\), normalized to integral one from a bump of height at most one that equals one on \([-4,-2]\). Then \(\tau\) is constant zero at \(\ell\le-5\), constant one at \(\ell\ge-1\), and \(0\le\dot\tau\le1/2\). For \(A_c=cr^2\alpha_{\tau}\) the complete radial and angular curvature is
\[
 F_c=cr\,dr\wedge(2\alpha_{\tau}+\dot\tau\eta)+cr^2 b_{\tau},\qquad
 \frac{F_c^2}{d^4x}
 =2c^2\frac{(2\alpha_\tau+\dot\tau\eta)\wedge b_\tau}{\nu}
 >2c^2\!\left(\frac{146}{700}-\frac{121}{700}\right)=\frac{c^2}{14}.
\]
Here \(r\,d\tau/dr=\dot\tau\). The \(t=0\) plateau gives \(A_c=c\lambda\) and \(F_c=c\sigma\) near the Cartesian center. The \(t=1\) plateau yields \(j_s^*F_c=cs^2b_1=b\) and defines the cap formula slightly beyond the cut. Thus the bounds control the whole preliminary ball, including the radial transition and center.

## Two-sided matching, inverse direction and gauge

For either preliminary cap, write \(u=r-s\), with the positive coordinate normal pointing outward. On a genuine common two-sided collar write \(F_i=du\wedge a_i(u)+b_i(u)\) for \(i=c,e\), so \(b_c(0)=b_e(0)=b\). On the cut the square is \(2du\wedge a_i(0)\wedge b\). The permitted \(a_i(0)\) belong to the same convex open half-space of covectors at each point. Hence \(F_v=(1-v)F_c+vF_e\) is positive there. Compactness of \([0,1]\times S^3\) gives a whole closed band \(|u|\le2d\) of positive square for every \(v\). Take \(2d<s\), with the band inside the common coordinate domain.

Write \(F_e-F_c=du\wedge a_\Delta(u)+b_\Delta(u)\). Closedness gives \(\partial_u b_\Delta=d_{S^3}a_\Delta\), and \(b_\Delta(0)=0\). Thus the full one-form \(\Theta=\int_0^u a_\Delta(w)\,dw\), with zero radial component, satisfies \(d\Theta=F_e-F_c\) and \(\Theta(0)=0\). Let \(\iota_{Y_v}F_v=-\Theta\). The field vanishes at the cut and satisfies \(|du(Y_v)|\le C|u|\) for a uniform finite \(C\) by the bounded inverse of \(F_v\) on the compact band. Multiply it by a smooth cutoff equal to one on \(|u|\le d\) and supported in \(|u|<2d\). The extended smooth field has a flow \(\psi_v\) through time one and a backward flow. It fixes the cut and preserves each side by uniqueness. It is the identity near the center.

For an endpoint \(|u|<a=d e^{-C}/2\) at time one, the backward trajectory stays within the cutoff plateau for the whole time. The same differential inequality holds in reverse and bounds its distance to the cut by \(a e^C<d\). On that family of trajectories Cartan's differentiation gives \(\frac{d}{dv}\psi_v^*F_v=\psi_v^*(d\Theta+d\iota_{Y_v}F_v)=0\). Therefore \((\psi_1^{-1})^*F_c=F_e\) on \(|u|<a\). This equation holds for the full two-forms on an open collar on both sides, including their normal components and their derivatives. The preliminary cap square after inverse pullback is multiplied by the positive Cartesian determinant of \(D\psi_1^{-1}\) evaluated in the pullback formula. The preliminary constants alone give the pre-flow bounds, and a positive lower bound survives on the compact filled ball by the positive minimum of this determinant.

Set \(A_*=(\psi_1^{-1})^*A_c\). On that open collar the full difference \(A_e-A_*\) is closed and equals \(df\) for a smooth single-valued \(f\) since the collar retracts to \(S^3\). Choose a smooth \(\zeta\) supported in \(|u|<a\) and equal to one on \(|u|<a/2\). Extend \(\zeta f\) by zero. The primitive \(A_*+d(\zeta f)\) has the same positive curvature and equals \(A_e\) literally on \(|u|<a/2\). For example, use it on \(r<s+a/4\) and use the given \(A_e\) on the exterior of the closed ball \(r\le s-a/4\). Their full open overlap has equality of the one-forms and all derivatives. The actual sphere, chart and exterior at \(r\ge s\) are preserved, including the prescribed original end if it was held.

## Controls and comparison

For \(Q(x)=r^2x\) in the positive standard chart, \(A_e=Q^*\lambda=r^6\alpha\) and \(F_e^2=6r^8d^4x\) for \(r>0\). Its one-cut trace is \(b=s^6b_0\), hence \(h=s^6\). With the E17 cap cutoff the coefficient of \(\alpha\) near the cut before correction is \(s^4r^2\). The uncut Moser flow there for \(d(g_v(r)\alpha)\), \(g_v(r)=(1-v)s^4r^2+v r^6\), is radial with \(\dot r=-\partial_v g_v/\partial_r g_v\), so \(g_v(r(v))\) is constant. The inverse direction indeed yields \(r\mapsto r^3/s^2\) near the cut, with derivative three at \(s\), and gives literal agreement \(r^6\alpha\) in this model. In contrast, the endpoints along \(re_1\) of a dyadic shell differ by \(45s^4\) in operator norm since \(F_e(re_1)=r^4(3dx^{12}+dx^{34})\). Any one constant \(F_0\) must therefore have error \(\varepsilon\ge45s^4/2\), while \(s_{\min}(F_0)\le3s^4+\varepsilon\) at its inner endpoint. The strict E15 comparison would imply \(2\pi\varepsilon<3s^4\), which is impossible. [E15 test](RETURN_E15_SHELL_20261201.md)

For the authored E18 control put \(f(n)=n_1^2+n_2^2\). Then \(df(Jn)=0\), \(|df|\le2\), and \(df\) is nonzero at sphere points with both complex-coordinate radii strictly between zero and one. The perturbation \(D=\alpha\wedge df/20\) is closed since \(b_0\wedge df=0\) on the rank-two horizontal space, and has norm at most \(1/20\). The averaging primitive \(\eta\) realizes \(b=cs^2(b_0+D)\) by \(A_e=cr^2(\alpha+\eta)\) with positive square on the exterior collar, using the verified contact bound at \(t=1\). Here \(\alpha\wedge D=0\) forces \(h=cs^2\) in the exact test. At a point with \(df\ne0\), \(b(R,Y)=cs^2 df(Y)/20\) is nonzero for an appropriate horizontal \(Y\), whereas \(dh=0\). Thus this control meets the tangential bound and fails the exact Hopf condition in the given mark.

The reconstructed signs, constants, controls and matching agree with the two frozen authored returns. The two-sided collar uses the common exterior and the explicitly outward-extended preliminary cap formulas, and the inverse flow and exact gauge retain the exterior primitive on a genuine open overlap. Each statement is conditional on its own measurement at one actual sphere. Producing a sphere with either hypothesis for a given twice-punctured output remains open. [E17 author-final](RETURN_E17_HOPF_BOUNDARY_20261201.md) · [E18 author-final](RETURN_E18_TANGENTIAL_PINCH_20261201.md) · [Second-puncture scope](REQUEST_E14_SECOND_POINT_20261201.md)
