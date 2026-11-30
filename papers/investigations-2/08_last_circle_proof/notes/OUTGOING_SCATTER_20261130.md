# An outgoing shift on the rounded face changes the closed action

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead thread configured as GPT-6.2 Astra/ultra. Working base `2fe7e3148bd4`. The [retraced joint passage](ROUNDED_JOINT_PASSAGE_20261130.md), [finite section disk](SECTION_DISK_AND_FINITE_RETURN_20261130.md) and [azimuth-window calculation](AZIMUTH_WINDOW_TRANSPORT_20261130.md) have SHA-256 prefixes `5e9c4a81bfde`, `cea82047114a` and `45bb2a172600`. [Frozen request](../research-progress/handoffs/REQUEST_OUTGOING_SCATTER_20261130.md) · [Slab replay](../reviews/OUTGOING_SCATTER_SLAB_REPLAY_20261130.md) · [Orbit replay](../reviews/OUTGOING_SCATTER_ORBIT_REPLAY_20261130.md)

On the original marked prepared puncture, a change to one outgoing passage on the rounded disk attachment gives two different signs of action change. The old periodic starting point now returns with a strictly lower *open* action and a nonzero height displacement. A nearby simple periodic orbit visits the rounded patch and its *closed* action strictly increases. The increase is less than \(P/512\), and a second negative periodic orbit at the phase translated by \(\pi\) retains its full action. These two invariant probabilities obstruct outward positivity on the tested ball.

## The comparison ball and its affected trajectories

Keep the given oriented smooth Riemannian punctured homotopy four-sphere, pole and signed coefficient in \(\Lambda^-_p\), self-dual \(\Omega=d\alpha\), exact twisted tube, marked end, cap, line and attaching collar. The full zero circle \(Z\) and spanning disk \(\Delta\) lie strictly inside the parametrized retraced ball \(V^J\). In its positive lift set \(f=\rho^2/2-z^2,\ h=z\rho^2,\ \phi=\arg(x_1+ix_2)\) and choose exactly the previous ambient primitive \(\alpha=(a-f)dt-h\,d\phi\) on the tube, with \(a=P/\ell\), \(P=\int_Z\alpha>0\). Then \(\Omega=dt\wedge df+d\phi\wedge dh\). The other sheet has deck action \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). Keep the fixed physical entrance, radius \(r\), \(d_0=3r/2\), and the common lifted coordinates \(x=(h-h_*)/L^3,\ y=\phi-\pi/2+j\pi n\) at entrance \(j=0,1,2\). The old reference disk is \(D_r\) centered at zero in \((x,y)\). Put \(z_p=(0,d_0)\) and \(z_\pi=(0,d_0+\pi)\). The outward physical field is specified by \(\iota_K\nu=\Omega|_H\), with \(\nu\) the induced outward metric volume. [Taubes, (1.1)–(1.3), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Compact side and signed period](SWEPT_TUBE_BALL_20261130.md) · [Reference disk and lift](SECTION_DISK_AND_FINITE_RETURN_20261130.md)

Change only the second of the two positive steering slabs of the first gap and its negative deck mate. Let \(t_i\) be its inlet, \(s=t_i-t\) its increasing base-time parameter and \(S\) its length. On the verified regular corridor the physical graph of the surface before either steering insertion is \(f=F^0(t,w)\), \(w=(\phi,h)\), with smaller \(f\) inside. On the guarded gap it is \(F_L(h)\). Its transverse flow from the inlet is \(P_s\), with \(\omega=d\phi\wedge dh\), \(\iota_{X_F}\omega=d_w F\). Use its transported coordinates \(w=P_s\xi\). The control follows \(w=P_s\Phi_A^{v(s)}\xi\), where \(A\) is the fixed compactly supported steering Hamiltonian, \(v\) goes from 0 to 1, holds, and returns to 0. For \(z_p\) the inlet is \(\xi_p\) with height \(h_*\). During an interval of positive length in the hold it is on the actual open smoothing, off both unrounded faces. The control returns to the guard in this same slab. The seam, positive-height graph corridor and clearance of the known inside are inherited geometric data on this very embedding. [Joint construction and raw-action identity (2)–(5)](ROUNDED_JOINT_PASSAGE_20261130.md)

