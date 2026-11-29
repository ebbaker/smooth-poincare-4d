# LCP-E32 · One primitive on the whole moving boundary

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E32 request][request] specifies a bounded Sol 6.2/ultra author. Actual serving model and effort are unavailable. Working base `7d7a0b949290` with the uncommitted B20–B22 inputs and [E30 continuation][return]. The argument below is a perturbation theorem for a specified jointly smooth family, applied to the actual translated Gerig spheres.

**Result.** Near the critical boundary there is a smooth exact correction whose evaluation on the physical positive characteristic has its global minimum precisely on the continued orbit. The minimum is its time-mean action \(c_b\), which is also the smallest invariant mean. The sole minimizing invariant probability is the continued orbit probability. The baseline covector vanishing follows from transverse stationarity and nondegeneracy of the return.

## Hypotheses and holonomy

Work on one closed smooth three-manifold \(H\) with a jointly smooth family \((K_b,\alpha_b)\) on a parameter neighborhood of \(0\in\mathbb R^m\), where \(\iota_{K_b}d\alpha_b=0\). A smooth global boundary parametrization transports moving boundaries to this fixed \(H\), including the chosen positive field with its original time. Set \(G_b=\alpha_b(K_b)\). Suppose that \(K_0\) has a simple periodic orbit \(\gamma_0\) whose transverse first return has no multiplier \(1\). Suppose that \(G_0=c_0\) on \(\gamma_0\), \(G_0>c_0\) elsewhere, and the Hessian of \(G_0\) in normal directions on \(\gamma_0\) is positive definite. The critical-rim hypothesis has \(c_0=0\). The local minimum gives \(dG_0=0\) along the orbit. Differentiating this vanishing tangentially makes the Hessian a form on \(TH/T\gamma_0\). Smoothness and compactness give a strict uniform normal Hessian margin in any fixed smooth tubular chart. If a good baseline primitive was supplied independently and differs from \(\alpha_0\) by an exact form, add that same exact form to the whole family before using the argument. On a sphere any two primitives of the same baseline two-form differ in this way.

Write \(p_b\in\Sigma\) for the continued fixed point on a local transverse section, \(P_b\) for the first return, \(T_b(x)>0\) for its physical time and \(L_b=T_b(p_b)\). Smooth flow dependence and the implicit function theorem give a smooth \(p_b,L_b\) near \(b=0\). Quantified radii for these choices are below. Let
\[
 c_b=\frac{1}{L_b}\int_0^{L_b}G_b(\Phi_t^b p_b)\,dt
     =\frac{1}{L_b}\int_{\gamma_b}\alpha_b .
\]
The change of variables \(t=L_b u\) shows smooth dependence on \(b\) despite the moving time interval. For \(v\in T_{p_b}\Sigma\), differentiation of the return gives
\[
 DP_b v=D\Phi_{L_b}^b v+K_b(p_b)D T_b v.
\]
Thus on \(\mathbb RK_b\oplus T_{p_b}\Sigma\) the full-period flow derivative has upper right block \(-D T_b\), lower right block \(DP_b\), and acts as the identity on \(K_b\). The unique covector with value \(1\) on \(K_b\) fixed by its pullback is the row
\[
 \tau_{b,p_b}=\bigl(1,\ D T_b(DP_b-I)^{-1}\bigr).
\]
All derivatives in this expression are at \(p_b\). Transport by the inverse flow derivative defines \(\tau_b\) as full covectors all along \(\gamma_b\). The fixed-covector identity closes the transport smoothly over one period, and \(\tau_b(K_b)=1\) throughout. This argument uses nondegeneracy of the simple return and applies with elliptic or hyperbolic normal multipliers.

Cartan's formula gives \(\mathcal L_{K_b}\alpha_b=dG_b\). At the baseline, \(dG_0=0\) along the orbit, so \(\alpha_0|_{\gamma_0}\), viewed as a section of \(T^*H|_{\gamma_0}\), is invariant under this transport. It has value \(c_0\) on \(K_0\). Subtracting \(c_0\tau_0\) leaves an invariant covector annihilating \(K_0\), which is zero by \(DP_0-I\) invertible. Therefore \(\alpha_0|_{\gamma_0}=c_0\tau_0\). In particular a full nonzero covector at a baseline zero of \(G_0\) is incompatible with these hypotheses. The only inputs for this particular inference are \(\iota_{K_0}d\alpha_0=0\), stationarity \(dG_0=0\) along the orbit, and the absence of invariant transverse covectors. Merely prescribing \(G_0=0\) along the orbit gives no transverse stationarity.

## The exact correction

