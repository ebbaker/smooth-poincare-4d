# 05 · NMS-E02a return · Finite curvature cost at a separating neck

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Bounded E02a execution configured gpt-6.2-sol/ultra by the issue, with serving settings independently unavailable. Checkout `cb36326f658c903255821c48a26ddcca0fd9d418`. The [E02 v1 issue](04_ISSUE_E02_COMPACTNESS_AND_SHEAR.md) is blob `374124fb578e`. The fixed background, cutoff and spinor conventions descend from [E01 v1](01_ISSUE_E01_LOG_PROFILE.md), blob `9d1b75d81cf9`. The calculation uses the conformal quotient of RTD §7 (`fca72b994649`) and RTS §3 and §6 (`152d23fa84b3`) and the Gauss–Bonnet normalization of the master manuscript (`9a691c820f86`). The radial estimates and comparison below were derived independently for this issue. [Sole register](../REGISTER.md)

## Frozen data and volume normalization

Let \(b\) be the smooth positive Riemannian background of volume \(V=8\pi^2/3\) on the fixed closed oriented spin four-manifold. Use \(\rho=\operatorname{dist}_b(p,\cdot)\) in the normal chart of radius \(3d\). For \(r\downarrow0\), the issue fixes

\[
 w=\frac{r}{r^2+\rho^2},\qquad \theta=1-H((\rho-d)/d),\qquad f=1+\theta w,
 \qquad A^4=\frac{V}{\int f^4dV_b},\qquad g_r=A^2 f^2 b.
\]

Here \(f=1\) off \(B_{2d}\). Write \(\zeta_r=1-H(\rho/\sqrt r-1)\) and \(v_r=\zeta_r\xi\) for the transported unit positive spinor with the frozen cutoff. Its support lies inside \(B_d\) once \(2\sqrt r<d\). All spinor norms use the issue's chirality and Clifford convention. The spinor for \(g_r\) is the normalized conformal transport \(\psi_r=(Af)^{1/2}\beta_{Af}v_r/(\int (Af)^5|v_r|^2dV_b)^{1/2}\).

On the chart the polar density is \(\rho^3(1+O(\rho^2))d\rho,d\omega\), where \(d\omega\) is unit \(S^3\) area measure. For \(m>2\) the Euclidean radial integral satisfies

\[
 \int_{\mathbb R^4}(1+|y|^2)^{-m}dy=\frac{\pi^2}{(m-1)(m-2)}.
\]

Rescaling \(\rho=r|y|\) gives \(\int_{B_d} w^4dV_b=\pi^2/6+O(r^2)\). The Euclidean tail off \(B_d\) is \(O(r^4)\) and the density error is bounded by \(O(\int_{B_d}\rho^2w^4\,dx)=O(r^2)\). The integrals of \(w,w^2,w^3\) over \(B_d\) are respectively \(O(r)\), \(O(r^2\log(1/r))\), and \(O(r)\). On \(d\le\rho\le2d\) the cutoff correction to \(f^4=1+O(r)\) has integral \(O(r)\), and the exterior contributes only the background volume. It follows that

\[
 \int_M f^4dV_b=V+\pi^2/6+O(r),\qquad A^4=16/17+O(r).
\]

## Complete scalar-square and trace-free Ricci budget

Use \(\Delta_b=\operatorname{div}_b\nabla_b\), and put \(D=-6\Delta_b f/f\). The conformal scalar formula and volume scaling give the exact identity

\[
 R_{g_r}=A^{-2} f^{-3}(R_bf-6\Delta_bf),\qquad
 \int_M R_{g_r}^2dV_{g_r}=\int_M(R_b+D)^2dV_b.
\]

For radial functions, \(\Delta_b=\partial_\rho^2+(3/\rho+O(\rho))\partial_\rho\), with the error bound following by differentiating the normal polar density. The Euclidean radial part gives \(\Delta_{\mathbb R^4}w=-8w^3\). In \(B_d\), where \(f=1+w\),

