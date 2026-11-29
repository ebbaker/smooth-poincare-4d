# LCP-E33 · Independent replay of the global primitive

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E33 request][request] specifies a bounded non-author GPT-6.2 Sol/ultra replay. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with working inputs [E28][rim] (`78c84c3a76ab`) and the [translated-boundary request][translated] (`1328d6c19cff`). This reconstruction uses the E28 baseline bound and independently checks the critical return. E32 was unread during reconstruction. The marked application uses the raw polynomial and actual first matching of the same Gerig form. [Gerig, Example 1.7][gerig] · [Taubes, §2, (2.2), (2.5)–(2.7)][taubes]

**Verdict.** The continued orbit attains the exact minimum time-mean action over all invariant probabilities. A single smooth exact correction on the entire boundary makes the evaluation equal to that minimum on the orbit and strictly larger elsewhere. It bounds every finite characteristic segment, including excursions and segments missing the local section. The baseline nonnegative evaluation and nondegeneracy already force the baseline tangential covector to vanish at the zero orbit. An ambient conormal component is immaterial to this conclusion.

## Holonomy and the exact correction

Identify all boundaries with one compact oriented smooth three-manifold \(H\) by their given smooth parametrizations. Let \(K_b\) be the chosen smooth family of nowhere zero characteristic fields in its fixed time convention and let \(\alpha_b\) be smooth with \(\iota_{K_b}d\alpha_b=0\). Write \(\Phi_b^t\) for the flow with \(b\) held fixed. Suppose a simple periodic orbit \(\gamma_0\) has transverse return derivative with no eigenvalue \(1\). Suppose \(G_0=\alpha_0(K_0)\) is constant \(c_0\) along \(\gamma_0\), strictly exceeds \(c_0\) elsewhere and has positive definite transverse Hessian there. The marginal case has \(c_0=0\). The fixed point of a local first return and its return time vary smoothly by the implicit function theorem. They give an embedded simple periodic orbit \(\gamma_b\) with period \(P_b>0\) and mean \(c_b=P_b^{-1}\int_{\gamma_b}\alpha_b\). The period is the first return of the continued orbit to a sufficiently small section, since the original embedded orbit misses that section outside the two short endpoint flow boxes. This remains true by compactness for the continued orbit.

At its marked point \(p_b\), set \(L_b=D\Phi_b^{P_b}(p_b)\), the **fixed-time** derivative. It fixes \(K_b(p_b)\). Its quotient by \(\mathbb R K_b(p_b)\) is the transverse return derivative, since the derivative of the return time adds a multiple of \(K_b\). Thus the two-plane \(E_b=\operatorname{im}(L_b-I)\) maps isomorphically onto the quotient. There is a unique covector with \(\tau_b(K_b)=1\) and \(\tau_b|_{E_b}=0\), which is \(L_b^*\)-invariant. Constant rank and transversality give smooth dependence on \(b\). Transport by the inverse derivative of the flow defines a smooth periodic covector along \(\gamma_b\) because its value closes under holonomy. The condition \(\tau_b(K_b)=1\) holds everywhere along the orbit. The construction specifies \(\tau_b\) only on the orbit.

For any primitive \(\zeta\) of \(d\alpha_b\), Cartan's formula on \(H\) gives
\[
 d\bigl(\zeta(K_b)\bigr)=\mathcal L_{K_b}\zeta .
\]
The right side along \(\gamma_b\) is determined by the covector values on that orbit, by differentiating the flow pullback there. At baseline \(dG_0=0\) along the entire minimum set. The boundary covector is therefore invariant under the flow derivative there, and \(\alpha_0|_{TH,\gamma_0}=c_0\tau_0\) by uniqueness. In particular a nonzero tangential covector at the zero-action minimum would contradict the hypotheses. The ambient covector may have any conormal component. If nondegeneracy were dropped, an invariant conormal to the orbit in the boundary could survive, and the fixed-time holonomy need not admit a covector normalized on \(K_b\). The argument uses the absence of the transverse eigenvalue \(1\), which permits elliptic as well as hyperbolic return derivatives.

