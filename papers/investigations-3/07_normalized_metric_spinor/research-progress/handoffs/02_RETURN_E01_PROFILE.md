# 02 · NMS-E01 Reader A return on the frozen log profile

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E task on checkout `cb36326f658c`. Reader launch configured as `gpt-6.2-sol`/ultra. Actual serving model and effort are unavailable for independent verification. The calculation uses the three issued sources for normalization, conformal quotient and round calibration. Their checked blobs match the issue. The profile coefficients and peak estimates below were recomputed on the frozen data. [E01 issue v1](01_ISSUE_E01_LOG_PROFILE.md), working blob `9d1b75d81cf9` · [RTD Theorem 2.1](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L91), `6ed0090575a7` · [RTD §7](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L1), `fca72b994649` · [RTS §6](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L458), `152d23fa84b3`.

## Result and conventions

Let \(M\) be any fixed closed oriented smooth Riemannian spin four-manifold with the issue's smooth metric \(b\), chart, spin structure and unit positive spinor at \(p\). In particular the computation applies on each target homotopy sphere. Use \(c(X)^2=-|X|^2\), self-dual action on \(S^+\), metric volume \(V=8\pi^2/3\) and spinor \(L^2\) norm one. Keep \(L=\log(1/r)\) and the fixed smooth cutoffs \(\chi,\eta\) of the issue. Put \(\omega_4=\pi^2/2\), the Euclidean unit four-ball volume, and \(\sigma_3=4\omega_4\). As \(r\downarrow0\),

