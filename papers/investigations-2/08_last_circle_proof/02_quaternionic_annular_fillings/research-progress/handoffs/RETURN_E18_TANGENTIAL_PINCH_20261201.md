# QAF-E18 · Positive filling from a tangential bound on one cut

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The request designates bounded GPT-6.2 Sol/ultra. The executing Codex helper has no independently exposed serving variant or effort. Baseline **ec84b4dcc674**, E18 request **b2ebba0a585d**, Haar primitive input **6baaa1596ffc**, E17 request **2839734c65cf**. Working local implication in the actual positive smooth Cartesian mark of the proposed second puncture. [Frozen request](REQUEST_E18_TANGENTIAL_PINCH_20261201.md) · [Haar primitive](RETURN_E15_SHELL_20261201.md) · [Full collar approach](REQUEST_E17_HOPF_BOUNDARY_20261201.md)

Fix a closed coordinate ball of radius \(s>0\) in the ordinary smooth coordinates around \(q\), with a two-sided neighborhood of its boundary in the chart. Let \(A_e\) be the smooth real primitive supplied on that neighborhood and the exterior, with \(F_e=dA_e\) of positive square along the cut. In the unit-sphere angular marking \(j_s(n)=sn\), let \(b=j_s^*F_e\). If one fixed \(c>0\) satisfies
\[
 \delta=\left\|\,b/(cs^2)-b_0\,\right\|_\infty\le \tfrac1{10},
\]
there is a smooth positive exact filling of the actual ball, equal literally to \(A_e\) on an open neighborhood of the cut and glued to the given outside. The test requires no quantitative comparison of the normal component with the model. All form norms on the unit three-sphere below are induced by its round metric. For two-forms there this is also the comass.

## Tangential primitive and contact estimate

Write \(\sigma=dx^1\wedge dx^2+dx^3\wedge dx^4\) and \(\alpha=\big(\tfrac12\iota_E\sigma\big)|_{S^3}\), with \(E\) the Euler vector field, \(b_0=d_{S^3}\alpha\), and \(\nu\) the outward area form of the unit sphere. The Hopf direction at \(n\) is \(Jn\) for the standard complex structure. It spans the kernel of \(b_0\), and \(b_0\) is the positive unit area form on its perpendicular plane in \(T_nS^3\). Thus \(|\alpha|=1/2\), \(|b_0|=1\), and \(\alpha\wedge b_0=\tfrac12\nu\). These identities follow at \(n=e_1\), where the forms are \(\tfrac12dx^2\) and \(dx^3\wedge dx^4\), and at every \(n\) by the transitive unitary action.

