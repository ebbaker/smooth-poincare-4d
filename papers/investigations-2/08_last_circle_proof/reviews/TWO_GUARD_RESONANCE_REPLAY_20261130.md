# B43-E2 · Radius-\(R\) resonance after a late angular step

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytic replay at \(\texttt{0e13b02f16fa}\). Actual serving variant and reasoning effort unavailable. SHA-256 prefixes for the inputs are \(\texttt{ac72596c1f6a}\) (B42), \(\texttt{8d5801fe6ae96}\) (B42 final replay), \(\texttt{0b3efbbd0401}\) (B42 physical replay), \(\texttt{45bb2a172600}\) (azimuth transport), \(\texttt{db148feb3520}\) (base window) and \(\texttt{1bc56b2451aa}\) (joint angular step).

On the fixed B42 marked ball, every sufficiently small nonzero constant angular step of the specified form on the cleared late \(R\) slab breaks the old \(R\) characteristic there and leaves a nearby simple negative-action characteristic. Its first period uses two visits for even \(n\) and four for odd \(n\). The four-visit Jacobian is nondegenerate for the frozen amplitudes. The same continuation also follows from a direct two-visit equation with the old angular increment fixed in the real lift. The claim concerns the local small-step family, with the admitted \(L\) profile held fixed.

## The two physical visits

