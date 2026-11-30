# A negative periodic orbit that changes latitude in the joint window

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, lead configured as GPT-6.2 Astra/ultra. Working input `024650ca71a7`, base-window note SHA-256 prefix `db148feb3520`. Analytic calculation on one smooth embedded replacement of the marked ball. [Frozen B/E request](../research-progress/handoffs/REQUEST_AZIMUTH_WINDOW_20261130.md) · [Base-window input](BASE_WINDOW_RETURN_20261130.md) · [Independent action replay](../reviews/AZIMUTH_WINDOW_REPLAY_20261130.md)

The new window moves the disk joint and produces transport in both directions after a full return, at every starting \(h\) in each tested band. On the \(L\)-band one simple orbit rises by more than \(\lambda w/4\) during each visit, returns to its starting \(h\), and closes with action less than \(-535P/512\). The orbit is hyperbolic. Its physical-time probability bounds the least invariant action on the entire replacement from above.

## The embedded boundary

Use the original oriented smooth Riemannian one-circle preparation on the punctured homotopy four-sphere. Fix the pole \(p\), signed coefficient in \(\Lambda^-_p\) in the inverted frame, self-dual form \(\Omega=d\alpha\), standard end, cap, marked line and attaching collar. The disk \(\Delta\) and complete zero set \(Z\) lie in the interior of the known ball. In the exact product tube, \(\rho^2=x^2+y^2,\ N^2=\rho^2+z^2,\ \phi=\arg(x+iy),\ f=\rho^2/2-z^2,\ h=z\rho^2\). Its double cover is oriented by \(dt\wedge dx\wedge dy\wedge dz\), with deck action \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\) and \(t\bmod 2\ell\). Use \(\Omega=dt\wedge df+d\phi\wedge dh\) and the primitive \((a-f)dt-h\,d\phi\), up to an exact differential. Here \(a=P/\ell,\ P=\int_Z\alpha>0\). The tube formula uses the actual prepared germ. The period and the embedded compact side are inherited geometric inputs. [Taubes, §1, (1.1)–(1.2)](https://arxiv.org/pdf/math/9901142#page=2) · [Marked preparation](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md) · [Disk and handle cancellation](SWEPT_TUBE_BALL_20261130.md)

Retain the collar \(C(x,s)\) of \(H_1=\partial V_1\) in the base-window handoff. It parametrizes \(H_2=\partial V_2\) by \(s_2(x)=\epsilon B(t(x))\chi(N(x))\). The single downstairs base window is centered over the reached joint. On a lift with center \(c=t_0+j\ell\), let \(w=\ell/8,\ e=c+w\). The old even pulse is positive for \(|t-c|<w\), is one for \(|t-c|\le w/2\), and is flat at the support ends. Write \(I=\int_0^{2\ell}B(t)\,dt=3w\). The old positive sheets carry the following closed intervals, expressed in their \(H_1\) latitude label \(q\):
\[
 (r,q)=(R,[7/50,3/20])\quad\text{or}\quad(L,[6/25,3/10]),\qquad
 h=r^3q(1-q^2),\quad F_r(h)=\tfrac12r^2(1-3q^2).
\]
Here \(R=12\ell/(13\pi n),\ R^2\le a/2,\ R<L\le9R/8\). In neighborhoods of these intervals the old physical boundary is \(f=W(t,h)=F_r(h)+\epsilon B(t)(1+h/L^3)\), with smaller \(f\) inside. Put \(\eta=\epsilon I/(2\pi L^3)<1/256\), with \(\epsilon I\le P/16\), as in the input.

Choose for each closed \(h\)-interval a slightly larger open interval and then a still larger one with closure in the same exact collar germ. Choose them disjoint and in \(0<q<1/\sqrt3\). The collar trajectories of the closed bands for \(|s|\le s_c/2\) are compactly contained in the open prescribed-field neighborhoods of the previous construction. Thus the intervals can be enlarged uniformly in base and azimuth while the field is \((1+|h|/L^3)\partial_f\) for these collar times and \(\chi=1\) on the starting sheet. Call the first enlargements the guards and let \(d>0\) be the minimum distance in \(h\) from the original intervals to their guard complements. Fix the first \(\lambda=R^2 2^{-j}\), \(j\ge1\), satisfying
\[
 5\lambda<s_c/4,\qquad 4\lambda I<d,\qquad 4\lambda I\le P/16 .
 \tag{1}
\]
All choices of these auxiliary neighborhoods admit this prescription. The bounds below hold for the resulting single amplitude.

For \(h>0\) in the guarded window put
\[
 S(t,h)=\int_e^t W(v,h)\,dv,\quad \psi=\phi+S_h(t,h),\quad
 b_c(t)=(t-c)/w,\quad
 Q=3+\cos(2\psi)+b_c(t)\sin(2\psi).
\]
The change of angle is used to prescribe a physical graph in the original coordinates:
\[
 f=F(t,\phi,h)=W(t,h)+\lambda B(t)Q . \tag{2}
\]
Set the added term to zero outside each visit and use its deck pullback on \(h<0\). In particular the sine term reverses under reflection of the angle. Flatness of \(B\) makes all joins smooth. Let \(\theta\) be a deck-invariant cutoff on the old \(H_1\) sheets, one on the guards and supported in the larger exact intervals, away from the joint and axis. Over all of \(H_1\) set
\[
 \delta s=\lambda B\left((1-\theta)3\chi+
                 \theta\,Q/(1+|h|/L^3)\right),\qquad
 H_3=\{C(x,s_2(x)+\delta s(x)):x\in H_1\}.
\]
Factors involving the angular expression are extended by zero off the cutoff supports, and the whole height is zero off the tube. Since \(3-\sqrt2\le Q\le3+\sqrt2\) on the window, \(0\le\delta s<5\lambda\), and its positive set is exactly the old \(B\chi>0\) set. Its connected portion through the actual rounded seam reaches all azimuths of both bands. In particular it moves an open piece of the joint on \(H_2\). In the guard, the exact collar field fixes \(t,\phi,h\), so its added time gives precisely (2). The transition near the joint uses the full embedded collar and needs no tube graph there. [Location of the reached seam and old collar](BASE_WINDOW_RETURN_20261130.md)

The bounds \(s_2<s_c/4,\ s_2+\delta s<s_c/2\) put the graph inside the old collar. In collar coordinates the time-one flow of \(\delta s(x)\zeta(s)\partial_s\), with \(\zeta=1\) on \(|s|\le s_c/2\) and supported in \(|s|<s_c\), takes \(V_2\) to the old inside plus the new slabs. Composing its old parametrization gives \(D^4\cong V_3\supset V_2\). The flow is disjoint from \(\Delta,Z\) and the protected cap. Evaluate the original metric, form and primitive at the new points.

## Passage and return in physical coordinates

Let \(\nu\) be outward Riemannian volume on \(H_3\) and \(\iota_K\nu=\Omega|_{H_3}\). Write \(D=\rho^2+4z^2\) at the point of (2). The covectors \(dt,df,d\phi,dh\) are orthogonal with squared lengths \(1,D,\rho^{-2},\rho^2D\). The outward conormal is \(df-F_tdt-F_\phi d\phi-F_hdh\). Using volume \(D^{-1}dt\wedge df\wedge d\phi\wedge dh\) gives
\[
 \nu=-J\,dt\wedge d\phi\wedge dh,\quad
 J=\frac{\sqrt{D+F_t^2+F_\phi^2/\rho^2+\rho^2D F_h^2}}{D},
 \qquad K=\frac{-\partial_t+F_h\partial_\phi-F_\phi\partial_h}{J}.
 \tag{3}
\]
Time advances as \(t\) decreases. The equations in \(t\) are \(\phi'=-F_h,\ h'=F_\phi\). Extend the integral defining \(S\) from \(e\) to the next entrance \(e-\ell\), using \(W\) throughout and zero added height after exit. The identity
\[
 \psi'=-F_h+W_h+S_{hh}F_\phi=0
\]
holds throughout that half turn. With entrance phase \(\psi_0=\phi(e)\), the actual passage satisfies
\[
 h(t)-h(e)=2\lambda\int_e^t B(v)
       [-\sin(2\psi_0)+b_c(v)\cos(2\psi_0)]\,dv.
 \tag{4}
\]
In the gap the integrand is zero. The even pulse and its odd product with \(b_c\) give the next-entrance map on the positive sheet
\[
 \begin{split}
 k&=\lambda I,\qquad h_1=h+k\sin(2\phi),\qquad
 \phi_1=\phi+g_r(h_1),\\
 g_r(h)&=\int_{e-\ell}^{e} W_h(v,h)\,dv
       =-\pi(m_r(q)-\eta),\qquad m_r(q)=\frac{3\ell q}{\pi r(1-3q^2)}.
 \end{split} \tag{5}
\]
The new angle at entrance uses \(S=0\) for the *next* visit. The two visits on a positive representative give two applications of (5). Over the complete traversal, \(\int|F_\phi|\,|dt|\le2\sqrt2\lambda I<d\) up to any first guard exit. Thus for every entry in either original interval the entire calculation takes place on (2), including starts at the band edges.

The full \(h\)-displacement on this section is
\[
 \Delta h=k\{\sin(2\phi)+\sin(2\phi+2g_r(h_1))\}.
 \tag{6}
\]
Both signs occur at every starting \(h\) in both bands. For a quantitative witness take \(\sigma=\pm1\), and vary \(s=\sin(2\phi)\) over \(\sigma[1/2,1]\). The two choices of phase with opposite \(\cos(2\phi)\) have the same \(h_1=h+ks\). Their average displacement is \(2ks\cos^2 g_r(h+ks)\). Since
\[
 g'_r(h)=-\frac{3\ell(1+3q^2)}{r^4(1-3q^2)^3},
\]
the interval of angles \(g_r(h+ks)\) has length at least \(3\ell k/(2r^4)\). On an interval of length \(l\), the maximum of \(\cos^2\) is at least \(\sin^2(\min\{l/2,\pi/2\})\), by the spacing of its zeros. Selecting an \(s\) attaining that maximum, one of its phases satisfies
\[
 \sigma\,\Delta h\ \ge\
 k\sin^2\!\left(\min\!\left\{\frac{3\ell k}{4r^4},\frac{\pi}{2}\right\}\right)>0 .
 \tag{7}
\]
Each sign persists on an open set by continuity. In particular there are full returns crossing each old band edge. On this traversal trajectories starting in either band stay inside its own enlarged interval. Long-term migration between the separated intervals is undetermined.

## An orbit with a nonzero excursion and strictly negative mean

On \(r=L\) take the unique old resonant label \(h_*=L^3 q_*(1-q_*^2)\) with \(m_L(q_*)=n+\eta\). Strict increase gives uniqueness. At \(1/4\), \(m_L=nR/L<n+\eta\), while \(m_L(2/7)=91nR/(74L)\ge364n/333>n+\eta\). Thus \(6/25<q_*<3/10,\ q_*^2<1/12\). Start at \(\phi=\pi/2\). Equation (5) sends \((\phi,h_*)\) to \((\phi-\pi n,h_*)\), and the next visit gives a total angle change \(-2\pi n\). In each open visit
\[
 h(t)-h_*=-2\lambda\int_e^t B(v)b_c(v)\,dv>0,\qquad
 \frac{\lambda w}{4}<h(c)-h_*<\lambda w . \tag{8}
\]
The maximum occurs at the center. The lower bound integrates the plateau from \(c\) to \(c+w/2\), and the upper uses \(B\le1\) on the positive half-window. At both exits the odd integral cancels exactly. This orbit visits each intermediate level on its way out and back. As \(t\) decreases strictly and a deck identification shifts \(t\) by \(\ell\) while reversing the sign of \(h\), its first period traverses exactly \(2\ell\). Its physical length in time is
\[
 T=\int_{e-2\ell}^{e}J(t,\phi(t),h(t))\,dt\in(0,\infty).
 \tag{9}
\]

The change to \(\psi\) keeps the action calculation exact even during the excursion. Write \(G=F-W\). On one half turn the ambient primitive representative becomes
\[
 (a-F)dt-h\,d\phi=(a-G)dt-h\,d\psi+d(hS_h-S). \tag{10}
\]
At entrance \(S=S_h=0\). At the next entrance the endpoint contribution on this trajectory is \(\int_{e-\ell}^e W(v,h_*)\,dv-h_*g_L(h_*)\). On both visits \(\cos(2\psi)=-1,\ \sin(2\psi)=0\), so \(G=2\lambda B\) on the orbit even though \(G_\phi\) transports \(h\). Adding both halves gives the gauge-independent closed action
\[
 \begin{aligned}
 A=\oint_\gamma\alpha
 &=-2P+2\ell(F_L(h_*)-h_*F_L'(h_*))+\epsilon I+2\lambda I\\
 &=-2P+\ell L^2\frac{1+3q_*^4}{1-3q_*^2}+\epsilon I+2\lambda I\\
 &<\left[-2+\frac{81}{128}\frac{49}{36}
                   +\frac1{16}+\frac1{32}\right]P=-\frac{535}{512}P .
 \end{aligned} \tag{11}
\]
Here \(L^2\le81a/128\), and (1) pays for the added graph. The elapsed-time probability \(T^{-1}\int_0^T\delta_{\Phi_s x}\,ds\) has mean \(A/T<0\). Every boundary primitive differs by an exact form because \(H_3\cong S^3\). For a time step \(T\) every cell meeting the orbit has an actual negative self-transition when all overlap memberships are included. At every physical step \(\tau>0\) invariance gives mean raw segment action \(\tau A/T\). Additional faces and realizable transitions cannot make the least whole-boundary mean positive. [Whole-boundary action criterion](ENCLOSING_BALL_AND_ACTION_20261129.md)

There is a local stability consequence on this particular replacement. In \((h,\phi)\) order, on both halves at the orbit the derivative of (5) is
\[
 M=\begin{pmatrix}1&-2k\\g'_L(h_*)&1-2k g'_L(h_*)\end{pmatrix}.
\]
It has determinant one and trace greater than two. The derivative of the physical section return is \(M^2\), so the periodic orbit is hyperbolic. A sufficiently \(C^2\)-close smooth graph on a neighborhood of this compact itinerary still gives a \(C^1\)-close return on a small section disk, by its smooth transverse base coordinate and finite travel time. Since \(M^2-\mathrm{Id}\) is invertible, its fixed point continues, and the closed action stays strictly negative by continuity. This asserts local persistence for admissible graphs on the same marked input. A usable size for that neighborhood, or an enclosing ball with positive least action, remains open. [Non-author replay](../reviews/AZIMUTH_WINDOW_REPLAY_20261130.md) · [Return to the register owner](../research-progress/handoffs/RETURN_AZIMUTH_WINDOW_20261130.md)
