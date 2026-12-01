# QAF-E55 · Optimized inward budget for the held-set cap

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical E55 under B22, checkout **a87852fc3b6c**. The [R19 request](REQUEST_R19_E53_E56_20261201.md), blob **7f2733e435ca**, designates gpt-6.2-sol/ultra. Exact serving variant and effort are unavailable. The geometric inputs are [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) **472a0bb38806**, [E39](RETURN_E39_MATCHED_REPLAY_20261201.md) **2b947eed319f**, [E51](RETURN_E51_CURVED_HELD_CAP_20261201.md) **1786ad219549** and [E52](RETURN_E52_CURVED_CAP_REPLAY_20261201.md) **e9a4297e098c**. The generator inputs are [E44](RETURN_E44_ACTION_GENERATOR_20261201.md) **59b6760baf80**, [E49](RETURN_E49_ACTION_REPLAY_20261201.md) **b18b0656e30b** and the [action subsection](../../manuscript/action_and_native_arcs.tex) **e9678c985583**. The traversal premise is that of the [radial subsection](../../manuscript/radial_passage.tex) **134463d93dc5**.

For the fixed E38 native exterior, assume complete traversal and enclose the marked exit's support in a disk of physical radius \(R\). The exact supremum of the E51 product \(2T_0d\) over constant-radius cylinders in the certified literal prism is \(\mathcal B_\Delta(R)=2\max_{0\le d\le\Delta}d\,T_R(d)\), with \(T_R(d)\) below. It uses the actual rounded \(C\), and its evaluation reduces to a scalar maximization after finding one scalar root. A strictly smaller negative action extremum \(-\min S\) certifies the held-set cap for this route, including for an exit with a fold in the mixed projection. The geometry is optimized within this cylinder family. An unsuccessful inequality leaves the existence of a filling open.

## Actual rounded set and literal prism

Keep the smooth oriented original minus Miller–Schupp specimen and cut \(s=1/128\). In the E38 unitary chart \(I=r^2/2\), \(I_0=s^2/2\), \(W=x+iy\), \(\omega=dx\wedge dy\), and \(\widehat A=\lambda=I\,dt+(x\,dy-y\,dx)/2\) on the literal closed prism \(|I-I_0|\le\Delta,\ |t|\le T,\ |W|\le L\). The outward cut orientation is \(dt\wedge\omega\). E38 guarantees \(I_0-\Delta>L^2/2\), and the prism lies over \(U_B=B_{\delta_0/2}(n_c)\) with \(0<\delta_0<s\), disjoint from the prior tube. In particular \(T<\delta_0/2\) by the center line \(W=0\), and \(\theta_0<T/2<s/4\). The tail and original two cap germs lie outside the local surgery region. All inequalities below use physical \(W\) and \(I\) in this prism.

Write \(\xi=2(s-r)/s\) on the inward side, \(p=2m\), \(b(\xi)=1-\xi/2\), and \(\xi_c=c_0^{1/p}\). The E38 rounded held set at inward radius \(r=sb(\xi)\) is exactly the complement of the open angular disk of radius \(\theta(\xi)\) for \(0\le\xi\le\xi_c\), where
\[
 \theta(\xi)=\pi-L_+(c_0-\xi^p)^{1/p},
 \qquad L_+=\pi-\theta_0/2,\qquad \theta(0)=\theta_C .
\]
At \(\xi_c\) its section is the antipodal point, and at larger \(\xi\) it is empty. This follows from the sublevel \(\xi^p+(|z|/L_+)^p\le c_0\) with \(|z|=\pi-d(n,n_c)\). For purposes of testing this chart set \(\theta(\xi)=\pi\) also for \(\xi>\xi_c\); the resulting angular inequality is automatic there. The thick complement and the prior tube were enclosed by \(C\).

