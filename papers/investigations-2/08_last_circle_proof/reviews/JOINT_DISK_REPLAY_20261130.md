# Lifted return and action for the shifted disk

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed execution packet E1 of `SP4-LCP-JOINT-PASSAGE` at `01ac1ed919b0`. The request recommends GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable to this reader. The input SHA-256 prefixes are `a85c9e23d2bf` (request revision 1), `cea82047114a` (section disk), `45bb2a172600` (azimuth graph), `db148feb3520` (base collar) and `bb18c683a308` (original rounded handle). This is an analytic replay on the same smooth marked Riemannian puncture, conditional on complete positive-time passage through the two proposed gap slabs with unchanged lifted scattering and unchanged raw integral in the fixed primitive. [Frozen request](../research-progress/handoffs/REQUEST_ROUNDED_JOINT_PASSAGE_20261130.md) · [Section disk, (1)–(8)](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md) · [Azimuth graph](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md) · [Base collar](../notes/BASE_WINDOW_RETURN_20261130.md) · [Original rounded handle](../notes/SWEPT_TUBE_BALL_20261130.md)

The shifted return has no fixed point in the original closed disk, in any angular lift of the first double-base return. Its difference from the reference return is at least \(19mr/16\) at one boundary point, above (8)'s \(3mr/4\) threshold. The raw action change is at most \(3P/64\) in absolute value, below (8)'s \(519P/512\) action threshold. The translated center closes with the original action \(<-535P/512\). If its slab steers it onto the rounding, this is the action of that complete orbit, including the trip back to the guard.

## Shift on the physical graph

Keep the outward orientation and the one ambient primitive \(\alpha_0=(a-f)dt-h\,d\phi\) in the exact prepared tube, with \(a=P/\ell>0\). The fixed self-dual form is \(dt\wedge df+d\phi\wedge dh\) and the double-cover deck map is \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). On a graph \(f=F\) with smaller \(f\) inside the physical characteristic has strictly decreasing \(t\). Its path equations in base coordinates are \(\phi'=-F_h\), \(h'=F_\phi\). At the entrance \(B=0\) and the trial and reference sections agree in physical coordinates. [Taubes, exact product form and normalization, (1.1)–(1.2), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Outward clock, azimuth equation (3)](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md)

