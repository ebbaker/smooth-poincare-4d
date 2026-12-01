# The three Hopf moments of a ball around an extended spanning disk

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base revision 6945e9e9c890. Selected lead retained, actual serving variant and effort unavailable. Lead derivation for DLP-E20, E22, E26 and E32. The [B13 comparison](../research-progress/handoffs/DLP_R13_DISK_FACE_REQUEST_20261201.md) and [B14 supplement](../research-progress/handoffs/DLP_R14_EXPLICIT_FACE_REQUEST_20261201.md) fix the input and competing predictions. Independent reconstructions cover the [disk and orientation](../reviews/DLP_R13_DISK_MARKING_REPLAY_20261201.md) and [full trace and moments](../reviews/DLP_R13_MOMENT_REPLAY_20261201.md).

On each smooth oriented Riemannian puncture with the parent's exact single twisted zero circle and positive primitive period \(P\), a thin neighborhood of an extended spanning disk gives a family of outward marked balls. They miss the old adverse latitude. In one explicit marking the first signed Hopf mean differs from \(P/\pi\) by less than \(P/(16\pi)\), and the two transverse means have signed integral formulas and tend to zero. For sufficiently small thickness the normalized uniform error exceeds one for every direction at every finite scale. The [action calculation on these same balls](DLP_R13_DRIVEN_FACE_ACTION_20261201.md) gives a stronger, marking-independent obstruction.

## An inside with its marking fixed before measuring the form

