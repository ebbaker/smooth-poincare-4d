# A disk of negative action on the physical two-visit return

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The local thread metadata records GPT-6.2 Astra/ultra as the lead configuration. The baseline is `01ac1ed919b0`, with azimuth-note SHA-256 prefix `45bb2a172600`. This is an analytic estimate on the original marked preparation. [Frozen request](../research-progress/handoffs/REQUEST_SECTION_DISK_20261130.md) · [Input return, equations (1)–(11)](AZIMUTH_WINDOW_TRANSPORT_20261130.md) · [Independent disk replay](../reviews/SECTION_DISK_REPLAY_20261130.md) · [Independent finite-change replay](../reviews/FINITE_RETURN_REPLAY_20261130.md)

The lifted return displaces the boundary of the disk (4) by at least \(3mr/4>0\) with winding \(-1\). In one ambient primitive every complete segment from the disk has action \(<-519P/512\). On a second enclosing ball an explicit outward change moves the old center by more than \(b\delta\) in scaled height. The same disk certifies a periodic orbit of action \(<-515P/512\) on that ball. The sizes below depend only on parameters of the input construction.

## The section and its lift

Keep the original oriented smooth Riemannian puncture, pole, signed coefficient in \(\Lambda^-_p\), self-dual \(\Omega=d\alpha\), disk, entire zero circle \(Z\), marked end, line, cap and attaching collar. On the twisted product double cover, \(f=\rho^2/2-z^2,\ h=z\rho^2,\ \Omega=dt\wedge df+d\phi\wedge dh\), with deck action \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). Fix one ambient primitive equal to \(\alpha_0=(a-f)dt-h\,d\phi\) throughout the relevant tube, where \(a=P/\ell\) and \(P=\int_Z\alpha>0\). The core period agrees, so the closed difference from the given primitive is exact in the tube and a cutoff of its potential gives this ambient choice. Integrals along open segments below always use that representative. [Taubes (1.1)–(1.2), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Original inside and primitive](SWEPT_TUBE_BALL_20261130.md) · [Base collar and reached joint](BASE_WINDOW_RETURN_20261130.md)

On the positive exact \(L\)-face of \(H_3=\partial V_3\), write \(h=L^3q(1-q^2)\) for the **entrance label on the old round sheet**. The old interval \(J_0=[h_-,h_+]\) uses \(q\in[6/25,3/10]\). Write \(F_L=L^2(1-3q^2)/2\), \(W=F_L+\epsilon B(t)(1+h/L^3)\), \(S=\int_e^t W(v,h)\,dv\), \(\psi=\phi+S_h\). At each pulse \(c\) use entrance \(e=c+w\), \(u=(t-c)/w\), \(w=\ell/8\), and \(I=\int_{e-2\ell}^e B=3w\). The pulse is even about its center and flat at its ends. The reference graph adds \(\lambda B(3+\cos2\psi+u\sin2\psi)\) to \(W\). Put \(k=\lambda I>0,\ b=k/L^3\). The input gives \(4k<d\), the guard clearance, \(4k\le P/16\), \(5\lambda<s_c/4\). The interval \(J=[h_--4k,h_++4k]\) lies in the exact positive guard.

