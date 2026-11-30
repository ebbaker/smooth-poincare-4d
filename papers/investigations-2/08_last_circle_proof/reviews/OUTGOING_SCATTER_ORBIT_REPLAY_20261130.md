# Outgoing scattering changes the closed orbit and its action

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent E2 replay of revision 1 on 2fe7e3148bd4. The request records GPT-6.2 Sol/ultra as the dispatch configuration. Separate runtime model and effort metadata were unavailable to this reader. Input SHA-256 prefixes are 250d2452474b (request), 5e9c4a81bfde (rounded control), cea82047114a (disk) and 45bb2a172600 (azimuth pulse). Evidence is analytic on one changed boundary per fixed prepared input, near the positive-sheet saddle \(z_p\). [Issued request](../research-progress/handoffs/REQUEST_OUTGOING_SCATTER_20261130.md) · [Rounded control](../notes/ROUNDED_JOINT_PASSAGE_20261130.md) · [Section disk](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md) · [Pulse map and primitive](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md)

The continued saddle closes with a strict quadratic increase in its action, bounded by \(P/512\) for a sufficiently small positive displacement. The old saddle's launch point gives an open two-visit segment whose raw integral decreases to first order. Both signs use the full physical return in the common entrance lift and ambient primitive.

## First-gap exit and raw integral

Keep the smooth oriented Riemannian preparation, its self-dual form, enclosing ball and marked collar from the rounded control. On the exact positive tube use \(\omega=d\phi\wedge dh\), \(\Omega=dt\wedge df+\omega\) and the same ambient primitive \(\alpha=(a-f)dt-h\,d\phi\) with \(a=P/\ell\). The original flat product model is Taubes's (1.1)–(1.2), p. 222. On the outward graph \(f=F(t,\phi,h)\), smaller \(f\) is inside. In increasing \(s=t_{\rm in}-t\) the transverse characteristic is \((\dot\phi,\dot h)=(F_h,-F_\phi)\), with \(\iota_{X_F}\omega=d_w F\). These equations follow from the restricted two-form and outward orientation. [Taubes, §1, (1.1)–(1.2)](https://arxiv.org/pdf/math/9901142#page=2) · [Rounded control, (2)–(5)](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

