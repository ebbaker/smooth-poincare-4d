# LCP-E25 · One controlled death in any neighborhood of the closed birth core

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E25 request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Input checkout `7d7a0b949290` with the [uncommitted round 14 decision][register]. The polynomial and coordinates come from Taubes's (2.2) and Gerig's Example 1.7. The square uses the wedge calculation of [E22][first].

**Result.** Let \(\Omega\) be a smooth closed two-form on an oriented smooth four-manifold, positive in square away from its only zero circle. Suppose an extending orientation-preserving ball chart identifies \(\Omega\) with \(\kappa\mu_G\) on the closed physical core \(q\le2\epsilon\), where \(\kappa>0\), \(\epsilon>0\) and \(R_G/\sqrt\epsilon\ge100\). In every neighborhood of that closed core the frozen primitive correction gives an exact deformation with one standard local death, after which the entire form is symplectic. A prescribed pole and cap outside the support retain their germs. The exterior needs to supply a smooth continuation of the given form into an arbitrarily thin collar.

## Profile, active set and constant region

Use the complex orientation, \(q=|z|^2+|w|^2\), \(\delta=\sqrt{2\epsilon}\), \(\sigma=dA_z+dA_w=d\alpha_{\mathrm{std}}\), with the standard radial primitive of [E22][first]. Write \(M=R_Gw-\bar z\bar w\) and
\[
 \mu_G=(q-2|w|^2-\epsilon)\sigma+\operatorname{Re}(iM\,dz\wedge dw).
\]
These are physical coordinates and \(\kappa\) multiplies the entire local formula. [Taubes, (2.2), (2.5) and (2.6)][taubes] · [Gerig, Example 1.7][gerig]