On each positive \(L\)-guard visit take \(d_0=3r/2\), \(S(t,h)=\int_e^t W(v,h)\,dv\), \(\psi=\phi+S_h\) and put
\[
 Q_d=\lambda B\,[3+\cos 2(\psi-d_0)+u\sin 2(\psi-d_0)],\qquad F=W+Q_d.
\]
This shifts the periodic point toward increasing entrance angle. Use the old cutoff on the \(L\)-window and the deck pullback on the negative sheet. The shifted term obeys the same \((3+\sqrt{2})\lambda\) height bound as the original and is flat at the ends. In particular the phase shift itself uses the old collar width. Differentiating gives \(\psi'=-F_h+W_h+S_{hh}F_\phi=0\) on this graph and on the unaltered gap. The phase for the second visit starts anew at its entrance. The aligned integration is in decreasing \(t\), with \(\int_e^{e-\ell}B=-I/2\) and \(\int_e^{e-\ell}Bu=0\). Hence \(\Delta h=k\sin 2(\phi(e)-d_0)\) and the angular increment is \(g(h+\Delta h)\), using the outgoing height. The two positive visits together have height variation at most \(2\sqrt{2}k<4k<d\) on the graph outside the steering slabs. This bounds each segment up to its first exit. At each slab exit the original positive-sheet height is restored by the scattering hypothesis. Every starting height in the disk, and the translated center's height, lie strictly within \(J_0\) and so give the guarded entrance and exit pieces.

For the two steering slabs the hypothesis applies to every disk trajectory and the off-disk periodic trajectory. Each path through a slab has finite positive physical time with strictly decreasing \(t\). At its exit the path agrees, including in the real azimuth coordinate, with the path through the unaltered gap between the same two base values. Its raw integral in \(\alpha_0\) agrees with the unaltered gap integral between those respective endpoints. It is enough for a path outside a slab's support to follow the old gap graph. The present replay uses these statements as premises for the two replacements of gap segments.

In the section coordinates \(z=(x,y)\) at the successive entrances, \(x=(h-h_*)/L^3\) and \(y=\phi-\pi/2+j\pi n\). Write \(U(x,y)=(x,y+d_0)\). Both half returns are
\[
 T_d(x,y)=(X_d,y+G(X_d)),\qquad X_d=x-b\sin 2(y-d_0),\qquad T_d=U T U^{-1}.
\]
The integral \(n\) gives the same trigonometric terms on the next positive lift. Thus the complete return in the same closing lift as the reference is \(R_d=UR_0U^{-1}\). In the first gap, before substituting the two steering segments, the track from the disk center has height \(h_C=h_*+k\sin(2d_0)\) and angle \(\pi/2-S_h(t,h_C)\). The track from \(U(0)=(0,d_0)\) has height \(h_*\) and angle \(\pi/2+d_0-S_h(t,h_*)\). The two tracks are distinct at every base point of the unaltered first gap because \(0<2d_0=3r\le3/8\) and \(h_C>h_*\).

## Disk evasion and the return threshold

Let \(D_0(\xi)=R_0(\xi)-\xi\) denote lifted displacement. The first bound on \(r\) in (4) places \(|x|\le r\) in the interior of \(J_0\), independently of angle. For the reference graph the absolute height variation estimate applies throughout this strip, so the same bounds \(\|DR_0\|\le C^2\) and \(\|D^2R_0\|\le H_2\) hold on every segment in the strip used below. In particular the reference orbit and its derivatives are defined on the segments from \(0\) to each \(U^{-1}z\) and from \(z\) to \(U^{-1}z\) for \(z\in D_r\). With \(A\) and \(m\) from (2),
\[
 |D_0(\xi)-A\xi|\le \tfrac12 H_2|\xi|^2,\qquad
 |D_0(\xi)|\le(1+C^2)|\xi| .
\]
For \(z\in D_r\) we have \(R_d(z)-z=D_0(U^{-1}z)\). Put \(q=|U^{-1}z|/r\), which lies in \([1/2,5/2]\). The choice \(H_2r\le m/2\) gives
\[
 |R_d(z)-z|\ge mr(q-q^2/4)\ge 7mr/16,
 \qquad |R_d(z)-z|\le 5/8.
\]
The minimum of the concave quadratic on the interval occurs at an endpoint. This proves the disk evasion and gives winding zero on its boundary by extension of the normalized displacement over the disk. The upper bound excludes all additional integer \(2\pi\) angular shifts in this double-base return. The first half endpoint has \(h>0\), whereas a one-base deck identification would require \(-h\) from the starting height. Strictly decreasing \(t\) leaves only those base displacements for a possible closure within the comparison itinerary.

For an explicit boundary check take \(z_b=(0,r)\), so \(U^{-1}z_b=(0,-r/2)\). The Taylor errors at these two points add to at most \(5H_2r^2/8\). Therefore
\[
 |R_d(z_b)-R_0(z_b)|
 \ge \tfrac32r|A(0,1)|-\tfrac58H_2r^2
 \ge 19mr/16>3mr/4 .
\]
The frozen comparison changes on the return-map side of (8).

## Raw action and the displaced periodic track

On the shifted guard, \(\alpha_0=(a-Q_d)dt-h\,d\psi+d(hS_h-S)\). The endpoint potential vanishes at the entrance. At the next entrance it equals \(E(h_d)=\int_{e-\ell}^e W(v,h_d)\,dv-h_d g(h_d)\) at the actual outgoing height \(h_d=h_*+L^3X_d\). Integrating first with the unaltered gap, the odd sine term vanishes, and the oriented half action is
\[
 j_d(z)=-P+E(h_d)+\tfrac{k}{2}[3-\cos 2(y-d_0)]=j(U^{-1}z).
\]
Replacing the two gap pieces by the complete slab trajectories preserves this full half action by the stated raw-integral hypothesis. The second half action is evaluated at \(T_d z\). Thus for both visits and gaps, with no endpoint correction added to the path,
\[
 \mathcal A_d(z)=j_d(z)+j_d(T_d z)=\mathcal A_0(U^{-1}z).
\]
The derivative estimate \(\|D\mathcal A_0\|\le V\) from (6) extends to the same strip because \(E'(h)=-hg'(h)\) and the derivative bounds hold for both kicks and shears there. In particular
\[
 |\mathcal A_d(z)-\mathcal A_0(z)|\le Vd_0\le 3P/64<519P/512,
 \qquad \mathcal A_d(z)<-535P/512+(5r/2)V\le-495P/512
 \quad(z\in D_r).
\]
These are comparisons of raw actions in one primitive, including the trajectories with no closed return.

At \(U(0)=(0,3r/2)\) the kick vanishes at both exits, the half map fixes the centered coordinates, and the physical increments are \((-2\ell,-2\pi n)\) in \((t,\phi)\) for the full itinerary. Inside the active visits the height excursion is the original one, since \(\psi-d_0\equiv\pi/2\bmod\pi\) there. The positive half endpoint excludes a one-base deck closure, so the path closes with its first period after two visits. Its action in the fixed ambient primitive is exactly
\[
 \oint\alpha=\mathcal A_0(0)=-2P+\ell L^2\frac{1+3q_*^4}{1-3q_*^2}+\epsilon I+2k<-535P/512.
\]
Here \(q_*\) is the original resonant latitude label. On the regular smooth graph pieces the time is the integral of the positive outward density \(J_F\) against decreasing base travel. The slab hypothesis supplies the finite positive times of the substituted portions in that clock. The resulting first-period time probability has strictly negative mean for the whole trial boundary. This calculation concerns the one specified phase shift and leaves the geometric construction and support of the two slab passages to the separate corridor and suspension checks.

## Readback of the integrated comparison

The integrated equations (6)–(10) agree with the lifted maps, disk exclusion and raw action computed here. The new uniform strict action bound also follows by adding (9)'s \(3P/64\) to the original disk's strict \(-519P/512\) bound. This application of the original disk bound is at \(z\in D_r\). The translated point \(U^{-1}z\) is handled by the uniform derivative estimate on the height strip. The integrated one-base rejection uses the positive returned height and the decreasing physical base coordinate. The double-base rejection uses the estimate \(5/8<2\pi\) in the real lift. The off-disk zero has centered displacement zero and angular increment \(-2\pi n\), so its raw integral is the closed action in (10). [Integrated passage, (6)–(10)](../notes/ROUNDED_JOINT_PASSAGE_20261130.md)

The previous finite sine trial uses the same entrance, primitive and closing lift. Its \(\delta\) in (11) gives \(|R_\delta-R_0|\le mr/4\) and \(|\mathcal A_\delta-\mathcal A_0|\le P/128\) on \(D_r\) from (10) of the disk note. At the same boundary point \(z_b=(0,r)\), the reverse triangle inequality leaves \(19mr/16-mr/4=15mr/16\) for \(|R_J(z_b)-R_\delta(z_b)|\). The whole-disk absolute action difference is at most \(3P/64+P/128=7P/128\). The finite sine orbit's initial phase \(\tfrac12\arctan\delta\) lies strictly between zero and \(r/2\) because \(0<\delta\le r\), so the new return excludes that starting point as well. These estimates compare the two trials directly while the displacement and action thresholds used for the winding argument are the ones fixed against \(H_3\). [Previous finite trial, (9)–(12)](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md)