In the second steering slab of the first gap, let \(P_s\) be the map of the old graph \(F^0\). For incoming transverse point \(\xi\), put \(\eta(s)=\Phi_{B_1}^{\sigma l(s)}\xi\). The new graph and track are
\[
 \begin{aligned}
 F^\sigma(t,w)&=F^0(t,w)+v'(s) A(P_s^{-1}w)
          +\sigma l'(s)B_1\bigl(\Phi_A^{-v(s)}P_s^{-1}w\bigr),\\
 w(s)&=P_s\Phi_A^{v(s)}\eta(s).
 \end{aligned}                                                          \tag{1}
\]
The push-forward of \(X_{B_1}\) by \(\Phi_A^{v(s)}\) has Hamiltonian \(B_1\circ\Phi_A^{-v(s)}\) under this sign convention. This yields (1) because \(P_s\) is symplectic. Smooth compact supports fix the joins. The added height is bounded by \(\sigma\|l'\|_\infty\|B_1\|_\infty\), so a sufficiently small \(\sigma\) fits the remaining width and the vertical collar isotopy carries the original compact side to the new graph. In the linear core, \(X_{B_1}=\partial_\phi\) and \(\eta(s)=(\phi(\xi)+\sigma l(s),h(\xi))\). At the exit \(v=0,\ l=1\), which gives \(P_{s_{\rm out}}\Phi_{B_1}^{\sigma}\xi\). The angle uses the lift continued from the retraced control. Shrink the neighborhood of \(z_p\) and displacement limit so the translation stays in the core and both old reference tracks stay on the round plateau. The actual steered track spends positive base time in the open rounding before the step, on a compact subinterval of the original hold. This part of the passage persists for the nearby inputs by openness of the rounding patch.

For the raw integral, the pullback of \(\alpha\) on \(F^0\) under \(w=P_s\xi\) is \(\lambda_\Sigma+d\mathcal L\), with \(\lambda_\Sigma=-h\,d\phi\) on the inlet and \(\mathcal L(0,\xi)=0\). Its derivative is \(\omega\) in moving coordinates because \(\partial_s\) follows the old kernel. On (1) the pullback acquires \([v'A(\xi)+\sigma l'B_1(\Phi_A^{-v}\xi)]\,ds\). Define
\[
 M_A(v,\eta)=\int_0^v(\lambda_\Sigma(X_A)+A)(\Phi_A^u\eta)\,du.
\]
Cartan's formula gives \((\Phi_A^v)^*\lambda_\Sigma=\lambda_\Sigma+d_\eta M_A\). The \(ds\) term from the moving \(\Phi_A^{v(s)}\), together with \(v'A\,ds\), supplies the other part of \(dM_A\). This term integrates to zero because \(v=0\) at both ends, including with the changed exit. The remaining integral apart from \(d\mathcal L\) is
\[
 \int \sigma l'(s)(\lambda_\Sigma(X_{B_1})+B_1)(\eta(s))\,ds
 =-h_*\sigma.                                                          \tag{2}
\]
Here \(\lambda_\Sigma(X_{B_1})+B_1=-h+(h-h_*)=-h_*\). On either old reference track \(\mathcal L(s,\xi)=s[-a+F_L(h)-hF_L'(h)]\), since \(h\) is fixed and that track remains on \(F^0=F_L(h)\). The new and control exit values of \(\mathcal L\) coincide. The remaining gap preserves \(h\), advances \(\phi\) by an angle depending only on \(h\), and has raw action independent of the inlet angle. Thus the full first gap inserts \(+\sigma\) at its outgoing angle and changes its integral by precisely (2). The deck mate lies at negative height at the second positive visit and contributes no second insertion. [Control corridor and signed collar](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#geometry-fixed-before-comparing-returns)

## Two-visit closing equation

Use saddle-centered coordinates \(q=(x,\theta)\), where \(\theta=y-d_0\), \(y=\phi-\pi/2+j\pi n\) at entrance \(j=0,1,2\), \(x=(h-h_*)/L^3\), and \(d_0=3r/2\). Retain \(G(x)=g(h_*+L^3x)+\pi n\), \(G(0)=0\), \(v_*=G'(0)<0\), \(b=k/L^3>0\), and write \(\mathcal E(u)=E(h_*+L^3u)\). The shifted pulse fixes its moving phase \(\psi-d_0\), so the control half map is \(Tq=(X,\theta+G(X))\), \(X=x-b\sin2\theta\). Its half action is
\[
 j(q)=-P+\mathcal E(X)+\tfrac{k}{2}(3-\cos2\theta),
 \qquad \mathcal E'(u)=-(h_*+L^3u)G'(u).                               \tag{3}
\]
The odd sine integrates to zero against the even pulse, and the endpoint potential \(hS_h-S\) supplies \(\mathcal E(X)\) at the outgoing height. The other slabs retain their retraced exits and integrals. For \(S_\sigma(x,\theta)=(x,\theta+\sigma)\), the full local return and raw integral are
\[
 R_\sigma=T\circ S_\sigma\circ T,\qquad
 \mathcal A_\sigma(q)=j(q)+j(S_\sigma Tq)-h_*\sigma.                     \tag{4}
\]
These formulas use the physical entrance and hold on an open neighborhood with the core, collar and guard constraints above. [Disk (1) and (6)](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md) · [Pulse and endpoint identity (5), (10)](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md)

Put \(Y=\theta+G(X)+\sigma\) and \(Z=X-b\sin2Y\), so \(R_\sigma(q)=(Z,Y+G(Z))\). Height closure forces \(\sin2Y=-\sin2\theta\), hence \(Y=-\theta\) on the small lift. Angular closure then gives
\[
 \theta=\tfrac12G(x),\qquad X=x-b\sin G(x),\qquad
 \sigma=-G(x)-G\bigl(x-b\sin G(x)\bigr).                                \tag{5}
\]
The right side of the scalar equation vanishes at zero and has derivative \(-v_*(2-bv_*)>0\) there. Hence there is a unique nearby smooth solution, with \(X>x>0,\ \theta<0,\ Y>0\) for small positive \(\sigma\). Its derivative in the shift satisfies \(X'(0)=(1-bv_*)/[-v_*(2-bv_*)]\). The solution stays outside \(D_r\) for small \(\sigma\), since \(z_p\) is at distance \(r/2\) from \(D_r\). The derivative of (4) preserves area and tends to \(DT(0)^2\), where \(DT(0)\) has determinant one and trace \(2-2bv_*>2\). The continued fixed point is hyperbolic.

On the traversed compact graphs the physical time is the integral of \(J_F\,|dt|\), where \(J_F=\sqrt{D+F_t^2+F_\phi^2/\rho^2+\rho^2D F_h^2}/D\), \(D=\rho^2+4z^2>0\). It is finite and strictly positive. Decreasing base time and \(h>0\) exclude closing after one base turn because the deck map reverses \(h\). The fixed point closes after two visits with physical angle increment \(-2\pi n\). Near \(q=0\) no other integral angular shift can solve the return equation. [Outward clock](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

## Closed action of the continued saddle

Let \(A_J=2j(0)<-535P/512\) be the control saddle's closed action. At the continued saddle the half action cosine terms coincide and the two outgoing heights are \(h_*+L^3X\) and \(h_*+L^3x\). Thus its action \(A_\sigma^{\rm cl}\) obeys
\[
 A_\sigma^{\rm cl}-A_J
 =\mathcal E(X)+\mathcal E(x)-2\mathcal E(0)+k(1-\cos G(x))-h_*\sigma.
                                                                        \tag{6}
\]
For \(\mathcal D(u)=\mathcal E(u)-\mathcal E(0)+h_*G(u)\), equation (5) cancels the \(h_*\) terms in (6), giving
\[
 A_\sigma^{\rm cl}-A_J
 =\mathcal D(X)+\mathcal D(x)+k(1-\cos G(x)),\qquad
 \mathcal D'(u)=-L^3uG'(u).                                             \tag{7}
\]
Each height contribution in (7) is strictly positive for \(\sigma>0\). Its \(x\)-derivative is \(-L^3X[G'(X)X_x+G'(x)]\), using \(X=x-b\sin G(x)\). The bracket is \(-d\sigma/dx\). Hence the exact change and its leading term are
\[
 A_\sigma^{\rm cl}-A_J=L^3\int_0^\sigma X(\tau)\,d\tau
 =\frac{L^3(1-bv_*)}{-2v_*(2-bv_*)}\,\sigma^2+O(\sigma^3).              \tag{8}
\]
In the relevant scaled height interval take \(p=\max(-G')\) over the disk note's \(J\) and \(g_{\min}=\min(-G')>0\) over an interval containing \([0,X]\) throughout the chosen branch. Equation (5) and \(0<x<X\) give \(g_{\min}X<\sigma<2pX\). Integration yields
\[
 \frac{L^3\sigma^2}{4p}<A_\sigma^{\rm cl}-A_J
             <\frac{L^3\sigma^2}{2g_{\min}}.                             \tag{9}
\]
Impose \(\sigma\le\sqrt{P g_{\min}/(256L^3)}\) along with the geometric constraints. The new action lies strictly between \(A_J\) and \(A_J+P/512<-534P/512\). Normalized elapsed time gives a negative invariant mean on the new whole boundary. The closed action is invariant under exact changes of primitive. [Control saddle and negative-action margin, (10)](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#complete-return-and-comparison-with-both-thresholds)

## Two visits launched at the former saddle

At \(q=0\) the first kick leaves \(X=0\), the first exit angle is \(\sigma\), and the full lifted return is
\[
 R_\sigma(0)=(Z_0,\sigma+G(Z_0)),\qquad Z_0=-b\sin2\sigma.               \tag{10}
\]
For \(0<\sigma<\pi/4\), the scaled height decreases and the lifted phase increases by strictly more than \(\sigma\). The physical endpoint in the disk coordinates is \((Z_0,d_0+\sigma+G(Z_0))\). In the fixed primitive the change of its complete raw integral is
\[
 \mathcal A_\sigma(0)-A_J
 = \mathcal E(Z_0)-\mathcal E(0)+k\sin^2\sigma-h_*\sigma
 =-h_*(1-2bv_*)\sigma+O(\sigma^2).                                     \tag{11}
\]
The \(\mathcal E(Z_0)\) term uses the second visit's decreased outgoing height. The squared sine term uses its entrance phase. Since \(\mathcal E'>0\) on the relevant positive guard, \(Z_0<0\) gives \(\mathcal E(Z_0)<\mathcal E(0)\). By also requiring \(\sigma<h_*/(2k)\), the raw change is strictly less than \(-h_*\sigma/2\). This segment has distinct endpoints, so (11) uses the issued common primitive. The invariant mean comes from the closed continued orbit in (9).

## Readback of the integrated calculation

The lead's equations (5)–(9) agree with this replay. In (5) the first-gap term is precisely (2), and the change at the former saddle in (6) uses its different terminal height in the second endpoint potential. The finite amplitude in (8) stays below the geometric and scalar-inversion bounds. Its dyadic interval can be chosen because the core inlet and entrance height conditions are open and the unperturbed return is strictly hyperbolic. The former saddle starts at \(\xi_p\) in the core neighborhood. It exits the altered gap at \(h_*\), so the guard bound of the original pulse governs its second visit even though its angle differs. For the continued orbit, the minimum slope \(p_-\) used there bounds the whole branch, including the intermediate parameters in (9). Thus its signed quadratic gain satisfies the issued action allowance. The open integral in (6) and closed integral in (9) refer to the distinct initial points \(z_p\) and \(z_\sigma\) on this same changed boundary. [Integrated calculation, (5)–(9)](../notes/OUTGOING_SCATTER_20261130.md#a-different-lifted-return-and-a-different-closed-orbit)