Use tubular coordinates \(\Psi_0(\theta,y)\) for the initial orbit with \(0\le\theta\le2\pi\) oriented along \(K_0\) and section \(\theta=0\). Coordinates can be taken in an orthonormal frame on the normal disk bundle over the angular interval with constant orthogonal gluing at its ends. In an oriented \(H\) a periodic normal frame also exists. In a sufficiently small fixed tube, \(K_b^\theta>0\). The continued orbit is the smooth graph \(y=\Gamma_b(\theta)\). Set \(\Psi_b(\theta,z)=\Psi_0(\theta,\Gamma_b(\theta)+z)\) and use \(K_b^\theta,K_b^z\) for the components in this adapted chart. Then \(K_b^z(\theta,0)=0\).

Put \(s_b=c_b\tau_b-\alpha_b|_{\gamma_b}\), a section of \(T^*H|_{\gamma_b}\). Its tangential integral is zero since \(s_b(K_b)=c_b-G_b\). In the adapted coordinates its components on the orbit are \(A_b(\theta)\,d\theta+N_b(\theta)\,dz\), with \(N_b\) a row on the normal fiber. Define
\[
 u_b(\theta)=\int_0^\theta A_b(\varphi)\,d\varphi,\qquad
 w_b(\theta,z)=u_b(\theta)+N_b(\theta)z .
\]
The integral over a full angular circuit vanishes, so \(u_b\) is smooth and periodic. The normal pairing respects any orthogonal gluing of the chart. Thus \(dw_b|_{z=0}=s_b\). Let \(0\le\chi\le1\) be a fixed smooth cutoff on nonnegative radii, equal to one on \([0,1]\) and zero on \([2,\infty)\). Use the single function \(f_b=\chi(|z|/r)w_b\) in the adapted chart and zero outside it. Its support is contained in the compact tube \(|z|\le2r\), chosen strictly inside the chart. This extends smoothly to all of \(H\) and is jointly smooth in \(b\). Since \(s_0=0\), the chosen constants give \(f_0=0\).

Write \(\widehat\alpha_b=\alpha_b+df_b\) and \(\widehat G_b=\widehat\alpha_b(K_b)\). On the continued orbit \(\widehat\alpha_b=c_b\tau_b\), so \(\widehat G_b=c_b\). Because the whole restriction of this covector is invariant under the full flow derivative, \(\mathcal L_{K_b}\widehat\alpha_b=0\) on the orbit. The Lie derivative restricted to the orbit depends only on that transported section, including when it is evaluated on transverse vectors. Cartan's formula, using \(d\widehat\alpha_b=d\alpha_b\), now gives \(d\widehat G_b=0\) on the entire orbit. When \(c_b=0\) the corrected primitive itself is the zero covector there.

## Quantified tubes and cutoff bounds

All suprema below refer to one fixed input and compact domains, with Euclidean fiber norms in the tubular chart and compatible operator norms. Any rigorous upper bounds on the suprema suffice. A smaller parameter ball is always allowed. Write \(D=2\pi\) for the angular circuit length. Fix the original chart on \(|y|\le R_0\) and a closed parameter ball of radius \(\delta_{\rm ch}>0\) where \(K_b^\theta>0\) there. These domains can be selected by shrinking around \(K_0^\theta(\theta,0)>0\), using bounds for its normal and parameter derivatives. On the original chart set \(V_b=K_b^y/K_b^\theta\), \(\Omega=\sup\|D_y V_b\|\), \(J=\sup\|D_b V_b\|\). Since \(V_0(\theta,0)=0\), solutions starting at \(y_0\) satisfy
\[
 |y(\theta)|\le e^{\Omega\theta}(|y_0|+\theta J|b|),\qquad 0\le\theta\le D,
\]
as long as they are in the chart. Choose \(s>0\) and \(0<\delta_{\rm ret}\le\delta_{\rm ch}\) with \(e^{D\Omega}(s+DJ\delta_{\rm ret})<R_0/2\). This proves existence of the complete return and its smooth time on \(|y_0|\le s\), \(|b|\le\delta_{\rm ret}\). Orthogonal frame gluing, if needed, is included in the returned coordinate.

For a concrete continuation neighborhood set \(F(b,q)=P_b(q)-q\) and \(M=D_qF(0,0)\). On the last box take bounds \(C_x,C_b,C_0\) respectively for \(\|M^{-1}\|\|D_q^2F\|\), \(\|M^{-1}\|\|D_bD_qF\|\), and \(\|M^{-1}\|\|D_bF(b,0)\|\). Choose \(0<q_0\le s\), \(0<\delta_1\le\delta_{\rm ret}\) with
\[
 C_x q_0\le\tfrac14,\qquad C_b\delta_1\le\tfrac14,\qquad C_0\delta_1\le q_0/4.
\]
Then \(q\mapsto q-M^{-1}F(b,q)\) is a contraction with constant at most \(1/2\) in the closed \(q_0\)-disk and maps it into itself. Consequently \(|p_b|\le2C_0|b|\) in these section coordinates, \(D_qF(b,p_b)\) is invertible, and the graph displacement satisfies
\[
 \sup_\theta |\Gamma_b(\theta)|\le C_\Gamma |b|,\qquad
 C_\Gamma=e^{D\Omega}(2C_0+DJ).
\]