Use the oriented flat Riemannian germ on the normal double cover of the original smooth puncture, with the original marked pole and signed compact-frame coefficient, exact self-dual form \(\Omega\) and outward boundary orientation. Put \(\rho^2=x^2+y^2\), \(f=\rho^2/2-z^2\), \(h=z\rho^2\), \(a=P/\ell\), and \(P=\int_Z\alpha>0\). In the tube \(\Omega=dt\wedge df+d\phi\wedge dh\), and the primitive representative is \(\alpha_0=(a-f)dt-h\,d\phi\). It is deck invariant and agrees with the core period, so the original primitive differs by an exact differential on the tube. The deck map on the double cover is \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\), with \(t\bmod 2\ell\). On a regular graph \(f=F(t,\phi,h)\) with the smaller \(f\) side inside, increasing \(b=e-t\) follows the outward characteristic, with \(d\phi/db=F_h,\ dh/db=-F_\phi\). [Taubes, §1, (1.1)–(1.2)](https://arxiv.org/pdf/math/9901142#page=2) · [Original primitive and outward normalization](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates)

On the old positive \(R\) band put \(h=R^3v(1-v^2)\), \(v\in[7/50,3/20]\) and \(F_R(h)=R^2(1-3v^2)/2\). Write \(w=\ell/8,\ I_B=3\ell/8,\ k=\lambda I_B>0,\ \eta_B=\epsilon_B I_B/(2\pi L^3)\). At each visit, \(W(t,h)=F_R(h)+\epsilon_B B(t)(1+h/L^3)\). Use the entrance \(e_j=e-j\ell\), the phase \(\psi=\phi+\partial_h\int_{e_j}^tW(s,h)\,ds\), and the old angular summand \(\lambda B[3+\cos(2\psi)+(t-c_j)\sin(2\psi)/w]\). The old graph equations give \(d\psi/dt=0\) and \(dh/dt=\lambda B[-2\sin(2\psi)+2(t-c_j)\cos(2\psi)/w]\). The time-odd term integrates to zero over the visit, and the round gap uses the height at the pulse exit. Thus in the original real lift the unmodified half map is
\[
 {\cal T}(h,\phi)=(u,\phi+g(u)),\qquad
 u=h+k\sin(2\phi),\qquad
 g(h)=\ell F'_R(h)+\frac{\epsilon_B I_B}{2L^3}
      =-\pi(m_R(v)-\eta_B),
 \quad m_R(v)=\frac{13n}{4}\frac{v}{1-3v^2}.
\]
Here \(m_R(7/50)=2275n/4706<n/2\) and \(m_R(3/20)=195n/373>n/2+\eta_B\). Monotonicity gives a unique \(v_c\) in the open band with \(m_R(v_c)=n/2+\eta_B\). Write \(h_c=R^3v_c(1-v_c^2)\) and \(g_c=g(h_c)=-\pi n/2\). At the old launch \((h_c,\pi/2)\) the successive entrance heights are \(h_c\), the phases are \(\pi/2+jg_c\), and all net kicks vanish. Over each pair of visits the within-pulse excursion is bounded by \(2\sqrt{2}\,k\), strictly inside the original guard margin. [Pulse and guard](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates) · [B42 retained \(R\) summand](../notes/FULL_COLLAR_20261130.md#a-negative-periodic-probability-for-every-late-graph)

At every relevant first-gap passage the genuine retraces give the old endpoints on their moving disks. The parameter homotopy from zero to the full retrace remains in their positive regular graph corridors, so it also fixes the angular lift. Off those disks the graph is the old graph. The non-retraced shift and both shear cutoffs miss the \(R\) material labels. Their support preimages are in the marked \(L\) region, and the slice maps carrying those supports are injective. These facts apply to neighborhoods of the finite sequence of old entrance phases, including the \(\pi\)-translate of each phase used in the odd case. The exact endpoint rule for retraces applies even if a path crosses the height range of a different guard during steering. In the second gap each of these \(R\) trajectories is again on the positive round germ, with the first-gap insertions at negative heights on the deck copies. [Rounded retraces](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab) · [Shift supports](../notes/OUTGOING_SCATTER_20261130.md) · [Shear supports and ramps](../notes/PAIRED_FOLDS_20261130.md#the-full-outgoing-paths-and-the-common-primitive)

Use the signed vertical collar on the compact positive late second-gap product certified in B43's geometric check. Take a smooth time bump \(\omega\) supported in the slab interior and of integral one in increasing base length \(b\). Let \(\chi_R\) be a smooth height cutoff supported in the cleared \(R\) interval and equal to one on a neighborhood of \(h_c\). The new \(R\) graph height is \(G_d(b,h)=\omega(b)S_d(h)\), with \(S_d(h)=d(h-h_c)\chi_R(h)\). For all sufficiently small \(|d|\), \(\|G_d\|_\infty\) fits the signed collar and the vertical flow gives the new parametrized compact side. Its positive graph support is in \(e-2\ell<t<c_0-\ell-w\) with \(h>0\). The required deck copy is in \(e-\ell<t<c_0-w\) with \(h<0\). Its graph uses \(G_d\) at the reflected \(h\), so an angular increment on its negative core has sign \(-d\). All positive first-gap arcs here, including their possible retraces, stay at \(h>0\). The deck copy therefore contributes no angular step to the first half map. The fixed \(L\)-profile has separate positive late support. By restricting to the neighborhoods of the old visits and to small \(|d|\), the height after each second pulse is in the \(R\) core where \(\chi_R=1\). In the edited slab \(h\) is constant and the angular increment beyond the round drift is exactly \(S'_d(h)=d\). The remaining round drift commutes with this translation. Writing \(C_d(h,\phi)=(h,\phi+d)\), the two-visit map is
\[
 {\cal P}_d=C_d{\cal T}^2.
\]
It commutes with translation by \(\pi\) on the needed section neighborhoods through the physical endpoint identities. The graph shapes and elapsed times on the intervening rounded pieces need no such symmetry. At the unperturbed launch, \({\cal P}_d(h_c,\pi/2)=(h_c,\pi/2-\pi n+d)\). The old path changes within the slab because \(\partial_h G_d=\omega(b)d\) there at \(h=h_c\), even where the graph values agree at that height. [Base location and disjoint late support](../notes/JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet) · [B42 physical return](FULL_COLLAR_PHYSICAL_20261130.md)

## Jacobians and first periods

Put \(\gamma=g'(h_c)=-3\ell(1+3v_c^2)/[R^4(1-3v_c^2)^3]<0\) and \(c_k=2k\). In \((h,\phi)\) order the half-map derivative at an old entrance is
\[
 M(s)=
 \begin{pmatrix}1&s\\ \gamma&1+\gamma s\end{pmatrix},
 \qquad s=2k\cos(2\phi),\qquad\det M(s)=1.
\]
For even \(n\), both successive values are \(-c_k\). The two-visit derivative is \(M(-c_k)^2\), and
\[
 \det(M(-c_k)^2-I)=4-(2-\gamma c_k)^2<0 .
\]
The fixed-point equation subtracts the old angular winding \(-\pi n\), a multiple of \(2\pi\) in this case. Its implicit branch is smooth and hyperbolic near \(d=0\).

For odd \(n\), the two successive values are \(-c_k,+c_k\). Set \(N=M(c_k)M(-c_k)\). Its determinant is one and \(\operatorname{tr}N=2-\gamma^2 c_k^2\). At the old orbit's \(\pi\)-translated section point the next two derivatives are in the same order. Thus the four-visit derivative is \(N^2\), with
\[
 \det(N-I)=\gamma^2c_k^2>0,\qquad
 \det(N^2-I)=\gamma^2 c_k^2(4-\gamma^2 c_k^2).
\]
For the frozen input \(\lambda=R^2\,2^{-j_A}\), \(\eta_B=\sqrt2\,2^{-j_B}\), \(R=12\ell/(13\pi n)\) and \(I_B=3\ell/8\). The defining equation for \(v_c\) gives an algebraic \(v_c\), and
\[
 |\gamma|c_k=\pi^2\frac{169 n^2}{64}\,2^{-j_A}
                  \frac{1+3v_c^2}{(1-3v_c^2)^3}
\]
is \(\pi^2\) times a nonzero algebraic number. By the transcendence of \(\pi\) it differs from \(2\), so the physical four-visit branch is nondegenerate near zero. The old odd-\(n\) return is elliptic if \(|\gamma|c_k<2\) and hyperbolic if \(|\gamma|c_k>2\). In the elliptic range the same transcendence excludes \(|\gamma|c_k=\sqrt{2}\), which would give \(N^2=-I\). [Base amplitude](../notes/BASE_WINDOW_RETURN_20261130.md#a-single-outward-collar-of-the-actual-boundary) · [Azimuth amplitude](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md) · [Lindemann, *Ueber die Zahl \(\pi\)*, Math. Ann. 20 (1882), pp. 213–225](https://link.springer.com/article/10.1007/BF01446522)

The two-visit equation with angular increment fixed to \(-\pi n\) gives a second construction. Write \(\vartheta_j=\phi_j-(\pi/2+jg_c)\), \(\vartheta=\vartheta_0\), and \(Q(h)=g(h)-g_c\). Then
\[
 u=h-k\sin(2\vartheta),\qquad
 \vartheta_1=\vartheta+Q(u),\qquad
 h_2=u-(-1)^n k\sin(2\vartheta_1),\qquad
 \vartheta_2=\vartheta_1+Q(h_2)+d .
\]
For even \(n\), impose \(\vartheta_1=-\vartheta\) using \(\vartheta=-Q(u)/2\) and \(h=u-k\sin Q(u)\). The remaining equation is
\[
 Q(u-k\sin Q(u))+Q(u)+d=0 .
\]
Its derivative in \(u\) at the old point is \(\gamma(2-k\gamma)\ne0\). For odd \(n\), impose \(\vartheta_1=\vartheta\) using \(u=h_c\), \(Q(h)=-d\), and \(\sin(2\vartheta)=(h-h_c)/k\) on the branch near zero. Both solutions have \((h_2,\vartheta_2)=(h,\vartheta)\). They stay in the required neighborhoods for all sufficiently small \(|d|\). In the odd case the two-base endpoint differs from the launch by \(\pi\bmod 2\pi\), and the next two visits take the translated solution to the launch with total real angular increment \(-2\pi n\). This construction uses the relative two-visit equation alone, including when the original amplitudes are varied enough to meet the exceptional four-visit multiplier.

The first closing displacements \((\Delta t,\Delta\phi)\) in the original lift are \((-2\ell,-\pi n)\) for even \(n\) and \((-4\ell,-2\pi n)\) for odd \(n\). At any earlier odd visit the section height is positive, whereas a deck closure would match its negative. At the second visit for odd \(n\) the angular increment is an odd multiple of \(\pi\). Strict base monotonicity makes the resulting physical orbit simple, since any earlier closing point would require one of those earlier section returns.

## Open primitive and the physical clock

For an old half transit from \(z=(h,\phi)\) to \({\cal T}z=(u,\phi+g(u))\) use \(S(t,h)=\int_{e_j}^t W(v,h)\,dv\) on the pulse and through the round gap. In the moving phase the primitive is
\[
 \alpha_0=(a-(F-W))\,dt-h\,d\psi+d(hS_h-S).
\]
The terminal term is \(\int_{e_j-\ell}^{e_j} W(v,u)\,dv-u\,g(u)\), and the entrance term is zero. The odd pulse term integrates to zero. The complete open integral is therefore
\[
 j(z)=-P+\ell(F_R(u)-uF'_R(u))
               +\frac{\epsilon_B I_B}{2}+\frac{k}{2}(3+\cos(2\phi)).
\]
For a first-gap retrace the moving-coordinate primitive is the old section primitive plus the differential of an endpoint potential and the added Hamiltonian times the signed parameter change. The forward and reverse flow terms cancel, and the potential is evaluated at the old actual exit, preserving this open integral for each material label. The cutoff shifts miss the labels under consideration. In the late positive edited slab, on the constant height \(h_2\), direct integration of \((F-a)\,db-h\,d\phi\) gives
\[
 S_d(h_2)-h_2 S'_d(h_2)=d(h_2-h_c)-h_2d=-h_cd .
\]
The round suffix begins at the changed angle and its primitive integral at that height is azimuth independent. Thus the raw two-visit integral from the same launch to its actual changed endpoint is \(A_2^d(z)=j(z)+j({\cal T}z)-h_cd\), with the deck support paid only on negative-height transits. For odd \(n\) the second pair's two entrance phases are the first pair's phases translated by \(-\pi n\); its raw integral in this representative is equal to \(A_2^d(z)\). The closed action \(A_d\) is \(A_2^d(z)\) for even \(n\) and \(2A_2^d(z)\) for odd \(n\). An exact gauge change telescopes over that actual first period. [Primitive on the old pulses and gaps](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#an-orbit-with-a-nonzero-excursion-and-strictly-negative-mean) · [Raw primitive on a retrace](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

On the continued branch both kicked heights \(u,h_2\) stay in the open old band by continuity. There
\[
 2(F_R(h)-hF'_R(h))=R^2\frac{1+3v^4}{1-3v^2}<\frac{13}{12}R^2 .
\]
With \(\ell R^2\le P/2,\ \epsilon_B I_B\le P/16,\ 4k\le P/16\), the sum of the two old \(j\)-terms is \(<-4P/3\) throughout that neighborhood. Taking \(h_c|d|<P/3\) gives \(A_2^d<-P\). In particular the bound uses the changed height and phase in the raw formula.

On each physical graph piece define \(D_N=\rho^2+4z^2\) at the perturbed points. Orthogonality of \(dt,df,d\phi,dh\), with squared norms \(1,D_N,\rho^{-2},\rho^2D_N\), gives the outward clock
\[
 J_F=\frac{\sqrt{D_N+F_t^2+F_\phi^2/\rho^2+\rho^2D_NF_h^2}}{D_N},
 \qquad \frac{db}{dt_{\mathrm{phys}}}=\frac{1}{J_F}.
\]
For \(m=2\) or \(4\) as above, the actual first period is
\[
 T_d=\sum_{j=0}^{m-1}\int_{e-(j+1)\ell}^{e-j\ell}
           J_{F_d}(t,\phi_d(t),h_d(t))\,dt .
\]
Use the physical graph of each pulse, round suffix and traversed rounded ramp in its respective integral. In each edited \(R\) slab use \(F_d=F_R+\omega S_d\) at its actual constant height. The path consists of finitely many compact regular pieces in the checked graph corridors, so \(0<T_d<\infty\). The two clocks on the odd pairs are integrated separately, since the rounded transits can have different dwell times even with identical endpoint actions. The normalized physical-time probability on the simple orbit has mean \(A_d/T_d<0\) on the whole changed boundary. The admissible small interval of \(d\) depends on the marked collars and the return neighborhoods. [Outward metric and clock](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates) · [Whole-boundary criterion](../notes/ENCLOSING_BALL_AND_ACTION_20261129.md)