Keep the original pole, coefficient, conformal class, cap, line, attaching collar and exact form \(\Omega=d\alpha\). In the product tube let \(t\) have period \(2\ell\) upstairs, with deck action \((t,x_1,x_2,q)\mapsto(t+\ell,x_1,-x_2,-q)\), and ambient orientation \(dt\wedge dx_1\wedge dx_2\wedge dq\). Set \(N^2=x_1^2+x_2^2+q^2\), \(p=(x_1^2+x_2^2)/2-q^2\), \(h_0=q(x_1^2+x_2^2)\), and \(\phi=\arg(x_1+ix_2)\). The exact tube and its period determine
\[
 \Omega=dt\wedge dp+d\phi\wedge dh_0,\qquad
 \alpha=(a-p)dt-h_0\,d\phi\pmod{\text{exact}},\qquad a=P/\ell>0 .
\]
The angle expression extends smoothly through the axis in Cartesian coordinates. The hypothesis includes \(Z=\{N=0\}\) as the entire zero locus. [Normalized tube, swept disk and period](SWEPT_TUBE_BALL_20261130.md) · [Taubes, equations (1.1)–(1.2)](https://arxiv.org/pdf/math/9901142#page=2)

Take the parent's embedded cap-free spanning disk \(\Delta\) with its prescribed radial collar. Retain \(\Delta\) outside \(N<R/2\). Choose \(c>0\) below the clearance from the rest of that disk, with \(4c<R/2\), \(p_*=c^2/2\le a/128\), and put \(\mu=p_*/4\). In the radial collar between \(3c\) and \(2c\) deform its direction to the constant section \(e_1\), keeping flat ends. Such a homotopy exists in the sphere bundle of the oriented normal three-plane over the circle. Trivialize the deck rotation by a path rotating about \(e_1\). The two sections then give loops in \(S^2\), which are homotopic, and the homotopy can be smooth relative to the ends. Each radial graph is embedded because \(N\) and \(t\) distinguish its points. Continue the straight section across \(Z\) along \(x_1=s\) to \(s=-c\), and a little further for a collar. The extension is disjoint from the former disk away from \(Z\) by the radial and compact clearances. On the common realization of the swept ball and B46, \(\Delta\) is compact in both interiors. Choose \(c\) and then the normal thickness below both interior clearances. This places the new boundary strictly inside both old balls. In particular neither B46 probability supported on its old boundary transfers. On any one swept input one can see directly that at \(N=R\) the new tube around \(\Delta\) lies close to its equatorial attaching longitude, disjoint from the entire \(|q|=R/4\) torus and its closed leaves. Controls on other punctures keep their own geometry. [Spanning disk and collar](E04_FRAMED_DISK_20261129.md) · [B46 retained interior disk and its distinct transverse orbit](INTERFACE_EXCHANGE_20261130.md)

Mark the extended disk by \(z=r e^{i\theta}\), with \(t=\ell\theta/(2\pi)\) on its radial collar. Set \(s=c,0,-c\) at \(r=\rho,1/2,1\). Choose smooth strictly decreasing \(s(r)\) between these circles, and \(p(r)=p_*+\mu(r^2-1)\), \(s=-\sqrt{2p(r)}\) for \(r\ge3/4\). The prescribed collar marking extends over the inner disk since its oriented boundary parametrization extends smoothly over a disk. Write \(A_{\rm in}=\int_{s\ge c}|\Omega|_{\Delta}\) for the total variation on the inner disk, where \(s\ge c\) denotes the disk truncated at that collar level. Choose its assigned radius \(\rho<1/4\) with \(\rho^2 A_{\rm in}\le P/64\). These choices fix one smooth parametrization. The boundary orientation of each radius disk is increasing \(t\). Stokes on its rim at \(s=c\) gives the signed flux \(P-\ell p_*\). Across \(c\ge s\ge-c\) the disk trace is \(s\,dt\wedge ds\), with total signed flux zero and total absolute flux \(2\ell p_*\). The **unshifted** extended disk therefore has flux \(P-\ell p_*\).

On the negative-\(x_1\) end of the disk take \(U=\phi-\pi,\ V=h_0,\ v=U+iV\), with the smooth angle branch about \(\pi\). These, \(t\), and \(p\) are independent coordinates near the outer collar since the Jacobian of \((\rho_{\rm ax},q)\mapsto(p,h_0)\) is \(\rho_{\rm ax}(\rho_{\rm ax}^2+4q^2)>0\), with \(\rho_{\rm ax}^2=x_1^2+x_2^2\). They give \(\Omega=dt\wedge dp+dU\wedge dV\), with deck action \(v\mapsto-v\). The oriented disk has \(dp\wedge dt>0\) there. A positive tubular chart in \((z,n)\), \(n\in\mathbb C\), consequently uses a reflection on the normal plane. Choose its extending winding and write
\[
 v=A(t)n=e^{i(\alpha_0+(2k+1)\pi t/\ell)}\overline n .
\]
An oriented normal bundle over the disk is trivial. Relative to an extending frame the residual integer winding of a collar frame can be removed by choosing \(k\). A homotopy on a smaller annulus makes the frames agree smoothly there. Only this extending winding is used. Choose an auxiliary metric product in these coordinates near the outer collar, make its normal exponential agree there with \(v=A(t)n\), and extend the metric and oriented normal chart across the disk. The tubular neighborhood theorem on the slightly extended disk gives an embedding \(\Phi(z,n)\) for a uniform \(|n|\le\delta_0\); shrink by compactness to have all the specified clearances. An auxiliary metric here parametrizes the disk tube. Boundary actions use the original Riemannian metric. [Independent framing and metric calculation](../reviews/DLP_R13_DISK_MARKING_REPLAY_20261201.md)

## Moving the outer face and measuring the entire trace

Put \(b=1/4\). For an integer \(N_0>|k|+3\) fix
\[
 \delta^2=\frac{2\mu\ell}{(2N_0+1)\pi},\quad
 \omega=-2\mu/\delta^2,\quad Y=R_{-\omega t}v/(b\delta),\qquad
 H(Y)=\zeta(u)(1-u)(1-3u+Y_1),\quad u=|Y|^2 .
\]
Use \(0\le\zeta\le1\), smooth, one through \(1\), positive below \(9/4\), zero from \(9/4\). Take smooth \(0\le\chi\le1\), one for \(|p-p_*|\le\mu/4\) and zero for \(|p-p_*|\ge\mu/3\). In the negative-\(x_1\) chart apply the ambient shift
\[
 S_\delta(t,p,v)=(t,p+\delta^4\chi(p)H(Y),v).
\]
Extend it by identity. Extend the exact disk collar far enough to cover the compact \(p\)-cutoff, for example to \(r=6/5\). For large \(N_0\) the transverse support fits the chart, is disjoint from all other sheets of the disk and clears the pole, cap and \(Z\). Since \(R_{\omega\ell}=-I\), the formula descends. Require \(\delta^4\|\chi'\|_\infty\|H\|_\infty<1/2\) and \(\delta\le\min(1,\delta_0)\), decreasing \(\delta\) further for the bounds below. The map is a smooth orientation-preserving diffeomorphism, by strict monotonicity on each \(p\)-fiber and agreement with identity at its ends.

Use the positive marking \(F_\delta(z,w)=S_\delta(\Phi(z,\delta w))\) on \(|z|^2+|w|^2\le1\). This prescribes a smooth compact inside, the entire circle \(Z\) at \(r=1/2,w=0\), and the scale \(\delta\) in the normal chart. Restriction to a slightly extended parameter domain gives its two-sided collar. The unit-sphere equation smoothly rounds the disk faces, including the collapse at \(|z|=1,w=0\). The central disk itself moves on the outer collar. Its new outer period is \(P-\ell(p_*+\delta^4)\), while its inner flux at \(s=c\) is unchanged.

For real coordinates \(X=(x,y,n_1,n_2)\) write \(\Phi^*\Omega=\sum_{i<j}C_{ij}\,dX_i\wedge dX_j\) and \(f(z)=C_{12}(z,0)\). In \((x,y,\Re w,\Im w)\), the six unshifted coefficients of \(\tau=F_\delta^*\Omega\) are \(\delta^{\epsilon_i+\epsilon_j}C_{ij}(z,\delta w)\), with \(\epsilon=(0,0,1,1)\). Add, on its support, the two-form
\[
 e_\delta=\delta^4 dt\wedge d\{\chi(p(r))H(e^{i(\alpha_0+K\theta)}\bar w/b)\},
 \qquad K=N_0+k+1 .                                                    \tag{1}
\]
Restriction of these six coefficients and (1) to the entire unit \(S^3\) is the measured boundary two-form. If the original outward physical volume pulls back to \(m_\delta dV_0\), its physical characteristic field in this marking is \(\sum_i G_i E_i/m_\delta\). It keeps the unknown physical coefficients on the actual inner disk, frame interpolation and attachment; their compact norms below account for the whole domain. On its boundary support \(|w|\le3b/2\) one has \(|p-p_*|\le9\mu/64<\mu/4\). The \(p\)-cutoff is still needed in the bulk.

Use the positive unit Hopf fields \(E_j=J_j u_0\), \(u_0=(z,w)\in S^3\). Let \(G_j=(*_4\tau)(u_0,E_j)\), with the Euclidean Hodge star in the parameter ball. In the [outward Hopf convention](DLP_R09_HOPF_VARIATION_20261201.md), \(\bar G_j=\pi^{-2}\int_{D^4}\tau\wedge\sigma_j\) and the three \(\sigma_j\) have oriented index pairs \(12+34,\ 13-24,\ 14+23\). For a scalar \(g\) on the disk set \(I(g)=\pi^{-1}\int_{|z|\le1}(1-|z|^2)g(z)\,dx\,dy\). Put
\[
 M=I(f),\quad M_2=I((C_{13}-C_{24})(\,\cdot\,,0)),\quad
 M_3=I((C_{14}+C_{23})(\,\cdot\,,0)).
\]
Let \(C_*\ge1\) be the maximum over \(i,j\) of the sup norms of \(C_{ij},DC_{ij},D^2C_{ij}\) on the full fixed product \(|z|\le1,|n|\le\delta_0\), using Euclidean operator norms. For the unshifted means the signed centers are \((M,\delta M_2,\delta M_3)\) with errors at most \((C_*\delta^2,C_*\delta^3,C_*\delta^3)\). Indeed the linear Taylor terms in \(n\) integrate to zero on each centered normal disk, its area in \(w\) is \(\pi(1-|z|^2)\), and \(\operatorname{vol}(D^4)/\pi^2=1/2\). The first component includes the \(\delta^2 C_{34}\) term. The inner flux and straight collar give
\[
 |\pi M-P|\le \rho^2A_{\rm in}+3\ell p_*\le 5P/128,\qquad
 |M_2|,\ |M_3|\le C_* .                                               \tag{2}
\]

The **exact signed change** in the three means from the moving face is
\[
 \Delta\bar G=\left(-\frac{\ell b^2\delta^4}{\pi}
       \int_0^{9/4}\zeta(u)(1-u)(1-3u)\,du,\ 0,\ 0\right).            \tag{3}
\]
Indeed (1) has primitive \(-\delta^4\chi H\,dt\). Integrate by parts on \(S^3\) with \(dE_j^\flat=2\iota_{E_j}dV_0\) to get \(-\delta^4\pi^{-2}\int\chi H\,dt(E_j)dV_0\). In the supported chart \(dV_0=d\theta\,d^2w\) as a positive density, and \(dt(E_1)=\ell/(2\pi)\). For \(w=s_we^{i\varphi}\), the transverse factors are \((\ell/2\pi)(s_w/r)\sin(\theta+\varphi)\) and \(-(\ell/2\pi)(s_w/r)\cos(\theta+\varphi)\). The only nonconstant azimuthal mode of \(H\) is proportional to \(\cos(\alpha_0+K\theta-\varphi)\). Orthogonality in both angles kills the two transverse integrals since \(K+1\ne0\). The radial integral up to \(1\) vanishes. Its cutoff tail is strictly between zero and \(225/64\), by the antiderivative \(u(1-u)^2\). Thus the first shift is strictly negative even though the driven inner disk has zero area-mean perturbation. This includes its entire taper.

In particular take \(N_0\) large enough that \(\pi C_*\delta^2+225\ell b^2\delta^4/64\le P/64\) and \(C_*(\delta+\delta^3)<P/(64\pi)\). Equations (2)–(3) then give
\[
 |\pi\bar G_1-P|< P/16,\qquad |\pi\bar G_2|,\ |\pi\bar G_3|< P/64.   \tag{4}
\]
Equations (1)–(3) specify the signed measurements even when an individual transverse interval includes zero. The widths depend on the chosen disk on the given input.

## Variation, helicity and the interior-zero test

The limiting form is \(\tau_0=f(z)dx\wedge dy\). Its round boundary field is \(f(z)(0,iw)\). In the Hopf frame denote its coefficients by \(G^0\). Then \(G^0_1=|w|^2 f(z)\) and \(|G^0|=|w|\,|f(z)|\). To control all first derivatives in (1) let
\[
 B_\lambda=dt\wedge\{\chi'(p)H_\lambda\,dp+\chi(p)d_wH_\lambda\},
 \qquad H_\lambda(w)=H(e^{i\lambda}\bar w/b).
\]
Use the displayed functions on the outer collar, extended by zero off the support of \(\chi,\chi'\). Let \(\mathcal D\) bound the Euclidean two-form norms of \(B_\lambda, D_{z,w}B_\lambda,\partial_\lambda B_\lambda\) over all \(\lambda\) and the closed parameter ball. This is a fixed compact maximum of explicit functions of the cutoffs and disk marking. The \(d\theta\) phase derivative drops out of \(dt\wedge dH\). Upon differentiating (1) once it occurs with \(|d\theta|\le4/3\) and \(|K|\le\mu\ell/(\pi\delta^2)+|k+1/2|\). Consequently a bound for both the uniform norm of \(\tau-\tau_0\) and its first derivative is
\[
 E_\delta=40C_*\delta+
   (3+2|k+1/2|+2\mu\ell/\pi)\mathcal D\,\delta^2 .                    \tag{5}
\]
For the unshifted term, differentiating its six coefficients gives at most \(2C_*\delta\) for each coefficient error and derivative norm; \(40\) also bounds their sums. This estimate covers the compressed disk, its attachment and the rounded join. It gives \(\|G-G^0\|_\infty\le E_\delta\) and \(\|d(G-G^0)\|_\infty\le3\sqrt3 E_\delta\) by differentiating \((*_4(\tau-\tau_0))(u_0,J_i u_0)\).

By the signed inner flux there is \(z_+\) in \(|z|\le\rho\) with \(f(z_+)\ge(P-\ell p_*)/(\pi\rho^2)\). Take any boundary point over it and a point \(w=0\) on the outer rim in the direction of \(z_+\) (any angle if \(z_+=0\)). Their spherical distance is at most \(\pi/2\). Put \(S=\sqrt{1-\rho^2}(P-\ell p_*)/(\pi\rho^2)\). The first magnitude is at least \(S-E_\delta\), the second at most \(E_\delta\). Hence the full angular derivative \(L_\delta=\|dG\|_\infty\) satisfies
\[
 \frac{2}{\pi}(S-2E_\delta)\le L_\delta
   \le \|df\|_\infty+2\sqrt3\|f\|_\infty+3\sqrt3 E_\delta .          \tag{6}
\]
Choose \(N_0\) with \(E_\delta<S/8\). A \(1/4\) normalized fit to any positive Hopf direction at any common scale would force the maximum-to-minimum magnitude ratio to be \(\le5/3\); (6)'s two measurements give a ratio \(>7\). The two-point lower bound for the best normalized error is \((S-2E_\delta)/S\). The signed angular comparison below sharpens this bound on each sufficiently thin ball.

For helicity write \(Q=\operatorname{Pf}(C)\) in these positive coordinates. The unshifted square density is \(2\delta^2 Q(z,\delta w)\). On the Darboux support the shift multiplies that density by \(1+\delta^4\chi'(p)H(Y)\), and elsewhere it equals the identity. Normal-disk symmetry therefore gives
\[
 h_\delta=\frac{1}{2\pi^2}\int_{F_\delta(D^4)}\Omega^2
       =\delta^2 I(Q(\,\cdot\,,0))+O(\delta^4)
\]
for this fixed disk chart. The leading coefficient is strictly positive because the oriented symplectic density is positive off \(Z\). The positive lower bound from the old full sub-tube belongs to the earlier ball. Here \(h_\delta\to0\) while the first moment stays positive and the variation stays large.

Finally \(F_\delta(r e^{i\theta},0)\) at \(r=1/2\) is an actual zero. In the Euclidean parameter metric the anti-self-dual coefficient vector \(g\) of \(f(z)dx\wedge dy\) has length \(|f(z)|/2\). Estimate (5) gives \(\sup_{\partial}|g(\tau)|\ge f(z_+)/2-E_\delta\), strictly positive for the chosen thickness. A putative \(1/4\) fit at scale \(A\) must still satisfy the interior-zero barrier
\[
 \frac{3A}{4}\le \sup_{\partial}|g(\tau)|
      +\frac{3}{32}\|(\Delta_{\rm sc}\langle e,f^+\rangle)_+\|_\infty ,
\]
where \(f^+\) is the positive-chirality coefficient vector and \(e\) the unit fit direction. The factor is \((1-(1/2)^2)/8\). The chart used here has substantial anti-self-dual part. In an orientation-preserving conformal whole-ball chart the right side vanishes by closed self-duality and harmonicity, and the harmonic component argument gives normalized error at least one at every scale. For the present charts (6) supplies the finite-thickness decision. A physical invariant probability below rules out a \(1/4\) certificate in every outward marking of these same geometric balls. [Interior-zero estimate and conformal case](DLP_R09_HOPF_VARIATION_20261201.md#an-interior-zero-restricts-the-choice-of-marking) · [Physical action](DLP_R13_DRIVEN_FACE_ACTION_20261201.md)

## The exact optimized Hopf distance in the nonconformal marking

Positive inner flux and continuity give a point \(0<|z_0|=r_0<\rho\) with \(f(z_0)>0\). Fix it before choosing the final thickness and set \(s_0=\sqrt{1-r_0^2}\). Over its whole normal circle \(|w|=s_0\) the limiting coefficients are
\[
 G^0=f(z_0)\big(s_0^2,-\Im(z_0 w),\Re(z_0 w)\big).
\]
This follows by pairing \(f(z_0)(0,iw)\) with the fields \(E_1=(iz,iw),E_2=(-\bar w,\bar z),E_3=(-i\bar w,i\bar z)\). For every unit \(e=(e_1,e_\perp)\) with \(e_1\le0\), minimize over this fiber. The result is \(f(z_0)(s_0^2 e_1-r_0s_0|e_\perp|)\le-c_0\), where \(c_0=f(z_0)\min(s_0^2,r_0s_0)>0\). Choose \(N_0\) with \(E_\delta<c_0/2\) in (5). Each such direction has a strictly negative pairing with the actual \(G\).

For the remaining directions use the actual collapsed rim \(z=e^{i\theta},w=0\), and put \(\kappa=\ell/(2\pi)\). There the old normal coefficient is \(-\delta^2\), the mixed terms vanish, \(dt=\kappa\,d\theta\) and \(\nabla H(0)=(1,0)\). On the tangent frame the full (1) gives
\[
 G(e^{i\theta},0)=
 \left(-\delta^2,\ -\frac{\kappa\delta^4}{b}\sin(\alpha_0+(K+1)\theta),
                   \frac{\kappa\delta^4}{b}\cos(\alpha_0+(K+1)\theta)\right).
\]
In particular its \(\theta\) average is \((-\delta^2,0,0)\) since \(K+1\ne0\). For \(e_1\ge0\), minimizing around this entire circle gives \(-\delta^2 e_1-(\kappa\delta^4/b)|e_\perp|\). Together the two circles give each unit direction a point with \(e\cdot G\le-c_\delta\), where \(c_\delta=\min(c_0/2,\delta^2,\kappa\delta^4/b)>0\). For every finite \(A>0\),
\[
 \|G/A-e\|_\infty>1,\qquad
 \inf_{A>0,\ |e|=1}\|G/A-e\|_\infty=1 .                             \tag{7}
\]
The upper bound on the infimum follows by taking \(A\to\infty\). The optimized value is unattained at finite scale. The two-circle proof uses the full varying transverse phase and the measured reflected rim. It remains valid despite the large anti-self-dual part of the actual parameter-ball pullback. The interior-zero harmonic result has a different premise. For one specific member take, for example, the first \(N_0>|k|+3\) satisfying all stated clearance and strict smallness requirements here and in the [action calculation](DLP_R13_DRIVEN_FACE_ACTION_20261201.md). Existence follows by compactness of the fixed geometry and \(\delta\to0\). [Independent signed angular replay](../reviews/DLP_R13_MOMENT_REPLAY_20261201.md) · [Exact rational margins](../numerics/dlp_r13_disk_checks.py)