Write \(i(z)\) for the control path from the first entrance to this slab inlet, evaluated at the inlet. It includes the complete first pulse, the drift to the inlet and any earlier retraced slab. Its image agrees there with the unsteered first gap because a completed retraced slab has identity relative scattering. The map is injective on the physical section under consideration by backward uniqueness and strict base monotonicity. Equivalently its kick is a shear in height followed by angular drift at the outgoing height. On the angle cylinder the compact image \(i(D_r)\) and point \(i(z_\pi)\) are disjoint from \(\xi_p\). Choose a closed coordinate disk \(W\) about \(\xi_p\) away from those compact sets, inside the corridor's inlet disk. Shrink it so that its backward entrance lies in a neighborhood of \(z_p\) disjoint from \(D_r\), and the unsteered round gap flow from \(W\) remains in the round \(L\)-guard up to the second pulse. The outgoing heights can be chosen in the interior of the original guarded entrance interval for that pulse. The second pulse therefore completes in the enlarged guard by its \(2\sqrt2 k\) bound. During a shorter closed interval in the hold, the old transported image \(P_s\Phi_A^1(W)\) lies in the open rounded patch, by compact time and openness at the central orbit. These choices require positive widths only for this input. [Finite guard and azimuth drift](AZIMUTH_WINDOW_TRANSPORT_20261130.md)

