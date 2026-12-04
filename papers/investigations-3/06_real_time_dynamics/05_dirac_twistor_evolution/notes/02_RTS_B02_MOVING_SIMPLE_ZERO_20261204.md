# A moving round twistor zero and the first commuted Cauchy energy

4 December 2026, America/New_York. Working derivation for Edward B. Baker III with OpenAI Codex assistance. Lead gpt-6.2-astra/ultra, bounded analytical checks gpt-6.2-sol/ultra. Input tree 0e15cd5bfefc. [Frozen RTS-B02/E03 test with input hashes](../research-progress/handoffs/07_ISSUE_RTS_E03_MOVING_ZERO_20261204.md) · [Child equation, §§4–5 and Appendix A](../manuscript/inertial_twistor_energy.tex) · [Parent continuation 03](../../continuation-notes/03_AFTER_THE_ROUND_GAP_TEST_20261204.md)

**Result.** The prescribed rotation velocity produces a global smooth solution of the original constrained law on the unit round sphere. At its initial jet, the once-spatially-commuted energy (5) fails the forward estimate \(E_1'(0)\le C E_1(0)\) for smooth linearized Cauchy data with any finite background-dependent \(C\). For shear packets centered a distance \(\epsilon\) behind the moving zero the ratio approaches \(\cot(\epsilon/2)\), in the high-frequency limit at each fixed center. The physical shift gives the same term in a frame following the zero. This is a failure of one differential energy estimate. Its proof uses admissible jets and does not assume a smooth solution map for nearby data.

## 1. A solution of the constrained equation

Use the outward oriented standard Riemannian \(S^4\subset\mathbb R^5\), with the unit round metric \(g_0\), \(V_4=8\pi^2/3\), and its unique spin structure. Self-dual two-forms act on \(S^+\) in the prescribed chirality convention. Use \(c(v)^2=-|v|^2\) and the real part of the Hermitian pairing. Write \(N=e_5,\ p=-e_5\). For the specified unit positive spinor at \(N\), let \(\nabla_Y\Phi=c(Y)\Phi/2\) with that initial value. Its normalized positive projection \(\psi=\sqrt{2/V_4}\Phi^+\) has \(P\psi=0\), \(|\psi|^2=(1+x_5)/V_4\) and a single simple zero at \(p\). Here \(P=\Pi\nabla\), with \(\Pi\) the orthogonal projection onto the kernel of Clifford trace on spinor one-forms. [Bär, §2, (1) and Lemma 1](https://www.jstage.jst.go.jp/article/jmath1948/48/1/48_1_69/_pdf/-char/en#page=2) · [Child §§2, 5 and Appendix A](../manuscript/inertial_twistor_energy.tex)

Let \(X=x_1\partial_5-x_5\partial_1\), with rotation \(f_s=\exp(sX)\), and \(D_X\) its infinitesimal pullback on each indicated bundle, using the continuous spin lift. Prescribe \(\dot g=0,\ \nu=-D_X\psi\). Rotation pullback is unitary, so \((\nu,\psi)_2=0\), and it preserves the twistor equation. At \(p\), \(\nu(p)=-\nabla_X\psi(p)\ne0\). In fact \(|\nu(p)|^2=1/(2V_4)\) by the expansion of \(|\psi|^2\) along the unit \(X(p)=e_1\).

The lift on the space of full Killing spinors satisfies \(D_X^2\Phi=-\Phi/4\) for this rotation. Indeed at \(N\) one has \(\nabla X=0\), so differentiating spin pullback there gives \(\nabla_X\Phi=c(X)\Phi/2\). Apply the same evaluation to the Killing spinor \(D_X\Phi\), use \(|X(N)|=1\), and use uniqueness for the full Killing equation with prescribed value at \(N\). Projection to \(S^+\) commutes with the lift. In particular \(\|\nu\|_2=1/2\). For the physical damping \(\gamma=1\), put \(s(t)=1-e^{-t}\). Then
\[
 g(t)=g_0,\qquad z(t)= f_{-s(t)}^*\psi
   =\cos(s(t)/2)\psi+2\sin(s(t)/2)\nu,\qquad
 p(t)=f_{s(t)}p .
 \tag{1}
\]
The point \(p(t)\) is the unique simple zero in the original smooth marking. Its initial velocity is \(e_1\); equivalently \(\dot p(0)=-(\nabla\psi(p))^{-1}\nu(p)\). Every spinor on (1) has unit norm and zero twistor defect. Writing \(w=z'\), direct differentiation gives \(w'+\gamma w=-\ell z\), with \(\ell=\|w\|_2^2=(s')^2/4\).

To check the metric equation too, use the fixed round chart \(m=g_0+h\), \(v=(dV_m/dV_0)^{1/2}\beta_m^{-1}\psi_m\), where \(\beta_m\) lifts the symmetric comparison. The original kinetic energy in this chart is
\[
 2K=\int|\dot m|_m^2\,dV_m+
       \|\dot v+\mathcal A_m(\dot m)v\|_2^2.
 \tag{2}
\]
Here \(\mathcal A\) is the skew spin connection of the temporal frame comparison in these coordinates. It is pointwise algebraic and linear in its velocity argument. In the symmetric frame \(\mathcal A_{g_0}(k)=0\) for every \(k\), since the derivative of the frame at the base already equals the prescribed horizontal velocity \(-g_0^{-1}k/2\). The half density in \(v\) absorbs the entire scalar volume derivative. At the path \(m=g_0,\dot m=0\), a metric variation in (2) has zero first variation, including its mixed velocity term. Damping has zero metric component there. The potential \(F=\|P_m\psi_m\|_2^2/2\) has zero differential in all directions since its residual vanishes. The remaining constrained equation is precisely the round Hilbert-unit-sphere equation for \(z\) just verified. This proves (1) against all admissible variations in the fixed marking. It is a particular solution for all \(t\ge0\). [Child §4 and proof of Theorem 6.2](../manuscript/inertial_twistor_energy.tex) · [Bourguignon–Gauduchon, symmetric frame map and spin lift, §§2–3](https://www.igt.uni-stuttgart.de/dokumente/schwahn/SpineursVariations_EN.pdf#page=10)

## 2. Which derivatives the energy measures

Linearized displacement and physical velocity in (2) are \(U=(h,\eta)\) and \(V=\partial_t U\). The background has fixed metric, so the two linearized constraints and their time derivatives are
\[
 \int\operatorname{tr}_0h=\int\operatorname{tr}_0 h'=0,\qquad
 (z,\eta)_2=0,\qquad(z,\eta')_2+(w,\eta)_2=0 .
\]
All integrals and spatial norms use \(g_0\). Write \(c_{jk}=[c_j,c_k]/2\). The exact residual derivative at \((g_0,z(t))\) in symmetric-frame and half-density coordinates and its time derivative at fixed \(U\) are
\[
 \begin{aligned}
 T_t U &=P\eta+M_z h,\\
 M_b h&=\Pi\left[-\tfrac14\nabla_i((\operatorname{tr}_0h)b)
 -\tfrac12h_{ik}\nabla_k b
 +\tfrac14(\nabla_jh_{ik})c_{jk}b\right]_i,
 &(\partial_t T_t)U&=M_w h .
 \end{aligned}
 \tag{3}
\]
The fixed-metric spinor derivative, the conformal trace, the frame derivative and the spin-connection term are all present. For instance \(T_t(fg_0,\eta)=P(\eta-\tfrac54 fz)\) because \(Pz=0\) and the Clifford-trace projection of \((\partial_j f)c_{ji}z\) equals that of \(-(\partial_i f)z\). There is no quotient by diffeomorphisms or by conformal variations. The constrained Hessian at each time has form \((T_tU,T_tW)_2\), since the background residual is zero. Write \(H_t=T_t^*T_t\) on smooth fields, using the ambient real adjoint. It has zero components along the two constraint normals since \(T_t(g_0,0)=T_t(0,z)=0\). [Child §§4–5](../manuscript/inertial_twistor_energy.tex) · [Parent residual, (1)](../../notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md)

Here is the kinetic contribution to the linearization. Define \(\mathfrak a(h,k)=\left.\tfrac{d}{d\lambda}\mathcal A_{g_0+\lambda h}(k)\right|_{\lambda=0}\), a pointwise skew endomorphism on spinors, and \(B_t(h,k)=(w,\mathfrak a(h,k)z)_2\). Let \(J_t\) on metric velocities be given by the real pairing \((J_t l,k)_2=B_t(l,k)-B_t(k,l)\) on volume tangents. The quadratic kinetic Lagrangian in ambient coordinates at the path has terms \(\|h'\|_2^2/2+\|\eta'\|_2^2/2+B_t(h,h')\). This follows by expansion of (2), because the first nonzero frame term in a metric perturbation of size \(a\) is \(a^2\mathfrak a(h,h')z\). The mixed term contributes \(J_t h'\) and \((\partial_t B_t)(h,\cdot)\) to Euler–Lagrange. Damping contributes \(\gamma B_t(h,\cdot)\). These last two forms cancel: \(w'+\gamma w=-\ell z\) and both \((z,\mathfrak a z)_2\) and \((w,\mathfrak a w)_2\) vanish. The base volume multiplier is zero. Metric forces use the tangent projection, a fixed subtraction of the constant metric normal. The spinor norm multiplier on the unit sphere gives
\[
 U''+\gamma V+H_t U+\mathcal K_t(U,V)=0,\qquad
 \mathcal K_t(U,V)=\bigl(J_t h',\ \ell\eta+2(w,\eta')_2 z\bigr).
 \tag{4}
\]
Indeed \((z,\eta)''_2=0\) and \(H_tU\) is tangent. This recovers the indicated real normal coefficient. Equation (4) specifies the required acceleration of a smooth linearized jet for all smooth constrained initial \(U,V\). It is also necessary for a differentiable family of smooth solutions. The jet calculation requires no existence of such a family.

Let \(D_1,\dots,D_{10}\) be infinitesimal pullbacks for the ten standard ambient coordinate-plane rotations on tensor and spinor components; \(D_0=I\). They are time independent in the physical marking and their vector fields span each spatial tangent space. Use the one energy
\[
 E_1=\tfrac12\sum_{a=0}^{10}
  \big(\|D_a V\|_2^2+\|T_tD_aU\|_2^2+\|D_aU\|_2^2\big).
 \tag{5}
\]
Thus physical velocity and displacement are measured through one spatial derivative, and the full coupled residual acts on the commuted displacement. Its transverse second metric derivative carries the vanishing spinor coefficient. The spinor part of \(D_a U\) may have a component along \(z\); using (3) on it is legitimate since \(Pz=0\). The actual initial data obey the integral constraints.

Set \(W_a=D_a U,\ V_a=D_a V\) and denote the metric component of \(W_a\) by \(h_a\). Differentiating (5), substituting (4), and pairing \(T_tW_a\) against \(T_tV_a\) gives
\[
 \begin{aligned}
 E_1'={}&\sum_a(T_tW_a,M_wh_a)_2-\gamma\sum_a\|V_a\|_2^2\\
 &+\sum_a\big(V_a,\,[H_t,D_a]U+W_a-D_a\mathcal K_t(U,V)\big)_2 .
 \end{aligned}
 \tag{6}
\]
Equation (6) is evaluated before making a choice of jets. For \(U=(h,0),\ V=0\) all pairings on the second line, all kinetic corrections and damping vanish at that instant. A spinor acceleration from \(H_tU\) is allowed. Its contribution to \(E'_1\) is multiplied by the physical variation velocity. In contrast, the change \(M_\nu h_a\) in the time-dependent residual survives.

## 3. Tracking the zero and retaining the shift

Let \(S(t)=f_{s(t)}^*\) act on metric and spinor sources and \(Q(t)\) the corresponding pullback on residuals. Their infinitesimal generators are \(D_X^E,D_X^F\). All are isometries in their real \(L^2\) spaces. In these coordinates the pole is fixed at \(p\), the background spinor is \(\psi\), and by naturality \(Q(t)T_t S(t)^{-1}=T_0\). But the physical velocity and derivatives commute with pullback by
\[
 S V=(\partial_t-s'D_X^E)(SU),\qquad
 \partial_t(SW_a)=SV_a+s'D_X^E(SW_a).
\]
Here \(SW_a=(SD_aS^{-1})SU\); this keeps the rotated commutators as well. For the test jets \(V=0\) the ordinary time derivative of \(SW_a\) at zero is \(D_X^E W_a\). The derivative of its mass norm vanishes by skew-adjointness. Differentiating the residual term in (5) gives
\[
 (T_0W_a,T_0D_X^E W_a)_2
 =(T_0W_a,(T_0D_X^E-D_X^F T_0)W_a)_2
 =(T_0W_a,M_\nu h_a)_2.
 \tag{7}
\]
The commutator identity follows by differentiating \(T_{f_s^*\psi}f_s^*=f_s^*T_\psi\) and using \(\nu=-D_X\psi\). The spin-only terms cancel because \(D_X^F P=P D_X^E\) on spinors. For metric variations the entire differentiated connection and frame in (3) remains. This verifies (6) in the zero-following coordinates. Dropping the shift would change the tested physical equation. In particular, writing \(W=|\psi|^2\), the physical shear weight and its derivative at time zero are
\[
 \frac{W}{16}=\frac{1+x_5}{16V_4},\qquad
 \frac{\dot W}{16}=\frac{2(\psi,\nu)}{16}=-\frac{XW}{16}
                 =-\frac{x_1}{16V_4}.
 \tag{8}
\]

## 4. Smooth jets for which the derivative is unbounded relative to the energy

Fix \(q_\epsilon=\exp_p(-\epsilon e_1)=-\sin\epsilon\,e_1-\cos\epsilon\,e_5\). Take normal coordinates \(y\) centered there and phase \(\varphi=y^1\), with \(\xi=d\varphi\ne0\) on the chart. Choose a smooth symmetric tensor \(B\) with \(|B|=1,\ B\xi^\sharp=0,\ \operatorname{tr}B=0\), for example the normalized difference of the squares of two local orthonormal covectors perpendicular to \(\xi\). Fix a nonzero real \(\chi\in C_c^\infty(B_1(0)\subset\mathbb R^4)\). At fixed \(\epsilon>0\), for sufficiently large integer \(k\) put \(a_k(y)=k\chi(\sqrt k\,y)\). Extend the following data by zero outside the chart.
\[
 h_k=a_k B\cos(k\varphi),\qquad U_k=(h_k,0),\qquad V_k=0 .
\]
Their support lies in \(B(q_\epsilon,\epsilon^2)\) for all sufficiently large \(k\). Their two constraints and differentiated constraints hold exactly. The transverse polarization is imposed on the phase. The child's Cauchy data have no additional divergence constraint. At these data one can assign the acceleration \(-H_0U_k\) from (4). This is tangent to the two constraints and compatible with their second derivatives since \(\eta=V=0\).

At principal order, for any \(b\in S^+\), (3) on this polarization gives the row \(\tfrac14 c(\xi)c(B_i)b\), where \(B_i\) is the vector from row \(i\). It already has zero Clifford trace since \(B\) is symmetric, transverse and trace-free. Its squared norm is \(|\xi|^2|B|^2|b|^2/16\). The corresponding real pairing for \(b=\psi,\nu\) has \((\psi,\nu)\) in place of \(|b|^2\). The term \(P\eta\) vanishes on these displacements. The frame term involving \(\nabla b\) has one fewer derivative of the phase. The trace term vanishes for all \(D_a h_k\) since the generators preserve the metric.

The four-dimensional envelope satisfies \(\|\nabla^j a_k\|_2=O_\epsilon(k^{j/2})\) for \(j=0,1,2\). For \(a\ge1\) the leading term of \(T_0D_a U_k\) is the shear row just computed, multiplied by \(-k^2a_k(X_a\varphi)\cos(k\varphi)\); the remainder is \(O_\epsilon(k^{3/2})\) in \(L^2\). Every derivative that hits the envelope costs at most \(\sqrt k\) in place of \(k\). The same expansion with \(\nu\) holds for \(M_\nu D_a h_k\). The squared \(a=0\) residual and the total displacement energy are \(O_\epsilon(k^2)\). These error bounds are used at fixed \(\epsilon\).

In the rescaling \(Y=\sqrt k\,y\) the coefficients and volume density converge uniformly to their central values. The integral of \(\chi(Y)^2\cos^2(\sqrt k\,Y^1)\) tends to \(\|\chi\|_{L^2(\mathbb R^4)}^2/2\) by integration by parts. At the center \(|\xi|=|B|=1\) and \(\sum_{a=1}^{10}(X_a\varphi)^2=1\), since the sum for the standard plane rotations is \(|x\wedge\xi^\sharp|^2=|\xi|^2\). Consequently (5)–(8) give
\[
 \lim_{k\to\infty} k^{-4}E_1(0)=K_\chi W(q_\epsilon),\qquad
 \lim_{k\to\infty} k^{-4}E'_1(0)=K_\chi(-XW)(q_\epsilon),\qquad
 K_\chi=\|\chi\|_{L^2(\mathbb R^4)}^2/64 .
 \tag{9}
\]
The same constant occurs because differentiating the squared residual pairs the two symbols and \(2(\psi,\nu)=-XW\). Since \(W(q_\epsilon)>0\), at each fixed \(0<\epsilon\ll1\)
\[
 \lim_{k\to\infty}\frac{E_1'(0)}{E_1(0)}
 =\frac{\sin\epsilon}{1-\cos\epsilon}
 =\cot(\epsilon/2),\qquad
 \lim_{\epsilon\downarrow0}\epsilon\cot(\epsilon/2)=2 .
\]
For each \(\epsilon\) choose a sufficiently large finite frequency, then normalize to \(E_1(0)=1\). This proves the unbounded **positive** derivative asserted at the start. It arises from the physical time derivative of the shear coefficient. The counterexample requires neither the long logarithmic shells nor the projection off the closed kernel used for the parent's stationary spectral question.

## 5. Bearing on the Cauchy and recognition questions

The exact solution (1) converges smoothly to \((g_0,f_{-1}^*\psi)\) on the known standard carrier. Its velocity decays and its configurations have compact closure already in the fixed marking. Smooth local existence, uniqueness and continuous dependence for a neighborhood of these Cauchy data remain open. A forward differential estimate for (5) would fail even if all the corresponding smooth Jacobi solutions existed. Derivative loss, a different energy, or a bound over time intervals requires a separate test.

For an arbitrary global classical damped orbit the child's recognition theorem assumes relative spatial \(C^1\) compactness on marked late unit intervals, with one smooth marking-preserving spin pullback and one constant phase per interval, uniform metric positivity, and a smooth subsequential initial-time metric limit on the original carrier. Producing such an orbit on a sphere of unknown smooth type remains a distinct existence problem. The calculation changes no named case. [Child Theorem 6.2](../manuscript/inertial_twistor_energy.tex) · [Stationary finite-energy result and transverse countersequence](../../notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md)
