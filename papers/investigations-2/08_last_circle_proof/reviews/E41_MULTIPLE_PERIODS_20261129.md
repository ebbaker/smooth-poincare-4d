# LCP-E41 · Simultaneous action repair on an enclosing sphere

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen packet][request] specifies bounded non-author GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Inputs are checkout `7d7a0b949290` and the uncommitted [round 23][register], with [E33's invariant-covector reconstruction][gauge], [E35's collar realization][collar], and [E37's bounded primitive][primitive] as checked predecessors. The argument uses the actual boundary and a fixed oriented parametrization by the unit round sphere. It applies to any ambient smooth type satisfying the stated boundary and collar hypotheses.

**Verdict.** The proposed simultaneous first-order repair formula holds. Its dual uses nonnegative weights on the whole vector of signed deficits. A fixed smooth correction with strictly positive period slack gives one positive contact primitive through a sum of disjoint local exact gauges. A measured two-sided collar budget then realizes an actual enclosing contact boundary for the original ambient form.

## Fixed sphere, forms and price

Write \(H=S^3\) for the common parameter sphere with unit round metric, positive volume \(\nu\), and the original outward orientation. Let \(\omega_t\) be the reference boundary restriction, smooth up to \(t=0\), and let \(\iota_{X_t}\nu=\omega_t\). The rank is two on the reference spheres. Let \(\alpha_t\) be a smooth choice of primitive of \(\omega_t\) agreeing with the given \(\alpha_0\) at baseline. It can be chosen by applying a fixed linear right inverse to \(\omega_t-\omega_0\). Assume \(g_0=\alpha_0(X_0)\ge0\), with zero set exactly the finitely many disjoint simple periodic orbits \(\gamma_i\), \(1\le i\le n\). Each baseline transverse return has no eigenvalue one. The normal Hessian of \(g_0\) along each \(\gamma_i\) is positive definite, and \(g_0>0\) elsewhere.

Let \(\gamma_i(t)\) be the continuation on the reference sphere and \(A_i(t)=\int_{\gamma_i(t)}\alpha_t=a_i t+o(t)\). All orbits are oriented by the respective positive characteristics. Let \(\mathcal X\) be the space of smooth closed two-forms on \(H\) with norm \(\|\cdot\|=\|\cdot\|_{\infty,\mathrm{comass}}\). All these forms are exact. For \(\eta\in\mathcal X\) define \(L_i\eta=\int_{\gamma_i} b\) with \(\mathrm d b=\eta\). This does not depend on \(b\) because \(H^1(H;\mathbb R)=0\). In particular \(L_i\) is bounded by \(C_H\operatorname{length}(\gamma_i)\) with any bounded-primitive constant \(C_H\) on the fixed metric. E37 gives \(C_H=4/\pi\). Define
\[
 \Delta(t)=\inf_{\lambda\wedge\mathrm d\lambda>0}\|\mathrm d\lambda-\omega_t\|,
 \qquad
 V=\inf\{\,\|\eta\|:\ \eta\in\mathcal X,\ L_i\eta\ge -a_i\text{ for every }i\,\}.
\]
The positive contact condition is in the fixed outward orientation. The conclusion is
\[
 \lim_{t\downarrow0}\frac{\Delta(t)}t
 =V
 =\max_{\substack{p_i\ge0\\ \|\sum_i p_iL_i\|_{\mathcal X^*}\le 1}}
       \left(-\sum_i p_i a_i\right).
 \tag{1}
\]
If the zero set is empty, positivity of \(\alpha_t(X_t)\) persists and both sides are zero.

For later use, choose disjoint small product tubes about the baseline orbits and oriented angles \(\theta_i\in\mathbb R/\mathbb Z\). With \(\xi_i=1\) near \(\gamma_i\) and supported in its tube, extend \(\xi_i\,\mathrm d\theta_i\) by zero to a smooth one-form. Set \(\zeta_i=\mathrm d(\xi_i\,\mathrm d\theta_i)\). Then \(L_j\zeta_i=\delta_{ij}\). Thus \(L=(L_i)\) is onto and the feasible infimum in (1) is finite. The specific direction \(\zeta=\sum_i\zeta_i\) increases every baseline period at rate one. This exhibits feasibility and allows strict slack at arbitrarily small extra norm.

## Lower bound with \(C^0\) perturbations

Fix a sufficiently small interval of \(t\)'s and write \(\delta=\mathrm d\lambda-\omega_t\) for any smooth contact trial. Let \(e=\|\delta\|\). For small \(t,e\), the characteristic of \(\omega_t+\delta\) is uniformly \(O(e)\)-close to \(X_t\); this is an algebraic consequence of contraction into \(\nu\). Work in a fixed product tube for each \(\gamma_i\) with positive angular velocity, and a sufficiently small transverse disk around its marked point. The reference return \(P_{i,t}\) is smooth jointly in \(t\) and the section point, and has the continued fixed point \(x_i(t)\). In the fixed section coordinates there is a uniform \(c_i>0\) with
\[
 |x-P_{i,t}(x)|\ge c_i|x-x_i(t)|
\]
on the small disk. To see this, bound the operator norm of the derivative of \(x-P_{i,t}(x)\) minus its invertible baseline derivative by half the baseline least singular value and integrate along the line segment from \(x_i(t)\).

On the smaller common tube, positive angular speed stays bounded from zero. The angular ODE for the perturbed field differs uniformly by \(O(e)\) from the reference angular ODE. Grönwall's estimate uses the Lipschitz constant of the smooth reference ODE on the fixed compact tube. Start in the small disk where the reference graphs stay in the tube with positive distance to its edge during one turn. The estimate and an exit-time argument keep the perturbed graphs in the tube for the same turn and give \(\|P_{i,t,\delta}-P_{i,t}\|_{C^0}=O(e)\). The degree of \(\operatorname{Id}-P_{i,t}\) on the disk is \(\pm1\) by nondegeneracy, and stays unchanged for the perturbed return by uniform closeness on the disk boundary. A fixed point \(x_{i,\delta}(t)\) therefore exists. The displayed lower bound gives \(|x_{i,\delta}(t)-x_i(t)|=O(e)\). By the same ODE estimate the two angular orbit graphs are \(O(e)\)-close in \(C^0\). Their angular derivatives are \(O(e)\)-close too, by comparison of the right sides at the two graphs. The estimates are uniform for sufficiently small \(t,e\), independent of derivatives of the trial \(\delta\).

Interpolate the two graphs in the normal coordinates at each angle. On the resulting oriented ribbon from \(\gamma_i(t)\) to the perturbed orbit \(\gamma_{i,\delta}(t)\), the normal interpolation tangent is \(O(e)\). The angular tangent differs from that of the reference orbit by \(O(e)\). In these tube coordinates the reference orbit tangent is in the kernel of \(\omega_t\), so replacing the two-form coefficient and the angular tangent by their reference values makes the \(\omega_t\) pairing vanish. Smoothness of \(\omega_t\) gives an \(O(e^2)\) bound for its integral on the ribbon. The integral of \(\delta\) on the ribbon is also \(O(e^2)\), by the comass bound and its \(O(e)\) area. A second ribbon from \(\gamma_i\) to \(\gamma_i(t)\), now for \(\delta\) alone, has area \(O(t)\) by smooth dependence of the reference orbits. Stokes and gauge invariance of closed-curve integrals therefore give
\[
 \int_{\gamma_{i,\delta}(t)}\lambda
    =A_i(t)+L_i\delta+O(e^2+te).
 \tag{2}
\]
This is the estimate that prevents rapidly varying trial derivatives from producing a linear reference-action gain by root drift.

The action on the left of (2) is positive since \(\lambda\wedge\mathrm d\lambda=\lambda(X_{t,\delta})\nu>0\). The upper construction below gives \(\Delta(t)=O(t)\). Choose feasible contact trials with \(e\le\Delta(t)+t^2\). Dividing (2) by \(t\) shows \(L_i(\delta/t)\ge -a_i-o(1)\) for every \(i\). There are finitely many \(i\), so adding \(o(1)\zeta\) with a nonnegative coefficient restores exact feasibility at \(o(1)\) extra norm. This proves the liminf in (1) directly without a compactness assumption on near-minimizing trials.

## Upper bound with one smooth gauge

For any \(\varepsilon>0\), choose a smooth feasible \(\eta\) within \(\varepsilon\) of \(V\) and, by adding a small positive multiple of \(\zeta\), arrange strict \(a_i+L_i\eta>0\) for all \(i\) at a further norm cost at most \(\varepsilon\). Fix this direction before sending \(t\) to zero. Take the fixed smooth primitive \(b=R\eta\) given by the bounded right inverse. The actual trial derivative is \(\widehat\omega_t=\omega_t+t\eta\), with primitive \(\beta_t=\alpha_t+t b\) and positive characteristic \(\widehat X_t\). Smoothness gives continued nondegenerate simple orbits \(\widehat\gamma_i(t)\) and periods \(\widehat P_i(t)>0\). At first order their actions are \((a_i+L_i\eta)t+o(t)\). Indeed the first variation of a closed-curve action pairs the orbit velocity with its characteristic tangent in \(\omega_0\), which vanishes, leaving only the derivative of the primitive. Hence their means \(m_i(t)=\widehat P_i(t)^{-1}\int_{\widehat\gamma_i(t)}\beta_t\) are positive for sufficiently small positive \(t\).

For each continued orbit consider the derivative \(T_i\) of its fixed-time \(\widehat P_i(t)\) flow at a marked point. It fixes \(\widehat X_t\) and induces the transverse return derivative on the quotient by the flow direction. As the latter has no eigenvalue one, \(\operatorname{im}(T_i-I)\) is a two-plane complementary to the flow direction. There is a unique invariant covector annihilating that plane and evaluating to one on \(\widehat X_t\). Flow transport defines the corresponding periodic covector \(\tau_i\) along the orbit, smoothly in \(t\). At baseline \(g_0=\mathrm d g_0=0\) on each orbit, and \(\mathcal L_{X_0}\alpha_0=\mathrm d g_0\). Thus the restriction of \(\alpha_0\) to \(TH\) along each orbit is an invariant covector annihilating \(X_0\). It vanishes by the same transverse nondegeneracy.

Prescribe \(\mathrm d f_i=m_i(t)\tau_i-\beta_t\) along \(\widehat\gamma_i(t)\). Its tangential period is zero, so it is the differential of one smooth function on a tube along the orbit. Explicitly, in moving product coordinates \((s,y)\), \(s\in\mathbb R/\mathbb Z\), write the prescribed covector \(u_i(s)\,\mathrm ds+\ell_i(s)\,\mathrm dy\) at \(y=0\). Use
\[
 f_i(s,y)=\chi_i(y)\left[\int_0^s u_i(v)\,dv+\ell_i(s)y\right]
\]
with a cutoff equal to one on an inner tube and supported inside disjoint outer tubes. The angular integral is periodic. The functions extend smoothly by zero on \(H\) and are zero at \(t=0\) since the prescribed covectors vanish then. The single global trial primitive is
\[
 \lambda_t=\beta_t+\mathrm d\!\left(\sum_i f_i\right).
\]
Its evaluation on \(\widehat X_t\) equals \(m_i(t)\) on orbit \(i\) and has zero differential there. This follows from Cartan's identity \(\mathrm d(\lambda_t(\widehat X_t))=\mathcal L_{\widehat X_t}\lambda_t\), evaluated along the orbit using the invariant covector \(m_i(t)\tau_i\). Thus transverse linear errors vanish even when the periods and time parametrizations vary.

Choose fixed disjoint inner radii \(r_i>0\) such that the baseline Hessian in the tube coordinates is at least \(M_i I\), \(M_i>0\), and let \(b_*>0\) be the baseline minimum on their closed complement. Identify the moving tubes and their complement by a smooth small isotopy. On compact sets let \(C_i\) bound the parameter derivative of the transverse Hessian and let \(C_*\) bound the parameter derivative of the evaluation on the complement. For \(t\) within the smooth continuation regime with \(t C_i<M_i/2\) and \(t C_*<b_*/2\), Taylor's integral formula gives
\[
 \lambda_t(\widehat X_t)\ \ge\
 \begin{cases}
 m_i(t)+(M_i/4)|y|^2 & \text{on inner tube }i,\\[2pt]
 b_*/2 & \text{on the closed complement}.
 \end{cases}
\]
All cutoff and moving-direction contributions are included in the compact suprema. Therefore \(\lambda_t\) is positive contact on the entire sphere, including for trajectories between the tubes or away from them. Its derivative is exactly \(\omega_t+t\eta\). Taking the limsup with this fixed smooth direction and then \(\varepsilon\downarrow0\) proves the upper bound. The asymptotic cost requires no uniform smoothness of a sequence of directions approaching \(V\).

## Signed period dual and actual collar

Define the quotient norm \(q(x)=\inf_{L\eta=x}\|\eta\|\) on \(\mathbb R^n\). Surjectivity and boundedness of \(L\) make it a finite norm, so \(q\) attains its minimum on the closed region \(x_i\ge-a_i\). Its dual norm is \(q^*(p)=\|\sum_i p_i L_i\|_{\mathcal X^*}\), since the image of the open unit ball of \(\mathcal X\) is the open \(q\)-unit ball. If the minimum \(V\) is positive, separate the open ball \(q(x)<V\) from the region \(x_i\ge-a_i\). Any separating linear form finite below on that region has \(p_i\ge0\). Normalize by \(q^*(p)\) and use a point of minimum norm in the region to get equality in (1). Conversely each allowed \(p\) gives the stated lower bound by duality. When \(V=0\), all \(a_i\ge0\) and the dual optimum is zero, realized by \(p=0\). Thus the constraints with \(a_i>0\) enter with a negative right hand side. A chosen correction can decrease such a period, and the signed constraint tests whether the resulting period remains positive at first order. If all \(a_i>0\), the zero direction already has strict slack and \(\Delta(t)=0\) for all sufficiently small \(t>0\). The separate maximum \(\max_i (-a_i)_+/\|L_i\|\) is always a lower bound. The coupled dual determines whether it suffices. The local disjoint directions give another feasible upper bound, without identifying the minimizing cost.

For realization on a specified actual target, use a compact two-sided product collar of the ball \(B_t\) with coordinate \(r\in[-w,w]\) increasing outward. Pull back the original ambient form and let \(m_*(t)>0\) denote its minimum smallest singular value in \(dr^2+g_{\rm round}\). Use a measured cutoff \(\chi(r)=\widehat\chi(r/w)\) equal to one near zero and compactly supported in the given width. With the bounded primitive \(b=R\eta\), \(\|b\|\le C_H\|\eta\|\), extend the correction by \(t\chi(r)\pi^*b\). The sufficient path budget in that actual width is
\[
 t\|\eta\| C_\chi<m_*(t),\qquad
 C_\chi=\max_{[-w,w]}\sqrt{\chi(r)^2+C_H^2\chi'(r)^2}
 \ \le\ \sqrt{1+C_H^2\|\widehat\chi'\|_\infty^2/w^2}
\]
for \(0\le\widehat\chi\le1\). This is E37's pointwise comass estimate for the sum of horizontal and normal terms. The compactly supported inverse Moser isotopy of that path maps \(B_t\) to an actual smooth parametrized ball whose outward boundary restriction of the original form pulls back to \(\omega_t+t\eta\). The cap, end and all original zeros off the collar stay fixed, and the zeros remain enclosed. Near the transported boundary the primitive extends by the local collar primitive and the exact sum gauge already used above. If the family has a fixed compact collar with uniformly positive singular value, any fixed smooth strict trial meets the budget for sufficiently small \(t\). At a measured finite \(t\) the displayed inequality and the contact estimates supply the test on the actual ball and actual width. This construction is conditional on a known marginal boundary family of the stated kind on the smooth type in question.

[request]: ../research-progress/handoffs/REQUEST_E39_E42_SHARP_PERIOD_COST_20261129.md
[register]: ../research-progress/REGISTER.md#third-session--b21-before-the-translated-critical-return
[gauge]: E33_GLOBAL_PRIMITIVE_REPLAY_20261129.md
[collar]: E35_COLLAR_REALIZATION_20261129.md
[primitive]: E37_AVERAGED_PRIMITIVE_20261129.md