Choose a smooth cutoff \(\chi\) supported in the interior of \(W\), equal to one on a smaller disk about \(\xi_p\). In the inlet coordinates put \(B_1=\chi(h-h_*)\), extended by zero. On the inner disk \(X_{B_1}=\partial_\phi\). Choose a smooth nondecreasing step \(l(s)\) from 0 to 1, with derivative supported strictly inside the chosen rounded interval near its outgoing end. Leave an interval of positive length on this patch both before and after the change, with \(v=1\) throughout. Fix a smaller inlet neighborhood \(W_0\) of \(\xi_p\) and \(\sigma_g>0\) such that translation by \(0\le u\le\sigma_g\) in angle from \(W_0\) stays in the inner disk. On each compact support fix a two-sided vertical collar of half-width \(c>0\) free of other boundary sheets, disk, zero set and protected marks, including its mate. This lies over the hold, where the control graph equals \(F^0\). Reduce \(\sigma_g\) until \(\sigma_g\|l'\|_\infty\|B_1\|_\infty<c/4\). These geometric choices precede the return comparison.

## The outgoing graph and its physical exit

For \(0\le\sigma\le\sigma_g\), define the new graph in the same collar by
\[
 f=F^0(t,w)+v'(s)A(P_s^{-1}w)
       +\sigma l'(s) B_1\big(\Phi_A^{-v(s)}P_s^{-1}w\big).                \tag{1}
\]
Extend the added term by zero and use its deck pullback. At times with nonzero step derivative its support is the physical transported patch \(P_s\Phi_A^{v(s)}(\operatorname{supp}B_1)\). The distinct trajectories of the disk and the phase mate remain separated from this support also at the rounding, since the slice maps are injective. The new term is genuinely nonzero on an open set. In signed vertical coordinates about the control boundary, flow for unit time by the added height times \(\zeta(\lambda)\partial_\lambda\), with \(\zeta=1\) for \(|\lambda|\le c/2\) and supported in the collar. Its composition with the known parametrization gives \(D^4\cong V_\sigma\). The whole disk \(\Delta\) and \(Z\) remain interior and the cap and end are fixed. All forms and clocks are evaluated on the moved embedding.

The transverse equations in \(s\) are \((\dot\phi,\dot h)=(F_h,-F_\phi)\). Since \(P_s\) and \(\Phi_A^v\) preserve \(\omega\), direct differentiation gives the trajectory for every inlet \(\xi\) in the corridor,
\[
 w(s)=P_s\Phi_A^{v(s)}\Phi_{B_1}^{\sigma l(s)}\xi,
 \qquad w(S)=P_S\xi',\qquad \xi'=\Phi_{B_1}^{\sigma}\xi .              \tag{2}
\]
Compact support keeps the inner motion in \(W\) whenever it starts there. The control's moving side boundary is invariant. For \(\xi\in W_0\) the lifted outgoing label is exactly \(\xi'=(\phi_i+\sigma,h_i)\). It follows the old rounded characteristic up to the step, crosses to a neighboring path, spends positive time on the true rounding after the step, then leaves it by \(P_s\Phi_A^{v(s)}\xi'\) on the outgoing ramp. The ramp reaches the regular guarded face at \(s=S\). The difference \(\sigma\) is in the original angular lift. In a lift of the inlet disk the two flows in (2) have their canonical ODE lifts starting from the identity, and the two lifts of \(\Phi_A^{v}\) at the slab ends are the identity. The support at the next positive visit lies on the negative deck sheet and is missed.

For an open path the different outgoing endpoint matters. On the inlet write \(\beta=-h\,d\phi\). In \((s,\xi)\) coordinates the old primitive for \(F^0\) equals \(\beta+dL_0(s,\xi)\), normalized by \(L_0(0,\cdot)=0\). Its exterior derivative pulls back to \(\omega\), since \(\partial_s\) is the old kernel and \(P_s\) preserves the transverse area. For a compact transverse Hamiltonian \(H\) define
\[
 I_H^u(\xi)=\int_0^u \bigl(\beta(X_H)+H\bigr)(\Phi_H^v\xi)\,dv .
\]
Cartan's formula gives \((\Phi_A^v)^*\beta=\beta+d_\xi I_A^v\). Pullback through the moving \(A\)-flow absorbs the complete term \(v'A\,ds\) into \(dI_A^{v(s)}\), which has zero endpoint contribution since \(v(0)=v(S)=0\). The remaining motion is driven by \(\sigma l' B_1\). Consequently the full slab action and its difference from the control are
\[
 \mathcal I_\sigma=L_0(S,\xi')+I_{B_1}^\sigma(\xi),\qquad
 \mathcal I_\sigma-\mathcal I_J=
 L_0(S,\xi')-L_0(S,\xi)+I_{B_1}^\sigma(\xi).                            \tag{3}
\]
On \(W_0\) the two old gap drifts have equal height, so their \(L_0\) values agree. There \(\beta(X_{B_1})+B_1=-h_*\), giving the signed raw change \(-h_*\sigma\). This uses the fixed primitive through the rounding, outgoing ramp and exit. In particular a horizontal shift requires this term even though the added graph vanishes along the central line \(h=h_*\) in the last moving frame.

To follow the path beyond the slab let \(\tau_i=t_i-(e-\ell)>S\) count the base length from its inlet to the second entrance. On the guarded round gap put \(D_g(h)=F_L(h)-a-hF_L'(h)\). At that entrance the new physical coordinates for a path from \(W\) are \((\phi'+\tau_i F'_L(h'),h')\), where \((\phi',h')=\xi'\). Denote these in the original scaled and drift-subtracted coordinates by \(z_1'\). The old half return and action on this ball are \(T_p=UTU^{-1}\) and \(j_p=j\circ U^{-1}\), with \(U(x,y)=(x,y+d_0)\). Equations (2)–(3) yield the entire two-visit return, also in the cutoff annulus,
\[
 R_\sigma(z)=T_p z_1',\qquad
 \mathcal A_\sigma(z)=j_p(z)+I_{B_1}^\sigma(i(z))
    +\tau_i[D_g(h')-D_g(h_i)]+j_p(z_1').                              \tag{4}
\]
Indeed \(L_0(S,\xi')=S D_g(h')\) for \(\xi'\in W\), and the remaining physical drift has length \(\tau_i-S\). The prefix integral to the inlet equals \(j_p(z)-\tau_iD_g(h_i)\), with its raw value preserved by any earlier retraced slab. If the other control slab falls in the suffix, a track entering its moving disk follows its original formula (4) in the joint note, with the new incoming point. It leaves at the old drift endpoint with exactly that segment's raw integral. A track outside its moving disk continues in the round gap. Thus either temporal order gives (4). The second pulse uses the height after its own kick and its final gap has the usual round drift. An input outside \(W\) has its full retraced control path, including any other slab it visits. Thus (4) does not extrapolate the guard equation across the smoothing. In the original clock each path integrates
\[
 J_F\,|dt|=\frac{\sqrt{D+F_t^2+F_\phi^2/\rho^2+\rho^2 D F_h^2}}{D}\,|dt|,
 \qquad D=\rho^2+4z^2 ,
\]
on each actual graph. The compact smooth passages have finite positive clock density and strictly decreasing \(t\). The cover, clearance and continuation hold also for the transitions at the edge of the support. [Outward clock and full retraced lifts](ROUNDED_JOINT_PASSAGE_20261130.md)

## A different lifted return and a different closed orbit

For this calculation use \(q=y-d_0\) at each entrance, always in the same physical lift. Set \(k=\lambda I,\ b=k/L^3\) as in the section-disk note, \(G(x)=g(h_*+L^3x)+\pi n\), and \(\mathscr E(x)=E(h_*+L^3x)\). Then \(G(0)=0\), \(v_*=G'(0)<0\), and on the guard
\[
 \mathscr E'(x)=-(h_*+L^3 x)G'(x),\qquad
 T(x,q)=(u,q+G(u)),\quad u=x-b\sin(2q),\quad
 j(x,q)=-P+\mathscr E(u)+\tfrac k2(3-\cos(2q)).
\]
For a track with \(i(z)\in W_0\), let \(S_\sigma(x,q)=(x,q+\sigma)\). The first visit, outgoing shift in the gap, then second visit in (4) give
\[
 R_\sigma=T\circ S_\sigma\circ T,\qquad
 \mathcal A_\sigma(z)=j(z)+j(S_\sigma Tz)-h_*\sigma .                    \tag{5}
\]
Here the argument \(z\) on the right uses \((x,q)\). The term \(-h_*\sigma\) is the physical integral accumulated in changing the outgoing path. All subsequent angular drift uses the actual post-kick heights. [Old half action (6)](SECTION_DISK_AND_FINITE_RETURN_20261130.md)

At the old periodic starting point, now \((0,0)\) in these centered coordinates, the first pulse returns to height \(h_*\). After the altered rounded exit the next entrance has phase \(\sigma\). Its second-pulse kick, gap and terminal raw action can therefore be compared explicitly with the retraced orbit,
\[
 \begin{split}
 x_f&=-b\sin(2\sigma),\qquad q_f=\sigma+G(x_f),\\
 \mathcal A_\sigma(z_p)-\mathcal A_J(z_p)
   &=\mathscr E(x_f)-\mathscr E(0)+k\sin^2\sigma-h_*\sigma.
 \end{split}                                                              \tag{6}
\]
For \(0<\sigma<\min\{\pi/4,h_*/(2k)\}\) in the chosen guard, \(x_f<0\) and \(q_f>\sigma\). Since \(\mathscr E'>0\) there, the difference in (6) is strictly below \(-h_*\sigma/2\). The changed physical height excludes closure in every angular lift on this traversal. This sign compares open integrals in the prescribed gauge.

To find the nearby closed orbit write \(u\) for its first kicked height in scaled units and \(q_1\) for its second-entrance phase. Height closure requires \(\sin(2q_1)=-\sin(2q)\). Near the saddle this forces \(q_1=-q\). The second angular drift gives \(2q=G(x)\). Thus the complete closing equations are equivalent locally to
\[
 q(x)=G(x)/2,\qquad u(x)=x-b\sin G(x),\qquad
 \Sigma(x)=-G(x)-G(u(x))=\sigma.                                       \tag{7}
\]
In a small positive interval \(G'<0\) and \(-\pi/4<G(x)\le0\). Hence \(u(x)>x\) for \(x>0\), \(u'(x)=1-b\cos G(x)G'(x)>0\), and \(\Sigma'(x)>0\). At zero it is \(-v_*(2-bv_*)>0\). Equation (7) supplies a unique nearby continuation and both of its physical entrance heights. Hyperbolicity also persists locally by continuity from the control's strictly hyperbolic derivative, since the local return (5) varies smoothly.

Here is one choice of amplitude, fixed by the input geometry. Take a sufficiently small dyadic \(x_0=2^{-j}>0\) that for every \(0\le x\le x_0\) the phases and heights in (7) stay in the local range above, \(z(x)=(x,d_0+G(x)/2)\) lies outside \(D_r\), and \(i(z(x))\in W_0\). Require \(h_*+L^3[0,u(x_0)]\) in the guarded entrance interval and also require that the shift needed at the endpoint is less than the collar-and-core bound, \(\Sigma(x_0)<\sigma_g\). Choose the interval small enough that the local return derivative has trace greater than two throughout. These conditions hold on an interval by strict clearance and strict hyperbolicity at zero. One may use the first such dyadic in decreasing order, also requiring \(|G(x)|,|G(u(x))|<\pi/4\) throughout. With \(p\) the input slope maximum and \(p_-=\min_{[0,u(x_0)]}(-G')>0\), use the one trial
\[
 \sigma=\tfrac12\min\left\{\sigma_g,\ \Sigma(x_0),\ \pi/4,\ h_*/(2k),
                             \sqrt{Pp_-/(256L^3)}\right\}>0 .             \tag{8}
\]
This defines a ball for every fixed input admitted by the control. Its numerical collar width can depend on the embedding. The participating trajectories in (5)–(7) remain in the linear part of \(B_1\) for the whole outgoing shift. On (7), the two lifts close at \((-2\ell,-2\pi n)\) in physical base and angle. Both section heights are positive, excluding a one-base identification with the deck mate. Strict monotonicity of the base then shows the resulting period is the first period. The new orbit follows the open rounding for positive physical time before its altered exit.

Let \(A_{\rm per}(\sigma)\) denote its closed action. Both centered entrance phases have the same cosine in (5), giving
\[
 A_{\rm per}=-2P+\mathscr E(u)+\mathscr E(x)
                   +k(3-\cos G(x))-h_*\sigma .
\]
Differentiate along the solution of (7). The coefficient of \(dG(x)\) from the cosine is \(k\sin G(x)=L^3(x-u)\). The two coefficients of \(dG(u),dG(x)\) consequently both become \(-(h_*+L^3u)\). Since their differentials sum to \(-d\sigma\), the exact response and finite bounds are
\[
 \frac{d A_{\rm per}}{d\sigma}=L^3u,\qquad
 \frac{L^3\sigma^2}{4p}
  <A_{\rm per}(\sigma)-A_{\rm per}(0)
  <\frac{L^3\sigma^2}{2p_-}<\frac{P}{512}.                               \tag{9}
\]
Indeed \(p_-(x+u)\le\sigma\le p(x+u)\) and \(0<x<u\). This bounds \(u\) strictly between \(\sigma/(2p)\) and \(\sigma/p_-\) at every positive intermediate parameter. Integration yields (9). In particular the change of *closed* action is genuinely positive, of second order in the shift. Its starting value is \(A_{\rm per}(0)=\mathcal A_0(0)<-535P/512\), so the changed closed action remains \(<-534P/512\). The open decrease in (6) and the closed increase in (9) refer to different initial points on the same changed boundary.

## The frozen disk and the whole-boundary sign

Every incoming label from \(D_r\) misses the material support of \(B_1\). Equation (2) therefore reproduces the complete control path on the actual graph, including its first-slab excursion where applicable. On that disk \(R_\sigma=R_J\) and \(\mathcal A_\sigma=\mathcal A_J\). In the original \((x,y)\) lift this gives
\[
 \begin{gathered}
 7mr/16\le |R_\sigma(z)-z|\le5/8,\qquad
 |R_\sigma(0,r)-R_0(0,r)|\ge19mr/16>3mr/4,\\
 \sup_{D_r}|\mathcal A_\sigma-\mathcal A_0|\le3P/64<519P/512,\qquad
 \sup_{D_r}\mathcal A_\sigma<-495P/512 .
 \end{gathered}                                                          \tag{10}
\]
The disk has winding zero and contains no fixed point of this two-visit return in any angular lift. Its strictly negative open segments alone do not determine an invariant mean. [Replayed disk bounds (7)–(9)](ROUNDED_JOINT_PASSAGE_20261130.md) · [Original sufficient degree and action criterion (8)](SECTION_DISK_AND_FINITE_RETURN_20261130.md)

At \(z_\pi\) both complete control kicks have zero endpoint height change and reproduce the original winding, since the shifted pulse has period \(\pi\) in angle. Any encounter with either *retraced* slab has exactly its original lifted exit and raw action. Its second-slab inlet misses the new support. Following both pulses, both gaps and the outward clock thus gives a simple orbit on \(\partial V_\sigma\) with the same full physical path and period \(T_\pi\) as its own control orbit. Its action is \(\mathcal A_0(0)<-535P/512\). This argument uses the pulse symmetry and the measured slab transitions, without assuming a global \(\pi\) symmetry of the rounding. Writing \(T_{\rm per}\) for the actual period on the new branch, the least invariant mean on the full boundary is at most
\[
 \min\{A_{\rm per}(\sigma)/T_{\rm per},\ \mathcal A_0(0)/T_\pi\}<0 .
\]
Each upper bound is realized as a mean by the corresponding normalized elapsed-time probability. A boundary exact gauge integrates to zero on either orbit, and all primitives of the trace on this smooth three-sphere differ by an exact form. The new scattering changes a recurrent action on this family. It leaves the existence of an enclosing boundary with positive action on every invariant probability open for the original puncture. [Whole-boundary criterion](ENCLOSING_BALL_AND_ACTION_20261129.md) · [Alternative inputs and continuation](../continuation-notes/OUTGOING_SCATTER_20261130.md)