Let \(\omega=b/(cs^2)-b_0\), a closed smooth two-form of norm at most \(\delta\). For rotations \(R\in SO(4)\), use the Borel skew logarithms \(B_R\) from E15 with \(\exp B_R=R\), \(\|B_R\|_{\mathrm{op}}\le\pi\), and put \(R_v=\exp(vB_R)\), \(Y_R(n)=B_Rn\). The Haar probability average of \(R^*\omega\) vanishes, since it is invariant and the pointwise \(SO(3)\) isotropy fixes no nonzero two-form. Cartan's identity for the closed \(\omega\) gives
\[
 \eta=-\int_{SO(4)}\int_0^1 R_v^*(\iota_{Y_R}\omega)\,dv\,dR,\qquad
 d\eta=\omega,\qquad \|\eta\|_\infty\le\pi\delta .
\]
The integrands are bounded in each sphere derivative uniformly in \(R,v\), using the compact sphere, the bounded skew operators, and smoothness of \(\omega\). The resulting one-form is smooth. [E15 rotation homotopies and logarithms](RETURN_E15_SHELL_20261201.md#tangential-primitive-at-the-inner-rim)

For \(0\le t\le1\), set \(\alpha_t=\alpha+t\eta\) and \(b_t=b_0+t\omega\). By the norm bound for the wedge of a one-form and two-form on an oriented Euclidean three-space,
\[
 \begin{aligned}
 \frac{\alpha_t\wedge b_t}{\nu}
 &\ge \tfrac12-(\pi+\tfrac12)\delta-\pi\delta^2
 \ge \tfrac9{20}-\tfrac{11\pi}{100}
 >\tfrac{73}{700},\\
 \left|\frac{\eta\wedge b_t}{\nu}\right|
 &\le \pi\delta(1+\delta)\le \tfrac{11\pi}{100}<\tfrac{121}{350}.
 \end{aligned}
\]
The strict rational bounds use \(\pi<22/7\). In particular the tangential forms \(b_t\) are nowhere zero.

## Full radial derivative and Cartesian center

Put \(\ell=\log(r/s)\), and choose a smooth nondecreasing ramp \(\tau(\ell)\) that is \(0\) on \(\ell\le-5\), \(1\) on \(\ell\ge-1\), and \(0\le\dot\tau\le1/2\). For example take \(\dot\tau\) proportional to a smooth bump in \((-5,-1)\) with values between \(0\) and \(1\) and equal to \(1\) on \([-4,-2]\), normalizing it to integral \(1\). Use the polar primitive \(A_c=c r^2\alpha_{\tau(\ell)}\), with no radial component. Its derivative, including the entire contribution from the ramp, is
\[
 F_c=dA_c=c r\,dr\wedge(2\alpha_\tau+\dot\tau\eta)+c r^2 b_\tau .
\]
Since \(d^4x=r^3\,dr\wedge\nu\) in the positive Cartesian mark,
\[
 \frac{F_c\wedge F_c}{d^4x}
 =2c^2\frac{(2\alpha_\tau+\dot\tau\eta)\wedge b_\tau}{\nu}
 >2c^2\left(\frac{146}{700}-\frac{121}{700}\right)
 =\frac{c^2}{14}.
\]
Here \(\dot\tau=r\,d(\tau(\log(r/s)))/dr\). The plateau at \(r\le s e^{-5}\) gives the linear Cartesian primitive \(c\,\tfrac12\iota_E\sigma\), with \(F_c=c\sigma\) and square coefficient \(2c^2\) through the center. Near \(r=s\) the \(t=1\) plateau extends the same model to a two-sided collar. On the cut its tangential curvature is \(cs^2 b_1=b\).

## Two-sided full curvature match and exact gauge

Write \(x=r-s\) for the signed collar coordinate, increasing outwards. In this chart \(F_c\) and \(F_e\) have the form \(dx\wedge a_i(x)+b_i(x)\), and \(b_c(0)=b_e(0)=b\). At \(x=0\) each \(a_i\wedge b\) is a positive multiple of \(\nu\), by the positive squares in the same orientation. Thus \(F_v=(1-v)F_c+v F_e\), \(0\le v\le1\), has positive square at each point of the cut. Compactness of \(S^3\times[0,1]\) gives one two-sided collar on which every \(F_v\) has positive square.

Write \(F_e-F_c=dx\wedge a_\Delta(x)+b_\Delta(x)\) on that collar, with \(b_\Delta(0)=0\). Define the tangential one-form \(\xi(x)=\int_0^x a_\Delta(y)\,dy\) with zero normal component. Closedness gives \(\partial_x b_\Delta=d_{S^3}a_\Delta\), hence \(d\xi=F_e-F_c\). The full covector \(\xi\) vanishes on the cut. For the time-dependent vector field \(Z_v\) defined by \(\iota_{Z_v}F_v=-\xi\), this gives \(Z_v=0\) on the cut. The inverse of \(F_v\) and the derivatives of \(\xi\) are uniformly bounded on a smaller closed collar, so \(|dx(Z_v)|\le C|x|\) there. Cut off \(Z_v\) to zero before the collar ends and extend by zero on the ball and its exterior. Its time-dependent flow \(\Phi_v\) exists for \(0\le v\le1\), fixes the cut pointwise, preserves its two sides and is the identity near the center. On a smaller open collar, the trajectories stay in the cutoff plateau by \(|x(v)|\le e^C|x(0)|\). There the derivative identity is
\[
 \frac{d}{dv}\Phi_v^*F_v
 =\Phi_v^*(d\xi+d\iota_{Z_v}F_v)=0 .
\]
Thus \(\Phi_1^*F_e=F_c\) near the cut, or \((\Phi_1^{-1})^*F_c=F_e\) on a possibly smaller open collar. Use \(A_1=(\Phi_1^{-1})^*A_c\) on the ball. Its curvature keeps positive square by the orientation-preserving pullback, and its full curvature equals \(F_e\) near the cut. The ball center is unchanged because the flow is supported away from it. The explicit \(c^2/14\) bound is for the preliminary \(F_c\); after pullback it is multiplied by the positive Cartesian determinant of \(D\Phi_1^{-1}\).

On the matched collar \(A_e-A_1\) is closed and \(H^1(S^3\times I;\mathbb R)=0\), so choose a smooth single-valued \(f\) with \(df=A_e-A_1\). With a smooth collar cutoff \(\chi=1\) near the cut and supported in the matched collar, use \(A_1+d(\chi f)\) on the cap, replacing by the given \(A_e\) outside. The new cap primitive equals \(A_e\) near the cut, and the gauge term has zero exterior derivative including in its transition region. These are literal one-form identities in the original chart.

## A profile outside the exact Hopf class

Let \(f(n)=n_1^2+n_2^2\) on the unit sphere and \(H=\ker\alpha\). The function is Hopf-invariant, so \(df\) annihilates \(Jn\), and \(|df|\le2\). The form \(\alpha\wedge df\) is closed because \(b_0\wedge df=0\) on the two-dimensional horizontal space. It is nonzero where \(df\ne0\). The profile
\[
 b=cs^2\big(b_0+\tfrac1{20}\alpha\wedge df\big)
\]
has \(\delta\le1/20\), and is realized by a positive exterior germ \(A_e=cr^2(\alpha+\eta)\) on the collar with \(d\eta=\tfrac1{20}\alpha\wedge df\), by the estimate above. If \(b=d(h\alpha)\), restricting to \(H\) forces \(h=cs^2\) at every point because \(b_0|_H\) is an area form. This would give \(b=cs^2 b_0\), contradicted where \(df\ne0\). Thus the frozen tangential bound also treats profiles beyond that exact Hopf condition.

The test concerns one physical cut and an exterior germ whose tangential curvature is measured in the stated mark. Arranging the bound on an actual sphere for a given twice-punctured output remains a further question. Independent replay is pending.