Consider a cylinder \(I_0-d\le I\le I_0\), \(|t|\le T_0\), \(|W|\le R<L\), with \(0<d<\Delta\). The condition at a fixed \(r\) is exact because the minimum of the angular cosine over this transverse time cylinder occurs at \(|W|=R,\ |t|=T_0\). The angular cosine is \(\sqrt{1-|W|^2/r^2}\cos t\). Put
\[
 \xi(d)=2(1-\sqrt{1-d/I_0}),\qquad k=R^2/s^2,\qquad
 g_R(\xi)=\frac{\cos\theta(\xi)}{\sqrt{1-k/b(\xi)^2}},
 \qquad
 M_R(d)=\max_{0\le\xi\le\xi(d)}g_R(\xi).
\]
The denominator is positive in the whole prism. Since \(g_R(0)>0\), the exact strict angular test for the closed cylinder is \(\cos T_0>M_R(d)\). Define
\[
 T_R(d)=\min\bigl(T,\arccos(\min(1,M_R(d)))\bigr).
\]
Here \(T_R(d)=0\) means no positive window at this depth. When \(R<s\sin\theta_C\), \(T_R(d)\le\theta_C<T\); if \(R\ge s\sin\theta_C\) the test yields zero at every depth. A strictly cleared cylinder admits a small outward strip \(0\le I-I_0\le e\) by compactness and continuity, with \(0<e<\Delta\). The perturbation on this strip is the plateau of the inward cutoff. The strict clearance fixes an open neighborhood of \(C\).

## One-dimensional evaluation

For every \(R\) with \(0<R<s\sin\theta_C\), the maximum in \(M_R(d)\) occurs at \(\min(\xi(d),\xi_*)\), where \(\xi_*\) is the unique root
\[
 \tan\theta(\xi_*)\,\theta'(\xi_*)
     =\frac{k}{2b(\xi_*)[b(\xi_*)^2-k]},
 \qquad
 \theta'(\xi)=L_+\xi^{p-1}(c_0-\xi^p)^{1/p-1}
\]
between \(0\) and the first \(\xi\) with \(\theta(\xi)=\pi/2\). To see uniqueness, E38's \(2^{-2m}+(L_0/L_+)^{2m}<1\), \(L_0=\pi-\theta_0\), forces \(m\ge3\). Indeed \(L_0/L_+>63/64\) from \(\theta_0<s/4\), so for \(m=1,2\) the two terms sum to more than \(1/16+(63/64)^4>1\). On the root interval \(\xi<\xi_c<1\), \(b>1/2\), and \(k<1/512^2\). The logarithmic derivative of the positive right side of the root equation is \(1/(2b)+b/(b^2-k)<4\). The logarithmic derivative of the positive left side is at least \((p-1)/\xi>5\) because \(\theta\) increases. Their ratio therefore increases strictly from zero to infinity. Also
\[
 (\log g_R)'=-\tan\theta\,\theta'+\frac{k}{2b(b^2-k)}
\]
where \(\cos\theta>0\). Thus \(g_R\) first increases, then decreases, and is nonpositive beyond the half-angle endpoint. This proves the stated maximizing rule. If \(R=0\), \(M_0(d)=\cos\theta_C\), hence \(\mathcal B_\Delta(0)=2\Delta\theta_C\) as a geometric limit.

The decision rule is to find \(\xi_*\), evaluate \(M_R(d)\) by this single radius, and maximize the continuous function \(2dT_R(d)\) on \([0,\Delta]\). If \(M_R(d)\) reaches one on the increasing radial portion, all larger depths give zero budget because they include the obstructing radius. If the maximum stays below one, the objective grows linearly in \(d\) once \(\xi(d)>\xi_*\) because the admissible time has then stopped changing. One may instead certify success just by enclosing a single \(d\) with \(0<d<\Delta\), \(M_R(d)<1\) and \(A_-<2dT_R(d)\).

The displayed \(\mathcal B_\Delta(R)\) is the supremum with strict inward and time endpoints. For any strict inequality \(A_-<\mathcal B_\Delta(R)\), continuity gives \(d<\Delta\) and \(T_0<T_R(d)\) with \(A_-<2T_0d\). The inequalities leave room for smoothing, stationary time collars and inward radial cutoff plateaus. Maximizing on the closed interval is only a way to compute the supremum. Equality with the supremum supplies no strict certificate. This optimizes cylinders within the certified prism. Extending the window or width beyond that prism would require new literal comparator data.

## The cone estimate and the support radius