Set \(\eta_b=c_b\tau_b-\alpha_b\) along the orbit. Its tangential period is \(c_bP_b-\int_{\gamma_b}\alpha_b=0\). Use a smooth family of tubular coordinates \((s,y)\) with \(s\in\mathbb R/\mathbb Z\), \(y\in\mathbb R^2\), and \(\partial_s\gamma_b=P_bK_b\). The oriented rank-two normal bundle over the orbit is trivial. Choose a smoothly varying frame and a fixed small tube radius. Write \(\eta_b=u_b(s)ds+\ell_b(s)dy\) on the zero section and set \(J_b(s)=\int_0^s u_b(v)\,dv\). It is smooth and periodic because the period vanishes. Choose a smooth radial cutoff \(\chi\) equal to one in the inner tube and zero near the outer edge. The single smooth function
\[
 f_b(s,y)=\chi(y)\bigl[J_b(s)+\ell_b(s)y\bigr]
\]
extends by zero. It satisfies \(df_b=\eta_b\) on the orbit and \(f_0=0\) identically. The corrected primitive \(\widetilde\alpha_b=\alpha_b+df_b\) equals \(c_b\tau_b\) as a boundary covector on \(\gamma_b\). Hence the corrected evaluation \(G_b=\widetilde\alpha_b(K_b)\) satisfies \(G_b=c_b\) and \(d_HG_b=0\) there. Smooth dependence includes derivatives in \(b\) and in the boundary coordinates. The time derivative of \(f_b\) on a trajectory of a fixed field is \(K_b f_b\).

## Bounds on the entire boundary

Write \(F_b=G_b-c_b\). Fix a small \(r>0\) so the cutoff equals one on \(|y|\le r\), and so \(D_y^2 F_0\ge m I\) on that tube for some \(m>0\). Put \(a=\min_{H\setminus U_0(r)}F_0>0\) for its open radius-\(r\) tube \(U_0(r)\). Align the tubes by a smooth family of diffeomorphisms \(\Psi_b\) equal to the identity at \(b=0\) and sending \(U_0(r)\) to \(U_b(r)\). Such a family follows by extending the velocity of the tubular embeddings with a cutoff in a larger tube and integrating it along each parameter ray. All ensuing bounds are on fixed compact sets. Let \(M_2\) bound the parameter derivative of the transverse Hessian in the tubular chart and \(M_0\) bound the parameter derivative of \(F_b\circ\Psi_b\) on the closed complement. On a compact parameter ball where the orbit and its charts are defined these are finite. Take
\[
 |b|<\min\{b_*,\ m/(2M_2),\ a/(2M_0)\},
\]
where \(b_*>0\) is within the chosen chart and parameter ball, and a zero denominator gives no restriction. Taylor's integral formula along radial fibers and the exterior comparison give
\[
 F_b\ge (m/4)|y|^2\quad\text{on } U_b(r),\qquad
 F_b\ge a/2\quad\text{on }H\setminus U_b(r).
\]
In particular \(M_0\) includes the cutoff charge. In the tubular coordinates the potentially adverse terms of \(K_b f_b\) are bounded in absolute value by
\[
 \|K_b\|\bigl[\|d\chi\|(\|J_b\|+R\|\ell_b\|)
             +\|u_b\|+R\|\partial_s\ell_b\|+\|\ell_b\|\bigr],
\]
using coordinate norms and the outer support radius \(R\). All the orbit coefficients in square brackets are \(O(|b|)\). The transverse Hessian bound uses derivatives through order three of \(f_b\) in the boundary variables. The suprema use the fixed support and transition width.