\[
 D=48\frac{w^3}{1+w}+O\left(\frac{\rho|w'|}{1+w}\right),\qquad
 \rho|w'|\le 2w.
\]

The difference \(w^3/(1+w)-w^2=-w^2/(1+w)\) is bounded in absolute value by \(w\). The error displayed in \(D\) has the same bound up to a constant. On \(d\le\rho\le 2d\), \(w\) and its first two derivatives are \(O(r)\) with \(d\) fixed, so the derivatives of \(\theta\) contribute only \(D=O(r)\). Off \(B_{2d}\), \(D=0\). Thus

\[
 \|D-48w^2\mathbf1_{B_d}\|_{L^2(b)}=O(r\sqrt{\log(1/r)}),\qquad
 \|D\|_{L^1(b)}=o(1).
\]

The latter follows from the former and the \(L^1\) bound on \(w^2\). In particular \(2\int R_bD\to0\), while \(\int D^2\to 48^2\pi^2/6=384\pi^2\). In dimension four the Weyl operator-square integral is invariant in a conformal class, and Chern–Gauss–Bonnet in these conventions reads

\[
 8\pi^2\chi(M)=\int_M\left(|W|_{\mathrm{op}}^2-\tfrac12|\operatorname{Ric}^{\circ}|^2+\tfrac1{24}R^2\right)dV.
\]

Here \(|W|_{\mathrm{op}}^2\) denotes the Hilbert–Schmidt square of the Weyl endomorphism on two-forms. Subtracting the identity for \(b\) from that for \(g_r\) gives

\[
 C(g_r)-C(b)=\tfrac1{12}\left(\int R_{g_r}^2dV_{g_r}-\int R_b^2dV_b\right)
           =32\pi^2+O(r\sqrt{\log(1/r)}).
\]

This accounts for the whole carrier and the constant rescaling. [Master manuscript, Gauss–Bonnet normalization](../../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L88)

## Normalized twistor defect

Conformal covariance gives

\[
 F(g_r,\psi_r)=\frac{1}{2A^2}
 \frac{\int f^3|P_bv_r|^2dV_b}{\int f^5\zeta_r^2dV_b}.
\]

In the denominator, \(w^5\) contributes \(\pi^2/(12r)+O(r)\) in \(B_{\sqrt r}\). The error from polar density is \(O(\int\rho^2w^5dx)=O(r)\) and the Euclidean tail beyond \(\sqrt r\) is \(O(r^2)\). In the remaining part of the spinor support, \(\sqrt r\le\rho\le2\sqrt r\), \(w\) is bounded and the volume is \(O(r^2)\). The lower powers in \((1+w)^5\) have total bounded integral. Therefore \(\int f^5\zeta_r^2dV_b=\pi^2/(12r)+O(1)\).

In radial parallel gauge \(|\nabla^b\xi|\le C\rho\). The contribution of the square of \(\zeta_r P_b\xi\) to the numerator is bounded by

\[
 O\left(\int_0^{2\sqrt r}(1+w^3)\rho^5d\rho\right)=O(r^3\log(1/r)).
\]

The product term is the Clifford projection of \(d\zeta_r\otimes\xi\), whose squared norm is \(\tfrac34|d\zeta_r|^2\) by the Clifford norm identity and \(|\xi|=1\). On the cutoff annulus, \(|d\zeta_r|=O(r^{-1/2})\), \(|\zeta_rP_b\xi|=O(r^{1/2})\), and \(f\) is bounded. Their cross term is therefore \(O(r^2)\) after integration. For the product square, use \(s=\rho/\sqrt r\) on \([1,2]\), so \(w=(r+s^2)^{-1}\) and the polar density has relative error \(O(r)\). Writing

\[
 I_H=\int_1^2 (1+s^{-2})^3\big[H'(s-1)\big]^2s^3\,ds>0,
\]

the product square contributes \(\tfrac32\pi^2 r I_H+O(r^2)\). The spinor is zero outside its support, including the metric transition annulus. Combining these bounds with the normalization gives

\[
 F(g_r,\psi_r)=9\sqrt{17/16}\,I_H r^2+O(r^3).
\]

[RTD §7, normalized conformal quotient](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L40) · [RTS §6, radial transport and attainment comparison](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L492)

## Separating volumes and Cheeger comparison

Let \(\Omega_r=B_{\sqrt r}(p)\). Its unnormalized \(f^4\)-volume converges to \(\pi^2/6\), with error \(O(r)\) by the same expansion on \(B_{\sqrt r}\). The missing Euclidean \(w^4\) tail past \(\sqrt r\) is \(O(r^2)\). For the normalized metric,

\[
 \operatorname{Vol}_{g_r}(\Omega_r)=V/17+O(r),\qquad
 \operatorname{Vol}_{g_r}(M\setminus\Omega_r)=16V/17+O(r).
\]

On the boundary \(f=1+(1+r)^{-1}\) exactly, and the background area is \(2\pi^2 r^{3/2}(1+O(r))\). Hence

\[
 \operatorname{Area}_{g_r}(\partial\Omega_r)
   =16\pi^2(16/17)^{3/4}r^{3/2}(1+O(r)).
\]

On a connected carrier the resulting Cheeger constants satisfy \(h(g_r)\le 102(16/17)^{3/4}r^{3/2}(1+O(r))\). If diffeomorphic pullbacks converged uniformly to a positive smooth metric \(g_*\), then for any fixed \(0<\delta<1\) the pullback metrics would eventually lie between \((1-\delta)g_*\) and \((1+\delta)g_*\). Comparing area and volume for every separating domain gives \(h(g_r)\ge (1-\delta)^{3/2}(1+\delta)^{-2}h(g_*)>0\), since a fixed closed connected smooth metric has positive Cheeger constant. The vanishing upper bound rules out that convergence, including the uniform convergence required in the RTS attainment criterion. If the original manifold has several components, restrict this argument to the component containing \(p\). Its exterior volume tends to \((16/17)\operatorname{Vol}_b(M_p)>0\), and a subsequence of any pullbacks places this component on one fixed component of the carrier. [RTS §6, Proposition 6.1](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L468)

For every fixed \(\Lambda>C(b)+32\pi^2\), the frozen family eventually satisfies \(C\le\Lambda\), has vanishing \(F\), and develops the separating neck. The limit leaves the behavior at budget equality untested. A strict cutoff below this value excludes this particular family. The computation supplies no universal lower cost for other degenerations and no behavior of minimizers or time-dependent solutions.
