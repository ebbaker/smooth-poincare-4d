# QAF-E30 · Relative comparison of traversing characteristics

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen packet routes E30 to GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Baseline **4e1ddafcd42a**. SHA-256 prefixes are **340b25a7997e** for the [request](REQUEST_R10_E29_E30_20261201.md), **0a06b6bb87151** for [signed flux](../../manuscript/signed_flux.tex), **089ddc9541a3** for the [ball tests](../../manuscript/ball_filling.tex), **2b68fc2f4591** for the [native cut](../../manuscript/aperture.tex), and **7f3bb9357caa** for the [one-cut replay](RETURN_E19_ONE_CUT_REPLAY_20261201.md). The result is an exact conditional criterion for smooth real forms and a positive example in the ordinary coordinate model.

## Relative trace criterion

Use the positive Cartesian chart at \(q\), \(S^3\) with its outward unit-sphere volume \(\nu\), and \(j_s(n)=sn\). Let \(b_e=j_s^*dA_e\) for an actual exterior with positive curvature square on a two-sided neighborhood of the cut. The competitor is \(b_h=d(h\alpha)\) for a given smooth \(h>0\), where \(\alpha=j_1^*(\tfrac12\iota_E\sigma)\) and \(\sigma=dx^1\wedge dx^2+dx^3\wedge dx^4\). Let \(Q=\Sigma\times[0,1]\) be a smooth product box with corners in the free angular disk, with \(\Sigma\) a closed two-disk. Require equality of the two traces on \(S^3\setminus Q\) and equality as smooth germs on open neighborhoods of both end faces and the side. In the Hopf version the common off-box trace is \(s^2d\alpha\).

The exterior trace has rank two since a tangent three-plane in a symplectic four-plane exceeds the maximal isotropic dimension. The graph trace has rank two since \((h\alpha)\wedge d(h\alpha)=h^2\alpha\wedge d\alpha>0\). For either trace \(b_i\) let \(\iota_{Y_i}\nu=b_i\), giving its smooth positively oriented characteristic field \(Y_i\). The traversal hypothesis means that \(Y_i\) is tangent to the side, is transverse and directed from entry to exit at the two ends, and every point of \(Q\) lies on a trajectory segment with a single entry and a single exit in finite forward time from entry. In particular a trajectory starting on the side stays on it. The first exit time \(\tau_i(z)>0\) from entry \((z,0)\) is smooth up to the boundary by the implicit function theorem at the transverse exit. The exit map \(P_i\colon\Sigma\to\Sigma\) is the other endpoint of the segment in the fixed end marking. Its inverse comes from the backward flow. Define the full entry area \(\mu_i=(z\mapsto(z,0))^*b_i\).

Under these hypotheses, a smooth diffeomorphism \(\Psi\) of \(S^3\), supported in the interior of \(Q\), with \(\Psi^*b_h=b_e\) exists **if and only if**
\[
 \mu_e=\mu_h,\qquad P_e=P_h.
\]
Entry-area equality is automatic when the fixed entry germs agree. It remains the area comparison when end labels are varied. In prescribed entry and exit identifications \(g_-\) and \(g_+\) from the exterior disks to the competitor disks, the corresponding conditions are \(g_-^*\mu_h=\mu_e\) and \(g_+\circ P_e=P_h\circ g_-\). The end maps in the relative criterion are the identity. For arbitrary labels of trajectories this says to match the entry and exit maps after the same label change, and to pull back the complete entry two-form by that change. Closedness gives \(\mathcal L_{Y_i}b_i=0\), so if \(\mu_i^+\) denotes the exit area, then \(P_i^*\mu_i^+=\mu_i\). The exit time with the chosen \(\nu\) can differ. For necessity, a relative diffeomorphism carries each kernel segment to the corresponding oriented segment and fixes the two end points. Restricting its pullback equation to the entry disk gives the area equation.

For sufficiency choose \(0<c<\min_{i,z}\tau_i(z)\) and a smooth nondecreasing \(G\) equal to zero near \(0\) and one near \(1\). Let \(\mathrm{Fl}_i\) be the flow of \(Y_i\) and put
\[
 T_i(z,\ell)=c\ell+(\tau_i(z)-c)G(\ell),\qquad
 \Phi_i(z,\ell)=\mathrm{Fl}_i^{T_i(z,\ell)}(z,0).
\]
The derivative \(\partial_\ell T_i\ge c\) makes \(\Phi_i\) a smooth product parametrization. Transversality at entry and transport by the flow show its derivative is invertible, including at the faces. Bijectivity follows from the traversal hypothesis. The variable-time derivative of \(\Phi_i\) adds only vectors in the kernel of \(b_i\), so \(\Phi_i^*b_i=\mathrm{pr}_\Sigma^*\mu_i\). Near entry the two flows run for the same short time \(c\ell\) in the common germ. Near exit they run backward for the same short time \(c(1-\ell)\) from the identical marked exit point. Near the side the entire segments lie in the shared side germ by compactness of the side trajectories and continuous dependence on entry points. There the flows and exit times agree. These equalities give \(\Phi_e=\Phi_h\) on a neighborhood of the boundary in the label product, so \(\Psi=\Phi_h\Phi_e^{-1}\) extends by the identity on the sphere. It is orientation preserving and satisfies the pullback equation.