At consecutive entrances the physical angle gains
\[
 g(h)=\ell F'_L(h)+\epsilon I/(2L^3),\qquad g(h_*)=-\pi n,
 \qquad 1/4<q_*<2/7 .
\]
The physical height for each drift is its value after that visit's kick. On the universal angle lift take \(x=(h-h_*)/L^3\) and \(y=\phi-\pi/2+j\pi n\) at entrance \(j=0,1,2\) in decreasing base time. Set \(G(x)=g(h_*+L^3x)+\pi n\). In these Euclidean coordinates the reference half map and full return are
\[
 T(x,y)=(X,y+G(X)),\qquad X=x-b\sin 2y,\qquad R_0=T^2 .                 \tag{1}
\]
Indeed \(\psi'=0\) in base time, including the gap with the definition of \(S\) extended to the next entrance. The odd part of the kick integrates to zero over each visit. Integer \(n\) gives the same formula on both lifts. Thus a zero of \(R_0-\mathrm{Id}\) closes with total physical angle change \(-2\pi n\).

## Choosing the disk on the old return

All norms below use \((x,y)\) and the Euclidean norm. Set \(p=\max_J|L^3g'|\), \(s=\max_J|L^6g''|\), \(h_M=\max_J|h|\). These are explicit input constants. If \(q_J\) is the unique root in \((0,1/\sqrt3)\) of \(L^3q_J(1-q_J^2)=h_++4k\), monotonicity gives
\[
 p=\frac{3\ell}{L}\frac{1+3q_J^2}{(1-3q_J^2)^3},\qquad
 s=\frac{3\ell}{L}\frac{24q_J+36q_J^3}{(1-3q_J^2)^5},\qquad h_M=h_++4k .
\]
Write \(v=L^3g'(h_*)<0\). At the center,
\[
 M=DT(0)=\begin{pmatrix}1&-2b\\v&1-2bv\end{pmatrix},\quad
 A=M^2-\mathrm{Id},\quad
 \det A=4-(2-2bv)^2<0,\quad m=|\det A|/\|A\|_{F}>0.                   \tag{2}
\]
Here \(M\) has determinant one. The least singular value of \(A\) is at least \(m\).

A kick followed by a shear gives the derivative bound \(C\) and bilinear second derivative bound \(H\) for \(T\), and the chain rule gives \(H_2\) for its square:
\[
 C=(1+p)(1+2b),\qquad H=4b(1+p)+s(1+2b)^2,\qquad H_2=H(C^2+C).
 \tag{3}
\]
The two shears have first-derivative norms at most \(1+2b,1+p\) and second-derivative norms at most \(4b,s\). The two old entrance kicks total at most \(2k\) in absolute height variation. The within-visit variation along the entire itinerary is at most \(2\sqrt2 k\), by integrating \(|F_\phi|\) up to a first guard exit on the graph \(f=F\). Thus the derivative bounds apply on every radius from the center with initial height in \(J_0\).

Define \(V_1=h_M p(1+2b)+k\), \(V=(1+C)V_1\). Fix the closed disk \(D_r=\{x^2+y^2\le r^2\}\) with
\[
 r=\min\left\{\frac{\min(h_*-h_-,h_+-h_*)}{2L^3}, \frac1{4(1+C^2)},\frac{m}{2H_2},\frac{P}{32V}\right\}>0.              \tag{4}
\]
All four choices precede the trial. For \(z\in D_r\), Taylor's integral remainder bounds \(|R_0(z)-z-Az|\le H_2|z|^2/2\). On the positively oriented boundary, the straight-line homotopy from \(Az\) to \(R_0(z)-z\) stays at distance at least
\[
 mr-H_2 r^2/2\ \ge\ 3mr/4                                                  \tag{5}
\]
from zero. Its winding is \(\operatorname{sign}(\det A)=-1\). Throughout the disk, \(|R_0(z)-z|\le(1+C^2)r\le1/4\), in the same lift. The lower bound also applies with \(r\) replaced by \(|z|>0\), so the reference center is the only zero in the disk.

## Raw action through both visits

Let \(F=W+Q\) denote either exact graph used here, with \(Q\) the entire extra term in the moving phase. On each half itinerary
\[
 (a-F)dt-h\,d\phi=(a-Q)dt-h\,d\psi+d(hS_h-S).
\]
At entrance the potential is zero. At the next entrance its value is
\[
 E(h')=\int_{e-\ell}^e W(v,h')\,dv-h'g(h'),\qquad E'(h')=-h'g'(h').
\]
Use \(h'=h_*+L^3X\) from (1). The half segment on \(H_3\) has action
\[
 j(z)=-P+E(h')+\tfrac{k}{2}(3-\cos 2y),\qquad
 \mathcal A_0(z)=j(z)+j(Tz).                                               \tag{6}
\]
The odd sine integrates to zero and the time orientation supplies the sign of \(-P\). This integrates each gap as well as each active visit. It requires no section closing arc or endpoint adjustment. Differentiation bounds \(\|Dj\|\le V_1\), hence \(\|D\mathcal A_0\|\le V\). At the reference center (6) equals \(-2P+2\ell(F_L(h_*)-h_*F'_L(h_*))+\epsilon I+2k<-535P/512\) by the input radius and period inequalities. On the **entire closed disk**,
\[
 \mathcal A_0(z)<-535P/512+Vr\le-519P/512 .                                \tag{7}
\]
Only at a genuine return to the starting point is this segment integral the gauge-independent closed action. [Center calculation, equation (11)](AZIMUTH_WINDOW_TRANSPORT_20261130.md)

**Comparison criterion.** Suppose another boundary on the same marks and known inside has a continuous complete physical return from \(D_r\), with the entrance identified and the same closing lift, and raw action \(\mathcal A'\) in the fixed ambient primitive. If
\[
 \sup_{\partial D_r}|R'-R_0|<3mr/4,\qquad
 \sup_{D_r}(\mathcal A'-\mathcal A_0)<519P/512 ,                            \tag{8}
\]
the boundary displacement homotopy avoids zero. In the absence of an interior zero, the normalized displacement would extend its boundary circle map over the disk, forcing winding zero. Thus some interior point closes, and (7)–(8) make its action negative. This uses only continuous returns. In particular, evading this obstruction while retaining a complete comparable return with all its fixed orbits nonnegative requires reaching at least one threshold in (8). A lost itinerary or a change of section or lift requires a fresh physical comparison. The degree controls existence; neither uniqueness nor hyperbolicity of an arbitrary comparison orbit follows from (8).

## A finite change on the physical collar

Use the previously embedded collar \(C_{\rm col}(x_0,s_0)\) of \(H_1\) and write \(s_3(x_0)\) for the height of \(H_3\) there. On the positive guard add \(\delta\lambda B(2+\sin2\psi)\) to the physical graph. Use the deck pullback on the negative guard. With the old cutoff \(\theta\) supported in the larger exact neighborhoods, the extra time on the entire collar is
\[
 u_\delta=\delta\lambda B\big[(1-\theta)2\chi+\theta(2+\sin2\psi)/(1+|h|/L^3)\big].
\]
Use the reflected expression on the other sheet and extend the localized angular term by zero. The graph is \(s_3+u_\delta\). On the guard \(\chi=\theta=1\) and the collar field is \((1+|h|/L^3)\partial_f\) at fixed \(t,\phi,h\), which realizes the stated change exactly. The graph remains smooth in the pulse ends. It moves the reached rounded joint through its actual collar by the positive \(2\delta\lambda B\chi\) contribution there. The new time is bounded by \(3\delta\lambda\). For \(0<\delta\le1/8\), the old and new azimuthal heights together cost at most \((3+\sqrt2+3/8)\lambda<5\lambda<s_c/4\). The base-window time already satisfies \(s_2<s_c/4\). Flowing by \(u_\delta(x_0)\zeta(s_0)\partial_{s_0}\), with \(\zeta=1\) on \(|s_0|\le s_c/2\) and supported in the collar, takes \(V_3\) to the nested cap-free \(V_\delta\cong D^4\), retaining the disk and full zero set in its interior. Thus the marked form, metric and primitive are evaluated on an actual new boundary. At the entrance \(B=0\) and both sections coincide. [Old compact side, cutoffs and collar width](AZIMUTH_WINDOW_TRANSPORT_20261130.md)

On the new graph the extra term over \(W\) is
\[
 Q_\delta=\lambda B\,[3+\cos2\psi+(u+\delta)\sin2\psi+2\delta].
\]
In base time \(\phi'=-F_h,\ h'=F_\phi\), so \(\psi'=-F_h+W_h+S_{hh}F_\phi=0\). Hence every trajectory obeys \(\int|F_\phi|\,|dt|\le 2\sqrt{1+(1+\delta)^2}\,k<4k<d\) up to any first guard exit, over the full double traversal. In the gaps the height is constant and the twist continues. Every initial point of the disk follows both visits and both gaps inside \(J\). The centered trial half map and half action are exactly
\[
 \begin{split}
 X_\delta&=x+b[-\sin2y+\delta\cos2y],\qquad T_\delta z=(X_\delta,y+G(X_\delta)),\\
 j_\delta(z)&=-P+E(h_*+L^3X_\delta)
          +\tfrac{k}{2}[3-\cos2y+\delta(2-\sin2y)] .
 \end{split}                                                               \tag{9}
\]
Write \(R_\delta=T_\delta^2\), \(\mathcal A_\delta=j_\delta+j_\delta\circ T_\delta\).
Put
\[
 U=b(1+p),\quad E_R=(1+C)U,\quad Q_1=h_M p b+3k/2,\quad D_2=2Q_1+V_1 U.
\]
A single step at a common input changes by at most \(U\delta\) in norm and \(Q_1\delta\) in action, using the derivative of \(E\). For the second step, apply those same-input estimates at the new first endpoint, then use the old Lipschitz bounds \(C,V_1\) between the old and new first endpoints. All interpolated first heights lie within \((1+\delta)k\) of the old interval, and the next old kick adds at most \(k\). The new second kick adds at most \((1+\delta)k\). All derivative arguments therefore stay in \(J\). It follows on \(D_r\) that
\[
 |R_\delta-R_0|\le E_R\delta,\qquad |\mathcal A_\delta-\mathcal A_0|\le D_2\delta.  \tag{10}
\]
Take the single positive amplitude
\[
 \boxed{\displaystyle\delta=\min\{1/8,\ r,\ mr/(4E_R),\ P/(128D_2),\ 1/(4pb)\}.}    \tag{11}
\]
Then the new boundary displacement has winding \(-1\) and norm at least \(mr/2\). Every new segment from the disk has raw action \(<-515P/512\). This applies (8) to a nonzero finite change. In fact, at the old center the first scaled height is \(b\delta\), and its angular displacement \(\gamma=G(b\delta)\) lies in \([-1/4,0)\). The second kick is \(b(-\sin2\gamma+\delta\cos2\gamma)>0\). Thus the full return moves the former fixed point by **more than \(b\delta\) in its height coordinate**.

An explicit zero on the trial is given by \(x=0,\ y=\tfrac12\arctan\delta\) in the interior of \(D_r\). Its kick vanishes on each visit and its total angle gain is \(-2\pi n\). Its closed action is exactly
\[
 \mathcal A_\delta=\mathcal A_0(0)+k\,[1+2\delta-\sqrt{1+\delta^2}] .              \tag{12}
\]
The increase in (12) lies strictly between zero and \(2k\delta\le P/256\), so this orbit has action \(<-533P/512\). Its within-visit height excursion is the reference excursion divided by \(\sqrt{1+\delta^2}\), since the constant part of the sine kick cancels pointwise at this phase. The two half derivatives there again have determinant one and trace \(2-2bv\sqrt{1+\delta^2}>2\). The orbit thus moves even though it retains its winding and hyperbolicity.

For the new surface let \(F=W+Q_\delta\) in the physical coordinates and evaluate \(D=\rho^2+4z^2\) at its points. Smaller \(f\) is inside. With orientation \(dt\wedge df\wedge d\phi\wedge dh/D\), the outward characteristic generator has
\[
 K=(-\partial_t+F_h\partial_\phi-F_\phi\partial_h)/J_F,\qquad
 J_F=\sqrt{D+F_t^2+F_\phi^2/\rho^2+\rho^2D F_h^2}/D .
\]
The positive orbit time is \(T_{\rm phys}=\int_{e-2\ell}^{e}J_F(t,\phi(t),h(t))\,dt\), finite on the compact guarded itinerary. A one-base deck identification reverses \(h\), while the entire orbit has \(h>0\). Since \(t\) decreases strictly, the full return gives its first period. The probability obtained from normalized physical time has mean \(\mathcal A_\delta/T_{\rm phys}<0\), an upper bound on the least mean on this whole boundary. The positive-action enclosing-ball existence problem on an arbitrary marked smooth type remains open. [Outward density and physical field](AZIMUTH_WINDOW_TRANSPORT_20261130.md) · [Other controls and continuation](../continuation-notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md)