For any positive time \(T\) and initial point \(x\), the raw action satisfies
\[
 \int_0^T\alpha_b(K_b)(\Phi_b^t x)\,dt-c_bT
       +f_b(\Phi_b^T x)-f_b(x)
 =\int_0^T F_b(\Phi_b^t x)\,dt\ge0.
\]
The right side charges at least \(a/2\) per unit of time in the exterior and at least \((m/4)|y|^2\) per unit of time in the inner tube. The estimate holds for every duration and every number of section crossings. In the raw primitive the uniform possible loss is \(\operatorname{osc}_H f_b\), paid once for the endpoints of the entire trajectory. An invariant probability integrates \(K_b f_b\) to zero, so its mean is at least \(c_b\). Equality implies support on \(\gamma_b\) by the strict pointwise gap elsewhere. The only invariant probability on that single periodic orbit is normalized time measure, which realizes equality. Thus the exact infimum is attained and the minimizing probability is unique. The assertions refer to the given primitive and its exact gauges. On \(H=S^3\) all primitives of the same boundary form differ by an exact gauge.

## The return potential and its clock

For a smooth finite return branch \(p\mapsto P(p)=\Phi_b^{T(p)}p\) on a transverse section \(S\), let \(\mathcal A(p)=\int_0^{T(p)}\alpha_b(K_b)(\Phi_b^t p)\,dt\) and \(\lambda=\alpha_b|_{TS}\). Cartan's formula for fixed times and the endpoint derivative of \(T\) give \(d\mathcal A=P^*\lambda-\lambda\). The latter derivative contributes \(\alpha_b(K_b)(P(p))\,dT\) on both sides. In the corrected section primitive \(\widetilde\lambda=\lambda+d(f_b|_S)\), the centered potential and its derivative are
\[
 \mathcal A+f_b\circ P-f_b-c_bT\ge0,\qquad
 d(\mathcal A+f_b\circ P-f_b-c_bT)=P^*\widetilde\lambda-\widetilde\lambda-c_b\,dT.
\]
Consequently the period centering uses the actual return time \(T(p)\), even though the minimum mean is calculated with \(P_b\) on the fixed orbit. A quadratic bound for the local section \(s=0\) follows in the tubular chart. Where \(0<\nu\le ds(K_b)\le N\) and \(|\dot y|\le L|y|\), initial radius \(<r\exp(-L/\nu)\) ensures one \(s\)-turn remains in the inner tube. Its time is in \([1/N,1/\nu]\), and the centered corrected potential is bounded below by \((m/4)|y(0)|^2\int_0^{1/N}e^{-2Lt}\,dt\). The same finite-segment inequality applies to a branch that goes outside the tube, regardless of its return time, and to a trajectory with no return.

For a parameter variation on fixed \(H\), differentiation of \(A_b=\int_{\gamma_b}\alpha_b\) gives \(A'_b=\int_{\gamma_b}\partial_b\alpha_b\). The variation of the curve pairs its velocity with its characteristic tangent in \(d\alpha_b\), so that term vanishes. With an ambient primitive pulled back along the motion, \(\partial_b\alpha_b\) is the contraction of the ambient two-form by the motion velocity plus an exact form. Hence \(c'_b=(A'_b-c_bP'_b)/P_b\). This distinguishes a moving-level parameter derivative from the endpoint time derivative in the section formula.

## Check on the marked moving Gerig spheres

Use outward Euclidean surface volume, \((z,w)=\sqrt\epsilon(Z,W)\), \(\lambda=R_G/\sqrt\epsilon\ge100\) fixed and \(\kappa>0\) the multiplicative matching scale. At \(|Z|^2+|W|^2=2\) the cutoff \(\beta((|Z|^2+|W|^2)/2)\) is flat, so the actual first matching has the same linearization there. In normalized variables the positive characteristic on the centered sphere is \((\iota_{E/\sqrt2}\omega)^\sharp\) by self-duality. With \(\theta=\arg Z\) and \(Z=\sqrt{2-|W|^2}e^{i\theta}\), its linear transverse equation in angular time is
\[
 \frac{dW}{d\theta}=3iW-i\sqrt2\lambda e^{-i\theta}\bar W .
\]
Indeed the \(W\)-component of the contraction's dual is \(i[(|Z|^2-|W|^2-1)W-\overline{Z(\lambda W-\bar Z\bar W)}]/\sqrt2\) and \(\dot\theta=1/\sqrt2\) on the orbit. Substitution \(W=e^{-i\theta/2}U\) gives \(U'=(7i/2)U-i\sqrt2\lambda\bar U\), whose real eigenvalues are \(\pm\sqrt{2\lambda^2-49/4}\). The half-turn of the frame gives transverse return multipliers \(-\exp(\pm2\pi\sqrt{2\lambda^2-49/4})\). This checks nondegeneracy with the genuine matching at the critical rim. The physical field differs at baseline by the positive factor \(\kappa\sqrt\epsilon\), so the return map has the same multipliers. For the physical evaluation the [E28 bound][rim] gives \(G_0\ge k|W|^2\), where \(k=\kappa^2\epsilon^{5/2}\sqrt2(\lambda^2/4-3/4)>0\). With the baseline tube chart \(y=W\), one can take \(a\ge kr^2\) and shrink \(r\) until the transverse Hessian bound holds, using a third-derivative supremum in the fixed angular chart.