Choose \(a>0\) with \(D_y^2(G_0\circ\Psi_0)(\theta,0)\ge2a I\). For \(M_3=\sup\|D_y^3(G_0\circ\Psi_0)\|\) on the baseline chart, take a positive radius
\[
 r\le\min\bigl(R_0/4,\ s/2,\ a/[2\max(1,M_3)]\bigr).
\]
Then this Hessian is at least \(3aI/2\) throughout \(|y|\le r\). Restrict the parameter ball to \(\delta_2\le\delta_1\) with \(C_\Gamma\delta_2\le r/2\), so the fixed tube of radius \(r/2\) is contained in the moving tube of radius \(r\). On the adapted chart define \(e_b=G_b\circ\Psi_b+K_bw_b\), using the adapted components of \(K_b\) in the derivative. This equals \(\widehat G_b\circ\Psi_b\) on \(|z|\le r\). Measure \(M_H=\sup\|D_bD_z^2 e_b\|\) there for \(|b|\le\delta_2\). Since \(w_0=0\), the choice \(|b|\le a/[2\max(1,M_H)]\) gives \(D_z^2 e_b\ge a I\). The zero normal derivative at \(z=0\) and Taylor's integral formula then give
\[
 \widehat G_b(\Psi_b(\theta,z))-c_b\ge\frac{a}{2}|z|^2,\qquad |z|\le r. \tag{1}
\]