For a fixed free cone \(D_\beta\) with \(0<\beta\le\theta_C\) and \(0<R<s\sin\beta\), let \(q(t)=1-\cos^2\beta\,\sec^2t\). The cone-cylinder width at \(t\) is
\[
 d_{\rm cone}(t)=I_0-\frac{R^2}{2q(t)},\qquad
 0\le t<t_e:=\arccos\!\frac{\cos\beta}{\sqrt{1-k}}.
\]
The exact cone supremum is \(2\max_{[0,t_e]}t\min(\Delta,d_{\rm cone}(t))\). E51 is the case \(\beta=\theta_b,\ R=\rho\). The width satisfies \(d_{\rm cone}'<0,\ d_{\rm cone}''<0\) for \(0<t<t_e\) because \(q'<0,\ q''<0\). Consequently \(t\,d_{\rm cone}(t)\) has one interior maximum, at the unique root of
\[
 q(t)(q(t)-k)+tkq'(t)=0.
\]
If \(\Delta\ge d_{\rm cone}(0)\), use this root. Otherwise let \(t_\Delta\) solve \(q(t_\Delta)=k/(1-\Delta/I_0)\). Use the larger of the interior root and \(t_\Delta\), since the clipped objective is increasing linearly before \(t_\Delta\). This gives a simple lower certificate for the exact rounded-set optimum. The cone with \(\beta=\theta_C\) is already entirely free, and the actual inward sections can allow more room. In either test only the generator's enclosing radius enters the width inequality.

To use the smaller radius, choose \(\theta_a<\theta_C\) with literal primitive agreement off \(D_{\theta_a}\) in a thin two-sided band, as in E52. Put \(l_a=s\sin\theta_a\). Under traversal, the full marked exit \(\psi\) is the identity outside \(B_{l_a}\). This is a safe radius bound when no tighter support measurement is available. A certified smaller support of the actual exit may be used for the Hamiltonian, even when the native mismatch itself requires the larger \(\theta_a\). Take \(R\) strictly above the enclosing exit radius or use a slack enlargement when the disk bound is closed. The decision uses a supremum continuous and nonincreasing in \(R\) on the relevant interval, by the positive maximum defining \(M_R(d)\) and compactness.

Given a strict cylinder, choose \(\theta_b<\theta_C\) larger than \(\theta_a\) and larger than the cut angular radius of \((T_0,R)\). Choose \(\rho\) with \(\max(R,l_a)<\rho<s\sin\theta_b\). Then \(T_0<a_b(R)\) for the E51 curved graph \(a_b(w)=\arccos[\cos\theta_b/\sqrt{1-|w|^2/s^2}]\). The cut Hamiltonian is zero near both curved faces: for \(|W|\le R\) the faces lie strictly beyond the time window, and for labels in the outer annulus the field is standard. This also gives the literal side germ and the same marked model exit. There is no need to require \(T_0<a_b(\rho)\), nor to extend the curved side along its angular rays throughout the additive radial support. The rounded comparison ball and the angular isotopy use their own thin two-sided band near the cut. Compactness and the strict cut margins let that band contain the projected support of the additive perturbation strictly within the curved comparison region, regardless of its angular extent deeper in the ball. The E52 Moser and exact gauge construction then uses this shared band. The independent band need only have positive width. It does not reserve part of \(d\).

## Strict generator test and folded control