The affine identification of the translated and dilated spheres uses the original ambient form, including the entire term \(\epsilon^{-1}d(\beta(Q/2)\alpha_{\rm std})\) in normalized variables with \(Q=|Z|^2+|W|^2\). Its derivative can enter on a moved sphere. Smoothness on a compact box containing the entire original rim is sufficient for the parameter suprema above. For an explicit continuation box, let \(D\) be the derivative of the section fixed-point equation \(R_b(x)-x=0\) at \((0,0)\). Use a closed return disk of radius \(r_f\) and a parameter ball on which \(\|I-D^{-1}D_x(R_b-I)\|\le q<1\) and \(\|D^{-1}R_b(0)\|\le (1-q)r_f/2\). The map \(x\mapsto x-D^{-1}(R_b(x)-x)\) gives the unique fixed point in this disk by contraction. The return map is defined on a common small disk and box by finite-time smooth dependence and transversality through one positive angular circuit. The two inequalities can be achieved by shrinking these sets. This gives positive sizes in terms of measured suprema for the fixed matching. The suprema are unevaluated and depend on the chosen \(\lambda\) and matching cutoff.

At \(d=0\) and squared radius \(Q=2+h\), the continued planar action in physical units is \(\kappa\epsilon^2[\pi Q(Q-2)/2+\pi Q\beta(Q/2)/\epsilon]\). Its \(h\)-derivative at the rim is \(\pi\kappa\epsilon^2>0\). With \(A(d,h)=\int_{\gamma_{d,h}}\alpha_{d,h}\), the implicit function theorem gives the unique local tuning \(h(d)\) with \(A=0\). It is even by the \((Z,W)\mapsto(Z,-W)\) symmetry of the original matched form. For instance in any rectangle within the gauge bounds with \(\partial_h A\ge a_h>0\), radius-parameter half-width \(h_*>0\), and \(\sup|\partial_d A|=M_d\), choose a nonzero \(|d|<a_hh_* /(2M_d)\) within the rectangle. The action then has opposite signs at \(h=\pm h_*\) and yields an interior tuned radius. A zero \(M_d\) imposes no further bound. The entire-sphere correction works for all sufficiently small \((d,h)\). On the tuning it gives a nonnegative evaluation with zero tangential covector on the continued orbit. At fixed \(d\) a sufficiently short outward radial displacement of the actual ball then gives strict contact by the [outward collar argument][outward]. On the marked sphere the collar primitive and any fixed ambient primitive differ by an exact form on the sphere, since \(H^1(S^3;\mathbb R)=0\). Extending the combined gauge by a cutoff in a two-sided collar away from the cap and pole realizes a single ambient exact correction there. The arbitrary-type question is the construction of an actual enclosing boundary with the baseline quadratic minimum and positive exterior margin.

[request]: ../research-progress/handoffs/REQUEST_E32_E33_GLOBAL_PRIMITIVE_20261129.md
[translated]: ../research-progress/handoffs/REQUEST_E30_E31_TRANSLATED_CRITICAL_RETURN_20261129.md
[rim]: ../notes/E28_CRITICAL_PRIMITIVE_20261129.md
[outward]: E29_OUTWARD_REPAIR_REPLAY_20261129.md#outward-displacement-of-an-arbitrary-actual-enclosing-sphere
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