For the exterior, take
\[
 m=\min_{H\setminus\Psi_0(\{|y|<r/2\})}(G_0-c_0)>0,\qquad
 C_E=\sup_{|b|\le\delta_2,x\in H}\|D_b(G_b(x)-c_b)\|.
\]
The derivative defining \(C_E\) is at fixed \(x\in H\) under the original global boundary transport. Let \(U,V\) bound \(|K_b^\theta|,|K_b^z|\) on the adapted tube \(|z|\le2r\), and \(A_1,N_0,N_1\) bound \(\|D_b A_b\|,\|D_b N_b\|,\|D_b\partial_\theta N_b\|\), respectively. Define \(B_f=DA_1+2rN_0\), and let \(C_\chi=\sup|\chi'|\). Then
\[
 \|f_b\|_\infty\le B_f|b|,\qquad
 \|K_b f_b\|_\infty\le C_f|b|,\qquad
 C_f=U(A_1+2rN_1)+V N_0+(C_\chi V/r)B_f.
\]
The first two terms bound \(K_b w_b\) and the last pays for differentiating the radial cutoff. In particular the estimate includes the annulus \(r\le |z|\le2r\). With
\[
 \delta=\min\left(\delta_2,\frac{a}{2\max(1,M_H)},
                  \frac{m}{2\max(1,C_E+C_f)}\right)>0
\]
the complement of the moving radius-\(r\) tube has
\[
 \widehat G_b-c_b\ge m-(C_E+C_f)|b|\ge m/2,\qquad |b|\le\delta. \tag{2}
\]
Thus the two quantitative inequalities meet across the whole boundary. All constants depend on the specified family and fixed cutoff. This is a measured-supremum prescription with no numerical evaluations of parameter-derivative suprema.

## Returns, excursions and invariant means

On the adapted radius-\(r\) tube let \(L=\sup\|D_z(K_b^z/K_b^\theta)\|\). If a section point has \(|z_0|\le(r/2)e^{-DL}\), the angular differential equation and \(K_b^z(\theta,0)=0\) keep its entire one-circuit segment within \(|z|\le r/2\). On this segment one has the bounds \(e^{-L\theta}|z_0|\le |z(\theta)|\le e^{L\theta}|z_0|\), taking the starting phase to be zero. Since \(dt/d\theta\ge1/U\), (1) gives the local return inequality
\[
 I_b(x)-c_b T_b(x)+f_b(P_b x)-f_b(x)
 \ \ge\ \frac{a}{2U}\left(\int_0^D e^{-2L\theta}\,d\theta\right)|z_0|^2,
\]
where \(I_b(x)=\int_0^{T_b(x)}G_b(\Phi_t^b x)\,dt\). The subtracted term uses the actual return time at \(x\). The integral factor is \(D\) when \(L=0\). The exact endpoint terms telescope across successive returns.

For an arbitrary length-\(T\) trajectory \(x_t=\Phi_t^b x\), let \(E\subset[0,T]\) be the set of times outside the moving radius-\(r\) tube. Integrating (1) and (2) instead gives
\[
 \int_0^T(G_b(x_t)-c_b)\,dt
 \ \ge\ \frac{a}{2}\int_{[0,T]\setminus E}|z(x_t)|^2\,dt
       +\frac m2|E|-2B_f|b| .
\]
Indeed the gauge changes the whole integral by \(f_b(x_T)-f_b(x_0)\). The last term is a single endpoint charge even for arbitrarily many excursions or trajectories which miss the section. For any invariant probability \(\mu\), differentiating \(\int f_b\circ\Phi_t^b\,d\mu\) gives \(\int K_b f_b\,d\mu=0\). Hence \(\int G_b\,d\mu\ge c_b\), and equality requires support on the continued orbit by (1)–(2). The flow on that circle has one invariant probability, the normalized physical time measure, whose action is exactly \(c_b\). This also gives the infimum of trajectory mean actions, with uniform finite-time allowance \(2B_f|b|/T\) for the uncorrected primitive.

## Actual translated Gerig spheres

Take \(b=(d,h)\) on the fixed marked input, with \(\kappa,\epsilon>0\) and one finite \(\lambda=R_G/\sqrt\epsilon\ge100\). In scaled coordinates pull back by
\[
 (Z,W)\longmapsto \bigl(\sqrt{(2+h)/2}\,Z,\ \sqrt{(2+h)/2}\,W+d\bigr)
\]
from the centered sphere to \(|Z|^2+|W-d|^2=2+h\), with the marked ambient extension off the cap. Use the outward Euclidean surface volume of the *moving physical sphere* to determine the characteristic, and transport that field to \(H\). Near the critical sphere the actual ambient primitive in normalized coordinates, after removing its factor \(\kappa\epsilon^2\), is \(\alpha_{\rm rad}+\epsilon^{-1}\beta(Q/2)\alpha_{\rm std}\) with \(Q=|Z|^2+|W|^2\). Its derivative supplies the full matching contribution on the translated sphere, including \(\epsilon^{-1}d[\beta(Q/2)]\wedge\alpha_{\rm std}\). The cutoff is smooth and flat at the inner seam. This gives the jointly smooth family with \(\iota_{K_b}d\alpha_b=0\) on the transported sphere, including across the seam. [Gerig, Example 1.7][gerig] · [Taubes, §2, (2.5)–(2.7)][taubes] · [Exact matching and time convention][return]

The base chart can use \(\Psi_0(\theta,y)=(\sqrt{2-|y|^2}e^{i\theta},y)\). By E28 the baseline physical evaluation satisfies \(G_0\ge a_G |W|^2\) everywhere on the sphere for
\[
 a_G=\kappa^2\epsilon^{5/2}\sqrt2\,(\lambda^2/4-3/4)>0.
\]
Thus one may use \(a=a_G\) and \(m=a_G r^2/4\) as a lower bound for the exterior allowance. The factors arise from the physical primitive \(\kappa\epsilon^2\) and the physical characteristic \(\kappa\sqrt\epsilon\) after pullback by dilation. The return input supplies the simple nondegenerate orbit. [Critical-rim margin][rim] · [Translated return][return]

E30 gives a unique local tuning \(h(d)\) with zero action and positive radial derivative of the action at \((0,0)\). On its certified domain \(|d|\le d_0\) it gives \(0\le h(d)\le 2a_\lambda d^2\) with \(a_\lambda=1+4/(2\lambda^2-12)\). One positive translation compatible with the global bounds is
\[
 d_* = \min\left(d_0/2,\ \delta/4,\ \sqrt{\delta/(8a_\lambda)}\right),
 \qquad b_*=(d_*,h(d_*)).
\]
Then \(c_{b_*}=0\), and (1)–(2) give a single nonnegative primitive with zero full covector precisely on the minimizing orbit. The sphere stays on the same actual enclosing-ball family with the original cap, line and pole fixed. The correction extends to a function on a short collar by normal projection and a cutoff in the collar coordinate, preserving the ambient two-form. The repaired primitive meets E29's hypothesis for an outward displacement. An increase of \(h\) sufficiently close to the tuning curve also gives \(c_b>0\), since the action has positive \(h\)-derivative near the origin and the period is positive. At the same-radius negative control \(h=0\) with sufficiently small nonzero \(d\) from E30, the minimum is negative and the minimizing orbit obstructs positivity under every exact correction. These conclusions use the marked model and an actual smooth family about a qualifying baseline boundary. Existence of such a boundary on arbitrary smooth type remains open. [Translated action and tuning][return] · [Outward repair][repair]

[request]: ../research-progress/handoffs/REQUEST_E32_E33_GLOBAL_PRIMITIVE_20261129.md
[return]: E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[rim]: E28_CRITICAL_PRIMITIVE_20261129.md
[repair]: ../reviews/E29_OUTWARD_REPAIR_REPLAY_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