Assume full boundary-relative traversal of the native box. Let \(a=j_s^*A'\), \(\eta=(x\,dy-y\,dx)/2\), and \(S(w)=\int_{\gamma_w}a-2TI_0\), where \(\gamma_w\) is the actual marked through flight. Then \(dS=\psi^*\eta-\eta\) with the side-zero constant. Equivalent curved flights use the offset \(I_0[a_b(w)+a_b(\psi(w))]\) at their two endpoints. Use \(A_-=-\min S\) with no change of normalization. The conjugation path \(D_{\sqrt u}\psi D_{\sqrt u}^{-1}\) has Eulerian Hamiltonian \(S(\psi^{-1}(W/\sqrt u))\) per unit \(u\), with \(\iota_{X_H}\omega=d_WH\). Its support stays within the chosen disk, and a smooth area-preserving initialization at positive scale has arbitrarily small height on its reserved time interval. With \(A_-<2T_0d\), the E44/E49 construction yields \(H>-b_-\) for some \(b_-<d\). The cutoff integral \(\int\chi'\,dI=1\) can then be arranged with \(\chi'\ge0\) supported in \((I_0-d,I_0)\) and \(b_-\|\chi'\|_\infty<1\). Thus
\[
 (d(\widehat A+\chi H\,dt))^2
   =2(1+\chi'H)\,dI\wedge dt\wedge\omega>0 .
\]
For a given generator with negative depth \(h>0\), this single nondecreasing spatially constant cutoff requires \(h<d\), by evaluating at its minimum and integrating \(\chi'\). The action bound controls the chosen dilation construction. It need not equal the best negative height over other generators. The preliminary cap has exact flux since \(2\int H\,dt\wedge\omega=\int S\,\omega=0\). The comparison and the full primitive match proceed by the E51/E52 relative flow charts, smooth common-collar isotopy and inverse collar pullback. The initialization uses the smooth square group fixing a neighborhood of the boundary, and the angular isotopy uses path connectedness of the smooth three-ball group relative to its boundary with the refinement in E32. [Smale, Theorem B, p. 621](https://doi.org/10.1090/S0002-9939-1959-0112149-8) · [Hatcher, Appendix (1), p. 604](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=52) · [E32 fixed collar](RETURN_E32_EXIT_GENERATOR_20261201.md#relative-comparison-on-the-original-cut)

If the measured \(\psi=(Q_e,P_e)\) has \((P_e)_y>0\), one can use the E32 mixed potential \(f\) supported in the same disk. Test \(-\min f<\mathcal B_\Delta(R)\) with the same strict margins. The universal estimate \(2R^2<\mathcal B_\Delta(R)\) suffices on that mixed branch. The dilation branch uses the actual \(A_-\) and works regardless of the sign of \((P_e)_y\). In particular an exit with a folded mixed projection does not force the short-window test to fail.

For the recorded graph control, take \(J=|W|^2/2\), \(h(J)=\pi(J-J_*)\zeta(4(J-J_*)/J_*)\), with a smooth even \(0\le\zeta\le1\) supported inside \((-1,1)\) and one near zero. Let \(H=\vartheta(t)h(J)\) with a nonnegative interior bump \(\int\vartheta\,dt=1\). Its exit shifts the polar angle by \(-h'(J)\), so \((P_e)_y=-1\) near \(J_*\) and \(+1\) near the side. Its normalized action is \(S=h-Jh'\), and the exact flux is preserved since oddness gives \(\int h(J)dJ=0\) and integration by parts gives \(\int S\omega=2\int h\omega\). The support is within \(R=\sqrt{5J_*/2}\), while \(|S|\le \pi J_*[\frac14+\frac54(1+\|\zeta'\|_\infty)]\). As \(J_*\) decreases, \(R\to0\) and \(\mathcal B_\Delta(R)\to2\Delta\theta_C>0\), so this is a folded, fully traversing control satisfying the strict bound in the specified comparator prism. It supplies no native exit or native action value.

## Values for the fixed member

The geometric side uses \(s\), the recorded E38 inequalities and the formula for the literal prism and \(C\). The repository specifies the choices of \(\Delta,T,L,\theta_0,m,c_0\) by existence and inequalities, without numerical values for the frozen realization. A quantified literal prism and the held sublevel parameters would permit a numerical budget. A larger effective literal region for \(\widehat A\) would need a verified full primitive germ there. The independent native agreement band off \(D_{\theta_a}\) exists by compactness but its width and usable \(\theta_a\) are likewise unquantified.

The native side needs a traversal certificate, an upper support radius for the absolute marked exit, and its normalized \(-\min S\) or a valid mixed potential and lower bound. The former can be computed from the measured exit using \(dS=\psi^*\eta-\eta\) and its fixed side constant. The relocation gate radius alone does not bound the support because the free genuine seed can vary outside the gate. Exact flux supplies \(\int S\omega=0\) under traversal and gives no extremum bound. Likewise radial variation concerns a relative exit path and does not alone supply the normalized action of the absolute exit. The symbolic test neither selects another exterior nor verifies these missing values. B22 owns any need for native realization data. The [sole register](../REGISTER.md) retains release status.