## Angular extension and exact collar matching

A sufficient additional datum for filling is a smooth angular isotopy \(\Psi_v\) from the identity to the relative comparison \(\Psi\), supported in the free disk. An explicit sufficient condition applies when both fields are strictly forward in the physical product time \(t\). Then use \(Y_i/dt(Y_i)\) to write \(\Phi_i(z,t)=(p_i(t,z),t)\), where \(p_i\) is the solution map from the common entry time. The comparison is \(\Psi(z,t)=(\psi_t(z),t)\) with \(\psi_t=p_h(t,\cdot)\circ p_e(t,\cdot)^{-1}\). Suppose, in a Euclidean disk marking, that
\[
 \eta=\sup_{t,z}\|D_z\psi_t-I\|_{\rm op}<1.
\]
Then \(\Psi_v(z,t)=((1-v)z+v\psi_t(z),t)\) gives the required smooth relative isotopy. The convex interpolation maps the disk to itself, fixes a collar of its boundary, and is injective since the distance between two images is at least \((1-v\eta)|z-z'|\) by integration along their straight segment. The derivative is invertible and the image of the interior is open and relatively closed in the interior, so it is a diffeomorphism. This proof also applies when an explicit supported slice isotopy is given directly. The relative trace criterion itself requires neither the derivative bound nor strict monotonicity in the physical product time. For a filling via the angular extension, a verified isotopy or smooth extension over the ball is additional input.

For the isotopy construction choose a smooth radial cutoff \(\chi\) equal to zero near the center and one near and slightly beyond the cut. Then \(J(rn)=r\Psi_{\chi(r)}(n)\) is a smooth orientation-preserving diffeomorphism of the ball with a two-sided collar and is the identity near the center. Its inverse uses the inverse angular maps at the same radius. For the graph cap itself let \(0<k_0<\min\sqrt h/s\) and choose a nondecreasing smooth radial cutoff \(\chi_0\) with the same plateaus. Set
\[
 k(r,n)=r\big[k_0+\chi_0(r)(\sqrt{h(n)}/s-k_0)\big],\qquad K(rn)=k(r,n)n.
\]
It is smooth and linear near the center, with \(k/r\ge k_0\) and \(\partial_r k\ge k_0\). It pulls the radial primitive back to \(A_h=k^2\alpha\), with positive square \(2(k/r)^3\partial_r k\,d^4x\). The preliminary cap \(A_c=J^*A_h\) has trace \(\Psi^*d(h\alpha)=b_e\).

The [one-cut collar argument](RETURN_E19_ONE_CUT_REPLAY_20261201.md#two-sided-matching-inverse-direction-and-gauge) then gives literal equality to \(A_e\) on an open overlap in the original coordinates. Indeed, for \(u=r-s\) the normal coefficients of \(dA_c\) and \(dA_e\) lie on the same positive side of the hyperplane defined by wedging with the common tangential trace. Their convex curvature path is positive at the cut and on a common thin band by compactness. The difference of the curvatures has a primitive vanishing on the cut, obtained by integrating the difference of the normal angular coefficients in \(u\). The cutoff Moser vector field for this path vanishes at the cut, fixes it pointwise, and its inverse pullback yields the full exterior curvature on a smaller open band. The remaining closed primitive difference is exact on the band by \(H^1(S^3;\mathbb R)=0\). A cutoff of its primitive function gives equality of the actual one-forms there. This filling uses both the matched tangential trace and the actual positive two-sided exterior germ. Equality of trace flux alone supplies neither premise.

## A nonidentity exit map at the exact Hopf flux

In the native angular marking use \(w=x+iy\), \(q_w=|w|^2\), and
\[
 n=(\sqrt{1-q_w}\,e^{it},e^{it}w),\qquad
 \alpha=\tfrac12(dt+x\,dy-y\,dx),\qquad
 d\alpha=dx\wedge dy,\qquad \nu=dt\wedge dx\wedge dy.
\]
These formulas follow from \(\alpha=\tfrac12\operatorname{Im}(\bar z_1dz_1+\bar z_2dz_2)\) and \(2\alpha\wedge d\alpha=\nu\). Take \(a=1/128\), \(R_b=2a\), \(T=2a\) and the closed box \(|w|\le R_b\), \(-T\le t\le T\). The angular distance to \(e_1\) is at most \(|t|+\arcsin|w|\le T+\arcsin R_b<6a<1/16\), using the Hopf rotation arc followed by the constant-\(t\) meridian. Use this box inside the original angular disk, with physical entry at \(t=-T\).

Let \(\beta_*(v)=e^{-1/v}\) for \(v>0\) and zero otherwise. For \(u=q_w/R_b^2\) use \(f_+(q_w)=\beta_*(1-4u)\), \(f_-(q_w)=\beta_*(u-1/2)\beta_*(3/4-u)\), and
\[
 f=f_+-\frac{\int_0^{R_b^2}f_+(q)\,dq}{\int_0^{R_b^2}f_-(q)\,dq}f_-.
\]
Thus \(f'<0\) and \(f>0\) on \(0\le q_w<R_b^2/4\), \(f=0\) near the side and \(\int_0^{R_b^2}f(q)\,dq=0\). Set \(g(t)=\beta_*(t/T+3/4)\beta_*(-t/T-1/4)\), a nonnegative bump supported away from both ends. For \(\varepsilon>0\) put
\[
 k_\varepsilon(t,q_w)=\sqrt{1+\varepsilon g(t) f(q_w)},\qquad
 h=s^2 k_\varepsilon .
\]
Extend \(h=s^2\) off the box. To fix one member, take
\[
 \varepsilon=\frac{1}{8\big(1+\|g\|_\infty(\|f\|_\infty+\|q_w f'\|_\infty)+\|f'\|_\infty\int_{-T}^Tg(t)\,dt\big)}.
\]
This choice satisfies
\[
 \varepsilon\|g\|_\infty\big(\|f\|_\infty+\|q_w f'\|_\infty\big)<\tfrac14,
 \qquad \tfrac23\varepsilon \|f'\|_\infty\int_{-T}^T g(t)\,dt<\pi.
\]
Then \(k_\varepsilon>0\), and, with \(k=k_\varepsilon\) in the following formulas, \(k+q_w k_q=(1+\varepsilon gf+\varepsilon gq_wf'/2)/k>0\). This gives strict forward traversal for \(b_h\). In polar coordinates \(w=\sqrt{q_w}e^{i\varphi}\) away from the axis the full trace is
\[
 b_h=\frac{s^2}{2}\big[k_q\,dq_w\wedge dt + (k+q_w k_q)\,dq_w\wedge d\varphi + q_w k_t\,dt\wedge d\varphi\big].
\]
The transverse area on the entry disk is exactly \(s^2dx\wedge dy\). Writing the kernel with \(dt=1\) gives
\[
 \dot q_w=-\frac{q_w k_t}{k+q_wk_q},\qquad
 \dot\varphi=-\frac{k_q}{k+q_w k_q},\qquad
 \frac{d}{dt}(q_w k)=0.
\]
For each entry label \(q_0\), let \(q(t;q_0)\) be the unique root of \(q k(t,q)=q_0\). Existence on the full disk follows from strict radial monotonicity and the endpoint values \(0,R_b^2\). It gives the full marked flow, with \(\varphi(t)=\varphi(-T)-\int_{-T}^t [k_q/(k+q_w k_q)]\!(v,q(v;q_0))\,dv\). This flow is smooth in Cartesian disk variables through the axis since the cylinder two-form is smooth, its Cartesian disk coefficient is strictly positive and normalization to \(dt=1\) is smooth. The side is fixed in the disk coordinates throughout. At exit \(q(T;q_0)=q_0\), and the disk map is
\[
 P_h(w)=e^{i\Delta(|w|^2)}w,\qquad
 \Delta(q_0)=-\int_{-T}^{T}\frac{k_q}{k+q_w k_q}(t,q(t;q_0))\,dt .
\]
For \(q_0\in(0,R_b^2/4)\), the root lies in \((0,q_0]\) since \(k(t,q_0)\ge1\). The integrand defining \(\Delta\) is positive wherever \(g>0\) and its absolute integral is bounded by \(\tfrac23\varepsilon\|f'\|_\infty\int g<\pi\). Thus \(P_h\) is nonidentity. It preserves the entry area since it is a rotation by a function of radius and extends as the identity near the side. The end and side primitive germs are exactly those of \(s^2\alpha\). The flux is
\[
 \int_{S^3} (h\alpha)\wedge d(h\alpha)
 =\tfrac12s^4\int_{S^3}\nu+\tfrac12s^4\varepsilon\int_Q g(t)f(|w|^2)\,dt\,dx\,dy
 =\pi^2s^4.
\]
The last integral vanishes since \(\int_{|w|\le R_b}f(|w|^2)\,dx\,dy=\pi\int_0^{R_b^2}f(q)\,dq\). The whole-sphere identity also gives the Hopf value on the free disk by subtracting the common complementary integral.

The Hopf trace itself has identity exit in this marking, so the criterion excludes a relative comparison to that trace on this box.

For a distinct incoming trace with the same scattering, choose \(\widetilde g(t)=g(-t)\) and define \(L_\delta(w,t)=(w+\delta f(q_w)\widetilde g(t),t)\), with the displacement real. Set \(\delta=[4(1+\|\widetilde g\|_\infty\|D_w(f(q_w))\|_\infty)]^{-1}\). Scaling \(\delta\) gives a smooth relative disk isotopy by the preceding convex estimate and extends by identity to the sphere. Take \(b_e=L_\delta^* b_h\). For the common entry marking, its flow coordinates at fixed physical \(t\) are \(L_\delta^{-1}\Phi_h\). The marked entry maps are \(w\mapsto(w,-T)\) and the exit maps are \(w\mapsto(e^{i\Delta(|w|^2)}w,T)\) for both traces, with area \(s^2dx\wedge dy\) and identical side and end germs. These traces differ, since on the disjoint \(\widetilde g\) band \(b_h=s^2dx\wedge dy\), while its pullback has \(dt\wedge dy\) coefficient \(s^2\delta f(q_w)\widetilde g'(t)\), nonzero at \(w=0\) for some \(t\). The trace comparison is the explicitly isotopic \(L_\delta\). On \(7s/8<r<9s/8\) take \(A_e=J_L^*((r^2/s^2)h\alpha)\), where \(J_L(rn)=rL_\delta(n)\). This is a positive exact two-sided exterior germ by the positive radial graph calculation with \(k(r,n)=r\sqrt{h(n)}/s\). Its side and end primitives are the full Hopf germ \(r^2\alpha\), and its flux agrees with the graph flux by change of variables. This is an ordinary-coordinate example on the native product box, conditional as a comparison on any given global native exterior.

## Data from the periodic germ

For the tube in the request, \(v=|w|-a\) and \(u=r/s-1\), so positive four-volume is \(r^3s(a+v)\,du\wedge dt\wedge dv\wedge d\varphi\). The positive choice of full primitive and curvature is
\[
 A_T=s^2[(u-1)d\varphi-v\,dt],\qquad
 F_T=s^2(du\wedge d\varphi-dv\wedge dt),\qquad
 F_T^2=2s^4du\wedge dt\wedge dv\wedge d\varphi.
\]
At the cut \(b_T=s^2dt\wedge dv\) and its oriented kernel is the positive \(\partial_\varphi\) direction because \(\nu=(a+v)dt\wedge dv\wedge d\varphi\). A local disk \(\varphi=\mathrm{constant}\) has full area \(s^2dt\wedge dv\) and identity first return under a turn of length \(2\pi\) for the field \(\partial_\varphi\). This is return on an internal section. The closed core prevents a traversal parametrization of any box containing it off the end faces. In particular it prevents the existence of the required whole-box entry and exit data, even if the trace outside the tube matches the Hopf trace on the side and end germs of a proposed box.

The same primitive also supplies a global comparison obstruction if E29 realizes the tube on the actual sphere. The action on the positively oriented closed core is \(-2\pi s^2\). Every primitive of the full trace on \(S^3\) has that same action by \(H^1(S^3;\mathbb R)=0\). A primitive \(a_b\) with \(a_b\wedge b>0\) must have strictly positive action on every positively oriented periodic characteristic since \(a_b\wedge b=a_b(Y)\nu\) for \(\iota_Y\nu=b\). A positive graph trace has such a primitive \(h\alpha\), and an orientation-preserving angular diffeomorphism preserves this property. The E18 pinching bound also furnishes such a primitive by its averaged-primitive contact estimate. Thus the realized periodic germ would exclude both comparisons, including after an orientation-preserving angular change, independently of the total Hopf flux. The conclusion concerns these trace comparison criteria. General positive exact filling of the trace remains a separate question.

The affirmative criterion and example are independent of E29 existence. For E22 on a native exterior, the remaining affirmative input is one actual traversing trace with the full prescribed end and side germs, full entry area, matched exit map, and verified angular extension, or a different verified cut test. The tube supplies its own full local germ and return data under E29's premise.