Take \(0<a<\epsilon/16\), \(k=\epsilon+a\), \(\eta=a/8\). Let \(\psi\) be the frozen nonnegative even smooth unit-mass kernel, with actual support radius \(\eta_K\le\eta\). Smooth the positive part \(\xi\mapsto\xi_+\) in its scalar argument \(\xi\), then evaluate at \(\xi=k-q/2\), giving \(h(q)=\int_{\mathbb R}\psi(v)(k-q/2-v)_+\,dv\). Convexity and the vanishing first moment give \(h\ge k-q/2\). Convolution also gives \(-1/2\le h'\le0\), with exact coincidence \(h=k-q/2\) for \(q\le2(k-\eta_K)\), and \(h=0\) exactly for \(q\ge2(k+\eta_K)\). In particular \(h(0)=k\), \(h(2\epsilon)=a\), and \(h\) is affine on the whole closed core. The conservative outer bound \(q_*=2(k+\eta)\) contains the support and satisfies \(q_*<(9/4)\epsilon\).

For \(0\le s\le k+2\eta\), let
\[
 \ell_s(q)=m_s(h(q)),\qquad m_s(H)=\int_0^H\zeta((s-v)/\eta)\,dv,
 \qquad C(s)=\int_0^s\zeta(v/\eta)\,dv.
\]
At \(s=0\) the correction vanishes. At each \(s>0\), \(\ell_s>0\) exactly where \(h>0\). In the region \(h\ge s\), \(\ell_s=C(s)\) is spatially constant. For \(0\le h\le s-\eta\), \(\ell_s=h\). In the intervening open band \(s-\eta<h<s\) with \(h>0\), the derivative \(\partial_Hm_s(h)=\zeta((s-h)/\eta)\) lies strictly between zero and one. In the entire region \(h<s\), \(\ell_s\ge h-\eta\), since the integrand is one through \(v=s-\eta\). At \(s=k+2\eta\), \(\ell_s=h\) everywhere.

The actual path is \(\Omega_s=\Omega+\kappa d(\ell_s\alpha_{\mathrm{std}})\). It is smooth and closed. For each \(s>0\) the support is exactly the closed radius-\(\sqrt{2(k+\eta_K)}\) ball, since where \(\ell_s>0\) the correction restricts to \(\kappa\ell_s\sigma\) on the complex line orthogonal to the radial complex line, and at the origin it is \(\kappa\ell_s(0)\sigma\). The correction has zero jets at the exterior seam. It preserves the given exterior form, all marks outside the support and the cohomology class. The frozen interval endpoints are the given \(\Omega\) and \(\Omega+\kappa d(h\alpha_{\mathrm{std}})\).

## Model square and a measured thin-collar bound

In the chart define the model path \(\widehat\Omega_s=\kappa(\mu_G+d(\ell_s\alpha_{\mathrm{std}}))\), and let \(u=|w|^2\). Define
\[
 p_s=-\partial_q\ell_s\in[0,1/2],\qquad
 L_s=q-\epsilon+\ell_s,\qquad F_s=L_s-qp_s.
\]
The cutoff term is \((\partial_q\ell_s)dq\wedge\alpha_{\mathrm{std}}\). Its two-form factor is decomposable of complex type \((1,1)\), with wedge product \(q\,dV\) against \(\sigma\) and zero against the mixed term. Thus at arbitrary \(w\), with Euclidean volume \(dV\),
\[
 \frac{\widehat\Omega_s^2}{2\kappa^2dV}
 =(L_s-2u)(F_s-2u)+|M|^2
 =L_sF_s-2u(L_s+F_s)+4u^2+|M|^2.
\]
Where \(h<s\), one has \(L_s\ge q/2+a-\eta\) and \(F_s\ge a-\eta=7a/8\), since \(\ell_s\ge h-\eta\ge k-q/2-\eta\). In the full shell \(2\epsilon\le q\le q_*\), \(L_s\ge\epsilon\). On its spatially constant region \(h\ge s\), \(p_s=0\) and \(F_s=L_s\ge\epsilon\). On the full shell \(0<F_s\le L_s\le q_* -\epsilon+a<3\epsilon/2\), using \(\ell_s\le h\le a\). Since \(|z|\le(3/2)\sqrt\epsilon\) throughout \(q\le q_*\), \(|M|^2\ge9604\epsilon u\). The annular bound is therefore
\[
 \frac{\widehat\Omega_s^2}{2\kappa^2dV}\ge \frac{7a\epsilon}{8}+9598\epsilon u.
\]
Inside the core in the region \(h<s\), the same estimate of the \(u\)-dependent terms applies because \(L_s\le q/2+a<3\epsilon/2\). The strictly positive term there is \(L_sF_s\ge(q/2+7a/8)(7a/8)\).

For singular values, view a two-form as a skew Euclidean linear map in physical Cartesian coordinates. In the shell \(|L_s-2u|\le(7/2)\epsilon\), \(qp_s\le(9/8)\epsilon\) and \(|M|\le2R_G\sqrt\epsilon\). Each standard self-dual block has operator norm equal to its coefficient, and \(dq\wedge\alpha_{\mathrm{std}}\) has operator norm \(q\). Thus the larger distinct skew singular value is at most \(\kappa(5\epsilon+2R_G\sqrt\epsilon)\). The product of the two distinct skew singular values equals the absolute Pfaffian, so a uniform lower bound for the smaller one is
\[
 \sigma_{\min}(\widehat\Omega_s)\ge c_*a,
 \qquad c_*:=\frac{7\kappa\epsilon}{8(5\epsilon+2R_G\sqrt\epsilon)}.
\]
At the endpoint on \(w=0,q=2\epsilon\), the diagonal plane coefficients are \(\kappa(\epsilon+a)\) and \(\kappa a\). The minimum over this whole shell and time interval is at most \(\kappa a\), so the lower bound has the actual order for fixed physical parameters.

To transfer the bound to the ambient form, choose a fixed radial collar of width \(b>0\) beyond \(r=\delta\), with its closure in the given chart and neighborhood. In those physical coordinates let \(E=\Omega-\kappa\mu_G\). The value and first radial derivative of \(E\) vanish at \(r=\delta\), by its smooth vanishing on the closed core. Measure \(J_2=\tfrac12\sup\|\partial_r^2E\|_{\rm op}\) on that fixed collar, taking derivatives of Cartesian coefficients along each radial ray. Then \(\|E\|_{\rm op}\le J_2(r-\delta)^2\). The enlarged region has \(r-\delta\le(a+\eta)/\delta=9a/(8\delta)\). It suffices to take
\[
 0<a<\min\left\{\epsilon/16,\ 8\delta b/9,\ \frac{32\delta^2c_*}{81J_2}\right\},
\]
where the last entry is dropped for \(J_2=0\). Then \(\|E\|_{\rm op}<c_*a/2\) on the active exterior shell, and \(\widehat\Omega_s+tE\), \(t\in[0,1]\), is nondegenerate there by the singular-value bound. Its square retains the model's positive sign by continuity. Beyond the support the original positive form supplies the exterior. This argument uses one measured bound from the actual initial collar, which can vary independently of \(a\).

## Zero trace and physical jets

In the core the physical form equals the model. In its constant region \(h\ge s\), it is exactly \(\kappa\mu_G\) with the birth parameter changed from \(\epsilon\) to \(\epsilon-C(s)\). There \(M=0\) precisely when \(w=0\). For \(s\ge\eta\), \(C(s)=s-\eta c_\zeta\), where \(c_\zeta=\int_0^1(1-\zeta(y))\,dy\in(0,1)\). The unique death time is \(s_*=\epsilon+\eta c_\zeta\), strictly inside the allowed interval. While \(C(s)\le\epsilon\), the candidate zero with \(q=\epsilon-C(s)\) lies in the strict constant region, because
\[
 h(q)-s=\epsilon+a-q/2-s\ge q/2+a-\eta>0,
\]
using \(s\le C(s)+\eta\). Thus the smoothed ramp never meets the zeros. There is exactly one zero circle \(w=0,|z|=\sqrt{\epsilon-C(s)}\) for \(0\le s<s_*\), one point at \(s=s_*\), and no zero later. The circles keep the initial normal twist along the smooth family. The globally positive shell and the nonconstant core calculation exhaust the other regions.

For each pre-death circle the radial derivative of the planar coefficient divided by \(\kappa\) is \(2\sqrt{\epsilon-C(s)}\). On the \(w\) plane the mixed differential divided by \(\kappa\) is \(w\mapsto R_Gw-\bar z\bar w\), with real determinant \(R_G^2-|z|^2>0\). Accordingly the physical spatial derivative has rank three with Euclidean self-dual image. At the event the spatial rank is two, with first-order mixed coefficients \(\kappa R_G(u_1,u_2)\) in \(w=u_1+iu_2\). The \(s\) derivative of the planar coefficient is \(\kappa\), giving rank three in spacetime. The exact zero surface near the event has \(w=0,\ s=s_*-|z|^2\), with Hessian \(-2I\) for the time function on the surface. These are the spatial and spacetime jets of the reversed Taubes birth in the same physical frame. The endpoint is positive everywhere. The premise is the full closed birth core in an extending smooth chart, which is stronger than data prescribed only to first order on the zero circle or a spanning disk. [Original birth polynomial][taubes] · [Marked end convention][marking]

[request]: ../research-progress/handoffs/REQUEST_E25_E26_THIN_DEATH_20261129.md
[register]: ../research-progress/REGISTER.md
[first]: E22_FIRST_SHELL_PATH_20261129.md
[marking]: E01_MARKED_SCALE_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