\[
\begin{aligned}
A_r&\longrightarrow A_*=(16/19)^{1/4},\\
F(g_r,\psi_r)&\sim \frac{3}{2}A_*^{-2}r^3\int_2^4(\eta'(s))^2s^3\,ds,\\
C(g_r)&\sim 3\sigma_3 L^4\int_1^2(\chi'(s))^4s^3\,ds,\\
\sup_M|\operatorname{Ric}_{g_r}^0|_{g_r}
&=\Theta\bigl(r^{-2}(\log L)^4\bigr),\qquad
\sup_M|\operatorname{Rm}_{g_r}|_{g_r}
=\Theta\bigl(r^{-2}(\log L)^4\bigr).
\end{aligned}
\]

Here \(\operatorname{Ric}_g^0=\operatorname{Ric}_g-(R_g/4)g\), and the Riemann tensor uses the full four-index tensor norm. Both integral coefficients are positive. The estimates are for the indicated fixed background data, with constants allowed to depend on those data.

## Volume and twistor defect

With \(s=\rho/r\), normal-coordinate polar measure is \(dV_b=r^4s^3(1+O(r^2))\,ds\,d\theta\) uniformly for \(0<s\le4\), where \(d\theta\) is round measure on \(S^3\). Put \(f_r=\exp(L\chi(s))\) and \(a=A_rf_r\). Before multiplication by \(A_r^4\), the volume contribution from \(B_r\) tends to \(\omega_4\), that from \(M\setminus B_{2r}\) tends to \(V\), and that from \(r<\rho<2r\) tends to zero. For the latter integral the rescaled weight \(r^4 f_r^4=\exp(-4L(1-\chi(s)))\) tends to zero for every \(s>1\) and is bounded by one. Thus \(A_r^4\to V/(V+\omega_4)\).

The conformal spin isometry and orthogonal projection away from Clifford contraction give residual weight \(a^{-1/2}\) on rescaled orthonormal vectors for \(a^{1/2}\beta_a v\). Combined with \(dV_{g_r}=a^4dV_b\) and spinor normalization, this gives \(F=N_r/(2D_r)\), where \(N_r=\int a^3|P_bv|^2dV_b\), \(D_r=\int a^5|v|^2dV_b\). [Conformal quotient in RTD §7](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L39) · [RTS quotient and concentration estimate](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L173)

On the core \(v=\xi\), \(|\xi|=1\), and the contribution to \(A_r^{-5}D_r\) is \(\omega_4r^{-1}(1+O(r^2))\). On \(r<\rho<2r\) the weight after factoring out \(r^{-1}\) is \(\exp(-5L(1-\chi(s)))\) and gives \(o(r^{-1})\) by the same dominated convergence argument. The spinor cutoff annulus \(2r<\rho<4r\) contributes \(O(r^4)\) to \(A_r^{-5}D_r\), and the spinor vanishes past \(4r\). Consequently \(D_r\sim A_*^5\omega_4/r\).

In the radial spin frame \(\xi\) has constant components and the connection is \(O(\rho)\). Indeed, for the smooth connection matrix \(B\), radial parallel transport gives \(x^i B_i(x)=0\), so \(B_i(0)=0\). Thus \(|P_b\xi|=O(r)\) on \(B_{4r}\). On the core and metric transition \(v=\xi\) and \(a\le A_r/r\), giving \(O(r^3)\) from each to \(N_r\). In the spinor cutoff annulus \(a=A_r\) and

\[
P_bv=\eta P_b\xi+\Pi_b(d\eta(\rho/r)\otimes\xi),\qquad
|\Pi_b(d\eta(\rho/r)\otimes\xi)|^2=\tfrac34 r^{-2}(\eta'(s))^2 .
\]

Here \(d\eta(\rho/r)\) is the differential of the composed function, and the factor \(3/4\) follows by subtracting a quarter of the squared Clifford contraction from the squared unprojected norm. The cross term with \(P_b\xi\) is \(O(r^4)\) after integration. The volume density error in the leading term is \(O(r^4)\) as well. Hence \(N_r=A_r^3(\tfrac34\sigma_3 r^2\int_2^4(\eta')^2s^3ds+O(r^3))\), with zero contribution past \(4r\). Dividing by \(2D_r\) gives the stated asymptotic and agrees with the parent and child \(O(r^3)\) bounds. [RTD profile estimate](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L194) · [RTS profile estimate](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L492)

## Integrated trace-free Ricci and the scalar check

With \(u=\log a\), the change of connection is \(\widehat\Gamma^k_{ij}-\Gamma^k_{ij}=\delta^k_i u_j+\delta^k_j u_i-b_{ij}u^k\). Substituting in the Ricci contraction in dimension four gives \(\operatorname{Ric}_{g_r}=\operatorname{Ric}_b-2\nabla^2_bu+2du\otimes du-(\Delta_bu+2|du|_b^2)b\), with \(\Delta_b=\operatorname{div}_b\nabla_b\). Trace-free projection of a covariant two-tensor is the same for \(g_r\) and \(b\). Also \(|T|_{g_r}^2dV_{g_r}=|T|_b^2dV_b\) for any such tensor \(T\). Thus, writing \((\cdot)_0\) for the trace-free part,

\[
\operatorname{Ric}_{g_r}^0=\operatorname{Ric}_b^0-2(\nabla_b^2u-du\otimes du)_0,
\qquad
C(g_r)=\int_M|\operatorname{Ric}_{g_r}^0|_b^2dV_b .
\]

There is exactly the background integrand on the core, spinor cutoff annulus and exterior, where \(u\) is locally constant. In the metric transition write \(q(s)=\chi'(s)\), \(T=d\rho\otimes d\rho-b/4\), so \(|T|_b^2=3/4\). The identity \(\nabla_b^2\rho=\rho^{-1}(b-d\rho\otimes d\rho)+O(\rho)\) follows from the normal-coordinate estimates \(b_{ij}=\delta_{ij}+O(\rho^2)\) and \(\Gamma^k_{ij}=O(\rho)\). It gives

\[
\operatorname{Ric}_{g_r}^0-\operatorname{Ric}_b^0
=\frac{2}{r^2}\bigl(L^2q^2-L(q'-q/s)\bigr)T+O(L)
\]

uniformly in \(b\)-norm there. Squaring, subtracting the background, and integrating over the transition yields

\[
 C(g_r)=C(b)+3\sigma_3\int_1^2
 \bigl[L^2q^2-L(q'-q/s)\bigr]^2s^3\,ds+O(r^2L^4).
\]

The polar density error is \(O(r^2L^4)\). Cross terms of the main tensor with background curvature and the bounded-by-\(O(L)\) remainder are \(O(r^2(L^2+L^3))\), and the remaining integrated terms are smaller. Since \(q\) is nonzero on \((1,2)\), the coefficient of \(L^4\) is strictly positive.

For a check, Chern–Gauss–Bonnet in the four-index Weyl convention reads \(8\pi^2\chi(M)=\int[|W|_{\mathrm{tens}}^2/4+R^2/24-|\operatorname{Ric}^0|^2/2]dV\). The integrated Weyl term is constant on this conformal class. Taking the trace of the Ricci formula gives \(R_{g_r}=a^{-2}(R_b-6\Delta_bu-6|du|_b^2)\). Thus \((\int R_{g_r}^2dV_{g_r}-\int R_b^2dV_b)/12\) gives the same polynomial with \(L^2q^2+L(q'+3q/s)\) in place of \(L^2q^2-L(q'-q/s)\), to the same error. In the cubic coefficient the difference vanishes by \(\int q^2q's^3=-\int q^3s^2\), and in the quadratic coefficient it vanishes by \(\int qq's^2=-\int q^2s\), with endpoints flat. [Master manuscript, curvature convention](../../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L88) · [RTD Weyl norm convention](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L74)

## Physical curvature peak and round comparison

On the core the metric is a constant scaling of \(b\) by length factor \(A_r/r\), so its curvature norm is \(O(r^2)\). On the cutoff annulus and exterior the length factor is \(A_r\) and curvature is \(O(1)\). In the transition, the conformal Schouten change \(-\nabla_b^2u+du\otimes du-|du|_b^2b/2\), together with Weyl covariance and the curvature decomposition, gives

\[
 |\operatorname{Rm}_{g_r}|_{g_r}
 \le C e^{-2L\chi(s)}
 \bigl(1+r^{-2}(L|q|+L|q'|+L^2q^2)\bigr).
\]

To estimate the upper bound near the outer edge put \(\delta=2-s\). There \(\chi(s)=H(\delta)=h/(1+h)\), where \(h=\exp(-1/\delta+1/(1-\delta))\). Thus \(\delta^{-1}=\log(1/\chi)+O(1)\), \(|q|\sim\chi\delta^{-2}\), and \(q'\sim\chi\delta^{-4}\) as \(\delta\downarrow0\), by differentiating \(h/(1+h)\). In particular \(|q|\le C\chi(1+\log(1/\chi))^2\), \(|q'|\le C\chi(1+\log(1/\chi))^4\) there. With \(x=L\chi\), the weighted derivative terms are bounded by a constant times \(e^{-2x}(x+x^2)(1+\log L+|\log x|)^4\). The supremum is \(O((\log L)^4)\) for large \(L\). The rest of the transition has \(\chi\) bounded below by a positive constant and the derivative terms are exponentially suppressed in \(L\), up to the common \(r^{-2}\) factor.

For the lower bound choose \(s_r\in(1,2)\) with \(L\chi(s_r)=2\), so \(\delta_r=2-s_r\) satisfies \(\delta_r^{-1}\sim\log L\). The trace-free coefficient \(L^2q^2-L(q'-q/s_r)\) is asymptotic to \((4-2)\delta_r^{-4}\), and \(a(s_r)^{-2}=A_r^{-2}e^{-4}\) tends to a positive constant. The error \(O(L)\) in \(b\)-norm and the background curvature are lower order than \(r^{-2}\delta_r^{-4}\). This gives the lower physical trace-free Ricci peak. The same order lower-bounds the full curvature peak because trace-free Ricci is a contraction of the Riemann tensor with a dimension-dependent bound. The full curvature upper bound also bounds its trace-free Ricci contraction.

For the outward oriented unit round sphere and the specified normalized positive twistor, \(P\psi=0\), \(\operatorname{Ric}=3g\) and \(R=12\). Consequently \(F=C=0\), \(\sup|\operatorname{Ric}^0|=0\) and \(\sup|\operatorname{Rm}|=\sqrt{24}\). All four statements pass to the allowed time-independent marking-preserving spin pullbacks and constant phase by naturality. [RTD-B04 round pair](../../../06_real_time_dynamics/notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md#L15) · [RTD round calibration](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L99)

For every fixed \(\varepsilon>0\), \(F+\varepsilon C\) tends to infinity along this profile, so any bounded sublevel of this potential excludes its tail. The calculation concerns the frozen spatial configurations and the stated round control. Existence of smooth trajectories, compactness of their bounded sublevels and recognition from a modified rest state require further arguments. No source version or coefficient discrepancy arose in Reader A's calculation.
